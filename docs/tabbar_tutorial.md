# TabBar Study Guide

Flutter `TabBar`를 처음부터 다시 손으로 쳐보면서 이해할 수 있게 만든 학습 문서다.  
이 문서는 지금 프로젝트의 참고 구현을 설명하지만, 그대로 복붙하는 문서가 아니라 "왜 이렇게 짜는지"를 같이 설명하는 초보자용 가이드로 읽으면 된다.

## 1. 이번 프로젝트의 목표

이 프로젝트를 끝내면 다음 세 가지를 할 수 있어야 한다.

- 기본 `TabBar` 화면을 혼자 처음부터 만들 수 있다.
- `TabBar`를 상단과 하단에 각각 배치할 수 있다.
- 탭마다 다른 화면과 상태를 유지하는 구조를 이해할 수 있다.

이번 프로젝트는 `BottomNavigationBar` 학습이 아니라 `TabBar` 학습이 중심이다.  
그래서 하단 배치도 다루지만, 메인 데모 앱은 상단 `TabBar`로 구성한다.

## 2. 완성 화면 개요

메인 앱은 SNS 스타일 3탭 구조다.

- `Home`: 피드 리스트 + 좋아요 상태
- `Explore`: 검색 가능한 탐색 탭
- `Profile`: 프로필 초안 입력 + 선택 상태 + 스위치 상태

### Mermaid로 보는 위젯 구조

```mermaid
flowchart TD
    A[MaterialApp] --> B[DefaultTabController length 3]
    B --> C[Scaffold]
    C --> D[AppBar]
    D --> E[TabBar]
    C --> F[TabBarView]
    F --> G[HomeFeedTab]
    F --> H[ExploreTab]
    F --> I[ProfileTab]
```

### 간단 목업

```text
+----------------------------------+
| TabBar Lab                       |
| [Home] [Explore] [Profile]       |
+----------------------------------+
|                                  |
|  탭에 따라 다른 화면이 보임         |
|                                  |
|  Home    -> 피드 카드 리스트       |
|  Explore -> 검색 + 그리드          |
|  Profile -> 프로필 편집 상태       |
|                                  |
+----------------------------------+
```

## 3. 폴더 구조

```text
lib/
  main.dart
  src/
    app.dart
    data/
      demo_data.dart
    models/
      explore_item.dart
      post.dart
      profile_stat.dart
    screens/
      sns_tabbar_demo_page.dart
    tabs/
      explore_tab.dart
      home_feed_tab.dart
      profile_tab.dart
```

구조를 이렇게 나눈 이유는 간단하다.

- `app.dart`: 앱 전체 시작점
- `screens/`: 페이지 단위
- `tabs/`: 탭별 화면
- `models/`: 직접 작성하는 더미 데이터의 타입
- `data/`: 샘플 데이터

초보자일수록 처음부터 폴더를 지나치게 잘게 나누면 더 헷갈린다.  
지금 구조는 "학습용으로 충분히 분리됐지만 과하지 않은 수준"이다.

## 4. 1단계: 가장 기본적인 TabBar 만들기

가장 먼저 기억해야 할 핵심은 이 세 개다.

- `DefaultTabController`
- `TabBar`
- `TabBarView`

세 위젯은 거의 항상 같이 등장한다.

### 최소 예제

```dart
return DefaultTabController(
  length: 3,
  child: Scaffold(
    appBar: AppBar(
      bottom: const TabBar(
        tabs: [
          Tab(text: 'Home'),
          Tab(text: 'Explore'),
          Tab(text: 'Profile'),
        ],
      ),
    ),
    body: const TabBarView(
      children: [
        Center(child: Text('Home')),
        Center(child: Text('Explore')),
        Center(child: Text('Profile')),
      ],
    ),
  ),
);
```

### 여기서 꼭 이해해야 하는 점

1. `DefaultTabController`는 탭 이동 상태를 관리해 준다.
2. `length`는 탭 개수와 정확히 같아야 한다.
3. `TabBar.tabs` 개수와 `TabBarView.children` 개수도 같아야 한다.

초보자가 가장 많이 하는 실수는 개수를 다르게 두는 것이다.  
이 경우 런타임 에러가 발생한다.

## 5. 2단계: 상단 AppBar 아래에 TabBar 두기

이번 프로젝트의 메인 구조는 `AppBar.bottom`에 `TabBar`를 넣는 방식이다.

```dart
appBar: AppBar(
  title: const Text('TabBar Lab'),
  bottom: const TabBar(
    tabs: [
      Tab(icon: Icon(Icons.home_outlined), text: 'Home'),
      Tab(icon: Icon(Icons.explore_outlined), text: 'Explore'),
      Tab(icon: Icon(Icons.person_outline), text: 'Profile'),
    ],
  ),
),
```

