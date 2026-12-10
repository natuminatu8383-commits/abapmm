# 購買依頼アプリ（RAP）ソース

基本設計書の3章（テーブル定義）と7.1（作成するオブジェクト）にもとづくソースです。
※ SAP BTPトライアル環境の停止中に作成したため、未検証です（環境の復旧後に有効化して確認する）。

## 含まれるもの（2週目：F01の一部）

| 種類 | オブジェクト | ファイル |
|---|---|---|
| テーブル | ZPRQ_HDR（購買依頼ヘッダ） | tables/zprq_hdr.tabl.ddl |
| テーブル | ZPRQ_ITM（購買依頼明細） | tables/zprq_itm.tabl.ddl |
| テーブル | ZPRQ_MAT（品目マスタ） | tables/zprq_mat.tabl.ddl |
| テーブル | ZPRQ_SUP（仕入先マスタ） | tables/zprq_sup.tabl.ddl |
| CDSビュー（データモデル） | ZR_PRQ_HDR（ルート） | cds/zr_prq_hdr.ddls.asddls |
| CDSビュー（データモデル） | ZR_PRQ_ITM（子） | cds/zr_prq_itm.ddls.asddls |

## 環境で有効化するときの手順（ADT）

1. パッケージ ZPRQ を作成する
2. テーブル4つを「Database Table」として作成し、ファイルの内容を貼り付けて有効化する
3. CDSビュー2つを「Data Definition」として作成し、内容を貼り付ける
4. ZR_PRQ_HDR と ZR_PRQ_ITM はお互いを参照しているため、2つを選択してまとめて有効化する（Activate All）

## 今後追加するもの

- CDSビュー（投影）ZC_PRQ_HDR／ZC_PRQ_ITM
- Behavior Definition、Metadata Extension、Service Definition
- マスタの初期データ投入クラス ZCL_PRQ_DATA_GEN
- 品目名・仕入先名を表示するための関連（選択リスト用CDS ZI_PRQ_MAT_VH／ZI_PRQ_SUP_VH を作成する週に追加）
