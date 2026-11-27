-- Migration: Add customer_note support to customer_frames and customers
ALTER TABLE customer_frames ADD COLUMN IF NOT EXISTS customer_note TEXT DEFAULT '';
ALTER TABLE customers ADD COLUMN IF NOT EXISTS customer_note TEXT DEFAULT '';
ALTER TABLE customers ADD COLUMN IF NOT EXISTS notes TEXT DEFAULT '';
