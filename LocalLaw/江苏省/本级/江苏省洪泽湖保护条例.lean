import Std

/- 《江苏省洪泽湖保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省洪泽湖保护条例»

/- 原文
第十二条　相关设区的市、县（区）国土空间规划应当体现洪泽湖保护范围和水域岸线功能分类保护要求。
洪泽湖集水汇水区域生态保护红线划定、永久基本农田划定、城镇开发边界划定，应当服从防洪总体安排，预留防洪设施建设空间。
-/

/- 第二款所列三类边界划定。集水汇水区域内划定生态保护红线、永久基本农田或城镇开发边界时，须服从防洪总体安排并预留防洪设施建设空间。 -/
inductive PlanningBoundary where
  | ecologicalRedline | permanentFarmland | urbanDevelopment | other

def meetsFloodPlanningRequirements
    (boundary : PlanningBoundary) (inCatchment followsArrangement reservesSpace : Bool) : Bool :=
  match boundary with
  | .ecologicalRedline | .permanentFarmland | .urbanDevelopment =>
    !inCatchment || (followsArrangement && reservesSpace)
  | .other => true

theorem urbanBoundaryRequiresReservedSpace :
    meetsFloodPlanningRequirements .urbanDevelopment true true false = false := by rfl

example : meetsFloodPlanningRequirements .ecologicalRedline true true true = true := by decide
example : meetsFloodPlanningRequirements .permanentFarmland true false true = false := by decide

/- 原文
第五十二条　因污染洪泽湖环境、破坏生态造成他人损害的，侵权人应当依法承担侵权责任。
违反规定造成洪泽湖生态环境损害的，国家规定的机关或者法律规定的组织依法有权请求侵权人承担修复责任、赔偿损失和有关费用。
-/

/- 第二款生态环境损害请求权。违反规定造成洪泽湖生态环境损害的，国家规定的机关或者法律规定的组织可依法提出生态环境损害请求。 -/
def mayClaimEcologicalRemedies
    (violatedRules causedEcologicalDamage stateDesignatedAuthority statutoryOrganization : Bool) : Bool :=
  violatedRules && causedEcologicalDamage && (stateDesignatedAuthority || statutoryOrganization)

theorem statutoryOrganizationMayClaim (stateDesignatedAuthority : Bool) :
    mayClaimEcologicalRemedies true true stateDesignatedAuthority true = true := by
  cases stateDesignatedAuthority <;> rfl

example : mayClaimEcologicalRemedies true true true false = true := by decide
example : mayClaimEcologicalRemedies true false true false = false := by decide
example : mayClaimEcologicalRemedies true true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省洪泽湖保护条例»
