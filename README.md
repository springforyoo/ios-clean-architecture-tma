# ios-clean-architecture-tma

> 현재 작업 중인 프로젝트입니다.

TCA 기반으로 Clean Architecture 레이어 분리와 TMA(The Modular Architecture) 모듈 구조를 적용한 iOS 예제입니다.

## 목표
- TMA 모듈 구조는 유지하면서, 레이어 간 의존성 방향을 Clean Architecture로 정리합니다.
- Domain에는 Entity와 Repository 프로토콜만 두고, DTO, Endpoint, Repository 구현체는 Data 레이어로 분리합니다.

## 기술 스택
- Swift, SwiftUI
- TCA (The Composable Architecture)
- Tuist

## 실행 방법
```bash
tuist install
tuist generate

## 추가하는 방법
1. 프로젝트 폴더(`~/CleanArchitectureTMA`)에 `README.md` 파일을 만들고 위 내용을 붙여 넣습니다.
2. 터미널에서 커밋하고 올립니다.
   ```bash
   git add README.md
   git commit -m "docs: README 추가"
   git push
