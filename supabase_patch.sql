-- Run once in Supabase SQL Editor. Enables the public projector page.
create or replace function public.get_projector_state()
returns table(
  quiz_name text, current_round integer, question_id bigint, question_no integer,
  topic text, question_type public.question_type, prompt text,
  accepting_answers boolean, show_answer boolean, revealed_answer text
)
language sql security definer set search_path=public,private as $$
 select s.quiz_name,s.current_round,q.id,q.question_no,q.topic,q.question_type,q.prompt,
        s.accepting_answers,s.show_answer,
        case when s.show_answer then k.answer_text else null end
 from public.quiz_settings s
 left join public.questions q on q.id=s.current_question_id
 left join private.answer_keys k on k.question_id=q.id
 where s.id=1;
$$;
revoke all on function public.get_projector_state() from public;
grant execute on function public.get_projector_state() to anon,authenticated;
