//+------------------------------------------------------------------+
//|                     SMC_FVG_PRO                                  |
//|        Smart Money Concepts Expert Advisor (Educational)         |
//+------------------------------------------------------------------+
#property version   "1.00"
#property strict

#include <Trade/Trade.mqh>
#include "../Include/MarketData.mqh"
#include "../Engines/CFVGDetector.mqh"

CTrade Trade;

//=============================
// Inputs
//=============================

input double RiskPercent = 1.0;
input double MinGapPips = 3.0;
input int BarsToLoad = 300;
input int ScanBars = 100;

//=============================
// Global Variables
//=============================

datetime LastBarTime = 0;

//=============================
// Objects
//=============================

CMarketData Market;
CFVGDetector FVGDetector(Market, MinGapPips, ScanBars);

//=============================
// Initialization
//=============================

int OnInit()
{
   Print("SMC FVG EA Started");
   Print("Workflow Test");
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
      
      Print("-----------------------");
      Print("Last Closed Candle");
      Print("Open : ", Market.Open(1));
      Print("High : ", Market.High(1));
      Print("Low  : ", Market.Low(1));
      Print("Close: ", Market.Close(1));
      

      SFVG gap;

      if(FVGDetector.FindLatest(gap))
      {
         Print("==============================");
         Print(gap.bullish ? "Bullish FVG" : "Bearish FVG");
         Print("Top    : ", gap.top);
         Print("Bottom : ", gap.bottom);
         Print("Size : ", DoubleToString(gap.size, 1), " points");
      }
   }   
}

