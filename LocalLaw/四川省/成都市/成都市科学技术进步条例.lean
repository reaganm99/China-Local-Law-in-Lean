import Std

/- 《成都市科学技术进步条例》
成都市人民代表大会常务委员会 · 索引公布日 2017-08-04，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
-/

namespace LocalLaw.«四川省».«成都市».«成都市科学技术进步条例»

/- 原文
第四十六条　鼓励军工单位和有条件的企事业单位开展多种形式的合作，承接国防科技和武器装备科研生产任务，转化军民两用科技成果，拓展军民融合的深度和范围，推动军民技术融合、产品融合、资本融合和人才融合。
-/

/- 科研合作鼓励的主体范围。鼓励所列单位开展合作及科技成果转化 -/
def scienceCooperationEncouraged (coveredInstitution eligibleEnterprise cooperation : Bool) : Bool :=
  cooperation && (coveredInstitution || eligibleEnterprise)

theorem scienceCooperationEligibility :
    scienceCooperationEncouraged false true true = true := by decide

example : scienceCooperationEncouraged true false true = true := by decide
example : scienceCooperationEncouraged false false true = false := by decide

/- 原文
第五十五条　科学技术人员在科学技术计划论证、项目申报、奖励评审等工作中弄虚作假、徇私舞弊，其论证、申报、评审结果无效，由有关主管部门记入诚信档案，自该行为被记入诚信档案之日起五年内取消直接责任人员申报科学技术项目或者奖励奖项的资格。
-/

/- 科研失信结果无效与资格取消。有列举科研失信行为结果无效，记入档案后五年内直接责任人不得申报项目或奖励 -/
def researchOutcomeInvalid (coveredReview fraudOrFavoritism : Bool) : Bool :=
  coveredReview && fraudOrFavoritism

def scienceApplicationBar (loggedMisconduct directlyResponsible : Bool) (wholeYearsElapsed : Nat) : Bool :=
  loggedMisconduct && directlyResponsible && decide (wholeYearsElapsed < 5)

theorem scienceMisconductTimeBoundary :
    scienceApplicationBar true true 4 = true ∧ scienceApplicationBar true true 5 = false := by decide

example : researchOutcomeInvalid true true = true := by decide
example : scienceApplicationBar true false 2 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市科学技术进步条例»
