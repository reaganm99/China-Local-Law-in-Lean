import Std

/- 《宁波市国土空间规划条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-06-11，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市国土空间规划条例»

/- 原文
第二十条　本市建立国土空间规划动态监测评估预警制度。
国土空间规划的组织编制机关，应当组织有关部门和专家对国土空间规划的实施情况进行动态监测和定期评估，对违反国土空间用途管制的行为及时予以预警。监测工作每年开展一次，评估工作每五年开展一次。
-/

/- 国土空间规划动态监测和定期评估的最低频次。每年开展一次监测，每五年开展一次评估。按各自规定期间内的开展次数表示。 -/
def meetsPlanningReviewFrequency (annualMonitoring fiveYearEvaluation : Nat) : Bool :=
  decide (1 ≤ annualMonitoring ∧ 1 ≤ fiveYearEvaluation)

theorem monitoringTwiceAndEvaluationOnce : meetsPlanningReviewFrequency 2 1 = true := by decide

example : meetsPlanningReviewFrequency 1 1 = true := by decide
example : meetsPlanningReviewFrequency 1 0 = false := by decide
example : meetsPlanningReviewFrequency 0 1 = false := by decide

/- 原文
第二十六条　城镇开发边界内应当优化建设用地功能结构，推进存量建设用地更新改造，对闲置低效用地再开发，实现建设用地集约高效利用。
在城镇开发边界外不得进行城镇集中建设，不得设立各类开发区。
-/

/- 城镇开发边界外的城镇集中建设及开发区限制。在城镇开发边界外，不得进行城镇集中建设或者设立各类开发区。 -/
def triggersOutsideBoundaryProhibition
    (outside concentratedUrbanConstruction establishesDevelopmentZone : Bool) : Bool :=
  outside && (concentratedUrbanConstruction || establishesDevelopmentZone)

theorem outsideDevelopmentZoneIsProhibited :
    triggersOutsideBoundaryProhibition true false true = true := by decide

example : triggersOutsideBoundaryProhibition true true false = true := by decide
example : triggersOutsideBoundaryProhibition true false false = false := by decide
example : triggersOutsideBoundaryProhibition false true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市国土空间规划条例»
