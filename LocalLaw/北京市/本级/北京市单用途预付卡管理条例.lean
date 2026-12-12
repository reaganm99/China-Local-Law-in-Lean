import Std

/-
《北京市单用途预付卡管理条例》 · 2021年11月26日通过，2022年6月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
-/

namespace LocalLaw.«北京市».«北京市单用途预付卡管理条例»

/- 原文 · 第十六条
第十六条　消费者自购买预付卡之日起七日内未兑付商品或者服务的，有权要求经营者退卡，经营者应当自消费者要求退卡之日起五日内一次性全额退回预收款；消费者因购买预付卡获得的赠品或者赠送的服务，应当退回或者支付合理的价款。
-/

/-- 第十六条。以已适用本条且消费者已要求退卡为前提。金额使用同一货币单位，
退款天数从退卡请求起算。赠品、赠送服务的处理不在本模型范围内。 -/
def coolingOffRefundComplies
    (elapsedDays advancePaid refunded : Nat) (inOnePayment : Prop) : Prop :=
  elapsedDays ≤ 5 ∧ refunded = advancePaid ∧ inOnePayment

theorem coolingOffRefundDeadline (elapsedDays advancePaid : Nat) :
    coolingOffRefundComplies elapsedDays advancePaid advancePaid True ↔ elapsedDays ≤ 5 := by
  simp [coolingOffRefundComplies]

example : coolingOffRefundComplies 5 100 100 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 6 100 100 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 5 100 99 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 5 100 100 False := by unfold coolingOffRefundComplies; decide

/- 原文 · 第十七条第一款、第二款（节选）
第十七条　符合下列情形之一，消费者要求退款的，经营者应当按照约定期限一次性退回预收款余额；没有约定或者约定不明确的，应当自消费者提出退款要求之日起十五日内退回：

（一）经营者未按照约定提供商品或者服务的；

（二）双方协商一致的；

（三）法律规定可以解除合同的其他情形。

余额不足以兑付单次最低消费项目的，依照本条前款规定处理。
-/

/- 请求退款与四项退款条件均由外部认定。none 表示没有约定期限或约定不明，
some 表示已经确定可适用的约定期限。结果表示一次性退回余额的期限。 -/
def balanceRefundDeadline (requested failedToProvide agreedToRefund
    otherGroundForTermination belowMinimumPurchase : Bool)
    (agreedDays : Option Nat) : Option Nat :=
  if requested &&
      (failedToProvide || agreedToRefund || otherGroundForTermination || belowMinimumPurchase)
  then some (agreedDays.getD 15)
  else none

theorem defaultRefundDeadline
    (failedToProvide agreedToRefund otherGroundForTermination belowMinimumPurchase : Bool) :
    balanceRefundDeadline true failedToProvide agreedToRefund otherGroundForTermination
      belowMinimumPurchase none = some 15 ↔
      (failedToProvide || agreedToRefund || otherGroundForTermination || belowMinimumPurchase) =
        true := by
  cases failedToProvide <;> cases agreedToRefund <;>
    cases otherGroundForTermination <;> cases belowMinimumPurchase <;> decide

example : balanceRefundDeadline true false false false true none = some 15 := by decide
example : balanceRefundDeadline true true false false false (some 20) = some 20 := by decide
example : balanceRefundDeadline true false false false false none = none := by decide
example : balanceRefundDeadline false true false false false none = none := by decide

/- 原文 · 第二十五条
第二十五条　消费者向有关行业主管部门或者执法部门投诉的，有关部门应当自收到投诉之日起七个工作日内予以处理，并将处理结果告知消费者。
-/

/-- 收到消费者投诉后，工作日数由外部日历计算。工作日期限针对处理行为。 -/
def complaintHandlingComplies (elapsedWorkdays : Nat) (resultNotified : Prop) : Prop :=
  elapsedWorkdays ≤ 7 ∧ resultNotified

theorem complaintProcessingDeadline (elapsedWorkdays : Nat) :
    complaintHandlingComplies elapsedWorkdays True ↔ elapsedWorkdays ≤ 7 := by
  simp [complaintHandlingComplies]

example : complaintHandlingComplies 7 True := by unfold complaintHandlingComplies; decide
example : ¬ complaintHandlingComplies 8 True := by unfold complaintHandlingComplies; decide
example : ¬ complaintHandlingComplies 7 False := by unfold complaintHandlingComplies; decide

/- 原文 · 第二十八条
第二十八条　经营者违反本条例第十一条规定发行预付卡或者为消费者办理续卡的，责令立即停止发卡、续卡，处两万元以上十万元以下罚款；情节严重的，责令停业。
-/

/-- 以已认定违反第十一条规定发卡或续卡为前提，罚款金额以人民币元计。 -/
def article28FineInRange (yuan : Nat) : Prop :=
  20000 ≤ yuan ∧ yuan ≤ 100000

theorem article28FineOffset (yuan : Nat) :
    article28FineInRange yuan ↔ ∃ offset ≤ 80000, yuan = 20000 + offset := by
  unfold article28FineInRange
  constructor
  · intro ⟨lower, upper⟩
    exact ⟨yuan - 20000, by omega, by omega⟩
  · rintro ⟨offset, bound, rfl⟩
    omega

example : article28FineInRange 20000 := by unfold article28FineInRange; decide
example : article28FineInRange 100000 := by unfold article28FineInRange; decide
example : ¬ article28FineInRange 19999 := by unfold article28FineInRange; decide
example : ¬ article28FineInRange 100001 := by unfold article28FineInRange; decide

end LocalLaw.«北京市».«北京市单用途预付卡管理条例»
