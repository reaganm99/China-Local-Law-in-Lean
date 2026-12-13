import Std

/- 《邢台市快递业发展促进条例》
邢台市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市快递业发展促进条例»

/- 原文
第十六条　快件出现外包装明显破损、重量与寄递详情单记载明显不符等情况的，智能快件箱使用企业不得使用智能快件箱投递。
寄递详情单注明快件内件物品为生鲜产品、贵重物品的，智能快件箱使用企业不得使用智能快件箱投递，与寄件人另有约定的除外。
-/

/- 条文列举情形的智能快件箱投递限制。明显破损或重量明显不符单独触发禁止，另行约定的例外适用于寄递详情单注明生鲜或贵重的情形 -/
def lockerDeliveryProhibited
    (visibleDamage clearWeightMismatch listedFresh listedValuable senderAgreement : Bool) :
    Bool :=
  visibleDamage || clearWeightMismatch ||
    ((listedFresh || listedValuable) && !senderAgreement)

theorem agreement_retains_damage_and_weight_restrictions
    (damage mismatch fresh valuable : Bool) :
    lockerDeliveryProhibited damage mismatch fresh valuable true = (damage || mismatch) := by
  simp [lockerDeliveryProhibited]

example : lockerDeliveryProhibited false true true false true = true := by decide
example : lockerDeliveryProhibited false false true true true = false := by decide
example : lockerDeliveryProhibited false false false true false = true := by decide

/- 原文
第二十四条　邮政管理部门根据履行监督管理职责的需要，可以要求快递企业报告企业有关经营、服务质量和从业人员权益保护等情况，快递企业应当如实报告，不得隐匿、销毁、转移原始资料。
-/

/- 监管报告要求及快递企业履行。邮政管理部门因履职需要可要求报告，快递企业应如实报告并不得隐匿、销毁或转移原始资料 -/
def compliesWithRequiredReport
    (oversightNeed requested truthful concealed destroyed transferred : Bool) : Bool :=
  !(oversightNeed && requested) || (truthful && !(concealed || destroyed || transferred))

theorem truthful_report_still_requires_preserving_originals
    (concealed destroyed transferred : Bool) :
    compliesWithRequiredReport true true true concealed destroyed transferred =
      !(concealed || destroyed || transferred) := by
  simp [compliesWithRequiredReport]

example : compliesWithRequiredReport true true true false false false = true := by decide
example : compliesWithRequiredReport true true true false false true = false := by decide
example : compliesWithRequiredReport true true false false false false = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市快递业发展促进条例»
