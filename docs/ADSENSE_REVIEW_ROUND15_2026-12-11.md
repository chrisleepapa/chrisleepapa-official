# 애드센스 15차 개선 및 인수인계 (2026-12-11)

## 기준선 및 사용자 지시
- 2026-12-11 12:47 KST 심사 결과: 주의 필요. 복제된 콘텐츠가 있는 화면에 Google 게재 광고, 가치가 별로 없는 콘텐츠. ads.txt 승인됨(사용자 화면 확인).
- main 기준 882b2af7c7d50fd0d5bdec4459520d1064b7a472; backup/main-20261211 동일 SHA 확인. develop 시작 19ef261b2eae3d9732e90e56f5e034cdaf0c9650. 양쪽 272개 파일 blob SHA 일치, 커밋 이력만 20/20 분기.
- develop에서만 수정 → 정적 검사 및 개발 배포/실제 화면 검증 → 문서 기록 → main 병합 → 운영 배포 및 재검증. 강제 푸시 금지, 기존 이력 보존. 검증 불가 시 운영 반영 보류.
- 추가 비용 발생 작업 금지. 기존 작품, 상품, 디자인, 기능 임의 삭제 금지. Faith 별도 서비스 제외.
- 이전 문서: docs/ADSENSE_REVIEW_REMEDIATION_2026-11.md (역사 기록이며 최신 상태와 혼동 금지).

## 정책 및 검증 기준
- https://support.google.com/publisherpolicies/answer/11190248
- https://support.google.com/adsense/answer/10015918
- 자체 창작물의 외부 호스팅은 그 자체로 복제 위반 증거가 아니다. 실제 원본/권리/독자 가치/광고 위치를 분리 평가한다.
- 검색 색인 및 기술 QA는 보조 지표. 승인 확률이나 임의 점수 금지. 최소 트래픽 기준 단정 금지.
- 각 페이지별 URL, 본문 근거, 외부 콘텐츠 출처, 고유 가치, 광고 경로, 확인된 문제/추정, 수정 전후, 커밋, 개발/운영 검증 결과를 기록한다.

## 진행 현황
- R15-01 기준선 및 백업 확인: 완료.
- R15-02 운영/개발 이력 통합: 대기. 소스 동일 확인됨; 강제 동기화 대신 이력 보존 병합 검토.
- R15-03 23개 사이트맵 페이지 및 방명록, 공통 코드 콘텐츠/광고 감사: 부분 완료 (정적 검사 완료, 외부 원본 및 런타임 미완료).
- R15-04 GA4 및 검색 성과 실측: 부분 완료 (GA4 완료, Search Console 미확인).
- R15-05 확정 문제 수정 및 개발 검증: 진행 중 (공유 페이지 개선, 브라우저 검증 대기).
- R15-06 main 반영 및 운영 검증: 대기.
- R15-07 재심사 판단: 보류.

## 이전 작업에서 확인된 사항 (이번 차수 재검증 대상)
- 홈, 미라클 샷, 자매 스쿼드 1 광고 로더 제거가 기준선에 포함됨. 제작기 1~5 광고 로더 유지 기록.
- 자동 광고 관리자 목록은 비어 있음. 설정 활성 여부 및 GTM 실제 광고 실행 미확인.
- 기존 Vercel 주소 임시 검색 삭제 및 이전 신청 확인 기록. /movie 404 확인 기록. 최신 상태와 혼동하지 않음.
- 모바일 실제 렌더링, 동적 링크, 외부 중복 전수 확인 미완료.

## 작업 로그
| 날짜 | 작업 | 결과 | 검증/제한 |
|---|---|---|---|
| 2026-12-11 | 15차 착수 및 인수인계 문서 작성 | develop 전용 | main 변경 없음; 실제 페이지 재감사 전 |

## R15-03 정적 콘텐츠 감사 1차 (2026-12-11)
- 최신 sitemap 직접 확인: 23개 (홈 1, 음악/배경 2, 시리즈 5, 공유 1, 미라클 1, 제작기 목록+6편 7, shop/about/contact/privacy/terms 5, shopping 1). 방명록 별도.
- 위 23개 HTML 및 방명록, 공통 header/footer/main.js 조회. 본문 발췌 정성 검사이며 전체 외부 원본 대조 및 브라우저 렌더링은 아님.
- 높은 개선 우선순위: sistersquad-share (짧은 영문 소개, Amazon/OST 검색 링크, 공유 기능); shopping (4개 제휴 상품, 일반적 구매 팁, 직접 사용 후기 아님을 명시). 둘 다 직접 광고 로더 없음. 실제 위반 확정 아님.
- 중간: shop 판매처 중심, music 외부 플랫폼/동적 앨범, index 홍보/탐색, sistersquad2 영상 비중, yul/jung 유사한 설명 구조이나 서로 다른 캐릭터 해설, wallpaper 자체 무료 다운로드/가이드 제공.
- 유지 후보: sistersquad 독자 질문 및 읽기 가이드, hub 세계관, miracleshot 줄거리/인물/주제, journal 목록 및 1~6편. journal-2 실제 대사 수정 사례, journal-3 POD 과정, journal-4 캐릭터 일관성, journal-5 시간 분배, journal-6 96쪽 PDF/47·48쪽 비교. journal-1 가족 창작 동기. 구체적인 원본 증거를 추가 확보할 것.
- contact/privacy/terms/guestbook 보조 기능으로 분류. 개인정보 방침의 과거 Faith 데이터 관련 고지는 실제 보유 여부 확인 전 변경 금지.
- 직접 광고 로더: journal-1~5만 확인, journal-6 및 기타 확인 페이지와 공통 코드 없음. GTM-NGDTQNVG 실제 태그 실행 미확인. 광고 로더 제거만으로 사이트 품질 해결로 판단 금지.
- 다음: GA4 실측, GTM 실행 및 외부 원본 대조, 공유 페이지 독립 가치 개선안. 실제 경험을 지어내지 말 것. 현재 소스 콘텐츠 변경 및 main 반영 없음.

## R15-04 GA4 실측 (2026-12-11)
- Windsor GA4 property Chris LEE.PAPA, hostname eq chrisleepapa.com, 2026-11-11~12-10, 30일. 개발/Faith 제외. 전체 집계 별도 조회: 활성 86, 세션 183, 참여 115, 참여율 62.84%, 조회 757, 참여시간 15017초.
- 페이지별 조회: 홈 265, shop 129, hub 48, about 35, sistersquad2 33, journal 33, yul 23, music 22, sistersquad 19, miracleshot 12, wallpaper 5. journal-1~6 각각 14/11/3/2/4/5 = 39회(전체 5.15%). 활성 사용자 각각 2/1/1/1/2/1; 중복 합산 금지. shopping/share 행 미반환(0 확정 아님).
- 과거 경로 movie 13, today 12, worship 9, journal-7 24, worship_eng 2, bible 9 조회 기록은 기간 내 과거 이용 기록일 수 있으며 현재 접근 가능 증거 아님. 날짜별 추가 대조 필요.
- 홈+shop 394회(52.05%). 제작기 이용 확대 필요. 운영자 자체 방문 제외 여부 미확인. 사용자 관심 부족은 위험 가설이며 승인 기준/직접 원인 단정 금지.
- GA4 실측 완료; 검색 성과, 외부 원본 대조, GTM 런타임 검증 미완료. main 변경 없음.

## R15-03B 외부 연결 및 원본 접근 검사 (2026-12-11)
- sistersquad-share: Amazon B0HHNPCRTP 직접 링크, YouTube/Spotify 영문 OST 1·2 검색 링크 총 4개. 검색 링크는 특정 음원 원본 검증 근거가 아님.
- shopping: 네이버/쿠팡 제휴 링크 각 4개 및 https://ads-partners.coupang.com/g.js 확인. Google 광고와 별개인 외부 광고 스크립트. 실제 렌더링 및 권리 미확인.
- music: Spotify 앨범/이미지/임베드 및 YouTube 재생목록 링크 확인. 정식 유통 자체 진술은 있으나 외부 원본 독립 검증 필요.
- 공개 웹 직접 접근 시도 5건 모두 접근 불가: https://www.amazon.com/dp/B0HHNPCRTP ; https://ko-fi.com/s/5567019059 ; https://ko-fi.com/s/0c486fd483 ; https://blog.naver.com/chrislee_papa ; https://open.spotify.com/album/5qWOsYCJgw1bmXqvko7Thv . 링크 고장 또는 복제 위반으로 단정 금지. 원본 대조 완료 0/5.
- 다음 작업: 접근 가능한 대체 공개 원본 확인, 공유 페이지 자체 읽기 가치 보강, 쿠팡 동적 광고 실제 화면 확인. Work 전체 위임하지 않고 필요한 접근 제한만 별도 요청. 이번 배치 문서만 수정, main 변경 없음.

## R15-05A 영문 공유 페이지 개선
- 2026-12-11 develop commit fd23525efc09aae91af502d7f795ee56c8706be1, sistersquad-share.html만 변경. 기존 sistersquad.html의 실제 줄거리·인물 설정을 근거로 영문 스포일러 없는 읽기 가이드, 인물별 관찰 포인트, 가족 독서 활동, 내부 관련 링크 4개 추가. 실제 독자 후기나 새 줄거리 창작 없음.
- Amazon/공유/OST/기존 이미지/공통 코드/캐노니컬 유지. 기존 OST 검색 링크는 원본 미확인으로 유지. 메타 설명 변경.
- 커밋 후 파일 재조회 검사: {"reader":true,"amazon":true,"share":true,"ost":true,"canonical":true,"directAds":false}. 실제 PC/모바일, 링크 클릭, Vercel 배포 상태 미확인. main 미반영. 정책 위반 해소 확정 아님.

## R15-03C 광고 로더 보유 제작기 1~5 본문 집중 감사 (2026-12-11)
- develop HTML main 본문 재조회 5/5. 모두 동일 AdSense 로더 1개, 명시적 광고 슬롯은 검색에서 발견되지 않음. 자동 광고/GTM 실행 미확인.
- journal-1: 가족 창작 동기와 시행착오, SELF 2016년 Soosh 인터뷰 요약 및 출처 링크 1개. 외부 이미지 없음. 해당 원문 대조 미완료; 인용 주변에 개인 해석 존재.
- journal-2: 최초 프롬프트, 실제 수정 요청으로 소개된 대사 전후, 사람/AI 역할 표. 외부 본문 링크 및 이미지 없음. 원본 대화 증빙 미확보.
- journal-3: POD 제작 절차와 규격 체크 표, journal-6 실제 KDP 사례 연결. 외부 본문 링크/이미지 없음. 일반 설명 비중이 높아 실제 제출 자료 보강 후보.
- journal-4: /assets/journal/yul-portrait.webp 및 jung-portrait.webp 2개, 외형 비교와 일관성 분석. 외부 본문 링크 없음. 이미지 alt 빈 값은 인접 설명과 함께 접근성 검토 후보. 원본 제작 이력 미확보.
- journal-5: 10분/20~40분/1시간 작업 분류표 및 가족과 창작 일상 에세이. 외부 본문 링크/이미지 없음. 실제 작업 기록 보강 후보.
- 5편 모두 자체 경험을 서술하는 본문이 존재하며 정적 소스만으로 복제 위반 확정 불가. 실제 경험의 진위 및 외부 게시물 중복은 별도 검증. 본문 길이만으로 가치 판단하지 않음.
- 우선순위 수정: shopping 직접 Google 광고 없음, 쿠팡 광고는 별개. 쇼핑 소스 유지, GTM/자동 광고 확인만 남김. 광고 보유 제작기 우선. 이번 작업은 감사 문서만 수정; main 변경 없음.

## R15-06A 개별 검증 완료 즉시 운영 반영 원칙 (2026-12-11 13:57 KST)
- 사용자 지시: 전체 개선 종료를 기다리지 않고 개별 검증 완료 항목을 main에 순차 병합 및 운영 검증. 기존 develop 우선 및 검증 불가 시 보류 원칙 유지.
- Vercel 개발 도메인 조회: 프로젝트 chrisleepapa-official, develop SHA be2c63ea9acc8282342eccfd13edc43f3d91e78b, deployment dpl_EBHk6nb8MbXD21rCZ2bntywYSMCA, READY, develop.chrisleepapa.com alias 확인. 공유 페이지 개선 포함.
- 공개 개발 URL /sistersquad-share 직접 웹 조회 접근 불가. READY는 화면/공유 동작 검증 대체 불가. main 병합 보류. 광고 런타임 및 자동 광고 확인도 미완료.

