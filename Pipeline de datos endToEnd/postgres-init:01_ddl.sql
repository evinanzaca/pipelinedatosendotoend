-- Raw and enriched tables for the JDBC sink
CREATE TABLE IF NOT EXISTS trx_fraud_enriched (
  transaction_id VARCHAR PRIMARY KEY,
  account_id VARCHAR,
  amount NUMERIC(14,2),
  currency VARCHAR(3),
  ts TIMESTAMP,
  merchant VARCHAR,
  category VARCHAR,
  channel VARCHAR,
  country_code VARCHAR(2),
  ip_address VARCHAR,
  device_id VARCHAR,
  risk_score NUMERIC(4,1),
  flags TEXT
);

CREATE TABLE IF NOT EXISTS trx_fraud_suspicious (
  transaction_id VARCHAR PRIMARY KEY,
  account_id VARCHAR,
  amount NUMERIC(14,2),
  reason TEXT,
  ts TIMESTAMP
);
