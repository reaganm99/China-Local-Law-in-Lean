import Std

/- 《沧州市快递条例》
沧州市人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市快递条例»

/- 原文
第七条　快递机动车辆属于民生保障车辆。
经市邮政管理部门统一编号和标识的快递机动车辆，由公安机关交通管理部门颁发通行证，允许其在重污染天气应急响应时，不受车号限行限制。
市邮政管理部门应当会同市公安机关交通管理部门和市交通运输管理部门加强对专用电动三轮车等各类快递服务车辆的管理，并制定管理办法。
-/

/- 快递机动车辆在重污染天气应急响应时的车号限行豁免。经市邮政管理部门统一编号和标识，由公安机关交通管理部门颁发通行证后，适用应急响应期间的车号限行豁免 -/
def deliveryNumberRestrictionExemption (expressMotorVehicle numbered marked permitted responseActive : Bool) : Bool :=
  expressMotorVehicle && numbered && marked && permitted && responseActive

theorem permitRequiredDuringResponse :
    deliveryNumberRestrictionExemption true true true false true = false := by
  decide

example : deliveryNumberRestrictionExemption true true true true true = true := by decide
example : deliveryNumberRestrictionExemption true true false true true = false := by decide

/- 原文
第十五条　快递企业按照服务时限和投递范围实行两次免费投递。因企业内部误收投递范围以外的快件所产生的转投费用，不得由寄件人或者收件人承担。
因收件人或者代收人原因，经两次免费投递后尚未投交的快件，收件人仍需投递的，快递企业可以额外收取投递费用，但应当事先告知收件人收费标准。
-/

/- 两次免费投递后向收件人额外收取投递费用。因收件人或者代收人原因，两次免费投递后仍未投交，收件人仍需投递且事先告知收费标准时，企业可以额外收取投递费用 -/
def eligibleForExtraDeliveryFee (freeAttempts : Nat)
    (recipientCause agentCause undelivered stillRequested feeDisclosed : Bool) : Bool :=
  decide (2 ≤ freeAttempts) && (recipientCause || agentCause) &&
    undelivered && stillRequested && feeDisclosed

theorem completedDeliveryBarsExtraFee (freeAttempts : Nat) (recipientCause agentCause : Bool) :
    eligibleForExtraDeliveryFee freeAttempts recipientCause agentCause false true true = false := by
  simp [eligibleForExtraDeliveryFee]

example : eligibleForExtraDeliveryFee 2 false true true true true = true := by decide
example : eligibleForExtraDeliveryFee 2 true false true true false = false := by decide
example : eligibleForExtraDeliveryFee 1 true false true true true = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市快递条例»