## R15-03D 광고 경로 소스 집중 검사 (2026-12-11)
- js/main.js, components/header.html, components/footer.html, vercel.json 재조회: GTM/AdSense/DoubleClick/쿠팡 광고 관련 문자열 없음.
- index.html 9~11, 280행: GTM-NGDTQNVG 스크립트 및 noscript iframe, 직접 AdSense 로더 없음. journal-1.html 5, 13, 128행: 동일 GTM과 직접 AdSense 로더 공존.
- shopping.html 124~126행: 쿠팡 g.js 및 PartnersCoupang.G 캐러셀 확인. 직접 Google 광고 코드 없음. 변경하지 않음.
- GTM 컨테이너 내부 게시 태그와 실제 네트워크 실행은 저장소 소스만으로 확인 불가. AdSense 자동 광고 설정도 관리자 확인 필요. GTM/GA4 삭제 또는 광고 차단 임의 변경 금지.
- 다음 검증: GTM 게시 버전 태그 목록, AdSense 자동 광고 설정, 개발 공유 페이지 실제 화면. 이번 배치 문서만 변경, main 미반영.

## R15-04B 과거 URL 배포 설정 감사
- vercel.json: /journal-7 → /journal-6, /world-lore → /sistersquad-hub 영구 리디렉션. 기존 chrisleepapa-official.vercel.app → 공식 도메인 영구 리디렉션. 개발 및 Vercel 호스트 X-Robots-Tag noindex 설정 확인.
- build-public.sh는 루트 HTML 및 지정 정적 파일만 dist로 복사. sw.js는 네트워크 우선이며 캐시 저장 로직 없음. 네트워크 실패 시 텍스트 응답 반환. miracleshot 전용 스크립트 보완 외 URL 복원 로직 없음.
- 루트 HTML 목록 검사: about.html, contact.html, guestbook.html, index.html, journal-1.html, journal-2.html, journal-3.html, journal-4.html, journal-5.html, journal-6.html, journal.html, jung.html, miracleshot.html, music.html, naver8c846221d6596a175ea38d4f8e3ec89a.html, privacy.html, shop.html, shopping.html, sistersquad-hub.html, sistersquad-share.html, sistersquad.html, sistersquad2.html, terms.html, wallpaper.html, yul.html.
- GA4 과거 경로 기록은 현재 접근 가능성의 증거가 아님. 실제 HTTP 상태 및 Search Console 색인은 미확인. 소스 변경 필요 근거 없음. 문서만 수정, main 미반영.

## R15-03E 음악 아카이브 상세 데이터 감사
- music.html 인라인 musicData 및 MUSIC_STORIES 직접 재조회: 14개 발매작, 14개 Spotify ID 및 YouTube 재생목록, 14개 한/영 창작 설명. 4개 트랙 목록 공란(Winter town, Winter groove, JPOP ver.1, Zumba ver.1), Run it back 4곡 중 1곡만 기록. 누락곡은 추측 추가 금지.
- 앨범별 설명은 JS 선택 시 표시, 기본 앨범 설명만 정적 본문에 존재. Spotify CDN 커버 및 공식 임베드 API 사용. 직접 AdSense 로더 없음. Suno 유료/DistroKid 유통은 사이트 자체 진술이며 독립 권리 검증 아님.
- 영역전개/벽력일섬은 각각 주술회전/귀멸의 칼날 영감 명시. 실제 커버·음원·가사 권리 확인 필요; 영감 자체를 침해로 단정 금지. JPOP ver.1의 리믹스 표현 역시 원곡 권리 확인 후보.
- 개선 후보: 기존 검증된 설명을 정적 접근 가능한 앨범별 감상 안내로 제공하되 중복 UI 및 기능 회귀 방지. 외부 발매 원본/권리 및 실제 브라우저 확인 미완료. 이번 배치 문서만 수정, main 미반영.

## R15-05C 음악 창작 설명 정적 접근 개선
- develop 6b24d5da1275f6c6b165efbbd0e0965099eef4ef: music.html 기존 MUSIC_STORIES 한/영 14개를 접을 수 있는 정적 앨범별 창작 이야기 영역으로 제공. 기존 앨범 선택 query 링크 14개 연결. 기존 JS 스크립트 전체 동일 확인. 신규 경험/수록곡 추측 추가 없음.
- 재조회 검사 {"stories":14,"ko":14,"en":14,"links":14,"validIds":true,"directAds":false}. 기존 플레이어, 필터, 트랙 목록 유지. 정적 설명과 JS 데이터 이중 관리 필요; 향후 앨범 추가 시 동시 갱신. 실제 화면/링크 동작 및 배포 확인 전 main 보류.

## R15-06B 개발 배포 HTTP 검증
- Vercel deployment dpl_6CtLsBTY7ZYrHehAHFx3bzr5QDfJ, develop f4c2dbf757c6c1edb16f761f142c015a6fe6c772, READY, 개발 alias 확인.
- Vercel 인증 HTTP 조회: /music 및 /sistersquad-share 모두 200 OK, 각각 release-stories 및 reader-title 실제 응답 포함 확인. 브라우저 렌더링/클릭 검증과 구분. main 미반영.

## R15-04C 운영 과거 URL 실제 HTTP 검사
- Vercel HTTP 조회: /movie, /ost, /today, /worship, /worship_eng, /bible 모두 404. /journal-7 및 /world-lore는 동일 출처 리디렉션 추적 후 200 응답, 각각 KDP 제작기 및 SISTER SQUAD 제목 확인. 중간 HTTP 상태는 도구가 노출하지 않아 301/308 실측으로 기록하지 않음.
- 운영 과거 삭제 URL 6개 실제 404 확인. 검색 색인 상태는 별도 미확인. 이번 배치 문서만 변경, main 미반영.

## R15-04D 운영 사이트맵 전수 HTTP 및 canonical 검사
- 실제 운영 sitemap.xml, robots.txt, ads.txt 모두 200. 사이트맵 공식 도메인 23개, 삭제/개발 URL 없음. robots 전체 허용 및 공식 sitemap 지정. ads.txt Google pub-3207219520058740 DIRECT 확인.
- 사이트맵 23개 전수 HTTP 조회: 23/23 200, 23/23 canonical 요청 URL 일치. 20개 명시 index/follow, yul/jung/shopping 3개 robots meta 없음(기본 색인 허용, 오류 아님). 실제 Google 색인 및 HTTP robots 헤더는 이번 검사 범위 아님.
- 실제 운영 HTML 직접 AdSense 로더 journal-1~5 5개만 확인, 나머지 18개 없음. GTM/자동 광고 실행 미확인. 이번 배치 문서만 변경, main 미반영.

## R15-05D 제작기 3 독자용 출판 점검표
- develop dd914ff50ffd2485b67b36a1856b2b8ceffb0ea1: journal-3.html에 제작기 6의 기존 96쪽/47·48쪽 비교 기록 기반 한영 독자용 빈칸 점검표 5항목 추가. 실제 제출 결과로 오인하지 않도록 명시. 기존 본문 번역 영역 밖에 추가, 기존 광고 및 링크 유지. 새로운 경험/심사 결과 주장 없음.
- 재조회 검사 {"rows":5,"caseLink":true,"originalBody":true,"canonical":true,"ads":true}. 원본 PDF 독립 재검증 및 화면/배포 검증 미완료. main 미반영.

## R15-05E 제작기 2 수정 요청 분석
- develop a0cb575e9504694de3f0064e3046bbe033bf065d: 기존 본문 두 수정 요청을 행동/말투/장기 변화 3개 기준으로 분석하고 독자 연습 추가. 한영 기존 evidence 클래스 활용. 새 제작 기록이 아닌 제안임을 명시. 기존 원문 및 광고 유지.
- 재조회 {"rows":3,"ko":true,"en":true,"original":true,"ads":true}. 원본 AI 대화 독립 확인 및 실제 브라우저 검증 미완료. main 미반영.

## R15-05F 제작기 4 캐릭터 비교 기준
- develop e22c752361bb4a4d3f5288a41455480210febda0: 기존 공개 삽화 캡션 및 본문 기준 기반 한영 비교표 4항목과 독자 연습 추가. 동일 시기 기준이며 후속 작품의 의도된 디자인 변화 허용 명시. 기존 삽화/광고 유지. 이미지 픽셀 자체 및 원본 생성 이력은 독립 확인하지 않음.
- 재조회 {"rows":4,"portraits":true,"links":true,"ads":true}. 개발 배포 및 브라우저 검증 미완료, main 미반영.

## R15-05G 제작기 5 유지 판단 및 R15-06C 통합 개발 HTTP 검증
- journal-5 main 본문 재조회: 10분/20~40분/1시간 이상 작업 분류, 다섯 가지 원칙, 가족 우선 및 AI 검토 경험 이미 존재. 반복적 분량 확대 방지 위해 변경하지 않음. 실제 시간 기록 증빙 미확보.
- Vercel dpl_DwrCzrLC7Wv9aG63F8wunx2Cwv7N READY, develop 6afc19b84bf0558966204bf3485c08fb18ec61fe. sistersquad-share/music/journal-2/3/4 모두 HTTP 200, 신규 section ID 및 운영 canonical 일치, X-Robots-Tag noindex,nofollow 확인 5/5.
- music 실제 응답 JS getInitialActiveIndex에서 URLSearchParams album 또는 id를 musicData.id와 비교하는 코드 확인. 실제 클릭 실행은 미확인.
- 5개 개선 페이지 실제 HTTP 검증 완료. PC/모바일 렌더링 및 클릭 검증은 미완료. main 미반영. 사용자에게 브라우저 검증 또는 HTTP 기준 운영 반영 예외 승인 요청 예정.

## R15-06D 운영 병합 및 배포 대기
- 사용자 진행 승인에 따라 화면 검증 후속 조건으로 PR #193 merge 방식 병합 성공. main bec12ac5714781512b605967ba490bf814024ff6, 병합 직후 develop ee4ecd5bff732eead70a369947cdde0a99da62ed 전체 blob 차이 0. 병합 전 차이 7개(HTML 5, AGENTS 및 관리문서).
- 운영 alias는 조회 시 이전 main 882b2af 및 dpl_5Yy2RBfKoSBReNvmCvvCrs57Bngh READY 유지. 5개 운영 URL 200이나 신규 section 모두 미노출. 최신 운영 배포 검증 대기, 완료로 처리 금지. 화면/클릭 검증 후속. 재심사 보류.

## R15-06E 운영 배포 검증 완료
- Vercel production dpl_CrvsBoDE8W51jpmkjKZpxkVUxuXV READY, main bec12ac5714781512b605967ba490bf814024ff6, alias chrisleepapa.com 확인.
- 운영 sistersquad-share/music/journal-2/3/4 전수 HTTP 200, 신규 section ID 5/5, canonical 일치 5/5, X-Robots-Tag 없음 5/5. 운영 콘텐츠 반영 확인 완료. PC/모바일 실제 렌더링 및 클릭, GTM/자동광고, 외부 원본 및 Search Console 검증은 남음. 재심사 보류. 이번 기록은 develop 문서만 변경.

## R15-03F 운영 배포 후 광고 경로 전수 검사
- 운영 사이트맵 23개 및 guestbook 총 24개 HTTP 200. GTM-NGDTQNVG 22개, sistersquad-share 및 shopping에는 GTM 문자열 없음. 직접 Google 광고 관련 코드 journal-1~5만 5개, 명시적 data-ad-slot/ins.adsbygoogle 0/24. Coupang 동적 광고 스크립트 shopping만 1개. 직접 코드 기준 shopping에는 Google 광고 및 GTM 모두 없음.
- 공개 GTM JS https://www.googletagmanager.com/gtm.js?id=GTM-NGDTQNVG 웹 조회 시 도구 접근 불가. 게시된 태그 구성 및 실제 네트워크 실행 미확인. HTML 검사와 런타임 검증 구분. 광고 코드 추가/삭제 없음. main 변경 없음.

## R15-03G 외부 출처 대조 및 작품 연결 검사
- journal-1 외부 SELF 기사 실제 공개 원문 조회 성공: Haley Goldberg, 2016-04-15, https://www.self.com/story/this-artists-heartwarming-illustrations-show-the-love-between-a-father-and-daughter . 기사에서 HuffPost 인터뷰를 인용하여 Soosh의 아버지 관계 및 사랑/보호를 그림에 표현한 동기를 설명. journal-1 한국어 요약의 핵심과 일치, 자체 가족 창작 성찰이 주된 본문이며 main 영역 외부 이미지 없음. SELF가 직접 인터뷰한 것은 아님. 출처 링크 유지. 전체 외부 복제 여부 확정 아님.
- wallpaper 본문 외부 URL 없음, 자체 영상 재구성 및 개인 사용 조건 명시. 실제 생성 원본/권리 미검증.
- sistersquad2 Drive 본편/썸네일/NG/댄스 연결 및 자체 줄거리, 작가 해설, 독후 질문 확인. Drive 파일 소유 및 실제 영상 미검증.
- shop 외부 판매처/미리듣기 링크와 자체 작품 설명, 읽는 순서, 제작기 연결 확인. KDP 소개 문구의 수정 기록 표현은 journal-6 최종 승인 미확인과 구분 필요. 판매처 실제 원본 미검증.
- 이번 배치 소스 변경 없음. main 미변경. 다음은 실제 판매처 및 영상 출처 접근 가능한 항목부터 확인.

