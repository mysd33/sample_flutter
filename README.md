# FlutterのサンプルAP

> [!WARNING]
> 現在、作成中です。

## 1. 概要

- Flutterを使ったスマホアプリのサンプルです。

- このサンプルAPでは、[Spring Boot + Thymeleaf + BootstrapのサンプルAP](https://github.com/mysd33/sample-bff/)と同じ画面を作成して、比較してFlutterの実装方法を理解できるようにしてみようと思います。 

- Flutterの推奨のアーキテクチャである、[MVVM(Model-View-ViewModel)パターン](https://docs.flutter.dev/app-architecture/guide)を採用した実装とします。


![アーキテクチャ概要図](docs/img/mvvm.png)


- プロジェクト構成もFlutterが提供しているMVVMパターンに沿った[サンプルAPのプロジェクト構成](https://docs.flutter.dev/app-architecture/case-study#package-structure)をもとにしています。


## 2. 画面一覧

* 作成している画面は以下の通り。

| 画面名             | 説明                                                                                  | 画面イメージ                   |
|--------------------|---------------------------------------------------------------------------------------|--------------------------------|
| ログイン画面       | トップページの画面で、ユーザがログインするための画面。                                | [画面](docs/img/screen1.png) |
| メニュー画面       | メニュー画面。ログインユーザのロールによって管理者メニューの表示有無が切り替わる。    | [入力時画面](docs/img/screen2-1.png)<br>[表示時画面](docs/img/screen2-2.png) |
| Todo管理画面       | Todoリストの一覧表示、登録、完了、削除といった操作を実施できる画面。                  | TBD |
| Todo一括登録画面   | Todoリストを記載したCSVファイルをアップロードし、非同期でTodoリストを登録できる画面。 | TBD |
| ユーザ一覧画面     | 登録されているユーザを一覧表示&CSVファイルダウンロードできる画面。                    | TBD |
| ユーザ登録画面     | ユーザを新規登録するための画面。                                                      | TBD |
| ユーザ詳細画面     | ユーザの詳細情報の表示と情報更新するための画面。                                      | TBD |


## 3. 画面遷移図

> [!NOTE]
> 現在、作成中のため、仮の画面遷移図です。

```mermaid
stateDiagram
    direction LR
    [*] --> ログイン画面
    ログイン画面 --> メニュー画面
    メニュー画面 --> Todo管理画面
    Todo管理画面 --> メニュー画面
    メニュー画面 --> Todo一括登録画面
    Todo一括登録画面 --> メニュー画面
    メニュー画面 --> ユーザ一覧画面
    ユーザ一覧画面 --> ユーザ登録画面
    ユーザ登録画面 --> ユーザ一覧画面
    ユーザ一覧画面 --> ユーザ詳細画面
    ユーザ詳細画面 --> ユーザ一覧画面
```

## 4. サンプルAPの動作確認方法
- 後述の[事前準備](#5-事前準備)で開発環境を整備から開始してください。Android Studioを使用して、Androidアプリとして起動する場合で説明します。

- （初回のみ）Android StudioのDevice Managerを使用してエミュレータを作成する。
    - Device Managerの画面で「Create virtual device...」ボタンをクリック
    - 作成するエミュレータのデバイスを選択し、「Next」ボタンをクリック
    - エミュレータの設定を確認し、「Finish」ボタンをクリック

- Android StudioのDevice Managerを使用して、エミュレータを起動する。 

- エミュレータの 「Settings」 → 「System」 → 「Languages & region」 で、「Add a language」から日本語を追加して優先言語に変更

- エミュレータの 「Settings」 → 「System」 → 「Keyboard」 → 「Keyboard app」 → 「Gboard」 → 「Languages」 から、「キーボードの追加」を選択し、日本語を追加する。


![Device Manager](docs/img/device_manager.jpg)

- 起動したAndroidエミュレータを選択し、main.dartを実行する。

![アプリケーション起動](docs/img/application_launch.jpg)


## 5. 事前準備

- Flutterの開発環境を整備する必要がある

### 5.1. Amazon Corretto 25のインストール

- [Amazon Corretto 25](https://docs.aws.amazon.com/corretto/latest/corretto-25-ug/downloads-list.html)のインストーラをダウンロードしてインストールする。


### 5.2. fvmとFlutterのインストール

- [FVMのインストール手順](https://fvm.app/documentation/getting-started/installation)に従って、fvmをインストールする。
    - Windowsの場合は、[chocolatey](https://chocolatey.org/install)を使用してインストールする

    ```sh
    # 管理者権限でPowerShellを実行し、以下のコマンドを実行する
    choco install fvm
    ```


### 5.3. Android Studioのインストール

- [Android Studioのインストール手順](https://developer.android.com/studio/install?hl=ja)を参考に、Android Studioのインストーラをダウンロードしインストールする。

- Android Studioを起動すると、「Android Studio Setup Wizard」という画面が表示されるので、画面の指示に従ってセットアップを完了する。

- Android Studioの「SDK Manager」を開き、「SDK Platforms」タブでAndroid SDKがインストールされなければ、インストールする。

- Android Studioの「SDK Manager」を開き、「SDK Tools」タブで「Android SDK Command-line Tools (latest)」をインストールする。

- Android Studioの「Plugins」からFlutterプラグインをインストールする。


### 5.4. Flutterのインストール

- 当該リポジトリをクローンし、クローンしたディレクトリに移動し、fvmを使用してFlutterをインストールする。

```sh
git clone <リポジトリのURL>
cd sample_flutter
fvm install
```

!!! note
    [.fvmrc](.fvmrc)を使用して、プロジェクトで使用するFlutterのバージョンを指定しています。  
    なお、国際化の機能に関する問題があるため、Flutter 3.50.2以降を使用しています。  
    [Apps that use gen-l10n](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui#apps-that-use-gen-l10n)

- Android Studioの「File」メニューから「Settings」を開き、「Languages & Frameworks」→「Flutter」を選択し、Flutter SDKのパスをfvmでインストールしたものに設定する。
    - (例) `C:\Users\{ユーザ名}\fvm\versions\3.50.4`

### 5.5. gitの設定
- 小文字と大文字を誤ったファイル名を後で変更するときに、gitのデフォルトでは、大文字と小文字を区別しないので、gitの設定を変更しておかないと、import文のファイル名が変更されているのに、gitサーバ上のファイル名が大文字のままといった問題が発生しうる。

- 以下のコマンドで行うことで、大文字小文字を区別するように設定できる。

```sh
cd sample_flutter　# プロジェクトのルートディレクトリに移動
git config -l --local | grep core.ignorecase

# trueになっていることを確認
core.ignorecase=true
```

```sh
# falseに変更
git config core.ignorecase false
```

### 5.6. flutter doctorの実行

- Android Studioのセットアップが完了したら、ターミナルを開き、以下のコマンドを実行してFlutterの環境が正しく整備されているか確認し、FlutterやAndroid toolchain関連で不足のツールがあればインストールする。ライセンスの同意に関する内容が表示された場合は、指示に従って同意する。
    - 以下では、Visual Studioが「×」になっているが、Windowsアプリの開発は行わないため問題ない。

```sh
fvm flutter doctor

# Flutter doctorの実行結果の例
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 3.50.1, on Microsoft Windows [Version 10.0.26300.10251], locale ja-JP)
[✓] Windows Version (Windows 11 or higher, 26H2, 2009)
[✓] Android toolchain - develop for Android devices (Android SDK version 36.0.0)
[✓] Chrome - develop for the web
[✗] Visual Studio - develop Windows apps
    ✗ Visual Studio not installed; this is necessary to develop Windows apps.
      Download at https://visualstudio.microsoft.com/downloads/.
      Please install the "Desktop development with C++" workload, including all of its default components
[✓] Connected device (4 available)
[✓] Network resources
```

### 5.7. 各種ライブラリインストール
- このプロジェクトで使用するFlutterの各種ライブラリは、[pubspec.yaml](pubspec.yaml)に記載されている。
- 以下のコマンドで、必要なライブラリをインストールすることができる。
    - もしくは、Android Studioの「Pub get」ボタンを押してもライブラリをインストールすることができる。

```sh
fvm flutter pub get
```

#### 5.7.1. （参考）追加したライブラリ

- 国際化
    - [Internationalizing Flutter apps](https://docs.flutter.dev/ui/internationalization#add-your-own-localized-messages)
    - [flutter_localizations](https://pub.dev/packages/flutter_localizations)
    - [intl](https://pub.dev/packages/intl)

        ```sh
        fvm flutter pub add flutter_localizations:"{sdk: flutter}" intl:any
        ```

    - `pubspec.yaml`に追記

        ```yaml
        flutter:
          generate: true # Add this line
        ```

    - `l10n.yaml`を作成

        ```yaml
        arb-dir: lib/ui/l10n
        template-arb-file: app_en.arb
        output-localization-file: app_localizations.dart
        ```

    - [app_ja.arb](lib/ui/core/l10n/app_ja.arb)を作成し、日本語のローカライズメッセージを記述する。

    - 以下のコマンドを実行してコード生成する

        ```sh    
        fvm flutter gen-l10n

        # 以下のコマンド実行時にも自動生成される
        fvm flutter pub get 
        ```
  

- [go_router](https://pub.dev/packages/go_router)

```sh
fvm flutter pub add go_router
```

- Riverpod
    - [Riverpod Getting Started](https://riverpod.dev/docs/introduction/getting_started)
        - [Riverpod](https://pub.dev/packages/riverpod)
        - [Flutter Riverpod](https://pub.dev/packages/flutter_riverpod)
        - [Riverpod Generator](https://pub.dev/packages/riverpod_generator)
        - [Riverpod Lint](https://pub.dev/packages/riverpod_lint)

```sh
fvm flutter pub add flutter_riverpod
fvm flutter pub add riverpod_annotation
fvm flutter pub add dev:riverpod_generator

# build_runnerも必要なのでインストール
fvm flutter pub add dev:build_runner
```

- Riverpod Generatorでコード生成を実行するときのコマンド

```sh 
# 監視モードでコード生成を継続する
fvm dart run build_runner watch
# 1回だけコード生成を実行する場合は以下のコマンドを使用
fvm dart run build_runner build
```


- [http](https://pub.dev/packages/http)

```sh
fvm flutter pub add http
```

- [json_serializable](https://pub.dev/packages/json_serializable)

```sh
fvm flutter pub add json_annotation
fvm flutter pub add dev:json_serializable
```

- [logger](https://pub.dev/packages/logger)

```sh
fvm flutter pub add logger
```


## 6. ソフトウェアフレームワーク

> [!WARNING]
> 現在、作成中です。

| 機能         | 機能概要と実現方式 | 拡張実装 | 拡張実装の格納モジュール |
|------------|-----------|------|--------------|
| ページ生成      | Flutter（のWidgetおよびElement）を使用してページを生成する。  | -    | -            |
| 入力チェック     | （仮）FormやTextFormFieldといったウィジェットがもつバリデーション機能を利用して入力チェックを行う。      | ○    | TBD          |
| 画面遷移制御     | go_routerおよびNavigator2.0を使用して画面遷移を制御する       | -    | -            |
| 画面状態管理     | Riverpodを使用し、画面の入出力に関する状態を管理する | ○    | TBD          |
| HTTPクライアント | httpパッケージを使用してHTTPリクエストを行う。     | ○    | TBD          |
| ロギング       | loggerパッケージを使用してログを出力する。       | -    | -            |
| エラー（例外）    | TBD       | ○    | TBD          |
| 集約例外ハンドリング | （仮）Flutter自身がトリガするコールバックで発生さした例外はFlutterError.onErrorで、それ以外の例外はPlatformDispatcher.instance.onErrorでハンドリングするための汎用的なAPIを提供する。  | ○    | TBD          |
| メッセージ管理・国際化 | flutter_localizationsを使用して日本語対応したメッセージを管理する。<br>intlパッケージを使用し日本の日付フォーマットに対応する。  | -    | -          |
| DI          | Riverpodを使用して依存性注入を行う。 | -    | -            |
