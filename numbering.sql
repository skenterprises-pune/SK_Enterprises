-- schema.sql nantar ekda run kara
create or replace function public.save_document(p_type text, p_data jsonb)
returns public.documents language plpgsql as $$
declare y int; fy text; k text; v int; num text; r public.documents;
begin
  y := extract(year from (now() at time zone 'Asia/Kolkata') - interval '3 months');
  fy := right(y::text,2)||'-'||right((y+1)::text,2);
  k := case p_type when 'INV' then 'SK'||fy when 'QTN' then 'QTN' else p_type||fy end;
  insert into public.counters values(k,1) on conflict(key) do update set n=public.counters.n+1 returning n into v;
  num := case when p_type='QTN' then v::text else k||'/'||v end;
  insert into public.documents(type,number,data) values(p_type,num,p_data) returning * into r;
  return r;
end $$;
-- shevatche vaparlele number (garaj aslyas badla)
insert into public.counters values('SK26-27',13),('QTN',34) on conflict(key) do update set n=greatest(public.counters.n,excluded.n);
