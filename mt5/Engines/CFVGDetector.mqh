//+------------------------------------------------------------------+
//|                     CFVGDetector.mqh                             |
//+------------------------------------------------------------------+
#ifndef __CFVGDETECTOR_MQH__
#define __CFVGDETECTOR_MQH__

#include "../Models/SFVG.mqh"
#include "../Include/MarketData.mqh"

class CFVGDetector
{
private:

   CMarketData *m_market;

   double m_minGapPoints;

   int m_scanBars;

public:

   CFVGDetector(CMarketData &market, double minGapPoints, int scanBars);

   bool FindLatest(SFVG &gap);
};

CFVGDetector::CFVGDetector(CMarketData &market, double minGapPoints, int scanBars)
{
    m_market = &market;
    m_minGapPoints = minGapPoints;
    m_scanBars = scanBars;
}

bool CFVGDetector::FindLatest(SFVG &gap)
{
    gap = SFVG();
    
    if(m_market.Bars() < 4)
      return false;
    for(int shift = 1; shift <= m_scanBars; shift++)
    {
        Print("Checking shift: ", shift);
        if(shift + 2 >= m_market.Bars())
            break;

        double high3 = m_market.High(shift + 2);
        double low3  = m_market.Low(shift + 2);

        double high2 = m_market.High(shift + 1);
        double low2  = m_market.Low(shift + 1);

        double high1 = m_market.High(shift);
        double low1  = m_market.Low(shift);

        double gapSize = (low1 - high3) / m_market.Point();

        if(high3 < low1 && gapSize >= m_minGapPoints)
        {
            gap.bullish = true;
            gap.top = low1;
            gap.bottom = high3;
            gap.size = gapSize;
            gap.created = m_market.Time(shift);
            gap.filled = false;
            gap.valid = true;

            return true;
        }

        gapSize = (low3 - high1) / m_market.Point();

        if(low3 > high1 && gapSize >= m_minGapPoints)
        {
            gap.bullish = false;
            gap.top = low3;
            gap.bottom = high1;
            gap.size = gapSize;
            gap.created = m_market.Time(shift);
            gap.filled = false;
            gap.valid = true;

            return true;
        }
    }

    return false;
}

#endif