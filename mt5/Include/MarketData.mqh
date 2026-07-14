//+------------------------------------------------------------------+
//|                     MarketData.mqh                               |
//|        Market Data Engine                                        |
//+------------------------------------------------------------------+
#ifndef __MARKETDATA_MQH__
#define __MARKETDATA_MQH__

class CMarketData
{
private:

   MqlRates m_rates[];

   bool IsValidShift(int shift);

public:

   CMarketData();

   bool Update(int barsToLoad);

   double Open(int shift);

   double High(int shift);

   double Low(int shift);

   double Close(int shift);

   datetime Time(int shift);

   double Point();

   int Bars();
};

// Constructor
CMarketData::CMarketData()
{
   ArraySetAsSeries(m_rates, true);
}

bool CMarketData::IsValidShift(int shift)
{
   if(shift < 0)
   {
      Print(__FUNCTION__, ": Shift cannot be negative.");
      return false;
   }

   if(shift >= ArraySize(m_rates))
   {
      Print(__FUNCTION__,
            ": Requested candle ",
            shift,
            " but only ",
            ArraySize(m_rates),
            " candles are loaded.");

      return false;
   }

   return true;
}

bool CMarketData::Update(int barsToLoad)
{
   int copied = CopyRates(_Symbol, _Period, 0, barsToLoad, m_rates);

   if(copied <= 0)
   {
      Print(__FUNCTION__, ": Failed to load market data.");
      return false;
   }

   return true;
}

double CMarketData::Open(int shift)
{
   if(!IsValidShift(shift))
      return EMPTY_VALUE;
   return m_rates[shift].open;
}

double CMarketData::High(int shift)
{
   if(!IsValidShift(shift))
      return EMPTY_VALUE;
   return m_rates[shift].high;
}

double CMarketData::Low(int shift)
{
   if(!IsValidShift(shift))
      return EMPTY_VALUE;
   return m_rates[shift].low;
}

double CMarketData::Close(int shift)
{
   if(!IsValidShift(shift))
      return EMPTY_VALUE;
   return m_rates[shift].close;
}

datetime CMarketData::Time(int shift)
{
   if(!IsValidShift(shift))
      return 0;

   return m_rates[shift].time;
}

int CMarketData::Bars()
{
   return ArraySize(m_rates);
}

double CMarketData::Point()
{
   return _Point;
}

#endif