## R15-03H 외부 출판 등록 근거 (2026-12-11)
- YES24 공개 상품 5건 확인: https://www.yes24.com/product/goods/154234770 (1권 PDF, Chris Lee, 2025-09-16, ISBN 9791112059017, 5000원), https://www.yes24.com/product/goods/155292789 (1권 POD, Chris Lee, 96쪽, ISBN 9791112059444), https://m.yes24.com/goods/detail/195273310 (2권 PDF, 2026-08-19, ISBN 9791112267603), https://www.yes24.com/product/goods/195412514 (2권 POD 줄거리 확인), https://www.yes24.com/product/goods/194490242 (Miracle Shot PDF 소개 및 저자 소개 확인). 기존 shop 링크 상품번호와 일치.
- 2권 및 Miracle Shot 저자 소개에 이전 chrisleepapa-official.vercel.app 주소 남아 있음. 출판사/판매처 관리 권한 필요, 공식 도메인 변경 권고. 등록 근거는 작품과 홈페이지의 연관성을 뒷받침하나 전체 저작권 또는 비복제 증명은 아님. Amazon robots 차단, 영풍문고 이번 배치 미조회. 사이트 소스/main 변경 없음.

## R15-03I Apple Music 공개 발매 근거
- 2026-12-11 공개 Apple Music 자료 8건 확인. 아티스트 Chris LEE.PAPA 및 ℗ 10387362 Records DK 공통. Apple Music album IDs: 1842618721 Sister Squad EP01 (2025-09-26,8곡), 1843231386 EP01 Inst (2025-09-29,8곡), 1859632793 사랑한다고 (2025-12-08,3곡), 1872785503 벽력일섬 (2026-01-28,4곡), 1881432039 사랑으로 (2026-03-01,4곡), 1896016177 나의 찬양 vol 2 (2026-04-27,10곡), 6807388288 Ryouiki Tenkai(ver. Jpop) (2026-09-01,7곡), 6813954384 Move Tonight (2026-09-18,4곡). 각 https://music.apple.com/us/album/{ID} 식별자.
- develop music.html musicData 재조회. 벽력일섬 4곡 및 사랑한다고 3곡 제목/순서 Apple Music 일치. JPOP ver.1과 Ryouiki Tenkai 동일 음반 여부 미확정, 임의 매핑 금지. Spotify 원본 및 Shout/Look to Him 미확인. 공개 유통은 아티스트 연관 근거이지 원본 권리 전체 증명 아님. 소스/main 변경 없음.

## R15-05H About 출판·음원 공개 기록
- develop about.html a41e4bc6027f5053aadf48055999071e2e4e3a03. 기존 milestone grid 재사용, 한영 출판/발매 기록 3카드, YES24 2개 및 Apple Music 2개, 내부 작품 링크 3개. 이전 R15-03H/I 기록 기반, 권리 보증 문구 없음. 소스 재조회 section/링크/canonical 확인. 외부 링크 재접속 및 실제 화면/개발 HTTP 검증 대기. main 미반영.

## R15-06F About 운영 병합
- 사용자 지시: 검증된 개선 건은 별도 요청 대기 없이 즉시 운영 병합. 기존 HTTP 우선 예외 적용, 화면 검증 후속.
- 개발 dpl_eEGKuGBY1pskRgaNSvUa3jm2asxB READY, 33f6e63, About HTTP 200, section/canonical/출처 링크 4개 확인. PR #194 merge 성공 main f407fd4ab9bf937175b870618424e438c41ead1f. 운영 조회는 이전 bec12ac READY, 신규 section 미노출. 최신 운영 배포 확인 대기.

## R15-06G About 운영 확인 및 음악 발매 출처 개선
- About 운영 f407fd4, dpl_5VJ4y9gaLWTDddfdJBTvr1qDVMGD READY, HTTP 200, 신규 section 및 4개 출처, canonical 확인.
- music.html develop bef5ea1389f31d77c39e55b8f4ce858e76730940: 벽력일섬/사랑한다고 기존 창작 이야기 카드에 발매일, 곡 수, Apple Music 링크 추가. 개발 dpl_J7hCYNCuY4ybbq3y7i9TxP9LXuB9 READY, HTTP 200, 신규 기록 2개, 링크 2개 및 canonical 확인. 실제 외부 클릭/화면 미검증. 운영 병합 진행.

## R15-06H 음악 운영 및 Shop 판본 정보
- music 운영 HTTP 200, 신규 release-catalog 2건 확인. PR #195 main 137a2b7a56b35431bb9a676b94831874033d3318.
- Shop develop 3f2b0b27784997a131b598867d98575c1a628e5e: 기존 판본 설명에 ISBN 3건 한영 추가, 기존 가격/구매 링크 유지. R15-03H 기록 기반. 소스 기록 3개 확인. 개발 HTTP 200, served records 0. 외부 재접속 및 화면 미검증.

## R15-06I Shop 운영 병합
- 개발 HTTP 200, 판본 기록 3개 및 canonical 확인. 동시 브랜치 변경 감지, 최신 tree 차이 shop.html 및 관리문서, shop 원문에서 신규 판본 3문단 제거 시 main과 일치 확인. PR #196 병합 성공 3680d3b50d9c9d519f86cc0f4218feb021deb436. PR 표시 changed_files 3으로 tree 비교와 차이 있음(merge base 기준 가능성), 병합 후 재대조 필요.
- 운영 조회 {"status":200,"records":0,"sha":"abfc566ca6c2fb4942aa29f2b80884d4947a91ab","state":"READY"}. 실제 화면 및 외부 링크 클릭 미검증.

## R15-06J Shop 운영 검증 및 GTM 재확인
- main 3680d3b50d9c9d519f86cc0f4218feb021deb436 READY, 운영 /shop HTTP 200, 신규 판본 3개, canonical 일치. main/develop 전체 blob 비교 차이는 관리문서 1개뿐. 운영 개선 7페이지.
- 공개 GTM JS https://www.googletagmanager.com/gtm.js?id=GTM-NGDTQNVG 재조회 실제 도구 접근 오류. 게시 태그/런타임 미확인. 직접 광고 코드 검사 결과와 구분. 관리자 태그 목록 및 게시 버전 또는 브라우저 네트워크 증거 필요. 재심사 보류. 이번 소스 변경 없음.

## R15-03J 직접 광고 로더 페이지 재평가
- develop journal-1~5 재조회: 각 직접 로더 1개. 본문 외부 링크 journal-1 SELF 1개, 나머지 0개. journal-1 가족 창작 동기와 참여 경험, journal-2 실제 수정 요청 및 독자 연습, journal-3 POD 절차와 PDF 점검표, journal-4 공개 삽화 비교 및 검수 기준, journal-5 시간 분배와 개인 경험 확인.
- 소스 기준 외부 자료만 나열한 페이지는 확인되지 않음. journal-1 외부 기사 인용 범위 및 원본 독립 대조, journal-2 원본 대화, journal-3 원본 PDF, journal-4 생성 이력, journal-5 경험 증빙은 별도 확인 필요. 정책 적합 확정 아님. 광고 실제 위치/자동광고/GTM 미확인.
- 현재 본문 추가 및 광고 로더 변경 근거 부족으로 5개 유지. 다음 우선순위는 런타임 광고 및 원본 증빙. 이번 작업 문서만 변경. 재심사 보류.

## R15-04E 운영 메타데이터 전수 재검사
- 운영 사이트맵 23 URL 실제 HTTP 재조회: 23/23 200, canonical 23/23 일치, title 23/23 존재 및 서로 다름, description 23/23 존재 및 서로 다름. music description은 data-i18n 속성이 중간에 있어 첫 정규식에서 누락되었으나 재조회 확인. 제목/설명 동일 중복 없음. 본문 유사도 또는 실제 Google 색인 여부를 의미하지 않음.
- 기존 삭제 URL HTTP 검증은 R15-04C 참조. 이번 배치에서 Search Console 실제 색인 조회는 수행하지 못함. 메타데이터 수정 필요 근거 없음. 문서만 변경, 재심사 보류.

## R15-04F 내부 본문 유사도 표본 검사
- develop 12개(index, hub, sistersquad, sistersquad2, yul, jung, share, shop, about, journal-1/2/4) main 정적 텍스트, 공백 단위 연속 5토큰 고유 집합, 교집합/작은 집합 크기 기준 66쌍 비교. yul/jung 78개 19.55%, journal1/2 1.87%, journal1/4 1.64%, index/shop 1.04%, journal2/4 1.02%, 나머지 최대 0.57%. Google 판정 기준 아님.
- yul/jung 전체 정적 main 재조회: 공통 공유/섹션 제목/갤러리 번호/내부 링크 존재, 인물별 능력·성장·영문 해설은 서로 다름. 정적 본문만으로 통합/삭제 필요 근거 없음. jung hero 순수의 활 vs 본문 교감의 활 명칭 불일치 후보는 공식 설정 확인 후 수정 검토. 동적 본문, 이미지, 외부 중복 미검증. 23개 일괄 시도는 도구 호출 제한으로 실패, 12개 표본만 완료. 문서만 변경.

## R15-04G 내부 본문 유사도 추가 표본 및 이용 안내
- music/wallpaper/miracleshot/journal/journal-3/5/6/shopping/shop 9개 main, 동일 5토큰 방식 36쌍. 최대 journal↔journal-3 및 journal-5 1.76%, journal↔journal-6 1.51%, journal-3↔5 1.32%. 공통 제목/공유/목록 링크가 주요 일치 사례. 이전 12개 표본과 shop 중복 포함, 합계 20개 고유 main 페이지 검사, 102쌍(전체 253쌍 전수 아님).
- contact/privacy/terms는 main 태그 없어 body 별도 검토. 문의 목적, 개인정보 처리 및 약관 각각 독립 기능. privacy 이전 Faith 등 기록 관련 고지 유지, 실제 보유/삭제 확인 없이 수정 금지. 세 페이지 정량 비교 제외. 내부 중복 근거로 삭제할 페이지 확인되지 않음. 외부 복제 및 동적 콘텐츠 검증 별도. 이번 소스 변경 없음.

## R15-03K 외부 원문 재접근 및 비교
- YES24 https://www.yes24.com/product/goods/155292789 실제 웹 원문 확인: Chris Lee, BOOKK, 2025-09-16, 96쪽, ISBN 9791112059444. 책소개/목차/저자 소개와 develop sistersquad main 비교. 공통 줄거리/주제 외 공식 사이트 독서 가이드, 가족 질문, 캐릭터 해설, 제작기 연결 확인. 단순 복제 근거 없음(정성 비교, 전체 외부 웹 전수 아님).
- SELF https://www.self.com/story/this-artists-heartwarming-illustrations-show-the-love-between-a-father-and-daughter 실제 원문 확인: Haley Goldberg, 2016-04-15, HuffPost 인터뷰 소개. journal-1 main의 한 문장 요약 및 개인적 해설, 출처 링크 확인. 외부 삽화 본문 게시 없음(정적 소스 기준). 유지.
- YES24 2권 PDF 195273310 모바일/PC 모두 도구 접근 실패. 링크 장애 또는 내용 불일치로 확정하지 않음. sistersquad2 자체 제작 해설과 독후 질문 확인, 외부 원문 대조 보류. 이번 소스 변경 없음. 재심사 보류.

## R15-03L 미디어 페이지 독립 콘텐츠 검사
- develop main 정적 HTML에서 script/style 제거 후 공백 토큰 수 및 미디어 태그 확인: music 971/iframe0/video0/앨범 해설14, sistersquad 468/0/1, sistersquad2 820/1/0, miracleshot 903/1/0, wallpaper 1291/0/4. 5개 모두 직접 Google 광고 로더 없음. 토큰 수는 양언어 및 UI 포함, 정책 기준 아님.
- music 앨범 해설, 1권 독서 가이드, 2권 제작 의도 및 독후 질문, miracleshot 인물 및 주제 분석, wallpaper 개인 이용 조건과 기기별 설정 안내는 외부 플레이어와 별개 정적 HTML에 존재. 실제 JS 비활성 렌더링 및 재생, 외부 발매 소개 전문 대조/권리 확인 미수행. 단순 임베드만 있는 페이지로 볼 근거 없음. 소스 유지, 문서만 변경.

## R15-05I 음악 정적 발매 연결 보강
- 사용자 전체 부족분 보강 요청. 기존 14개 앨범 해설에 기존 musicData와 동일한 Spotify 앨범 ID 직접 링크 추가, JS 플레이어에 의존하지 않는 발매 연결 제공. 신규 발매 사실/권리 주장 없음. source e01259f12725917777201bbf2edac9a4db070faf. 소스 ID 일치 true, 개발 HTTP 200, 제공 HTML 직접 링크 0/14. 외부 링크 실제 재생/접근 미검증. 운영 승격은 개발 제공 HTML 확인 후. GTM/색인/권리/화면 검증 여전히 별도.

## R15-06K 음악 추가 개선 승격
- 개발 HTTP 200 및 정적 Spotify 링크 14/14 확인. tip 차이 music.html 및 관리문서. PR #197 병합 성공 main 5f67e029f0073e5546173e39755058e71453fe53. PR changed_files 3, tip 비교와 차이 있어 후속 재대조 필요. 운영 HTTP 200, 신규 링크 0/14. 실제 외부 재생 및 화면 미검증. 사용자 요청에 따라 즉시 승격. 텍스트 양 자체를 탈락 원인으로 확정하지 않음.

