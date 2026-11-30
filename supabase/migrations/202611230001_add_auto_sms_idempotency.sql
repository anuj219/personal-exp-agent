ALTER TABLE public.transactions
ADD COLUMN IF NOT EXISTS source_sms_hash text;

CREATE UNIQUE INDEX IF NOT EXISTS transactions_user_source_sms_hash_unique
ON public.transactions (user_id, source_sms_hash)
WHERE source_sms_hash IS NOT NULL;
