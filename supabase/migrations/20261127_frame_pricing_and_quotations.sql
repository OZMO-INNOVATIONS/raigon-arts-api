-- Migration: Frame pricing, automatic calculation flags, and quotation documents
-- Description:
-- 1. Adds unit_price and subtotal to customer_frames for individual pricing
-- 2. Adds is_total_manually_adjusted to customers to track manual grand total overrides
-- 3. Adds quotation_documents JSONB column to customers for order-level quotations and documents

ALTER TABLE customer_frames ADD COLUMN IF NOT EXISTS unit_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00;
ALTER TABLE customer_frames ADD COLUMN IF NOT EXISTS subtotal NUMERIC(12, 2) NOT NULL DEFAULT 0.00;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS is_total_manually_adjusted BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS quotation_documents JSONB NOT NULL DEFAULT '[]';
