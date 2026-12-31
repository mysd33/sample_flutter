# FlutterのサンプルAP

> [!WARNING]
> 現在、作成中です。

## 1. 概要

- Flutterを使ったスマホアプリのサンプルです。

- このサンプルAPでは、[Spring Boot + Thymeleaf + BootstrapのサンプルAP](https://github.com/mysd33/sample-bff/)と同じ画面を作成して、比較してFlutterの実装方法を理解できるようにしてみようと思います。 

- Flutterの推奨のアーキテクチャである、[MVVM(Model-View-ViewModel)パターン](https://docs.flutter.dev/app-architecture/guide)を採用した実装とします。


- TBD: アーキテクチャ概要図


## 2. 画面一覧

* 作成している画面は以下の通り。

| 画面名             | 説明                                                                                  | 画面イメージ                   |
|--------------------|---------------------------------------------------------------------------------------|--------------------------------|
| ログイン画面       | トップページの画面で、ユーザがログインするための画面。                                | TBD |
| メニュー画面       | メニュー画面。ログインユーザのロールによって管理者メニューの表示有無が切り替わる。    | TBD |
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

- Android StudioのDevice Managerを使用して、エミュレータを起動する。

![Device Manager](docs/img/device_manager.jpg)

- 起動したAndroidエミュレータを選択し、main.dartを実行する。

![アプリケーション起動](docs/img/application_launch.jpg)


## 5. 事前準備

- Flutterの開発環境を整備する必要がある

### 5.1. Amazon Correttoのインストール

- [Amazon Corretto](https://aws.amazon.com/jp/corretto)のインストーラをダウンロードしてインストールする。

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

- Android Studioの「SDK Manager」からAndroid SDKをインストールする。

- Android Studioの「Plugins」からFlutterプラグインをインストールする。


### 5.4. Flutterのインストール

- 当該リポジトリをクローンし、クローンしたディレクトリに移動し、fvmを使用してFlutterをインストールする。

```sh
git clone <リポジトリのURL>
cd sample_flutter
fvm install
```

- Android Studioの「File」メニューから「Settings」を開き、「Languages & Frameworks」→「Flutter」を選択し、Flutter SDKのパスをfvmでインストールしたものに設定する。
    - (例) `C:\Users\{ユーザ名}\fvm\versions\3.50.1`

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

- Android Studioのセットアップが完了したら、ターミナルを開き、以下のコマンドを実行してFlutterの環境が正しく整備されているか確認し、FlutterやAndroid toolchain関連で不足のツールがあればインストールする。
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

```sh
fvm flutter pub get
```

#### 5.7.1. （参考）追加したライブラリ

- TBD


## 6. ソフトウェアフレームワーク

> [!WARNING]
> 現在、作成中です。

| 機能         | 機能概要と実現方式 | 拡張実装 | 拡張実装の格納モジュール |
|------------|-----------|------|--------------|
| ページ生成      | TBD       | -    | -            |
| 入力チェック     | TBD       | ○    | TBD          |
| 画面遷移制御     | TBD       | -    | -            |
| HTTPクライアント | TBD       | ○    | TBD          |
| ロギング       | TBD       | -    | -            |
| エラー（例外）    | TBD       | ○    | TBD          |
| 集約例外ハンドリング | TBD       | ○    | TBD          |
| メッセージ管理    | TBD       | ○    | TBD          |
