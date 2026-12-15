#include "SenseToRadio.h"

configuration SenseToRadioAppC {}
implementation {
  components MainC, SenseToRadioC as App, LedsC;
  components new TimerMilliC() as Timer0;
  components ActiveMessageC;
  components new AMSenderC(AM_SENSETORADIO);
  components new HamamatsuS10871TsrC() as LightSensor;

  App.Boot -> MainC.Boot;
  App.Leds -> LedsC;
  App.Timer0 -> Timer0;
  App.Packet -> AMSenderC;
  App.AMSend -> AMSenderC;
  App.AMControl -> ActiveMessageC;
  App.LightRead -> LightSensor;
}
