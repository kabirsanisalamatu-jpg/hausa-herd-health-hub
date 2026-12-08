DROP POLICY IF EXISTS "Anyone can join the waitlist" ON public.waitlist;
CREATE POLICY "Anyone can join the waitlist" ON public.waitlist
FOR INSERT TO anon, authenticated
WITH CHECK (
  length(btrim(full_name)) BETWEEN 1 AND 120
  AND email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'
  AND length(email) <= 254
  AND length(btrim(location)) BETWEEN 1 AND 160
  AND user_type IN ('farmer','vet','other')
  AND preferred_language IN ('ha','en')
  AND cardinality(livestock_types) BETWEEN 1 AND 7
);