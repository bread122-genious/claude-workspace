-- 방명록 테이블. Supabase 대시보드 > SQL Editor 에 붙여넣어 한 번만 실행하세요.
create table public.messages (
  id         bigint generated always as identity primary key,
  name       text not null
    check (char_length(name) <= 30 and name ~ '\S'),
  content    text not null
    check (char_length(content) <= 500 and content ~ '\S'),
  created_at timestamptz not null default now()
);

-- RLS(행 단위 보안) 켜기
alter table public.messages enable row level security;

-- 기본 권한을 모두 거둔 뒤, 조회와 등록만 허용 (수정·삭제는 권한이 없어 막힘)
revoke all on public.messages from anon, authenticated;
grant select on public.messages to anon, authenticated;
grant insert (name, content) on public.messages to anon, authenticated;

create policy "messages_select" on public.messages
  for select to anon, authenticated using (true);

create policy "messages_insert" on public.messages
  for insert to anon, authenticated with check (true);