### 왜 이 위치에 두는가

- 탭이 현재 페이지 내부의 하위 구분이라는 느낌이 강하다.
- `TabBarView`와 시각적으로 연결된다.
- `AppBar` 아래에 붙어 있어서 초보자가 구조를 이해하기 쉽다.

## 6. 3단계: 탭마다 서로 다른 화면 보여주기

`TabBar`만 만들면 버튼 모양만 생긴다.  
실제로 학습이 되는 지점은 `TabBarView`에서 서로 다른 화면을 보여줄 때다.

이번 프로젝트에서는 탭별 역할을 이렇게 나눴다.

### Home

- 카드형 피드 리스트
- 좋아요 버튼 상태 변경

### Explore

- 검색창
- 검색어에 따라 목록 필터링

### Profile

- 소개글 입력
- 선택 칩
- 스위치 상태

이렇게 탭별로 역할을 다르게 주면 `TabBarView`가 단순 페이지 전환이 아니라 "상태가 있는 하위 화면 전환"이라는 점이 잘 드러난다.

## 7. 4단계: 더미 데이터도 직접 타입으로 만들기

초보자는 종종 `List<Map<String, dynamic>>`부터 시작한다.  
하지만 이번 프로젝트에서는 간단한 모델 클래스를 직접 만드는 편이 더 낫다.

예를 들면 피드 데이터는 이렇게 시작할 수 있다.

```dart
class Post {
  const Post({
    required this.author,
    required this.location,
    required this.caption,
    required this.likes,
  });

  final String author;
  final String location;
  final String caption;
  final int likes;
}
```

### 이 방식이 좋은 이유

- 각 데이터가 어떤 값을 가지는지 명확하다.
- 오타를 줄이기 쉽다.
- 나중에 API 구조로 넘어갈 때도 덜 흔들린다.

지금 단계에서는 "모델 클래스를 배우는 것"보다 "화면에 어떤 데이터가 필요한지 스스로 구분하는 훈련"이 더 중요하다.

## 8. 5단계: 상태 유지가 왜 중요한가

이번 프로젝트의 핵심 학습 포인트 중 하나는 "탭을 바꿨다가 돌아와도 상태가 유지되는가"다.

예를 들어:

- `Home`에서 좋아요를 누름
- `Explore`에서 검색어를 입력함
- `Profile`에서 자기소개 초안을 수정함

이 상태들이 탭 전환 후 유지되면 학습자는 `TabBarView` 안의 각 화면이 독립적인 상태를 가질 수 있다는 점을 체감할 수 있다.

### 이번 프로젝트에서 사용한 방식

각 탭 `State`에 `AutomaticKeepAliveClientMixin`을 섞었다.

```dart
class _ExploreTabState extends State<ExploreTab>
    with AutomaticKeepAliveClientMixin<ExploreTab> {
  @override
  bool get wantKeepAlive => true;
}
```

그리고 `build` 안에서 꼭 `super.build(context);`를 호출해야 한다.

```dart
@override
Widget build(BuildContext context) {
  super.build(context);
  return ...;
}
```

### 자주 틀리는 포인트

- `wantKeepAlive`만 쓰고 `super.build(context)`를 빼먹는 경우
- 상태 유지가 되는지 확인도 안 하고 넘어가는 경우
- 탭 전환과 페이지 이동(`Navigator`)을 같은 개념으로 생각하는 경우

## 9. 6단계: 코드로 탭 바꾸기

탭은 손가락으로 눌러서만 바꾸는 게 아니다.  
코드로도 현재 탭을 변경할 수 있다.

이번 프로젝트에서는 `AppBar` 오른쪽 버튼으로 `Explore` 탭으로 이동하게 했다.

```dart
Builder(
  builder: (context) {
    return IconButton(
      onPressed: () => DefaultTabController.of(context).animateTo(1),
      icon: const Icon(Icons.travel_explore),
    );
  },
),
```

### 왜 `Builder`를 쓰는가

`DefaultTabController.of(context)`를 호출하려면, 그 `context`가 `DefaultTabController` 아래에 있어야 한다.  
그래서 `Builder`로 한 번 더 감싸서 올바른 `context`를 얻는다.

이 부분은 초보자가 꽤 자주 막히는 지점이다.

## 10. 7단계: 하단에도 TabBar를 둘 수 있는가

가능하다. 강사님이 말한 실습도 충분히 할 수 있다.

다만 하단에 둘 때는 보통 `BottomNavigationBar`와 비교하게 된다.  
이번 프로젝트에서는 메인 앱은 상단 `TabBar`, 별도 실습 예제로 하단 `TabBar`를 연습하는 구조가 더 적절하다.

