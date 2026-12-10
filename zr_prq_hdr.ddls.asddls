@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: '購買依頼ヘッダ（データモデル）'
define root view entity ZR_PRQ_HDR
  as select from zprq_hdr
  composition [0..*] of ZR_PRQ_ITM as _Item
{
  key pr_uuid               as PrUuid,
      pr_id                 as PrId,
      requester             as Requester,
      department            as Department,
      request_date          as RequestDate,
      delivery_date         as DeliveryDate,
      reason                as Reason,
      @Semantics.amount.currencyCode: 'Currency'
      total_amount          as TotalAmount,
      currency              as Currency,
      approval_level        as ApprovalLevel,
      status                as Status,
      reject_comment        as RejectComment,

      /* 管理項目（RAPが自動で設定する） */
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,

      /* 関連 */
      _Item
}
