@EndUserText.label : '購買依頼明細'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zprq_itm {

  key client            : abap.clnt not null;
  key item_uuid         : sysuuid_x16 not null;
  pr_uuid               : sysuuid_x16;
  item_no               : abap.numc(5);
  material_id           : abap.char(10);
  @Semantics.quantity.unitOfMeasure : 'zprq_itm.unit'
  quantity              : abap.quan(13,3);
  unit                  : abap.unit(3);
  @Semantics.amount.currencyCode : 'zprq_itm.currency'
  unit_price            : abap.curr(15,2);
  @Semantics.amount.currencyCode : 'zprq_itm.currency'
  amount                : abap.curr(15,2);
  currency              : abap.cuky;
  supplier_id           : abap.char(10);
  local_last_changed_at : abp_locinst_lastchange_tstmpl;

}
