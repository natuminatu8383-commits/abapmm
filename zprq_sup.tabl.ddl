@EndUserText.label : '仕入先マスタ（購買依頼アプリ用）'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zprq_sup {

  key client      : abap.clnt not null;
  key supplier_id : abap.char(10) not null;
  supplier_name   : abap.char(40);
  phone           : abap.char(20);
  email           : abap.char(80);

}
