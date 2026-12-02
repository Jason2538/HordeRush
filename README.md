# Horde Rush (web)

동굴 통로로 몰려오는 고블린 떼를 군대로 막는 방치형 웹 게임입니다. 파일 하나(`index.html`)로 돌아가요.

**플레이:** https://jason2538.github.io/horderush/

## 기능
- **군대**: 전사·궁수·마법사 생산과 레벨업. 25레벨마다 별이 오르고 공격력이 2배가 돼요.
- **스킬** (레벨 3): 메테오 샤워, 공습, 번개, 돌풍, 토네이도, 미사일 폭격을 보석으로 소환해요. 3개까지 장착하고 AUTO로 자동 사용할 수 있어요.
- **강화** (레벨 4): 골드로 공격력, 체력, 공격 속도, 골드 획득량, 기지 체력을 올려요.
- **상점** (레벨 8): 일일 보석, 골드 2배, 골드 주머니, 스킬 재사용 초기화.
- **환생** (레벨 10): 다시 시작하는 대신 왕관을 받아요. 왕관으로 군대 영구 강화와 유닛별 강화 경로(3단계)를 사요.
- **레벨 클리어 특성**: 클리어할 때마다 3개 중 하나를 골라요. 환생 전까지 유지돼요.
- **방치(오프라인 진행)**: 최근 전투력을 기준으로 최대 12시간 동안 레벨 클리어, 골드·보석 획득, 특성 자동 선택을 이어가요. 앱을 백그라운드로 보내도 똑같이 적용돼요.
- **로그인 / 클라우드 저장**: Supabase 이메일 로그인과 Discord 로그인. 30초마다 자동 저장돼요.

## Supabase 설정 (한 번만)
1. 대시보드 → **SQL Editor** → `supabase.sql` 내용을 붙여넣고 **Run**.
2. **Authentication → URL Configuration**
   - Site URL: `https://jason2538.github.io/horderush/`
   - Redirect URLs에 같은 주소를 추가하세요.
3. (선택) 이메일 확인 없이 바로 로그인하려면 **Authentication → Sign In / Providers → Email**에서 *Confirm email*을 끄세요.
4. (선택) Discord 로그인: **Authentication → Sign In / Providers → Discord**를 켜고 Discord 개발자 포털의 Client ID와 Secret을 넣으세요. Discord 앱의 Redirect에는 `https://uftmotjcrnsbqgmpagwb.supabase.co/auth/v1/callback`을 넣어요.

`index.html`에 들어 있는 키는 브라우저에 공개해도 되는 *publishable* 키예요. 데이터는 RLS 정책으로 본인 세이브만 접근할 수 있어요.
