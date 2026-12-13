import Std

/- 《忻州市杂粮产业发展促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市杂粮产业发展促进条例»

/- 原文
第七条　市人民政府根据国土空间规划和山西省人民政府相关政策措施，编制杂粮产业发展专项规划，并组织实施。
县（市、区）人民政府按照市人民政府的发展专项规划，制定本行政区域杂粮产业发展实施方案，确定重大工程和产业发展项目，明确区域内杂粮产业目标任务。
-/

/- 第二款县级实施方案。县级方案应当符合市专项规划，确定重大工程和产业发展项目并明确区域产业目标任务 -/
def countyPlanMeetsRequirements
    (aligned majorWorks industryProjects regionalObjectives : Bool) : Bool :=
  aligned && majorWorks && industryProjects && regionalObjectives

theorem missingIndustryProjectsFails :
    countyPlanMeetsRequirements true true false true = false := by decide

example : countyPlanMeetsRequirements true true true true = true := by decide
example : countyPlanMeetsRequirements false true true true = false := by decide

/- 原文
第十条　市、县（市、区）人民政府有关部门应当在杂粮种植中推广使用有机肥料，开展测土配方施肥，推广病虫害生物、物理和其他综合防控技术，禁止使用剧毒、高毒、高残留农药以及国家明令禁止使用的农业投入品。
-/

/- 杂粮种植的农业投入品禁用范围。按档案列明的四种禁用情形判断，任一情形成立即属本条禁用范围 -/
def grainInputProhibited
    (extremelyToxicPesticide highlyToxicPesticide highResiduePesticide nationallyBanned : Bool) :
    Bool :=
  extremelyToxicPesticide || highlyToxicPesticide || highResiduePesticide || nationallyBanned

theorem nationalBanAloneSuffices :
    grainInputProhibited false false false true = true := by decide

example : grainInputProhibited false true false false = true := by decide
example : grainInputProhibited false false false false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市杂粮产业发展促进条例»
