#include "SenseToRadio.h"

configuration BaseStationAppC {}
implementation {
  components MainC, BaseStationC as App, LedsC;
  components new AMReceiverC(AM_SENSETORADIO);
  components ActiveMessageC;
  components PrintfC;
  components SerialStartC;

  App.Boot -> MainC.Boot;
  App.Receive -> AMReceiverC;
  App.AMControl -> ActiveMessageC;
  App.Leds -> LedsC;
}
