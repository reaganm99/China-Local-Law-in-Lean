import Std

/- 《南京市邮政条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-08-11，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
-/

namespace LocalLaw.«江苏省».«南京市».«南京市邮政条例»

/- 原文
第二十五条　经营快递业务的企业使用智能快件箱等自助服务设备提供投递服务的，应当事先征得收件人同意，并以适当方式告知收件人提取方式，查询、咨询和投诉渠道等相关信息，并按照收寄时向寄件人承诺的服务时限完成投递。快件投递至智能快件箱等自助服务设备，视为一次投递。
-/

/- 使用智能快件箱投递。设备投递须具备事先同意、适当告知和承诺时限内完成三个条件。 -/
def deviceDeliveryComplies (priorConsent informed onTime : Bool) : Bool :=
  priorConsent && informed && onTime

theorem device_delivery_requires_prior_consent {consent informed onTime : Bool}
    (h : deviceDeliveryComplies consent informed onTime = true) :
    consent = true ∧ informed = true ∧ onTime = true := by
  cases consent <;> cases informed <;> cases onTime <;>
    simp_all [deviceDeliveryComplies]

example : deviceDeliveryComplies true true true = true := by decide
example : deviceDeliveryComplies false true true = false := by decide

/- 原文
第二十六条　因收件人或者代收人原因，经两次免费投递后尚未投交的快件，收件人仍需投递的，经营快递业务的企业可以收取额外费用，但应当事先告知收件人收费标准。
-/

/- 再次投递的额外费用。因收件人或代收人原因，两次免费投递后仍未投交，收件人仍需投递，并已事先告知收费标准时，可以收费。 -/
def extraFeeAllowed (attempts : Nat)
    (recipientCause undelivered requestedAgain feeNotified : Bool) : Prop :=
  2 ≤ attempts ∧ recipientCause = true ∧ undelivered = true ∧
    requestedAgain = true ∧ feeNotified = true

theorem fewer_than_two_attempts_preclude_fee {attempts : Nat}
    {cause undelivered requested notified : Bool} (h : attempts < 2) :
    ¬ extraFeeAllowed attempts cause undelivered requested notified := by
  intro allowed
  exact (Nat.not_le_of_lt h) allowed.1

example : extraFeeAllowed 2 true true true true := by
  unfold extraFeeAllowed
  decide
example : ¬ extraFeeAllowed 1 true true true true := by
  unfold extraFeeAllowed
  decide

end LocalLaw.«江苏省».«南京市».«南京市邮政条例»
