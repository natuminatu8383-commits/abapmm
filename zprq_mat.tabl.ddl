@EndUserText.label : '品目マスタ（購買依頼アプリ用）'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zprq_mat {

  key client     : abap.clnt not null;
  key material_id : abap.char(10) not null;
  material_name  : abap.char(40);
  unit           : abap.unit(3);
  @Semantics.amount.currencyCode : 'zprq_mat.currency'
  standard_price : abap.curr(15,2);
  currency       : abap.cuky;

}
