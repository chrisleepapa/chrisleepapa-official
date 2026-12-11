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
