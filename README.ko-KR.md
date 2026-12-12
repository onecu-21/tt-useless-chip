![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# Tiny Tapeout Verilog 프로젝트 템플릿

[English](README.md) · 한국어

- [프로젝트 문서 읽기](docs/info.md)

## Tiny Tapeout이란?

Tiny Tapeout은 디지털·아날로그 설계를 실제 칩으로 더 쉽고 싸게 제작할 수 있게 하려는 교육 프로젝트입니다.

더 알아보고 시작하려면 https://tinytapeout.com 을 방문하세요.

## Verilog 프로젝트 준비

1. `src` 폴더에 Verilog 파일을 넣습니다.
2. [info.yaml](info.yaml)에 프로젝트 정보를 적습니다. 특히 `source_files`와 `top_module` 항목에 주의하세요. 기존 Tiny Tapeout 프로젝트를 올리는 경우 [온라인 info.yaml 변환 도구](https://tinytapeout.github.io/tt-yaml-upgrade-tool/)를 보세요.
3. [docs/info.md](docs/info.md)에 프로젝트 설명을 추가합니다.
4. 테스트벤치를 설계에 맞게 고칩니다. 자세한 내용은 [test/README.md](test/README.md)를 보세요.

GitHub Action이 [LibreLane](https://www.zerotoasiccourse.com/terminology/librelane/)으로 ASIC 파일을 자동 빌드합니다.

## 결과 페이지를 만들도록 GitHub Actions 켜기

- [GitHub Pages 켜기](https://tinytapeout.com/faq/#my-github-action-is-failing-on-the-pages-part)

## 자료

- [FAQ](https://tinytapeout.com/faq/)
- [디지털 설계 강의](https://tinytapeout.com/digital_design/)
- [반도체가 동작하는 원리](https://tinytapeout.com/siliwiz/)
- [커뮤니티 참여](https://tinytapeout.com/discord)
- [로컬에서 설계 빌드하기](https://www.tinytapeout.com/guides/local-hardening/)

## 다음 단계

- [다음 셔틀에 설계 제출하기](https://app.tinytapeout.com/)
- [이 README](README.md)를 고쳐 설계 내용, 동작 방식, 시험 방법을 설명합니다.
- 원하는 소셜 네트워크에 프로젝트를 공유합니다.
  - LinkedIn [#tinytapeout](https://www.linkedin.com/search/results/content/?keywords=%23tinytapeout) [@TinyTapeout](https://www.linkedin.com/company/100708654/)
  - Mastodon [#tinytapeout](https://chaos.social/tags/tinytapeout) [@matthewvenn](https://chaos.social/@matthewvenn)
  - X (옛 Twitter) [#tinytapeout](https://twitter.com/hashtag/tinytapeout) [@tinytapeout](https://twitter.com/tinytapeout)
  - Bluesky [@tinytapeout.com](https://bsky.app/profile/tinytapeout.com)
