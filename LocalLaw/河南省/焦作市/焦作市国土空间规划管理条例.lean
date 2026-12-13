import Std

/- 《焦作市国土空间规划管理条例》
焦作市人民代表大会常务委员会 · 索引公布日 2026-04-16，施行日 2026-04-16
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市国土空间规划管理条例»

/- 原文
第十四条　相关专项规划应当按照下列规定组织编制、审批：
（一）生态修复、耕地保护等专项规划，由市、县（市）自然资源和规划主管部门会同有关部门组织编制，报同级人民政府审批；地质灾害防治、矿产资源专项规划编制、审批等程序，按照国家和省有关规定执行；
（二）交通、能源、水利、农业、通信、市政以及公共服务设施、城市更新、生态环境保护、文物保护、人民防空等特定领域相关专项规划，由市、县（市）相关行业主管部门组织编制，报同级人民政府审批。
相关专项规划在编制和审查过程中应当经国土空间规划一致性审查核对，批复后纳入国土空间基础信息平台，涉及空间的主要内容应当纳入详细规划。
-/

/- 专项规划的组织编制、审批及衔接。生态修复、耕地保护等由自然资源和规划主管部门会同有关部门组织编制，行业专项规划由相关行业主管部门组织编制，两者报同级人民政府审批。地质灾害防治、矿产资源专项规划依国家和省规定。专项规划须经一致性审查，批复后入平台，涉空间主要内容纳入详细规划。 -/
inductive PlanClass where
  | restorationOrFarmland | geologicalDisasterOrMinerals | sectorPlan

inductive Procedure where
  | jointPreparationSameLevelApproval
  | nationalAndProvincialRules
  | sectorPreparationSameLevelApproval
  deriving DecidableEq

def planProcedure : PlanClass → Procedure
  | .restorationOrFarmland => .jointPreparationSameLevelApproval
  | .geologicalDisasterOrMinerals => .nationalAndProvincialRules
  | .sectorPlan => .sectorPreparationSameLevelApproval

def nextSteps (approved majorSpatialContent : Bool) : List String :=
  ["checkConsistency"] ++
    (if approved then ["addToInformationPlatform"] else []) ++
    (if majorSpatialContent then ["includeInDetailedPlan"] else [])

theorem restorationPlanUsesJointPreparation :
    planProcedure .restorationOrFarmland = .jointPreparationSameLevelApproval := rfl

example : planProcedure .sectorPlan ≠ .nationalAndProvincialRules := by decide
example : nextSteps true true = ["checkConsistency", "addToInformationPlatform", "includeInDetailedPlan"] := rfl
example : "addToInformationPlatform" ∉ nextSteps false true := by decide

end LocalLaw.«河南省».«焦作市».«焦作市国土空间规划管理条例»