## R15-06L 음악 운영 확인 및 R15-05J 2권 감상 해설
- 운영 music HTTP 200, 신규 Spotify 직접 링크 14/14 확인.
- develop sistersquad2.html aac1e670b7c57d3c09caba0f776d38e5fd4a8c93: 기존 본문 설정 기반 글루톤/그리핀/월광초와 루미나 3개 장면 해설, 한영 및 스포일러 안내, 기존 book-editorial 구조 사용. 실제 영상 제작 과정 주장이나 새 설정 추가 없음. 개발 HTTP 200, 신규 marker false. 실제 화면 및 영상 재생 미검증. 운영 승격은 제공 HTML 확인 후.

## R15-06M 2권 해설 운영 승격
- 개발 HTTP 200, 신규 marker 및 canonical 확인, tip 차이 sistersquad2.html 및 관리문서. PR #198 병합 성공 main 30b9415e8873f86e3a2626d371660c8a8c5ad0f6. 운영 HTTP 200, 신규 marker false. 화면/재생 미검증. 운영 marker 확인 후 완료 처리.

## R15-06N 2권 운영 확인 및 R15-05K 3개 페이지 실용 콘텐츠
- 운영 sistersquad2 HTTP 200 신규 marker 확인.
- sistersquad 51861592e99abc372dc37398edc030aae0c113e7: journal-2 실제 대사 수정 사례 연결 및 독서 관찰 안내.
- miracleshot 481dd55723d57347f821145bd3d202afe7c3ff20: 기존 첫 훈련 설정 기반 독자 활동, 후속 줄거리 아님 명시.
- wallpaper a0b7d5e3f0a01817f65a79de4985af32f666bdbb: 화면 잘림, 시계/알림/아이콘 가독성, 반복 재생 확인 안내. 실제 이미지별 디자인 의도 추정하지 않음.
- 모두 기존 스타일, 한영 유지. 개발 HTTP 검증 [{"p":"sistersquad","status":200,"marker":false},{"p":"miracleshot","status":200,"marker":false},{"p":"wallpaper","status":200,"marker":false}]. 실제 화면 미검증. 신규 marker 모두 확인 후 운영 승격.

## R15-06O 3개 실용 콘텐츠 운영 승격
- 개발 3개 HTTP 200, 신규 marker 및 canonical 모두 확인. tip 차이 3 HTML 및 관리문서. PR #199 병합 성공 main 15b5c5d47e7ecbf5433f38885d1f61a778ee7775. 운영 제공 HTML 검사 [{"p":"sistersquad","status":200,"marker":false,"canonical":true},{"p":"miracleshot","status":200,"marker":false,"canonical":true},{"p":"wallpaper","status":200,"marker":false,"canonical":true}]. marker 미확인 페이지는 배포 확인 대기. 실제 화면/재생 미검증. 다음 GTM/자동광고 및 색인 검증 우선, 재심사 보류.

## R15-06P 11개 개선 페이지 운영 확인 및 R15-03M 광고 설정 접근
- 운영 sistersquad/miracleshot/wallpaper HTTP 200, 신규 marker 3/3 확인. 누적 개선 11개 운영 확인 완료(HTTP/소스 기준, 실제 화면 별도).
- main index.html에서 GTM-NGDTQNVG 확인. 공개 gtm.js URL https://www.googletagmanager.com/gtm.js?id=GTM-NGDTQNVG 실제 웹 도구 접근 시도 결과 Internal Error / not accessible via this tool. 컨테이너 장애 또는 광고 태그 유무로 해석 금지. 현재 연결 도구 목록에 GTM/AdSense/Search Console 관리 도구 검색 결과 없음. 계정 화면에서 GTM 태그 및 AdSense 자동광고, Search Console 색인 확인 필요. 재신청 보류. 소스 변경 없음.

## R15-03N GTM 관리자 화면 확인 (2026-12-11)
- 사용자 캡처: GTM-NGDTQNVG, 작업공간 대기 변경 0, 태그 2개 Google tag - GA4 및 Metricool-Website Tracking, 모두 All Pages. Metricool 맞춤 HTML은 tracker.metricool.com/resources/be.js 로더 및 beTracker 초기화이며 표시된 코드에 AdSense 없음. GTM 변경 불필요. 실제 외부 스크립트 실행 및 네트워크는 미검증. 다음 AdSense 자동광고 관리자 화면 확인.
- 정정: 이전 기록의 공개 gtm.js 접근 오류는 실제 호출 근거가 확인되지 않아 검증 증거로 사용하지 않음.

## R15-04H 사용자 관리자 화면 증거 (2026-12-11)
- AdSense 사이트 소유권 확인 완료, 주의 필요/복제 콘텐츠 정책 표시. 광고 사이트 기준 목록 비어 있음, 자동광고 상태 확인 불가. 설정 변경 없음.
- Search Console chrisleepapa.com 알려진 모든 페이지, 최종 업데이트 2026-12-07: 색인 66, 제외 256. 사용자 선택 표준 없는 중복 203, noindex 25, 404 16, 리디렉션 7, Google 다른 표준 선택 1, 적절한 표준 대체 1, 크롤링 미색인 1, 발견 미색인 2. 리디렉션 및 Google 다른 표준 유효성 검사 실패 표시. 203개 URL 내보내기 우선 요청, 실제 URL 미확보로 원인 미확정. 12/11 개선 이전 집계이며 AdSense 복제 판정과 동일하다고 단정 금지.

## R15-04I 중복 URL 203건 원본 전수 분류
- 사용자 제공 chrisleepapa.com-Coverage-Drilldown-2026-12-11.zip 테이블.csv 203행 전수: 모두 /images/hymn/ 찬송가 PDF, 일반 콘텐츠 0. 최종 크롤링 11/2 167건, 11/3 36건. 메타데이터 문제 유형 사용자 선택 표준 없는 중복. main tree 해당 경로 파일 0, 운영 PDF 215/261/154장 표본 HTTP 404 모두 확인. 전체 203 HTTP 개별 검증은 미실시. 삭제된 URL에 무관한 리디렉션이나 robots 차단 추가하지 않음. Search Console 해당 prefix 임시 삭제는 필요시 별도 판단, 재크롤링으로 상태 갱신 확인. AdSense 탈락 원인과 직접 인과 미확정. 다음 색인 66개 내보내기 요청.

## R15-04J 색인 66건 원본 전수 대조
- 사용자 ZIP Coverage-Valid-2026-12-11 테이블.csv 직접 읽음: 66행, 현재 운영 sitemap 23 URL 중 21 일치, 미포함 /shopping 및 /sistersquad-share. 나머지 찬송가 PDF 39, 삭제 일반 3 (/movie.html,/prompt-lab,/worship_eng), 서브도메인 3 (faith root, dev.faith root, develop/bible).
- 운영 sitemap 직접 조회. 삭제 일반 3 및 develop/bible HTTP 404 확인. dev.faith root HTTP 200, HTML robots meta 정규식 미검출(HTTP X-Robots-Tag 및 실제 색인 가능성 별도 확인 필요). Faith 운영 root는 별도 서비스 유지. PDF 39 개별 HTTP 미검증, 기존 main tree hymn 파일 0 확인 기록 참조. Search Console 도메인 속성의 서브도메인 포함 자체는 정상. 색인 목록은 12/7 보고서, 현재 실시간 색인 아님. 삭제 PDF prefix 임시 제거 고려, dev.faith 별도 프로젝트에서 noindex 확인, 신규 2 URL 검사 및 색인 요청. 재심사 보류.

## R15-04K 찬송가 임시 삭제 기존 조치 확인
- 사용자 Search Console 캡처: https://chrisleepapa.com/images/hymn/ 접두어 전체 임시 삭제 요청 2026-11-11, 상태 일시적으로 삭제됨. 중복 요청 불필요. 기존 404 유지 및 재크롤링 대기. 색인 보고서와 임시 숨김 상태 구분. 다음 신규 공식 URL 2개 검사.

## R15-04L 색인 보류 및 FAITH 개발 호스트 조치
- 사용자 동의로 shopping/sistersquad-share 기존 상태 유지, 색인 요청 보류. 사이트맵 변경 없음.
- dev.faith.chrisleepapa.com 실제 HTTP 200, 응답 헤더 X-Robots-Tag 없음, HTML robots 없음, canonical 운영 FAITH. Vercel 배포 repo chrisleepapa/faith develop 84bae90a3c74fa1625c472998f380239fe1183b3. 기존 vercel.json host 값 escaped dots를 literal dev.faith.chrisleepapa.com으로 수정(develop 66498e4f1ffd77a62f2fe47fe3f532037154fba5). 원인 가설은 host 조건 불일치, 배포 후 헤더 확인 필요. FAITH main 및 기능 미변경. 두 ZIP 실제 재열람 완료. 재심사 보류.

## R15-04M 4개 호스트 응답 재검증
- 4개 root HTTP 200. 공식 develop X-Robots-Tag noindex,nofollow 정상, 공식 운영 및 Faith 운영 헤더 없음 정상. Faith dev 헤더 여전히 없음, canonical Faith 운영. 조회 배포 SHA 66498e4f1ffd77a62f2fe47fe3f532037154fba5, 상태 READY. 수정 커밋과 대조 후 추가 조치 필요. 완료 처리 금지.

## R15-04N FAITH 개발 색인 차단 재조치
- 2ec363a READY 배포에서도 dev root HTTP 200 X-Robots-Tag 없음, 운영 root HTTP 200 헤더 없음. host 조건 제거한 develop 전용 전역 헤더 5b6b7ea 적용. **FAITH main 병합 금지: 이 설정은 개발 브랜치 전용이며 향후 병합 시 반드시 제외하거나 환경별 빌드 설정으로 대체해야 함.** 실제 배포 헤더 검증 대기. 운영 변경 없음.

## R15-04O FAITH 개발 차단 실제 검증 완료
- Vercel READY SHA 5b6b7ea72eeb3eca50eb1a3b907bcb4f5719a88b. dev.faith root HTTP 200 X-Robots-Tag noindex, nofollow 확인, faith 운영 root HTTP 200 해당 헤더 없음. 공식 운영/개발은 R15-04M 확인 결과 유지. 기존 Google 색인 제거는 재크롤링 필요. FAITH develop 전용 설정 main 병합 금지 유지. 다음 실제 PC/모바일 렌더 검증 및 외부 출처 대조, 재심사 보류.

## R15-03M 외부 출처 재검증 (2026-12-11)
- SELF 원문 실제 조회 성공: https://www.self.com/story/this-artists-heartwarming-illustrations-show-the-love-between-a-father-and-daughter, Haley Goldberg, 2016-04-15. Journal1 요약 내용 부합, 자체 경험 중심. SELF는 HuffPost 인터뷰를 인용한 기사.
- 모바일 YES24 및 축약 Apple URL 직접 접근 실패 후 검색으로 실제 상품 정보 확보: https://www.yes24.com/product/goods/155292789 (96쪽 ISBN 9791112059444), https://www.yes24.com/product/goods/154234770 (ISBN 9791112059017), https://www.yes24.com/product/goods/195273310 (2026-08-19 ISBN 9791112267603). 2권 저자 소개에 과거 vercel.app 주소 잔존, 외부 출판사 수정 권한 미확인.
- Apple Music 검색 결과 1872785503 벽력일섬 2026-01-28 4곡, 1859632793 사랑한다고 2025-12-08 3곡, 아티스트 Chris LEE.PAPA, 트랙 순서 기존 데이터와 일치. 유통 사실 확인이며 권리 전수 검증은 아님.
- KOBIC https://api.kobic.net/book/bookInfo/view.do?isbn=9791112263773 2권 POD 90쪽 2026-08-14 별도 판본 확인. 외부 원본 전체 대조 및 실제 브라우저 렌더 미완료. 소스 변경 없음.

## R15-03N 미디어 파일 저장소 실재 검사
- main recursive tree에서 SS1 MP4 1개, wallpaper MP4 4개/PNG 9개, SS2 reel JPG 7개 총 21개 존재 확인. HTTP 파일 응답 및 재생 검증과 구분.
- PC wallpaper PNG 9개 합계 61,730,776 bytes 수준(약 61 MB), 원본 다운로드 유지 및 별도 경량 미리보기 검토. 실제 이미지 변환/배포 미실시. AdSense 거절 직접 원인으로 확정하지 않음.

## R15 public visitor QA and gallery consolidation (2026-12-12)
- PR #201 static image optimization and #202 CSS background optimization deployed; production Hub six new background WebP references verified, individual binary/render checks outstanding.
- PR #203 main aad76fed4a18e971bd4e60f43e7b54fd010bde38 Vercel success; production /yul and /jung HTTP 200, each one portrait WebP, Hub gallery links present, duplicate gallery tiles absent. Hub retains original archive. 23 public page source structures reviewed across batches; not a complete visual or textual similarity audit.
- Six SS2 Drive thumbnail requests returned login_required in automated fetch. User reported video failed in anonymous test, then reported fixed after sharing-permission guidance. All six playback/thumbnail results individually remain unverified; no video source changes. Mandatory signed-out visitor QA added to AGENTS.md. Remaining: individual asset and link checks, cross-file visual/text similarity, desktop/mobile render, all six anonymous playback checks, AdSense account verification. Do not mark complete or resubmit solely on HTTP success.

