-- Existing tables (repeated for completeness and safety)

-- 1. market_snapshots
CREATE TABLE IF NOT EXISTS market_snapshots (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  asset TEXT NOT NULL,
  price DECIMAL NOT NULL,
  volume DECIMAL,
  variation_24h DECIMAL,
  rsi DECIMAL,
  sma_20 DECIMAL,
  sma_50 DECIMAL,
  ema_20 DECIMAL,
  macd JSONB,
  volatility DECIMAL,
  support DECIMAL,
  resistance DECIMAL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. ai_decisions
CREATE TABLE IF NOT EXISTS ai_decisions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  asset TEXT NOT NULL,
  action TEXT NOT NULL,
  confidence INTEGER,
  reason TEXT,
  entry_price DECIMAL,
  stop_loss DECIMAL,
  take_profit DECIMAL,
  risk_percent DECIMAL,
  operation_type TEXT, -- SPOT, FUTURES
  leverage INTEGER,
  risk_reward_ratio DECIMAL,
  alerts TEXT[],
  raw_response JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. risk_validations
CREATE TABLE IF NOT EXISTS risk_validations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  ai_decision_id UUID REFERENCES ai_decisions(id),
  approved BOOLEAN NOT NULL,
  reason TEXT,
  risk_score INTEGER,
  blocked_rules TEXT[],
  risk_amount_brl DECIMAL,
  risk_percent DECIMAL,
  order_value_brl DECIMAL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. real_orders
CREATE TABLE IF NOT EXISTS real_orders (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  exchange TEXT NOT NULL,
  symbol TEXT NOT NULL,
  side TEXT NOT NULL,
  type TEXT NOT NULL,
  quantity DECIMAL NOT NULL,
  order_value_brl DECIMAL,
  entry_price DECIMAL,
  stop_loss DECIMAL,
  take_profit DECIMAL,
  leverage INTEGER,
  margin_mode TEXT,
  status TEXT NOT NULL,
  pnl DECIMAL,
  ai_decision_id UUID REFERENCES ai_decisions(id),
  risk_validation_id UUID REFERENCES risk_validations(id),
  client_order_id TEXT UNIQUE,
  external_order_id TEXT,
  raw_request JSONB,
  raw_response JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 5. positions
CREATE TABLE IF NOT EXISTS positions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  exchange TEXT NOT NULL,
  symbol TEXT NOT NULL,
  side TEXT NOT NULL, -- LONG, SHORT
  quantity DECIMAL NOT NULL,
  entry_price DECIMAL NOT NULL,
  stop_loss DECIMAL,
  take_profit DECIMAL,
  leverage INTEGER DEFAULT 1,
  margin_mode TEXT DEFAULT 'ISOLATED',
  status TEXT NOT NULL, -- OPEN, CLOSED
  opened_order_id UUID REFERENCES real_orders(id),
  closed_order_id UUID REFERENCES real_orders(id),
  realized_pnl DECIMAL,
  opened_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  closed_at TIMESTAMP WITH TIME ZONE
);

-- 6. bankroll_events
CREATE TABLE IF NOT EXISTS bankroll_events (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  event_type TEXT NOT NULL, -- DEPOSIT, WITHDRAW, PROFIT, LOSS, FEE
  balance_before DECIMAL NOT NULL,
  balance_after DECIMAL NOT NULL,
  amount DECIMAL NOT NULL,
  reason TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 7. circuit_breakers
CREATE TABLE IF NOT EXISTS circuit_breakers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  active BOOLEAN DEFAULT TRUE,
  reason TEXT NOT NULL,
  triggered_by TEXT, -- SYSTEM, MANUAL
  metadata JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  resolved_at TIMESTAMP WITH TIME ZONE
);

-- 8. bot_settings (Single row for current state)
CREATE TABLE IF NOT EXISTS bot_settings (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  trading_mode TEXT DEFAULT 'PAPER_TRADING',
  bot_enabled BOOLEAN DEFAULT FALSE,
  emergency_stop BOOLEAN DEFAULT FALSE,
  circuit_breaker_active BOOLEAN DEFAULT FALSE,
  max_order_value_brl DECIMAL DEFAULT 20,
  max_daily_loss_brl DECIMAL DEFAULT 5,
  max_trades_per_day INTEGER DEFAULT 5,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 9. audit_logs
CREATE TABLE IF NOT EXISTS audit_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  level TEXT NOT NULL,
  category TEXT NOT NULL,
  message TEXT NOT NULL,
  metadata JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
