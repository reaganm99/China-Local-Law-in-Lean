import Std

/- 《杭州市国有土地上房屋征收与补偿条例》
杭州市人民代表大会常务委员会 · 索引公布日 2022-06-06，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市国有土地上房屋征收与补偿条例»

/- 原文
第二十一条　市和区、县（市）人民政府作出房屋征收决定前，征收补偿费用应当足额到位、专户存储、专款专用。用于产权调换房屋的价值可以折算为补偿费用，具体办法由市人民政府规定。
-/

/- 征收决定前的补偿费用。足额到位、专户存储、专款专用须同时符合 -/
def article21Funding (fullyAvailable separateAccount dedicatedUse : Bool) : Bool :=
  fullyAvailable && separateAccount && dedicatedUse

theorem article21_shortfall_fails (separateAccount dedicatedUse : Bool) :
    article21Funding false separateAccount dedicatedUse = false := rfl

example : article21Funding true true true = true := by decide
example : article21Funding true true false = false := by decide

/- 原文
第三十五条　房屋征收部门提供周转用房的，不支付临时安置费；超过过渡期限未交付用于产权调换房屋的，除继续提供周转用房外，还应当自逾期之月起按照市和县（市）人民政府公布的最新标准支付临时安置费，房屋征收部门在过渡期限内已经按照补偿协议提供用于产权调换房屋但是因被征收人原因未能完成交付的除外。
房屋征收部门交付用于产权调换房屋的，被征收人应当自交付后六个月内腾退周转用房。
-/

/- 周转用房逾期交付的临时安置费。提供周转用房且超过过渡期限未完成交付时，自逾期之月按最新标准支付，期限内依约提供而因被征收人原因未能完成交付的除外 -/
def article35LateFee
    (turnoverHousing overdueUndelivered providedAsAgreedInTime recipientCause : Bool) : Bool :=
  turnoverHousing && overdueUndelivered && !(providedAsAgreedInTime && recipientCause)

theorem article35_recipient_exception (turnoverHousing overdueUndelivered : Bool) :
    article35LateFee turnoverHousing overdueUndelivered true true = false := by
  cases turnoverHousing <;> cases overdueUndelivered <;> rfl

example : article35LateFee true true false true = true := by decide
example : article35LateFee true false false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市国有土地上房屋征收与补偿条例»
