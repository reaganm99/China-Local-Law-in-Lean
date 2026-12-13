import Std

/- 《保定市促进先进制造业发展若干规定》
保定市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2023-12-12
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
-/

namespace LocalLaw.«河北省».«保定市».«保定市促进先进制造业发展若干规定»

/- 原文
第二十三条　市、县级人民政府制定对先进制造业企业利益、权利义务、正常生产经营有重大影响的政策，应当事先征求相关企业的意见，对可能增加企业成本、影响企业正常生产经营的政策调整，应当合理设置缓冲过渡期。
对国家和省“免申即享”的惠企政策，市、县级人民政府相关部门应当及时、准确直达企业。
-/

/- 第一款。市、县级政府制定重大影响政策时事先征求相关企业意见，风险同时涉及成本和正常经营的政策调整应设合理过渡期 -/
def policySafeguards (majorImpact isAdjustment mayIncreaseCosts mayAffectOperations : Bool) :
    Bool × Bool :=
  (majorImpact, isAdjustment && mayIncreaseCosts && mayAffectOperations)

theorem majorRiskyPolicyRequiresBothSafeguards :
    policySafeguards true true true true = (true, true) := by decide

example : policySafeguards true false true true = (true, false) := by decide
example : policySafeguards false true true true = (false, true) := by decide
example : policySafeguards true true true false = (true, false) := by decide

/- 原文
第二十五条　市、县级人民政府、部门及其工作人员在先进制造业促进工作中因先行先试，未达到预期效果，但符合法律、法规以及国家和省的政策规定、未牟取不正当利益、未损害公共利益和他人合法权益等情形的，可以依法从轻、减轻或者免除责任。
高等学校、科研机构、国有企业、事业单位在先进制造业促进工作中，未达到预期效果或者因成果转化后续价值发生变化造成损失，其负责人已经履行应尽职责、未牟取不正当利益的，负责人不承担相关责任。
-/

/- 第一款。先行先试未达预期时，合规、无不正当获益且未损害公共利益与他人合法权益等条件可支持依法从轻、减轻或免除责任 -/
def listedPilotConditions (pilot unmetExpectations compliant improperGain publicHarm rightsHarm : Bool) :
    Bool :=
  pilot && unmetExpectations && compliant && !improperGain && !publicHarm && !rightsHarm

theorem improperGainBarsPilotEligibility
    (pilot unmetExpectations compliant publicHarm rightsHarm : Bool) :
    listedPilotConditions pilot unmetExpectations compliant true publicHarm rightsHarm = false := by
  simp [listedPilotConditions]

example : listedPilotConditions true true true false false false = true := by decide
example : listedPilotConditions true true true false false true = false := by decide

end LocalLaw.«河北省».«保定市».«保定市促进先进制造业发展若干规定»
