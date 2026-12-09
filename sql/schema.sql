
-- EQUITY INTELLIGENCE
-- Initial PostgreSQL database schema

CREATE TABLE companies (
    company_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ticker VARCHAR(20) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    cik VARCHAR(10) UNIQUE,
    sector VARCHAR(100),
    exchange VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE filings (
    filing_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(company_id),
    form_type VARCHAR(20) NOT NULL,
    filing_date DATE,
    report_date DATE,
    accession_number VARCHAR(30) UNIQUE NOT NULL,
    filing_url TEXT
);

CREATE TABLE annual_financials (
    financial_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(company_id),
    fiscal_year INTEGER NOT NULL,
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    revenue NUMERIC(20, 2),
    net_income NUMERIC(20, 2),
    operating_income NUMERIC(20, 2),
    total_assets NUMERIC(20, 2),
    total_liabilities NUMERIC(20, 2),
    operating_cash_flow NUMERIC(20, 2),
    capital_expenditure NUMERIC(20, 2),
    source_filing_id BIGINT REFERENCES filings(filing_id),
    UNIQUE (company_id, fiscal_year)
);
