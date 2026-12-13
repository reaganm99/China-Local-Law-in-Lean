import Std

/- 《保定国家高新技术产业开发区条例》
保定市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
-/

namespace LocalLaw.«河北省».«保定市».«保定国家高新技术产业开发区条例»

/- 原文
第十五条　高新区出让国有土地使用权的各项收入，除国家另有规定外，应当作为高新区产业发展和基础设施建设资金，实行专项管理。
-/

/- 出让收入用途和管理。高新区国有土地使用权出让收入在国家无另行规定时，用于产业发展和基础设施建设并实行专项管理 -/
def landRevenueRule (isZoneStateLandRevenue nationalException : Bool) : Bool :=
  isZoneStateLandRevenue && !nationalException

theorem landRevenueRuleApplies :
    landRevenueRule true false = true ∧ landRevenueRule true true = false := by
  decide

example : landRevenueRule true false = true := by decide
example : landRevenueRule true true = false := by decide
example : landRevenueRule false false = false := by decide

/- 原文
第三十七条　高新区应当建立创新容错机制，对改革创新、先行先试未取得预期效果但符合程序规定、勤勉尽责、未谋取私利等情形的，可以依法从轻、减轻或者免除责任。
-/

/- 创新容错列举情形。以改革创新或先行先试未达预期且程序合规、勤勉尽责、未谋取私利为例，依法可以从轻、减轻或免除责任 -/
def listedToleranceCase (reformOrPilot missedOutcome complied diligent noPrivateGain : Bool) :
    Bool :=
  reformOrPilot && missedOutcome && complied && diligent && noPrivateGain

theorem listedToleranceSufficient :
    listedToleranceCase true true true true true = true := by
  decide

example : listedToleranceCase true true true true true = true := by decide
example : listedToleranceCase true true false true true = false := by decide
example : listedToleranceCase true true true true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定国家高新技术产业开发区条例»