### 하단 TabBar 최소 예제

```dart
return DefaultTabController(
  length: 3,
  child: Scaffold(
    body: const TabBarView(
      children: [
        Center(child: Text('Home')),
        Center(child: Text('Explore')),
        Center(child: Text('Profile')),
      ],
    ),
    bottomNavigationBar: const Material(
      child: SafeArea(
        top: false,
        child: TabBar(
          tabs: [
            Tab(icon: Icon(Icons.home_outlined), text: 'Home'),
            Tab(icon: Icon(Icons.explore_outlined), text: 'Explore'),
            Tab(icon: Icon(Icons.person_outline), text: 'Profile'),
          ],
        ),
      ),
    ),
  ),
);
```

### 중요한 비교

- `TabBar`
  - 한 화면 안의 하위 구분에 더 가깝다.
  - `TabBarView`와 짝을 이룬다.
- `BottomNavigationBar` 또는 `NavigationBar`
  - 앱의 주요 섹션 전환에 더 자주 쓰인다.
  - 페이지 전환 구조와 함께 많이 사용된다.

즉, 하단 배치는 가능하지만, "왜 실무에서 다른 위젯을 더 자주 쓰는지"도 같이 이해하는 것이 중요하다.

## 11. 직접 따라칠 때 추천 순서

아래 순서를 그대로 따라가면 된다.

1. `main.dart`에서 앱 시작점만 정리
2. `app.dart`에서 `MaterialApp` 만들기
3. `sns_tabbar_demo_page.dart`에서 `DefaultTabController` + `TabBar` + `TabBarView` 만들기
4. 처음엔 `Center(Text(...))` 3개만 넣고 실행
5. 그다음 `HomeFeedTab`, `ExploreTab`, `ProfileTab` 파일 분리
6. 각 탭에 정적인 UI 먼저 추가
7. 모델 클래스와 더미 데이터 추가
8. 마지막으로 상태 유지와 탭 이동 버튼 추가

핵심은 처음부터 한 번에 완성하려고 하지 않는 것이다.  
작동하는 가장 작은 버전부터 시작해서 한 단계씩 넓혀야 한다.

## 12. 직접 해볼 과제

### 과제 1

`Home`, `Explore`, `Profile` 탭 이름을 원하는 주제로 바꿔보기.

### 과제 2

`Explore` 탭을 `isScrollable: true`인 5개 탭 예제로 바꿔보기.

### 과제 3

`Profile` 탭에 `TabBar`를 하나 더 넣지 말고, 대신 `ChoiceChip`과 비교해 보기.  
왜 어떤 경우는 `TabBar`보다 `ChoiceChip`이 더 어울리는지 생각해 보기.

### 과제 4

하단 `TabBar` 실습을 별도 파일로 만들어서 같은 3탭 구조를 다시 구현해 보기.

## 13. 자주 만나는 에러 정리

### 에러 1: 탭 개수 불일치

- `DefaultTabController(length: 3)`
- `TabBar`는 3개
- `TabBarView.children`은 2개

이러면 에러가 난다. 세 군데의 개수를 항상 맞춰야 한다.

### 에러 2: `No DefaultTabController found`

`TabBar` 또는 `TabBarView`를 `DefaultTabController` 밖에서 쓴 경우다.

### 에러 3: 상태가 안 유지됨

- `AutomaticKeepAliveClientMixin` 누락
- `super.build(context)` 누락
- 상태를 `build` 안에서 매번 새로 만드는 경우

## 14. 지금 프로젝트에서 확인할 파일

- [lib/main.dart](../lib/main.dart)
- [lib/src/app.dart](../lib/src/app.dart)
- [lib/src/screens/sns_tabbar_demo_page.dart](../lib/src/screens/sns_tabbar_demo_page.dart)
- [lib/src/tabs/home_feed_tab.dart](../lib/src/tabs/home_feed_tab.dart)
- [lib/src/tabs/explore_tab.dart](../lib/src/tabs/explore_tab.dart)
- [lib/src/tabs/profile_tab.dart](../lib/src/tabs/profile_tab.dart)
- [lib/src/data/demo_data.dart](../lib/src/data/demo_data.dart)

## 15. 다음 학습 확장 추천

이번 내용을 익힌 뒤에는 아래 순서로 가면 좋다.

1. `isScrollable` 탭
2. indicator 색상/두께/모양 커스텀
3. `TabController`를 직접 생성해서 초기 탭과 애니메이션 제어
4. 중첩 탭과 일반 버튼/칩의 역할 차이 비교

이 문서의 목적은 `TabBar`를 외워서 쓰게 만드는 것이 아니라, "왜 이 구조가 필요한지"를 이해한 뒤 직접 다시 만들 수 있게 하는 것이다.
