import Std

/- 《昌吉回族自治州全域旅游促进条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2021-04-30，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州全域旅游促进条例»

/- 原文
第十四条　自治州、县（市）人民政府和园区管理机构应当建立规划督查、评估机制，依照法定程序，委托第三方对全域旅游发展规划的实施情况每两年进行一次评估，评估结果报告本级人大常委会。
-/

/- 受委托的规划实施评估及报告。法定程序下委托第三方，每两年评估一次，结果报本级人大常委会。 -/
def periodicPlanReview
    (years : Nat) (statutoryProcess thirdParty reportedToStandingCommittee : Bool) : Bool :=
  (years == 2) && statutoryProcess && thirdParty && reportedToStandingCommittee

theorem wrongIntervalFailsReview (years : Nat) (procedure thirdParty reported : Bool)
    (h : years ≠ 2) : periodicPlanReview years procedure thirdParty reported = false := by
  simp [periodicPlanReview, h]

example : periodicPlanReview 2 true true true = true := by decide
example : periodicPlanReview 2 true false true = false := by decide

/- 原文
第三十五条　国有景区（点）门票价格实行政府定价和指导价。景区（点）应当在醒目位置公布门票价格。鼓励实行门票抵值景区（点）内区域消费、淡季免费开放。
景区（点）内不得设置另行收取门票的游览场所和区域。
-/

/- 门票价格公布、另行收费与国有景区价格管理。景区须醒目公布门票价格，不得设另收门票的游览区域；国有景区还适用政府定价和指导价制度。 -/
def ticketRequirements
    (publiclyVisible separateTicketArea stateOwned governmentPricingRegime : Bool) : Bool :=
  publiclyVisible && !separateTicketArea && (!stateOwned || governmentPricingRegime)

theorem separateTicketAreaFails (stateOwned governmentPricingRegime : Bool) :
    ticketRequirements true true stateOwned governmentPricingRegime = false := by
  simp [ticketRequirements]

example : ticketRequirements true false true true = true := by decide
example : ticketRequirements true false true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州全域旅游促进条例»
