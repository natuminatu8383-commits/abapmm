# 購買依頼アプリ（SAP RAP / Fiori Elements）

社員が購入したい物品・サービスを依頼し、上長が承認・差戻しを行う購買依頼アプリです。
SAP S/4HANA のアドオン開発で標準となっている **ABAP RESTful Application Programming Model（RAP）** と **SAP Fiori Elements** で構築しています。

> 学習用の個人プロジェクトです。データはすべて架空のもので、実在の企業・案件の情報は含みません。

## 主な機能

| No | 機能 | RAPでの実装 | 状況 |
| --- | --- | --- | --- |
| F01 | 購買依頼の一覧・照会・登録・更新・削除（ヘッダ＋明細） | managed BO、Composition | 未着手 |
| F02 | 金額の自動計算（明細金額＝数量×単価、ヘッダ合計） | Determination | 未着手 |
| F03 | 入力チェック（数量・単価・希望納期など） | Validation | 未着手 |
| F04 | 品目・仕入先の選択リスト | Value Help | 未着手 |
| F05 | 申請 | Action | 未着手 |
| F06 | 承認・差戻し（差戻し時はコメント必須） | Action（パラメータ付き） | 未着手 |
| F07 | 承認区分の判定（合計10万円以上は部長承認） | Determination | 未着手 |
| F08 | 下書き保存 | Draft | 未着手 |
| F09 | 単体テスト | ABAP Unit | 未着手 |

## 業務の流れ

```
下書き（D） --申請--> 申請中（S） --承認--> 承認済み（A）
                         |
                         +--差戻し--> 差戻し（R） --修正・再申請--> 申請中（S）
```

## 使用技術

- SAP BTP ABAP Environment（トライアル）
- ABAP Cloud、CDS ビュー
- RAP（managed、Draft 対応）
- OData V4
- SAP Fiori Elements（List Report / Object Page）
- ABAP Unit
- abapGit（ソース管理）
- 開発ツール：Eclipse + ABAP Development Tools（ADT）

## データモデル

| テーブル | 内容 |
| --- | --- |
| ZPRQ_HDR | 購買依頼ヘッダ（依頼者、依頼日、希望納期、合計金額、ステータスなど） |
| ZPRQ_ITM | 購買依頼明細（品目、数量、単位、単価、金額、仕入先） |
| ZPRQ_MAT | 品目マスタ |
| ZPRQ_SUP | 仕入先マスタ |

ヘッダをルート、明細を子とする親子構造（Composition）です。

## 主なオブジェクト

| 種類 | オブジェクト名 |
| --- | --- |
| CDS ビュー（データモデル） | ZR_PRQ_HDR、ZR_PRQ_ITM |
| CDS ビュー（投影） | ZC_PRQ_HDR、ZC_PRQ_ITM |
| CDS ビュー（選択リスト） | ZI_PRQ_MAT_VH、ZI_PRQ_SUP_VH |
| Behavior Definition | ZR_PRQ_HDR、ZC_PRQ_HDR |
| Behavior Pool | ZBP_R_PRQ_HDR |
| Service Definition / Binding | ZUI_PRQ / ZUI_PRQ_O4 |
| メッセージクラス | ZPRQ_MSG |
| テストクラス | ZTC_PRQ_HDR |

※ トライアル環境は他の利用者と共有のため、実際のオブジェクト名には末尾に個人識別子を付けています。

## 動かし方

1. SAP BTP のトライアルで ABAP 環境を用意し、Eclipse（ADT）から接続する
2. パッケージを作成し、abapGit でこのリポジトリを取り込む（Pull）
3. すべてのオブジェクトを有効化する
4. データ投入クラス `ZCL_PRQ_DATA_GEN` を実行し、マスタの初期データを登録する
5. Service Binding `ZUI_PRQ_O4` を公開し、プレビューから Fiori Elements の画面を開く

## ドキュメント

- 基本設計書：（リンクを記載）

## 進捗

- [x] 基本設計
- [ ] 開発環境の準備
- [ ] F01：一覧・詳細画面の表示
- [ ] F02・F03：金額計算・入力チェック
- [ ] F04〜F07：選択リスト・申請・承認
- [ ] F08・F09：下書き保存・単体テスト