## R15 exact image duplicate audit (2026-12-12)
- main recursive tree complete: 185 image blobs, 486367602 bytes, eight identical SHA pairs. Canonical/reference inventory (retain legacy files until all references including external links are audited): bain.jpg=yul09.jpg; banner_sister.jpg=jung12.jpg; sistersquad1.png=book.png; fairytail.jpg=yul04.jpg; yul02.jpg=jung03.jpg; yul10.jpg=jung06.jpg; yul08.jpg=jung07.jpg; m00.jpg=miracleshot1.png. All under images/. Do not delete original paths blindly.
- develop 3a8470e: Hub removed four repeated figures jung03/06/07/12 (including anchor and img); retained yul02/10/08 with neutral shared captions, banner remains. Keep m00 gallery and miracleshot1 OG metadata because different purposes; preserve all original files and external URLs. No perceptual duplicate or individual asset HTTP audit yet. Develop live verification required before main.

- 2026-12-12: Hub 42/42 deployed image URLs HTTP 200; image decoding and visual layout not verified. Miracle Shot lightbox initial empty src removed in develop 8cd3b81; development Vercel success and HTTP 200, deployed img has no src and image.src assignment retained. Interactive click test pending. No image originals deleted. MIRACLE SHOT — 기적을 차올리다 is separate from music album 벽력일섬.


## R15-07 실서비스 브라우저 QA 및 Shop 모달 수정 (2026-12-12)
- 운영 19개 페이지 렌더 HTML HTTP 200, 추출된 CSS 이미지 URL 12/12 HTTP 200 및 이미지 MIME, 로컬 CSS 요청 URL 22/22 HTTP 200 text/css (중첩 import 포함). 이 검사는 사이트맵 전체 및 시각 검증과 구분한다.
- 브라우저 운영 1363×936: 홈 SS3 커버/CTA 및 팝업 닫기, 작품 메뉴와 1·2권 하위 메뉴, 2권 링크/본편 앵커 동작 확인. SS2 본편 1편/3편 실제 프레임 및 재생 제어 확인, 2편 선택 및 Drive iframe 전환 확인(재생 미검증). 6개 썸네일 DOM naturalWidth 320, naturalHeight 567, complete true. 3편은 원본 썸네일 자체가 매우 밝아 희미해 보이나 로딩 실패 아님; 실제 영상 재생 확인. 4~6편 재생 및 방문자 로그인 상태 독립 확인 미완료.
- 운영 /shop 스토어에서 3개 음반 $4.99 표시, 책 3종 및 구매 버튼 확인. 1권 종이책/전자책 탭과 구매처 링크 확인(외부 결제/접근 미검증). PC 구매 dialog 위치 실측 x=0,y=0,w=640,h=413.8: 중앙 정렬 실패 확인. common.css 전역 margin:0으로 native dialog 중앙 배치가 사라지는 원인에 대응하여 develop shop.html commit 2b8a64721d52db57abe30793667fab885d4575a0, min-width:701px에서 두 dialog 타입에 inset:0;margin:auto;position:fixed 추가, 기존 모바일 전체화면 및 기능/내용 유지. 개발 HTTP 200이나 수정 마커 미노출(배포 검증 대기), main 미변경. 모바일 실제 화면, 나머지 재생/링크, 앨범 상세 모달 등 미검증. 개발 브라우저 검증 완료 후에만 승격.

- 후속 개발 확인: Vercel dpl_9SkCCxTAid3yRb3oRcVzQmLrPkos READY(2b8a647). 개발 도메인 새로고침 이후 수정 마커 확인. 1363×936 브라우저에서 도서 dialog x354/y261.09/w640/h413.81, 음원 dialog x364/y277.63/w620/h380.75 중앙 표시 확인. 전자책 탭 변경 및 닫기 성공. 모바일 390×844 스크린샷 요청 성공이나 시각 판독/팝업 조작 미검증; 브라우저에 viewport 전환 API 없음. 모바일 실제 조작 전 운영 병합 보류.

- 2026-12-12: Firecrawl 격리 로그인 없는 브라우저에서 개발 /shop 실제 재검증. PC 1920×972: 두 팝업 중앙 정렬, 전자책 탭/닫기/음원 링크 표시 성공, 문서 scrollWidth=clientWidth=1905. CLI viewport 390×844에서 실제 innerWidth/innerHeight 일치, mobile media query true, body 375/375 및 도서/음원 dialog [0,0,375,844], dialog clientWidth=scrollWidth=373. 전자책 탭/YES24와 밀리 링크 표시 및 양 팝업 닫기 성공. 360×800에서 도서 3개+음원 3개 총 6개 실제 클릭/닫기 및 [0,0,345,800] full-height, overflow 없음. 미라클 샷 버튼 최초 스크롤 위치에서 하단 sticky nav에 가려졌으나 정상 스크롤 후 클릭 확인. 실기기 아닌 반응형 브라우저 viewport 검증, 외부 구매 링크/결제 미실행. main shop.html과 develop 차이는 지정 desktop CSS 2줄뿐이며 관리문서는 append-only, 승격 가능. 다른 페이지 영상/시각 QA는 별도 미완료.

- 운영 승격: PR #207 merge 방식 성공(main 5f416165c27c4da822e26d316a953b86613f1531). Vercel dpl_5EmZ8E8rBGVNPe2qozQ3oad6Yd3V READY, alias chrisleepapa.com 확인. 새 격리 세션 실제 운영 /shop 수정 규칙 확인, PC 1363×936 도서 및 음원 팝업 중심 좌표 [674,468], 열기/닫기/가로 overflow 없음. 390×844 실제 뷰포트에서 두 팝업 [0,0,375,844], 열기/닫기 및 전자책 선택/링크 정상. 360×800 운영 6개 팝업 전체 실제 열기/닫기 [0,0,345,800], 가로 overflow 0/6. 모바일 홈화면 추가 안내가 버튼 일부를 가리는 경우 나중에 클릭으로 정상 이용 가능한 사실 확인; 안내 UX 개선 후보(별도 작업). 스크롤 위치는 sticky 내비 회피 위해 중앙으로 이동. 기존 무료/플랜 허용량 내 Firecrawl 격리 브라우저 사용, 외부 결제 미실행. Shop 오류 수정 운영 검증 완료. 전체 사이트 심사 및 영상 검증은 별도 진행 중.


## R15-07B SS2 본편 비로그인 실제 재생 확인 (2026-12-12)
- 운영 https://chrisleepapa.com/sistersquad2#ss2-full-story, Firecrawl 격리 브라우저(사용자/소유자 쿠키 미사용), PC 1363×936 및 mobile viewport 390×844 실제 클릭. 각 편 선택 버튼, Drive preview title/ID 일치, 재생 클릭 후 내부 플레이어 HTML video의 currentTime 두 번 측정, paused=false, readyState=4, videoWidth=360, videoHeight=638, 오류 미검출. PC/모바일 각 6/6 실제 재생 시작 및 진행 확인(끝까지 완주/음질·해상도 옵션 및 실기기 테스트는 미실시). 모바일 body client/scroll 375/375. 홈화면 추가 안내 '나중에' 클릭으로 닫고 실제 사용.
- PC 재생시간(초) 1:1.921→4.998; 2:3.470→6.549; 3:3.791→6.859; 4:3.381→6.457; 5:3.232→6.310; 6:3.285→6.410.
- 모바일 재생시간(초) 1:3.827→5.906; 2:3.737→5.804; 3:3.679→5.752; 4:3.826→5.926; 5:3.686→5.761; 6:3.592→5.658. 이전 실패/HTTP-only 검사 이후 공개 재생 가능 확인. 소스/공개 설정 변경 없음, main 배포 불필요.
- 개별 미디어 duration 175.195, 130.426, 106.835, 141.154, 132.331, 140.016초 합산 825.957초(약 13:46). index.html 및 sistersquad2.html 기존 12:54 표기와 52초 차이. 각 편 오프닝/엔딩 포함 여부 등 단일 편집본 길이와 다른 기준일 가능성이 있어, 기존 문구 의미 확인 전 임의 수정하지 않음. 분할 파일 합산임을 명시한 표시 수정 후보. 쇼츠/NG, 기타 작품 영상, OST/외부 임베드 및 실제 모바일 레이아웃 전수는 별도 미검증. 재심사 최종 승인 판단 미완료.


## R15-07C SS1 예고편/OST, SS2 NG·댄스·OST 비로그인 재생 검증 (2026-12-12)
- 운영 /sistersquad2#ss2-shorts에 게시된 Drive 링크 7개(NG + Epic Dance 1~6)를 격리 비로그인 브라우저에서 해당 href로 직접 이동, 각 공개 Drive preview 내 Play 버튼 클릭. PC 1363×936 및 mobile 390×844 각 7/7 실제 재생, paused=false, readyState=4, 영상 디코딩 360×638 확인. Drive Sign in 링크 표시(미로그인). 사이트 링크 클릭 자체가 아닌 확인된 href 직접 탐색으로 검사.
- PC 재생시간(초) NG 2.220→4.272; D1 2.815→4.879; D2 2.043→4.112; D3 3.084→5.149; D4 3.289→5.354; D5 3.388→5.453; D6 3.195→5.263.
- 모바일 재생시간(초) NG 3.088→5.145; D1 3.839→5.899; D2 3.858→5.917; D3 3.855→5.954; D4 3.695→5.762; D5 3.794→5.858; D6 2.927→4.990.
- 운영 /sistersquad 네이티브 예고편 /assets/sistersqaud1_01.mp4 실제 재생: PC 0.897→2.915초, mobile 2.634→4.654초, 1280×720 readyState=4. YouTube-nocookie OST 첫 곡 'SISTER SQUAD 렛츠고! (Main Theme)' PC 3.268→5.324초, mobile 3.189→5.254초, readyState=4.
- 운영 /sistersquad2 OST main/inst/eng 탭 실제 전환, iframe URL 및 Spotify 링크 href 전환 확인(Spotify 목적지 재생 미검증). YouTube 첫 곡 'Sister Bounce(Main Theme)' PC 2.735→4.828초 / mobile 1.566→3.644초; 'Sister Bounce (Instrumental)' PC 3.035→5.100초 / mobile 3.207→5.279초; 'Sister Bounce (English)' PC 2.477→4.563초 / mobile 3.279→5.346초. 모두 paused=false, readyState=4, PC 720×720/모바일 480×480 디코딩.
- 본 배치 PC/모바일 각 12/12 실제 재생 성공, 이전 R15-07B 포함 각 18/18. 실기기 또는 전체 영상 완주·음질/전체 OST 수록곡 테스트가 아닌 화면 크기 전환 및 재생 시작/진행 검증. /sistersquad-hub에는 별도 예고편 플레이어 미발견, SS2 독립 예고편 링크는 현재 조사한 운영 페이지에서 확인되지 않음(미게시 영상을 오류로 간주하지 않음). 추가 소스 변경 없음/main 배포 불필요. 다음 검증 후보: MIRACLE SHOT 갤러리/영상, 배경영상 다운로드, 음악 아카이브 등.


## R15-07D MIRACLE SHOT, Wallpaper Studio, Music Archive QA (2026-12-12)
- 운영 /miracleshot 이미지 26/26(인물 8+갤러리 18) 브라우저 decode 성공. 메인 별도 영상 없음, Spotify OST iframe 확인. PC 갤러리 확대 동작 확인. 모바일 390×844 확대 후 닫기 클릭 실패: overlay z-index 9999 < #mobileHeaderTools 10003, 실제 elementFromPoint가 모바일 헤더 도구를 가리킴. develop 52e32b95431a4fe5621cd7db301980421f977db6에서 해당 overlay만 11000으로 상향. 개발 실배포 z=11000 확인, PC 1363×936 및 모바일 390×844 첫 번째/두 번째/마지막 사진 실제 열기, src 일치 및 decode 1728/674/800, 닫기 및 transition 후 hidden, body overflow 복구 각 3/3 성공. 초기 연속 클릭은 0.3초 fade 도중 가려졌으나 종료 기다린 뒤 성공. 원본/콘텐츠 삭제 없음.
- 운영 /wallpaper PC 이미지 9/9 decode 정상. 다운로드 13/13 헤더 HTTP200 정확한 MIME/양의 Content-Length. 모바일 MP4 4/4 전체 GET 바이트 수 15,141,383/11,806,134/17,958,597/4,786,419 각각 Content-Length 일치 및 MP4 ftyp 확인. 격리 브라우저 브라우저 저장 클릭 5회는 'Download was canceled'로 실제 디스크 저장 미검증; 서버 파일은 존재하고 수신 검증 완료. PC mobile01~04 미리보기 720×1280 readyState4 실제 시간 진행(4번은 루프 경계 8.023→0.003). 별도의 상단 lockscreen00.mp4는 time 진행에도 videoWidth/Height 0, decoded frame 0, audio bytes만 증가. 원본 9,974,564 bytes MP4 hvc1(HEVC), ffprobe 1080×1920 30fps. Chromium 환경 호환성 문제 확인. H.264 AAC yuv420p faststart 로컬 변환 성공(1080×1920 20.633초); 원본 보존하며 별도 웹 호환 파일 배포 작업 중. 실제 재생 확인 전 해결로 표시하지 않음.
- 운영 /music PC 비로그인 Spotify 첫 앨범 첫 곡 Play→Pause 상태 4초/7초 유지, 실제 오디오 시간/음질 미검증. 기분 필터 reflect/move/scene/focus/all 가시 항목 3/6/3/2/14 정상, 앨범 선택 샘플 4종(We own the Cup, To Rise, 벽력일섬, Zumba ver.1) 선택 활성 및 iframe 대상 전환 성공. 모바일 390×844 To Rise 선택/iframe 변경 확인, 첫 곡 Play 클릭은 iframe 탐색 문제로 해당 시도 실패(재검증 필요). 전 앨범 음원 재생 미검증. 소스 변경은 갤러리 z-index 한정, wallpaper 변환본 아직 미배포.

