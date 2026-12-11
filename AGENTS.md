# Repository agent instructions

For requests involving game characters, sprite sheets, transparent animation frames, sprite atlases, or motion loops, read and follow `.agents/skills/sprite-gen/SKILL.md` before taking action.

Important boundaries:
- Keep sprite generation outside the static website's production build and Vercel runtime.
- Preserve existing website behavior and existing character artwork.
- Generate to a separate working directory first; copy approved exports into `images/game-sprites/<character-id>/` only after review and approval.
- Never use a per-call billed API provider or switch to one without explicit user approval.
- Do not commit credentials, tokens, local virtual environments, generated temporary runs, or unreviewed assets.

## Website release and AdSense round 15
- Read `docs/ADSENSE_REVIEW_ROUND15_2026-12-11.md` before continuing AdSense work. Update its evidence and handoff log for every work batch.
- All changes start on develop. Verify the development deployment and record results before merging to main; verify production afterward. Do not directly edit main or force-push. If verification is blocked, stop before production promotion.

## Mandatory public visitor QA (all website changes)
- Test as a signed-out visitor, without owner cookies or credentials, on desktop and mobile. Check actual playback of every affected Google Drive/YouTube video and public sharing permissions, thumbnails, images, downloads and external embeds. HTTP 200 or a deployment success alone is not proof of playback or rendering.
- Audit cross-page duplicate galleries, repeated substantive text, page purpose, navigation and internal/external links; retain useful shared covers and portraits, original assets and download links. Check responsive layout, image loading/weight, canonical, robots, sitemap and AdSense content quality. Do not invent content or remove useful pages solely because images repeat.
- Record per-page evidence, environment, commit, pass/fail/not verified, and blockers in the review handoff. Verify develop before promoting, then production after deployment. Never mark untested items as passed. If a tool cannot test anonymous playback, request a specific manual check and record the result.
