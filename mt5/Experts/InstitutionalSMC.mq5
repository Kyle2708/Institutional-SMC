//+------------------------------------------------------------------+
//|                     SMC_FVG_PRO                                  |
//|        Smart Money Concepts Expert Advisor (Educational)         |
//+------------------------------------------------------------------+
#property version   "1.00"
#property strict

#include <Trade/Trade.mqh>
#include "../Include/MarketData.mqh"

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
// Objects
//=============================

CMarketData Market;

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
// Detect New Candle
//=============================

void DetectNewBar()
{
   datetime currentBar = iTime(_Symbol,_Period,0);

   if(currentBar != LastBarTime)
   {
      LastBarTime = currentBar;
      
      if(!Market.Update(BarsToLoad))
        return;
      
      double open = Market.Open(1);
      double high = Market.High(1);
      double low = Market.Low(1);
      double close = Market.Close(1);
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
   if(Market.Bars() < 4)
    return;
   
   double high3 = Market.High(3);
   double low3 = Market.Low(3);
   
   double high2 = Market.High(2);
   double low2  = Market.Low(2);

   double high1 = Market.High(1);
   double low1  = Market.Low(1);
   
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