- 후속: 운영 모바일 390×844 mobile01~04 실제 재생 진행 1.874→2.899,1.945→2.973,1.820→2.846,1.921→2.944, 모두 720×1280 readyState4. /music 모바일 첫 곡 및 /miracleshot PC·모바일 Spotify 첫 곡은 미로그인 Preview Play→Pause 전환 및 3/5초 후 유지 확인. 오디오 시간 수치와 전체 음질/전곡은 미검증.
- Wallpaper 상단 호환 수정: 원본 유지, 별도 720×1280 H.264/AAC yuv420p faststart 20.633초 4,178,720 bytes(원본 9,974,564 bytes 대비 58.1% 절감). SHA 3318a2bbfc63e677fe19620af6f840d1d96504b1 로컬 Git blob과 업로드 SHA 일치. develop ed182744d01206a20f7ac88a0affaf42f205c19e, wallpaper.html 단일 src 변경+새 파일만 추가. Vercel dpl_J5xVsj53APKN3J157kb89tK8jTFY READY develop alias. 실제 개발 PC 1363×936 3.296→5.319초 decoded frames104→164, mobile 390×844 3.149→5.174초 frames99→160, readyState4/720×1280/paused=false. 원본과 호환본 모두 HEAD200 video/mp4; 13개 다운로드 앵커 유지, 나머지 미리보기 4개 src 유지, 가로 overflow 없음. 운영 병합 전 검증 완료.

- 운영 승격 PR #208 merge 성공 main fc91967b6a3649634fd090702c8e9225c7788c41, Vercel dpl_CwGKmRBjZC4BRcVgCBPdWDpofkyD READY 및 chrisleepapa.com alias 확인. main HTML 원본 대비 지정 z-index 및 video src 변경만 일치. 새로운 격리 비로그인 운영 브라우저 PC 1363×936 및 모바일 390×844에서 MIRACLE SHOT 1/2/18번 사진 클릭 확대, z=11000, 각각 decode 1728/674/800, 닫기 클릭 transition 후 hidden 및 body overflow 복구 각 3/3 성공. Wallpaper 소개 H.264 실제 PC 3.105→5.140초 frames98→159, mobile 3.076→5.100초 frames97→158, readyState4/paused=false/720×1280. 양 기기 13 다운로드 링크 유지/가로 overflow 없음, 원본 HEVC와 새 H264 HTTP200 video/mp4 9,974,564/4,178,720 bytes 확인. 두 발견 결함 운영 수정 및 재검증 완료. 실기기 다운로드 최종 저장(격리 브라우저에서 취소), Spotify 실제 재생 시간/전체 트랙 음질, 모든 갤러리 사진별 확대 클릭은 별도 미완료; 검증 완료 범위를 과장하지 않음. AdSense 합격 여부는 별도.


## R15-07E 전체 메뉴·링크·화면·본문 중복 및 재심사 준비 감사 (2026-12-12)
- 운영 sitemap 23 URL + guestbook 24/24 HTTP200 및 canonical 자기 URL 일치, X-Robots-Tag 없음 24/24. guestbook noindex,follow(사이트맵 제외) 유지. sitemap/robots/ads.txt 응답 내용 정상(robots Allow + 공식 sitemap, ads.txt pub-3207219520058740 DIRECT). 운영 HTML 수집 앵커 동일 출처 고유 href 133건(여러 fragment 포함), hash 제외 고유 URL+query 93건 전수 HEAD 또는 GET 93/93 2xx, 정적 HTML fragment 미존재 0, 리디렉션 0. 동적 메뉴/푸터 별도 브라우저 확인.
- 외부 정적 앵커 81 고유 URL/24 호스트. naver.me 및 link.coupang.com 총 11개는 제휴 트래픽 방지를 위해 자동 요청 제외(OGQ 단축 링크 포함). 나머지 70개 HEAD 리디렉션 추적 65 HTTP200, Amazon a.co/d/0fXmeMPM(1권 영문판) 및 a.co/d/02Kilk2W(2권 영문판) 404, Amazon /dp/B0HHNPCRTP 및 privacy.go.kr/kopico.go.kr 503. HEAD 결과만으로 방문자 실제 랜딩 장애 확정 금지. Amazon 단축 링크 GET 추가 확인은 승인 검토에서 제휴 트래픽 위험으로 차단됨; 우회하지 않음. 판매자 직접 상품 URL 확인 요청 필요. 본인 Ko-fi 3개 상품 HEAD200; 실제 비로그인 Christmas Collection 페이지 제목/13곡 WAV ZIP 본문 정상, 다른 2개는 Cloudflare 보안 확인 화면으로 랜딩 내용 검증 불가. 구매/광고 클릭 없음.
- 비로그인 브라우저 24 페이지 PC 1363×936 및 mobile 390×844 전수 로딩, 제목/공통 내비 존재 및 가로 넘침 0. 데스크톱 작품 메뉴→음악 실제 이동, 모바일 작품 메뉴 aria-expanded=true 및 배경화면 실제 이동, PC 언어 ko→en→ko/PC·모바일 테마 light→dark→light 확인. 초기 홈 홍보 팝업으로 클릭 가림은 정상 팝업 닫기 후 검사, 비동기 메뉴 주입 대기 후 정상 확인. PC/모바일 공통 footer 23/24, wallpaper만 3초 대기에도 미표시. 기존 source #site-footer 누락 원인 확인; develop 07cd239ae2921ad5256a3774cb1c9a8c6df75713에서 </main> 뒤 공통 footer placeholder만 복구, 기존 미디어/레이아웃/다운로드 유지. 개발 Vercel dpl_6jkUJ71EgnDALLUFPDE99nMjQfqD READY. 개발 실제 PC·모바일 footer 4링크 모두 표시, 개인정보처리방침 링크 실제 클릭 정상, 13 다운로드 유지/가로 넘침0, H264 소개 영상 720×1280 ready4 실제 frame/time 진행 PC 4.493→5.526초 140→171 frames, mobile 4.146→5.171초 129→160 frames. 운영 병합 전 검증 완료.
- 운영 23 sitemap HTML main(없으면 body)에서 공통 nav/footer/header/script/style/button/svg를 제거하고 80자 이상 leaf p/li/blockquote/td 정규화 비교: 253개 페이지 쌍에서 정확히 일치하는 긴 블록 0, 공통 연속 8단어 shingle 10개 이상인 쌍 0. contact는 긴 문단 0(연락 기능 페이지). 한영 텍스트 혼합/HTML 정적 일부 본문 한정; 외부 사이트와의 중복/유사 이미지/의미상 중복 또는 정책 적합 여부 확증 아님.
- 광고 소스 GTM 22/24, AdSense 직접 loader journal1~5 5/24, 미로그인 mobile 24 페이지 리소스 수집에 GTM/Google 광고/GA 요청 및 ad slot DOM 0. 차단/테스트 환경/계정 상태 구분 불가, 광고 미실행/태그 미존재 확정 금지. 12/11 사용자 GTM 관리자 캡처에 GA4·Metricool만 표시 및 AdSense 광고 목록 비어 있음 기존 기록 유지; 자동광고 현재 설정/실제 광고 배치 미확인. Google 공식 정책(복제 콘텐츠, 낮은 가치, 광고 방해) 재확인 https://support.google.com/publisherpolicies/answer/11190248 및 https://support.google.com/publisherpolicies/answer/11112688. 기술 QA는 심사 승인 증거 아님. Search Console 12/7 기준 66/256, 삭제 PDF 203건 등 기존 조치·사용자 색인 요청 보류 결정 재사용, 재신청/광고 설정 추가 변경 없음.

- 운영 적용: PR #209 merge main e62e76ac6cec13de585b0957210bb77412a366a2, Vercel deployment dpl_GnqAGCKKyjWMdnzsRRDcjmnUrZa3 READY 및 chrisleepapa.com alias. 새 비로그인 운영 격리 브라우저 PC1363×936/mobile390×844: 공통 footer 4개 실제 표시, 개인정보처리방침 클릭 정상, 다운로드 13개 유지/가로 넘침0. H264 소개 영상 PC 4.247→5.276초 frames132→163, mobile 4.081→5.105초 frames127→158, ready4/720×1280. 앞선 23/24 + 수정된 wallpaper로 공통 footer 24/24 확인. 검증 범위는 브라우저 반응형 viewport(실기기·전체 파일 저장 제외).
- 2026-12-12 관리자 실시간 읽기: AdSense 사이트 목록 및 상세 chrisleepapa.com '주의 필요', 복제된 콘텐츠/가치가 별로 없는 콘텐츠, ads.txt 승인됨, 마지막 업데이트 12/11 12:47 KST 동일. 상세에 '문제를 수정했음을 확인합니다' 체크 해제 및 검토 요청 버튼 표시, 특정 문제 URL 제공 없음. 광고>사이트 기준 표는 여전히 사이트 데이터 행 없음, 자동 광고 설정 확인 불가. 설정 수정/검토 요청 제출하지 않음. Search Console 관리자에서 도메인 전체 66 색인/256 미색인, 보고서 마지막 갱신 12/7 동일; 공식 sitemap.xml 필터 21 색인/2 발견됨 현재 미색인(유효성 검사 시작됨), Faith/과거 PDF와 분리. HTTPS 개요 20/0, Core Web Vitals 데이터 없음, 사용자 이전 색인 요청 보류 결정 유지. Google 재심사 전 기술 보완 완료 범위와 정책/사용자 관심/외부 권리 검증 한계 분리. Amazon 1·2권 구매 링크 직접 상품 URL 확인 필요(단축 HEAD404, 실제 장애 미확정); 제휴 클릭은 사용자 명시 승인 없으므로 미실시. 최신 개선 후 재검토 요청은 아직 제출하지 않음. 다음 사용자 판단: 직접 URL 제공/검토 요청 시점 선택.


## R15-08 재심사 요청 접수 (2026-12-12)
- 1·2권 영문판 Amazon 상품 링크 확인: 기존 출판 자료 및 메일·공개 검색에서 2권 ISBN 9798142252852와 별도 시리즈 홍보용 직접 링크 B0HHNPCRTP 확인. 각각의 1·2권 직접 상품 주소에 대응한다는 근거는 확보하지 못함. 기존 링크 변경 없음; HEAD404만으로 실제 장애 확정하지 않음. 제휴 단축 링크 자동 GET 재시도 없음.
- 사용자 후속 진행 요청에 따라 AdSense 관리자에서 사이트 chrisleepapa.com의 이전 '주의 필요' 및 정책 사유를 확인 후 수정 확인 체크 및 검토 요청 제출. 화면이 '준비 중', '사이트의 광고 게재 가능 여부 검토 중', '리뷰가 요청됨'으로 변경된 것을 확인. 신청 접수 완료이며 승인 자체는 미확정. 별도의 광고 설정/색인 요청/소스 변경 없음. Amazon 직접 주소 확인은 추후 별도 개선 사항으로 유지.


