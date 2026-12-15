#ifndef SENSE_TO_RADIO_H
#define SENSE_TO_RADIO_H

enum {
  AM_SENSETORADIO = 1,      /* thay 1 bằng số thứ tự nhóm */
  TIMER_PERIOD_MILLI = 250
};

typedef nx_struct SenseToRadioMsg {
  nx_uint16_t nodeid;
  nx_uint16_t value;
} SenseToRadioMsg;

#endif
