@EndUserText.label : '購買依頼ヘッダ'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zprq_hdr {

  key client            : abap.clnt not null;
  key pr_uuid           : sysuuid_x16 not null;
  pr_id                 : abap.char(10);
  requester             : abap.char(12);
  department            : abap.char(20);
  request_date          : abap.dats;
  delivery_date         : abap.dats;
  reason                : abap.char(255);
  @Semantics.amount.currencyCode : 'zprq_hdr.currency'
  total_amount          : abap.curr(15,2);
  currency              : abap.cuky;
  approval_level        : abap.char(1);
  status                : abap.char(1);
  reject_comment        : abap.char(255);
  created_by            : abp_creation_user;
  created_at            : abp_creation_tstmpl;
  last_changed_by       : abp_locinst_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;

}
