#include "SenseToRadio.h"

module BaseStationC {
  uses {
    interface Boot;
    interface Leds;
    interface Receive;
    interface SplitControl as AMControl;
  }
}
implementation {
  event void Boot.booted() {
    call AMControl.start();
  }

  event void AMControl.startDone(error_t err) {
    if (err != SUCCESS) {
      call AMControl.start();
    }
  }

  event void AMControl.stopDone(error_t err) {}

  event message_t* Receive.receive(message_t* msg, void* payload, uint8_t len) {
    SenseToRadioMsg* datapkt;

    if (len == sizeof(SenseToRadioMsg)) {
      datapkt = (SenseToRadioMsg*)payload;
      printf("Received %u from %u\n", datapkt->value, datapkt->nodeid);
      printfflush();
      call Leds.led0Toggle();
    }
    return msg;
  }
}
