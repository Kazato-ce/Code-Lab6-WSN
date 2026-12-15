#include "Timer.h"
#include "SenseToRadio.h"

module SenseToRadioC {
  uses {
    interface Boot;
    interface Leds;
    interface Timer<TMilli> as Timer0;
    interface Packet;
    interface AMSend;
    interface SplitControl as AMControl;
    interface Read<uint16_t> as LightRead;
  }
}
implementation {
  message_t pkt;
  bool busy = FALSE;

  event void Boot.booted() {
    call AMControl.start();
  }

  event void AMControl.startDone(error_t err) {
    if (err == SUCCESS) {
      call Timer0.startPeriodic(TIMER_PERIOD_MILLI);
    } else {
      call AMControl.start();
    }
  }

  event void AMControl.stopDone(error_t err) {}

  /* Mỗi chu kỳ: yêu cầu đọc cảm biến ánh sáng */
  event void Timer0.fired() {
    if (!busy) {
      call LightRead.read();
    }
  }

  /* Khi đọc xong: đóng gói và gửi đi */
  event void LightRead.readDone(error_t result, uint16_t data) {
    SenseToRadioMsg* datapkt;

    if (result != SUCCESS || busy) {
      return;
    }

    datapkt = (SenseToRadioMsg*)call Packet.getPayload(&pkt, sizeof(SenseToRadioMsg));
    if (datapkt == NULL) {
      return;
    }

    datapkt->nodeid = TOS_NODE_ID;
    datapkt->value = data;

    if (call AMSend.send(AM_BROADCAST_ADDR, &pkt, sizeof(SenseToRadioMsg)) == SUCCESS) {
      busy = TRUE;
      call Leds.led1Toggle();
    }
  }

  event void AMSend.sendDone(message_t* msg, error_t err) {
    if (&pkt == msg) {
      busy = FALSE;
    }
  }
}
