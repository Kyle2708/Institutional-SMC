//+------------------------------------------------------------------+
//|                     SMC_FVG_PRO                                  |
//|        Smart Money Concepts Expert Advisor (Educational)         |
//+------------------------------------------------------------------+
#property version   "1.00"
#property strict

#include <Trade/Trade.mqh>

CTrade Trade;

//=============================
// Inputs
//=============================

input double RiskPercent = 1.0;
input double MinGapPips = 3.0;
input int BarsToLoad = 300;

//=============================
// Global Variables
//=============================

datetime LastBarTime = 0;

//=============================
// Market Data
//=============================

MqlRates PriceData[];

//=============================
// Initialization
//=============================

int OnInit()
{
   Print("SMC FVG EA Started");

   return(INIT_SUCCEEDED);
}

//=============================
// Deinitialization
//=============================

void OnDeinit(const int reason)
{
   Print("EA Removed");
}

//=============================
// Main Tick
//=============================

void OnTick()
{
   DetectNewBar();
}

//=============================
// Update Market Data
//=============================

bool UpdateMarketData()
{
   ArraySetAsSeries(PriceData, true);

   int copied = CopyRates(_Symbol, _Period, 0, BarsToLoad, PriceData);

   if(copied <= 0)
   {
      Print("Failed to load market data.");
      return false;
   }

   return true;
}


//=============================
// Detect New Candle
//=============================

void DetectNewBar()
{
   datetime currentBar = iTime(_Symbol,_Period,0);

   if(currentBar != LastBarTime)
   {
      LastBarTime = currentBar;
      
      if(!UpdateMarketData())
      return;
      
      double open  = PriceData[1].open;
      double high  = PriceData[1].high;
      double low   = PriceData[1].low;
      double close = PriceData[1].close;
      Print("-----------------------");
      Print("Last Closed Candle");
      Print("Open : ",open);
      Print("High : ",high);
      Print("Low  : ",low);
      Print("Close: ",close);
      DetectFVG();
   }
}

//=============================
// Detect FVG()
//=============================
void DetectFVG()
{
   if(ArraySize(PriceData) < 4)
   return;
   
   double high3 = PriceData[3].high;
   double low3  = PriceData[3].low;
   
   double high2 = PriceData[2].high;
   double low2  = PriceData[2].low;
   
   double high1 = PriceData[1].high;
   double low1  = PriceData[1].low;
   
   // Bullish FVG   
   double gapSize = (low1 - high3) / _Point;
   if(high3 < low1 && gapSize >= MinGapPips)
   {     
      Print("=================================");
      Print("Bullish FVG Found");
      Print("Gap Top    : ", DoubleToString(low1, _Digits));
      Print("Gap Bottom : ", DoubleToString(high3, _Digits));
   }
   
   // Bearish FVG 
   gapSize = (low3 - high1) / _Point;  
   if(low3 > high1 && gapSize >= MinGapPips)
   {   
      Print("=================================");
      Print("Bearish FVG Found");
      Print("Gap Top    : ", DoubleToString(low3, _Digits));
      Print("Gap Bottom : ", DoubleToString(high1, _Digits));      
   }   
}