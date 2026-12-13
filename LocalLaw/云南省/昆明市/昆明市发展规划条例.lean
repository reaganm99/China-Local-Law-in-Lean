import Std

/- 《昆明市发展规划条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d7dc3d16d3
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市发展规划条例»

/- 原文
第九条　区域发展规划以跨行政区的特定区域国民经济和社会发展为编制对象，是该区域国民经济和社会发展的全面部署和总体安排，是编制该区域年度计划、各类专项发展规划的依据。
-/

/- 区域发展规划的跨行政区范围和用途。以特定跨行政区的经济社会发展为对象，作为该区年度计划和专项发展规划依据 -/
def regionalDevelopmentPlanBasis (crossAdministrativeArea economicAndSocialDevelopment annualPlanBasis specializedPlanBasis : Bool) : Bool :=
  crossAdministrativeArea && economicAndSocialDevelopment && (annualPlanBasis || specializedPlanBasis)

theorem regionalDevelopmentPlanBasisBoundary :
    regionalDevelopmentPlanBasis true true true true = true ∧ regionalDevelopmentPlanBasis true false true true = false := by decide

example : regionalDevelopmentPlanBasis true true true true = true := by decide
example : regionalDevelopmentPlanBasis true false true true = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市发展规划条例»
