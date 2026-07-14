//+------------------------------------------------------------------+
//|                           SFVG.mqh                                |
//+------------------------------------------------------------------+
#ifndef __SFVG_MQH__
#define __SFVG_MQH__

struct SFVG
{
   bool bullish;

   double top;

   double bottom;

   double size;

   datetime created;

   bool filled;

   bool valid;

   SFVG()
   {
      bullish = false;
      top = 0.0;
      bottom = 0.0;
      size = 0.0;
      created = 0;
      filled = false;
      valid = false;
   }
};

#endif