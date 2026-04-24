# Project Context

이 문서는 `flutter_tabbar` 프로젝트에서 지금까지 대화로 확정한 요구사항과 작업 원칙만 따로 정리한 컨텍스트 파일이다.  
다음 세션의 Codex가 이 파일을 읽으면, 왜 이 프로젝트가 이렇게 구성되어 있는지 빠르게 복원할 수 있어야 한다.

## Project Goal

Flutter의 `TabBar`를 완전 기초부터 실전형 사용까지 단계적으로 학습하기 위한 개인 학습 프로젝트다.

핵심 목표는 다음과 같다.

- 기본 `TabBar` 화면을 혼자 처음부터 만들 수 있다.
- `TabBar`를 상단과 하단에 각각 배치할 수 있다.
- 탭별로 다른 화면과 상태 유지 구조를 이해할 수 있다.

## Final Output

최종 결과물은 두 가지다.

- 상단 `TabBar` 기반 3탭 SNS 스타일 데모 앱
- 초보자용 상세 튜토리얼 문서 `docs/tabbar_tutorial.md`

## Learner Profile

사용자는 아래 상태를 전제로 한다.

- `C:\workspace\flutter_lab\store_app`
- `C:\workspace\flutter_lab\recipe_app`

위 두 프로젝트를 실습해 본 적은 있다.  
Flutter 기본 화면 구성 경험은 조금 있지만, 아직 Flutter가 익숙하지는 않다.

즉, 이 프로젝트는 Flutter 초급자가 `TabBar`를 집중 학습하는 용도다.

## Learning Direction

학습 방식은 "처음부터 완성형 앱을 바로 분석"하는 방식이 아니라, 아래 흐름을 따른다.

- 아주 단순한 `TabBar` 예제로 시작
- 점점 기능을 덧붙임
- 마지막에는 완성형 SNS 데모 앱 구조까지 이해

Codex의 역할과 사용자의 역할은 다음과 같이 분리한다.

- Codex: 구조, 단계, 예시 코드 제공
- 사용자: 예시 코드를 보며 직접 타이핑하며 실습

## Agreed App Shape

앱 주제는 인스타그램 같은 SNS 형태다.

메인 탭 구조는 다음과 같다.

- `Home`
- `Explore`
- `Profile`

탭 개수는 3개 정도로 유지한다.  
이유는 `TabBar` 학습에 집중하기 위해서다. 탭 수가 늘어나면 화면 관리가 더 커져서 학습 포인트가 흐려진다.

## TabBar Placement Decisions

메인 앱은 `상단 TabBar`를 사용한다.

이유는 다음과 같다.

- `TabBar`와 `TabBarView`의 관계를 가장 직관적으로 이해하기 쉽다.
- 현재 페이지 내부의 하위 구분이라는 의미가 잘 드러난다.

하단 배치도 별도 실습으로 다룬다.  
강사님의 요청에 따라 `TabBar`를 아래에 둘 수 있는지 확인하는 학습이 필요하다고 합의했다.

다만 하단 배치는 메인 앱에 섞지 않고 아래처럼 분리한다.

- 메인 앱: 상단 `TabBar`
- 튜토리얼 문서: 하단 `TabBar` 별도 예제

## Must Include

이번 프로젝트에서 반드시 포함해야 하는 학습 범위는 다음과 같다.

- `DefaultTabController`
- `TabBar`
- `TabBarView`
- 상단 `TabBar`
- 하단 `TabBar` 별도 실습
- 탭별 서로 다른 화면 구성
- 탭 전환 후 상태 유지
- 코드로 탭 이동하는 예시
- 간단한 더미 데이터 모델 작성

## Nice To Have

있으면 좋지만 현재 우선순위는 아닌 항목은 다음과 같다.

- `isScrollable` 탭 확장 실습
- indicator 스타일 커스텀
- `TabController` 직접 제어 심화

## Out of Scope

현재 범위에서 명시적으로 제외한 내용은 다음과 같다.

- Provider
- Riverpod
- 외부 상태관리 도입
- API 연동
- 서버 통신
- 복잡한 중첩 탭
- 런타임 동적 탭 추가/삭제
- 제출용 완성도에 맞춘 과한 기능 확장

## Data Strategy

데이터는 API 연동 대신 직접 작성하는 더미 데이터를 사용한다.

권장 방식은 다음과 같다.

- 하드코딩 더미 데이터 사용
- `List<Map>`보다 간단한 모델 클래스 작성
- 화면에 필요한 데이터만 최소한으로 정의

예상 모델 예시는 다음과 같다.

- `Post`
- `ExploreItem`
- `ProfileStat`

## Documentation Rules

튜토리얼 문서는 초보자에게 쉽게 읽히는 "아주 자세한 버전"으로 작성한다.

문서에는 가능한 한 아래 요소를 포함한다.

- 이번 단계 목표
- 완성 화면 설명
- 핵심 코드 설명
- 왜 이렇게 작성하는지
- 자주 틀리는 포인트
- 직접 해볼 작은 과제

시각화도 포함하는 방향으로 합의했다.

- `Mermaid`
- 간단한 텍스트 목업
- 실제 앱 화면 설명

## Success Criteria

이 프로젝트가 성공했다고 볼 기준은 다음과 같다.

- 사용자가 기본 `TabBar` 화면을 혼자 처음부터 만들 수 있다.
- 사용자가 상단 배치와 하단 배치 `TabBar`를 각각 구현할 수 있다.
- 사용자가 탭마다 다른 화면과 데이터를 연결할 수 있다.
- 사용자가 탭 전환 후 상태 유지 구조를 설명할 수 있다.
- `docs/tabbar_tutorial.md`만 보고도 단계적으로 따라가며 실습할 수 있다.

## Current Implementation Direction

현재 구현은 아래 방향을 따른다.

- 메인 앱은 참고 구현 역할
- 학습자는 참고 구현을 보고 다시 직접 작성
- 코드 구조는 초보자도 따라가기 쉽게 과도하게 복잡하지 않게 유지

예상 폴더 구조 방향은 다음과 같다.

```text
lib/
  main.dart
  src/
    app.dart
    data/
    models/
    screens/
    tabs/
```

## How To Reuse This Context In A New Session

새 세션에서 Codex에게 아래처럼 말하면 된다.

```text
먼저 docs/context.md와 docs/tabbar_tutorial.md를 읽고 현재 프로젝트 컨텍스트를 파악해줘.
```

우선순위는 다음과 같다.

1. `docs/context.md`로 의사결정 복원
2. `docs/tabbar_tutorial.md`로 학습 문서와 구현 의도 파악
3. 필요하면 `lib/` 코드를 읽고 현재 구현 상태 확인
