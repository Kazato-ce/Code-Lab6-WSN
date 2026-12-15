#include "SenseToRadio.h"

/* Node cảm biến nhiệt độ: giống SenseToRadio, chỉ thay cảm biến ánh sáng bằng SHT11 */
configuration TempSenseAppC {}
implementation {
  components MainC, SenseToRadioC as App, LedsC;
  components new TimerMilliC() as Timer0;
  components ActiveMessageC;
  components new AMSenderC(AM_SENSETORADIO);
  components new SensirionSht11C() as TempHumi;

  App.Boot -> MainC.Boot;
  App.Leds -> LedsC;
  App.Timer0 -> Timer0;
  App.Packet -> AMSenderC;
  App.AMSend -> AMSenderC;
  App.AMControl -> ActiveMessageC;
  App.LightRead -> TempHumi.Temperature;
}
