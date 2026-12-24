
import { createClient } from
  "https://esm.sh/@supabase/supabase-js@2";

const SUPABASE_URL =
  "https://mdyjxvxicrrzffegwjle.supabase.co";

const SUPABASE_PUBLISHABLE_KEY =
  "sb_publishable_sO-3F5IRRtpSFgsb23wAxA_rfzgfDeV";

export const supabase = createClient(
  SUPABASE_URL,
  SUPABASE_PUBLISHABLE_KEY
);
