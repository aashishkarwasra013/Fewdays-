FEWDAYS — student learning platform starter

This is the renamed Fewdays starter package, adapted from the earlier Prepzonn prototype.

Included:
- index.html: mobile-friendly website with Home, Lectures, Tests, Notes and Admin sections
- setup.sql: Supabase tables and row-level security policies

Current capabilities:
- Browse public YouTube lecture links, resource/PDF links and quizzes
- Quiz score and explanation after submission
- Admin sign-in and publishing for lectures, quizzes and notes after Supabase setup
- Minimal white-and-blue visual design
- No voice/audio playback feature (removed by design)

Important current limitations:
- This is a starter, not a live deployed website.
- Supabase project setup and Vercel deployment are still required.
- The current quiz creator creates one question per test. Multi-question test builder, student accounts/progress, direct PDF file uploads, multi-question test builder, student accounts/progress, direct PDF file uploads and richer content management are not yet implemented.
- Notes currently use public PDF/share URLs.
- Never put a Supabase service-role key in the website; use only the anon/public key.

NEXT STEPS FROM YOUR PHONE
1. Create a free Supabase project at https://supabase.com
2. Open SQL Editor, paste setup.sql, and run it.
3. In Authentication > Users, create your admin account.
4. Run this SQL after replacing the email:
   insert into public.admins(user_id) select id from auth.users where email='YOUR_ADMIN_EMAIL';
5. In Project Settings > API, copy the Project URL and anon/public key. Never copy the service_role key.
6. Upload this project to a GitHub repository from your phone, then import that repository at https://vercel.com
7. Open the deployed site > Admin, connect the Supabase URL and anon key, and sign in.

DEPLOYMENT
- Put index.html and setup.sql in the repository root (README may also be included).
- Vercel static deployment: no build command required; output directory is the project root.
- A free vercel.app subdomain can be selected if available. Availability is not guaranteed.
