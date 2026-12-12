import Std

/- 《湘西世界地质公园保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西世界地质公园保护条例»

/- 原文
第九条　加强世界地质公园管理与生态环境分区管控的协调联动。
世界地质公园与国家地质公园、省级地质公园、风景名胜区等自然保护地，以及生态保护红线范围、永久基本农田保护红线范围重叠的区域，应当符合自然保护地、生态保护红线、永久基本农田保护红线的相关管控要求。
禁止任何违反法律、法规及相关管控要求损害自然资源和生态环境的行为。
-/

/- 第二款。重叠区域适用其所落入的保护区或红线的管控要求。 -/
def overlapControlsMet (protectedArea ecologicalLine farmlandLine
    protectedOk ecologicalOk farmlandOk : Bool) : Bool :=
  (!protectedArea || protectedOk) &&
  (!ecologicalLine || ecologicalOk) &&
  (!farmlandLine || farmlandOk)

theorem overlappingAreasRequireBothControls (protectedOk ecologicalOk farmlandLine farmlandOk : Bool)
    (h : overlapControlsMet true true farmlandLine protectedOk ecologicalOk farmlandOk = true) :
    protectedOk = true ∧ ecologicalOk = true := by
  cases protectedOk <;> cases ecologicalOk <;> simp_all [overlapControlsMet]

example : overlapControlsMet true true false true true false = true := by decide
example : overlapControlsMet true true false true false true = false := by decide

/- 原文
第十二条　在世界地质公园范围内资源保护、利用和建设活动应当符合公园规划，依法办理相关审批手续。各相关部门审批前，应当征求州及相关县（市）地质公园管理机构意见。
-/

/- 第十二条。园内资源保护、利用及建设活动应符合规划，依法办理相关审批，部门审批前征求州及相关县市管理机构意见。 -/
def parkActivityRequirementsMet (inScope planMet approvalsHandled
    stateConsultedBefore countyConsultedBefore : Bool) : Bool :=
  !inScope || (planMet && approvalsHandled && stateConsultedBefore && countyConsultedBefore)

theorem countyConsultationRequired (planMet approvalsHandled stateConsultedBefore : Bool) :
    parkActivityRequirementsMet true planMet approvalsHandled stateConsultedBefore false =
      false := by
  simp [parkActivityRequirementsMet]

example : parkActivityRequirementsMet true true true true true = true := by decide
example : parkActivityRequirementsMet true true true true false = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西世界地质公园保护条例»
