-- Ledgerly billing schema, excerpt (fictional, PostgreSQL 16)
CREATE TABLE customers (
  id          text PRIMARY KEY,           -- e.g. ent_00213, std_04102, ss_10442
  name        text NOT NULL,
  plan        text NOT NULL,              -- 'enterprise' | 'standard' | 'self_serve'
  created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE invoices (
  id           text PRIMARY KEY,
  customer_id  text NOT NULL REFERENCES customers(id),
  number       text NOT NULL UNIQUE,
  status       text NOT NULL,             -- 'draft' | 'open' | 'paid' | 'void'
  total_minor  bigint NOT NULL,           -- amount in pence/cents
  currency     char(3) NOT NULL,
  due_date     date                       -- NULL for drafts
);

CREATE TABLE payments (
  id           text PRIMARY KEY,
  invoice_id   text NOT NULL REFERENCES invoices(id),
  amount_minor bigint NOT NULL,           -- partial payments allowed
  paid_at      timestamptz NOT NULL
);
