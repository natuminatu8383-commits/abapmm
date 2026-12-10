@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '購買依頼明細（データモデル）'
define view entity ZR_PRQ_ITM
  as select from zprq_itm
  association to parent ZR_PRQ_HDR as _Header on $projection.PrUuid = _Header.PrUuid
{
  key item_uuid             as ItemUuid,
      pr_uuid               as PrUuid,
      item_no               as ItemNo,
      material_id           as MaterialId,
      @Semantics.quantity.unitOfMeasure: 'Unit'
      quantity              as Quantity,
      unit                  as Unit,
      @Semantics.amount.currencyCode: 'Currency'
      unit_price            as UnitPrice,
      @Semantics.amount.currencyCode: 'Currency'
      amount                as Amount,
      currency              as Currency,
      supplier_id           as SupplierId,

      /* 管理項目（ETag用） */
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      /* 関連 */
      _Header
}