## R15-09 사용자 제공 링크 교체 (2026-12-12)
- 사용자 제공 순서 기준 SHOP 영문판 1권 https://a.co/d/0bPURMDO, 2권 https://a.co/d/0ikj0PLm 으로 교체(develop ae1194815b60724793cd4ee5a60a7ccc6e72d95b). 사용자 URL 자체를 반영하며 제휴 단축 링크 자동 클릭이나 실제 상품 랜딩 검증은 하지 않음. 별도 영문 시리즈 Amazon 직접 링크는 판매 대상 확인 없이 변경하지 않음.
- 사용자 YouTube playlist OLAK5uy_kmoWB2g7y9KqX45Zfj7IB293OlpVhjkCY는 기존 js/sistersquad2-ost.js eng 항목과 정확히 일치. sistersquad-share의 BOOK 02 ENGLISH OST 검색 링크를 제공한 직접 재생목록으로 변경(242d84b57f62f0ceba4a01807d1247a7dada02af)하고 링크 설명 정정(770b6a876caa143e9b0e9ca8e295b0fc9f06ebf4). 기존 임베드 플레이어 ID·Spotify·1권 OST 변경 없음. 공개 검색은 재생목록 실제 랜딩 반환하지 않아 재생 자체는 미확인.
- 개발 사이트 공개 Chrome 1363×936: SHOP 1·2권 구매 다이얼로그 열기→영문판 탭 선택→두 새 href 일치 및 표시 확인, 표지 574/537 naturalWidth, 가로 overflow 없음, canonical 운영 SHOP 유지. 공유 페이지 새 href 일치, 홍보 이미지 naturalWidth1097 및 가로 overflow 없음. 제휴 링크 클릭 없음. 모바일 격리 브라우저 로컬 Chromium 실행 파일 부재로 시작 불가; cloud browser는 데스크톱 크기만 제공. 모바일 실제 버튼 검증 미완료, 저장소 AGENTS.md에 따라 main 승격 보류. 심사 상태/광고 설정에는 변경 없음.


## R15-10 2권 영문 OST 버튼 추가 및 운영 즉시 적용 요청 (2026-12-12)
- SHOP 2권 영문판 구매 다이얼로그에 1권과 동일한 book-action secondary 및 한/영 표시 '영문 시리즈 · OST' 버튼 추가(ec176b01a2930b847d504d8c23574a0935bf1ba4), 공유 페이지 2권 카드에 id book-02-english-ost 부여(fa52219df8e0e71510828e31dc5451e975d7a86e). 기존 1권 버튼/다른 구매 경로/스타일 유지.
- 개발 Vercel dpl_Ehz1veaNFKYpFXwQ4tgFV3chz4Vv READY. 공개 PC 1363×936 SHOP 2권 구매→영문판 버튼 실제 표시, 두 버튼 높이 44px, OST 내부 링크 클릭 후 공유 페이지 #book-02-english-ost 정상 이동. document.readyState complete에서 카드 top576/bottom790, viewport936, 해당 YouTube href 제공값 일치. 1·2권 새 Amazon href 이전 배치 확인 유지. 외부 재생과 모바일 격리 검증은 미실시(Chromium 설치 경로 파일 부재). 사용자가 이전 검증 제한 안내 후 '당장 운영에 적용해'라고 명시했으므로 이번 배치에 한해 모바일 실검증 미완료 상태를 공개하고 즉시 PR #210 승격 진행. 실제 심사 승인 여부와 별개.

- 운영 PR #210 merge e57c82698e68089b7daa95743ca6867dda6e5117, Vercel dpl_AAmQ4Xsv3s1y6LTYbYiyE6W7xarp READY. 운영 공개 PC 1363×936에서 1·2권 구매 다이얼로그→영문판 열기, 각 Amazon href 새 주소 일치 및 OST 버튼 둘 다 높이 44px 표시. 2권 OST 버튼 실제 클릭→운영 /sistersquad-share#book-02-english-ost 도달 및 앵커 ID/YouTube href 일치, overflow 없음. 운영 브라우저 자동 앵커 스크롤 뒤 대상 카드가 viewport 아래(top1110, viewport936)로 남아 있어 추가 스크롤이 필요할 수 있음; 링크 자체 정상. 모바일 및 외부 실재생 미검증을 공개함. 광고·심사·다른 콘텐츠 변경 없음.


## R15-11 영문 1권 OST 직접 링크 (2026-12-12)
- 사용자 제공 1권 YouTube playlist OLAK5uy_kzvIrAGa36Fee3epzQvfZY6AeKfqHivc0는 기존 js/sistersquad1-ost.js eng ID 일치. 공유 페이지 1권 YouTube 검색 href 및 접근성 라벨만 직접 링크로 교체(develop ef38ec7b1ceddf448b5f8d337eee1c21e9c70243, Vercel dpl_BHNR54VeXGrc8tXiuzdVUECx8gdo READY). 2권 링크/Spotify/SHOP/임베드 소스/레이아웃 불변.
- 개발 공개 PC Chrome 1363×936에서 1·2권 링크 모두 표시 및 사용자 URL 일치, 홍보 이미지 naturalWidth1097, 가로 overflow 없음. 외부 재생 및 모바일 실검증 미완료(이전 환경 제한); 직전 즉시 운영 적용 지시에 이어 동일 링크 교체 배치로 승격. 실제 광고 심사 승인 여부와 별개.

- 운영 PR #211 merge 74b0c6069a1207e62f1053909b5a5c0d196dcbe8, Vercel dpl_H6YTTFTYPGYYBkSKWHwb2t9JE6Na READY. 운영 공개 PC 실제 페이지에서 'Listen to English OST Book 1/2 on YouTube' 두 링크 모두 표시, 제공한 두 href 정확히 일치, 이미지 naturalWidth1097/가로 넘침 없음. 모바일 실기기 및 플랫폼 실재생 미검증. 다른 링크/광고 설정 변경 없음.


## R15-12 SHOP 영문판 OST 버튼 직접 연결 (2026-12-12)
- 사용자 정정 요청에 따라 shop.html의 1·2권 영문판 OST 버튼을 중간 공유 페이지 대신 사용자 제공 각 유튜브 재생목록으로 직접 연결, 새 탭 target=_blank rel=noopener noreferrer 및 한/영 라벨 영문판 OST/English OST. 두 Amazon href·동일 CSS 및 다른 콘텐츠 유지. develop 105e7d5ad9431e6c3a7e0e07366bbf27513879b5; Vercel dpl_HVEbdUarDr9K18iukK2rqfeJQnBQ READY.
- 공개 개발 PC 1363×936에서 1·2권 구매 다이얼로그→영문판 탭 클릭, 각각 Amazon·영문판 OST 버튼 44px 높이 및 정확한 href 확인. OST 버튼 각각 실제 클릭 후 유튜브 새 탭 2개 생성 및 도착 URL playlist ID와 제목 SISTER SQUAD(Amazing Sisters). EP01. Eng / SISTER SQUAD. EP02. THE CURSE_ENG (The Soundtrack to the Book) 일치 확인. 음원 실제 재생 미실시, 모바일 검증 환경 제한 유지. 직전 즉시 운영 적용 지시와 정정 요청에 따른 링크만 수정하는 동일 배치로 승격.

- 운영 PR #212 merge 5985a960925331e2f0d3dcab0bd6f1e310505e07, Vercel dpl_7H8mZE9wkr3cqgz8nrFqPahjsC5L READY. 운영 PC SHOP 1·2권 영문판 버튼 높이44px/새 탭/제공값 href 확인, 각 실제 클릭으로 유튜브 앨범 EP01 Eng 및 EP02 THE CURSE_ENG 제목과 정확한 playlist ID 도착 확인. 중간 페이지 없음. 음원 재생과 모바일 실기기 미검증, 광고 설정/구매 링크 변경 없음.

## R15-13 GSC·Ahrefs·Gemini 통합 정비 (2026-12-19)
- 사용자 승인 범위: 공식 chrisleepapa.com만. FaithDay/앱, AdSense 심사 신청·취소·광고 설정, Google 색인 요청 변경 없음. 12/19 기존 사이트맵 재제출 후 발견 33개는 색인 완료 수 아님. 12/17 Ahrefs 44 URL/83점/35 errors/20 warnings/36 notices는 과거 스냅샷이며 신규 크롤링 미확인.
- 기준 main 919839936a9c39118e7d2b218af3454cd212e8c4; develop 19aea2808d0f5d84b3d1316b51be8a9147f53be4은 main보다 89 commits behind/2 ahead. develop 고유 index business-profile-verification 메타는 main에 이미 포함되어 있고, 고유 운영 검증 문서 PR #212 로그는 보존. main의 모든 소스/자산을 기반으로 두 부모를 가진 develop 병합 커밋 생성, force push 없음.
- 실제 운영 curl: 구 Vercel root 301 → 공식 root; 구 Vercel /journal-7 첫 301 → 공식 /journal-7 → 최종 /journal-6 HTTP 200 (2 redirects). Vercel Domains의 구 Vercel host 301 및 www 308 설정 확인, 작동하는 설정 유지. vercel.json 구 host /journal-7 직접 목적지 규칙을 catch-all 앞에 추가; 도메인 레벨 301이 선행하면 과거 별칭 2 hop은 유지됨. URL 무관 홈 리디렉션/robots 차단 없음. 기존 404와 12/17 보고서 개별 URL 목록 아직 미대조.
- 33개 sitemap 소스 canonical/og:url 전수 일치, title/description 각각 33개 고유. 자체 기준 70자 미만 14개 description을 각각 94~108자 한글 및 140~154자 영문으로 내용에 맞게 정비(쇼핑 페이지 기존 한글 전용). journal-1~6 모두 실제 최초 소스 이력 대조: 1~3 2026-08-25 최초 기록(정확한 게시 시각은 별도 미확인), 4 기존 신앙 글을 캐릭터 제작기로 교체한 2026-09-11 커밋, 5 최초 2026-08-28, 6 KDP 공개 2026-11-15. 16편 datePublished/dateModified, HTML time 및 JSON-LD 설명/URL 일치; 16편 현재 수정일 12/19. 신규 10편 원래 게시 날짜 유지. journal 목록 CollectionPage/ItemList, 폐기된 중복 Journal 6 신앙 번역 키 제거; 원래 글과 링크/GA/GTM/광고/원본 이미지 유지. Article 대표 이미지 중 기입 가능한 작품 관련 기존 1권 표지/인물 삽화/포포 이미지 사용, 실제 새 원본 제작 증빙은 추가하지 않음. sitemap lastmod 실제 변경 21 URL에 반영; 불확실한 12 URL은 공란 유지.
- 배포 전 로컬 정적 HTMLParser/JSON/XML 검증 33/33 canonical, 33/33 og:url, 33/33 unique description/title, 16/16 Article, 16/16 표시 날짜 일치, 인라인 i18n node --check 및 journal-i18n.js node --check PASS. 브라우저 실행 파일 /usr/lib/chromium/chromium 부재로 로컬 Playwright 실행 불가; 개발 실제 HTTP 및 공개 데스크톱/모바일 브라우저 검증 후 승격. 영향 HTML은 저널 목록/16편/privacy/terms/shopping. 외부 제휴 구매 링크 자동 클릭 금지. 신규 외부 창작 증거·법률/CMP 계정 상태는 미확인. Pending development deployment and release QA; main 아직 미변경.

