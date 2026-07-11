# Coding Standards

## General

- One class per responsibility.
- Small functions.
- No duplicated code.
- Public methods describe actions.
- Private members begin with m_.

## Naming

Classes:

```text
CMarketData
CFVGDetector
CTradeManager
```

Variables:

```text
marketData
gapSize
trendDirection
```

Private Variables:

```text
m_rates
m_symbol
m_period
```

Functions:

```text
Update()

Detect()

Draw()

Reset()

Execute()
```