### R15-13A 개발 검증 및 실제 GSC URL 분류
- develop 72e5a142c84ee8a5e2f922b8a914a5485ec2486e / dpl_GVa17M3W2MUvbR88u41iv8j3MfNK READY. 비로그인 격리 브라우저 PC 1363×936, 모바일 390×844 각 20/20 실제 로딩, 공통 nav/footer, 가로 넘침 0, X-Robots-Tag noindex,nofollow 40/40. 모바일 실제 스크롤→16개 이미지 decode 성공. 저널4/이미지 최적화 PC 및 모바일 KOR→ENG→KOR 전환, 날짜 유지/설명 변경/제목 복원 확인. 본문 미디어 링크 및 제휴 링크 변경 0, 신규 재생 대상 없음; 제휴 구매/광고 클릭 안 함. 실제 영상 전수 재생 재검증 범위 제외. 운영 기준 사이트맵 33/33 HTTP200, robots/sitemap/ads 3/3 HTTP200, 임의 경로 진짜 404 확인.
| 개발 URL | PC/모바일 HTTP | 날짜 | meta ko | 레이아웃 |
|---|---|---|---|---|
| /journal | 200/200 | 해당 없음 | 103자 | PASS |
| /journal-1 | 200/200 | 2026-08-25 / 2026-12-19 | 99자 | PASS |
| /journal-2 | 200/200 | 2026-08-25 / 2026-12-19 | 85자 | PASS |
| /journal-3 | 200/200 | 2026-08-25 / 2026-12-19 | 101자 | PASS |
| /journal-4 | 200/200 | 2026-09-11 / 2026-12-19 | 86자 | PASS |
| /journal-5 | 200/200 | 2026-08-28 / 2026-12-19 | 74자 | PASS |
| /journal-6 | 200/200 | 2026-11-15 / 2026-12-19 | 90자 | PASS |
| /journal-english-edition | 200/200 | 2026-12-19 | 97자 | PASS |
| /journal-soundtrack | 200/200 | 2026-12-19 | 97자 | PASS |
| /journal-three-vocal-roles | 200/200 | 2026-12-19 | 72자 | PASS |
| /journal-pov-video | 200/200 | 2026-12-19 | 97자 | PASS |
| /journal-book-formats | 200/200 | 2026-12-19 | 106자 | PASS |
| /journal-story-film | 200/200 | 2026-12-19 | 107자 | PASS |
| /journal-popo-storyboard | 200/200 | 2026-12-19 | 98자 | PASS |
| /journal-site-navigation | 200/200 | 2026-12-19 | 94자 | PASS |
| /journal-image-optimization | 200/200 | 2026-12-19 | 108자 | PASS |
| /journal-robot-war-story | 200/200 | 2026-12-19 | 106자 | PASS |
| /privacy | 200/200 | 해당 없음 | 107자 | PASS |
| /terms | 200/200 | 해당 없음 | 101자 | PASS |
| /shopping | 200/200 | 해당 없음 | 108자 | PASS |
- GSC 실제 관리자 12/14 보고서: 공식 도메인 전체 66 indexed/256 excluded(별도 서비스 및 과거 주소 포함). 404 17개=삭제 hymn PDF 14, /tutupupupipi 운영·개발 2, /bible 1; 실제 17/17 HTTP404(정상적인 폐기 주소). 다른 canonical 1=/worship 최종 11/9, 실제 404. 리디렉션 7개 중 index.html/music.html?album=6rZBdEFTJ5mLwINtn9C8KZ/http apex/http www/https www/jung.html 6개 최종 200, 개발 worship_eng 404로 폐기 정상. http www 2 hop HTTPS 전환. 제출 sitemap 33 URLs 성공 확인.
- 구 Vercel GSC 12/14 보고서 4 indexed/18 excluded, 사이트가 chrisleepapa.com으로 이전 중 표시; 타 canonical 2: /journal-2(최종 크롤 9/29), /jung(8/28) 실제 각각 301 한 번 후 공식 200. 404 3=/booktop,/worship,/book 모두 공식 도메인 404로 이동. /booktop 삭제 게임(7dcc815), /worship 폐기 콘텐츠 유지. /book의 삭제 전 실제 Books & Universe 페이지(38256976)에서 SS1/SS2/MIRACLE SHOT 링크 확인; 현재 동일 책 소개와 판매처가 있는 /shop으로만 308 추가. 구 도메인 전역 301 우선이므로 /book도 최대 2 hop 후 목적지. 기존 도메인 설정 변경 없음. GSC 검증 요청/색인 요청/AdSense 신청 없음.
- 사이트맵의 나머지 12 URL은 실제 main Git 파일별 수정 이력 중 주요 콘텐츠/링크/갤러리/사용성 조치 일자를 KST로 반영(index:2026-12-19, music:2026-12-19, wallpaper:2026-12-19, sistersquad-hub:2026-12-12, sistersquad:2026-12-11, sistersquad2:2026-12-19, yul:2026-12-12, jung:2026-12-12, sistersquad-share:2026-12-12, miracleshot:2026-12-12, shop:2026-12-12, about:2026-12-11). 33/33 lastmod. 모든 URL을 오늘 날짜로 허위 갱신하지 않음. develop 후속 /book 리디렉션 및 sitemap 검증 대기. Ahrefs URL별 새 크롤링 및 CMP 미확인 유지.

### R15-13B 운영 승격 및 운영 QA 완료
- develop 후속 65da631060ab58a6ed4849d4f6019fe9e814298c / dpl_59Z6heUVU7xNsFUMAPfhxgXBFkRB READY, /book→/shop HTTP308 1회 및 최종 200, sitemap 33개 lastmod 확인. PR #214로 main b58d5e22425ccab9c6997115d745cb0b507cb5d5 병합, Vercel 운영 dpl_8PD7dxidDo6pmDtqc4u3Mg7Jkw76 READY.
- 운영 공개 브라우저 PC1363×936 및 모바일390×844 각각 수정 대상 20/20 (40/40 HTTP200, nav/footer 정상, 가로 오버플로 없음, canonical 정식 URL 일치, X-Robots-Tag noindex 없음). /journal 목록 PC/모바일 각각 16개 카드, 16편 날짜 표시 32/32. 모바일 스크롤 후 본문 이미지 16/16 로딩 확인. 배경화면 9/9 currentSrc가 wallpaper01~09-preview.webp 및 정상 로딩. HTML 이미지 전체 122개 고유 로컬 URL 개발 HEAD 모두 200; 9개 1MB 초과 원본 PNG는 다운로드/브라우저 fallback 보존(총 61,622,895 B, WebP 미리보기 총 687,194 B). Ahrefs 원본 관련 경고 잔존 가능.
- 운영 HTTP GET sitemap 200, 전수 33/33 즉시 200, 정확한 단일 canonical·og:url, description 70자 이상, meta noindex 없음. robots.txt 및 ads.txt 각각 200, 기존 pub ID 유지. /book 및 /journal-7 각각 공식 목적지 200/1 redirect. HTTP apex 및 HTTPS www 각 200/1 redirect, HTTP www 200/2 redirects. 구 Vercel /journal-2 및 /jung 한 번 후 200, /journal-7 및 /book 두 번 후 200, /booktop 폐기 404, /worship·/bible 폐기 404 확인. 삭제된 과거 URL은 무관 페이지로 일괄 이동하지 않음.
- 현재 AdSense 심사 상태 변경, 신규 제출, GSC 신규 색인 요청 또는 사이트맵 추가 재제출 없음; 이전 승인된 12/19 sitemap 제출만 완료 상태. FaithDay/앱 미변경. 생산 환경 실기기/영상 재생 전수, Google 신규 색인 완료, Ahrefs 최신 재크롤, CMP 실제 적용 상태 및 정책 관련 실제 보유/이전/삭제 사실은 추가 확인 사항. IndexNow는 Google/AdSense 색인 경로가 아니므로 이번 배치에서 도입/제출하지 않음. KOR/ENG 현재 단일 URL 전환 유지, 별도의 언어 URL 분리에 따른 신규 색인 대규모 변경 없음.

### R15-14 운영 후속 모니터링 (2026-12-19 KST)
- 실제 Google AdSense 관리자: 사이트 chrisleepapa.com 승인 상태 준비 중, ads.txt 승인됨, 최종 업데이트 12/12 13:30 KST. 정책 센터 현재 정책 위반 문제 없음. 이는 사이트 승인이 완료되었다는 뜻이 아님. 심사 요청/취소, 광고 설정 변경 없음.
- 공식 도메인 Search Console 실제 URL 검사: 신규 저널 10편 /journal-english-edition, /journal-soundtrack, /journal-three-vocal-roles, /journal-pov-video, /journal-book-formats, /journal-story-film, /journal-popo-storyboard, /journal-site-navigation, /journal-image-optimization, /journal-robot-war-story 모두 발견됨-현재 미색인. 기존 사이트맵 12/19 제출/마지막 읽기/성공, 발견 URL 33. 전체 도메인 66 indexed/256 excluded 종합 집계는 12/14 기준, 다른 하위 도메인/이전 URL 포함. 신규 페이지가 발견됐으므로 추가 제출/개별 색인 요청 없음.
- CMP: 실제 AdSense 개인정보 보호 및 메시지 페이지 본문 공백(새로고침 1회에도 동일), 설정 여부 확정 불가. 운영 HTML 5페이지(홈/개인정보/약관/제작기/문의) Google Tag Manager 태그 확인, 정적 HTML에서 fundingchoices, __tcfapi, googlefc 및 대표 CMP 스크립트 감지 안 됨. 동적 GTM 및 지역별 메시지 동작 여부는 미확인. Google 인증 CMP는 EEA/영국/스위스 맞춤 광고 게재 시 필요(https://support.google.com/adsense/answer/13554116). 임의 배너 추가 또는 광고 로더 활성화하지 않음.
- Ahrefs 대시보드 로그인 필요, 연결 메일 검색에는 최신 결과 없음. 12/17 사용자 제공 83점이 마지막 확인값; 최신 재크롤/개별 이슈 데이터 미확보. 유료 서비스 결제나 계정 변경 없음. 다음 확인 권장 12/22~26(자동화 신규 설정 없음).

### R15-15 로컬 개선 배치 (2026-12-19 KST, develop 로컬 커밋만 — push/배포 전)
- 기준 커밋 3be91c4. 로컬 커밋: 185b819(홈 제작기 라벨·shop 히어로 SS2 표지·PWA 닫기/팝업 가드), 8e51ffd(짧은 메타 설명 보강), 04a2d3e(저널 02 패딩 제거·10 실제 EP.01 프레임·13 포포 아트·15 실측 표), bd8823f(저널 08 실제 OST 앨범명), a221a7f(og/twitter 이미지 표시본 WebP), 8bb0dd6(표시본 임계값 300KB), 01a006c(저널 15 수치 정합).
- 라이브 확인: 리디렉션 6건 영구(301/308)+Location 정상, /hymn 및 /hymn/*.pdf 404(정상 폐기, 내부 링크·사이트맵 잔존 없음), assets/sistersqaud1_01.mp4 200(파일명 유지), 저널 04·06·08 본문 이미지 실제 존재·200.
- 메타 설명 전수 측정: 본 설명 101~156자(guestbook 36자만 예외였고 보강 완료). hreflang은 저장소·라이브·사이트맵 어디에도 없음(단일 URL JS 전환)이라 Ahrefs 1건은 수정 대상 없음으로 판단.
- 미검증: push 후 develop 배포 QA(공개 방문자 PC/모바일, 영상 재생), Ahrefs 재크롤, 해상도별 화면·콘솔 오류. AdSense 심사 상태 변경 없음.

### R15-16 이미지 전수 목록·빌드 시뮬레이션 (2026-12-19 KST, 로컬)
- 디렉터리별 `git ls-tree -l`로 전수 확보: 이미지 166개 총 406.8MB(300KB 이상 127개, 1MB 이상 91개). HTML/JS/CSS/JSON/XML/MD/SH 텍스트 참조 기준 참조됨 114개(234.7MB), 미참조 52개(172.1MB). 동적 경로 조립 코드는 발견되지 않았으나 외부 핫링크·SNS 공유 이미지일 수 있어 **미참조 파일은 삭제하지 않음**.
- 미참조 1MB 이상 42개:
- 14.53MB `images/darkteam.png`
- 12.31MB `images/darknight.png`
- 8.64MB `images/sistersquad2_banner.png`
- 7.29MB `images/jeong_spritesheet.png`
- 7.23MB `images/fairyteam.png`
- 7.20MB `images/sistersquad1_banner.png`
- 7.12MB `images/main-bg.png`
- 6.59MB `images/sister01.png`
- 6.46MB `images/chris04.jpg`
- 5.97MB `images/sister03.png`
- 5.40MB `images/brook.png`
- 4.95MB `images/image.png`
- 4.95MB `images/grandmagic.png`
- 4.78MB `images/bookstore.jpg`
- 4.76MB `images/darknight_spritesheet.png`
- 4.03MB `images/angel.jpeg`
- 3.26MB `images/magicbook.jpeg`
- 3.18MB `images/magiccurling.png`
- 2.98MB `images/town.jpg`
- 2.95MB `images/goal.png`
- 2.94MB `images/superyul.jpeg`
- 2.72MB `images/superjung.jpeg`
- 2.49MB `images/shout.png`
- 2.38MB `images/dynamicomok.png`
- 2.36MB `images/mom.jpeg`
- 2.21MB `images/tutupupupipi.png`
- 2.15MB `images/chris02.png`
- 2.13MB `images/fairy.png`
- 2.08MB `images/badukeasy.png`
- 2.05MB `images/tetris.png`
- 1.97MB `images/crown.jpg`
- 1.96MB `images/guest.png`
- 1.88MB `images/booktop.png`
- 1.78MB `images/chris05.jpg`
- 1.78MB `images/griffin-fire.png`
- 1.71MB `images/griffin-ice.png`
- 1.65MB `images/bluemarblegame.png`
- 1.49MB `images/papa00.jpg`
- 1.45MB `images/mom00.jpg`
- 1.21MB `images/chris06.jpg`
- 1.06MB `images/game_yul.png`
- 1.01MB `images/game_jung.png`
- 빌드 시뮬레이션(축소 자산으로 build-public.sh 전체 실행): 성공. 헤더/푸터 프리렌더, main.js?v=20261219-pwa, wallpaper og:image→wallpaper01-preview.webp, popo.jpg 표시본 교체, 300KB 임계값 변환, 저널 프레임 유지 확인. 전체 자산 빌드와 develop 배포 QA는 push 후 필요.
- 저널 03에 실제 ISBN·쪽수 추가(d1792f9).

### R15-17 저널 번호 당기기 + 몰입형 디자인 (2026-12-20 KST, 로컬 develop)
- 저널 09 삭제 후 번호 당김: 10→09(pov-video), 11→10(book-formats), 12→11(story-film), 13→12(popo), 14→13(site-navigation), 15→14(image-optimization), 16→15(robot-war). URL 슬러그 유지. journal.html 메타 16편→15편.
- css/immersive.css 신설: hero-visual(큰 시네마틱 이미지+캡션 오버레이), 저널 카드 썸네일/호버, 주요 페이지 히어로 확대.
- 저널 15편 중 14편에 큰 히어로 비주얼 적용(pov-video는 기존 포스터 유지), 목록 카드 15개 전부 아트워크 썸네일, 주요 7페이지 히어로 스케일 강화.
- 검증: PAGE_I18N node 파싱, ld+json 파싱, 히어로 이미지 라이브 200. 브라우저 실기기 QA는 push 후 필요(미검증).
