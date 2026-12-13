import Std

/- 《河北省永定河保护条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
-/

namespace LocalLaw.«河北省».«本级».«河北省永定河保护条例»

/- 原文
第二十六条　发生洪涝灾害后，有关县级以上人民政府应当组织有关部门和单位，做好灾区的生活供给、卫生防疫、救灾物资供应、治安管理、学校复课、心理援助、恢复生产和重建家园等救灾工作以及所管辖区域的水毁工程设施修复工作。
遇到重大及以上洪涝灾害的，有关县级以上人民政府应当组织编制重建计划，推进受灾地区恢复重建。
本省鼓励和支持开展洪水保险。
-/

/- 第二款重建计划。遇到重大及以上洪涝灾害，有关县级以上人民政府应当组织编制重建计划 -/
inductive FloodSeverity where
  | belowMajor | major | aboveMajor

def mustOrganizeReconstructionPlan (relevantCountyOrHigherGovernment : Bool)
    (severity : FloodSeverity) : Bool :=
  relevantCountyOrHigherGovernment && (match severity with
    | .belowMajor => false
    | .major | .aboveMajor => true)

theorem majorFloodRequiresPlan (severity : FloodSeverity) :
    mustOrganizeReconstructionPlan true severity = true ↔
      severity = .major ∨ severity = .aboveMajor := by
  cases severity <;> simp [mustOrganizeReconstructionPlan]

example : mustOrganizeReconstructionPlan true .major = true := by decide
example : mustOrganizeReconstructionPlan true .belowMajor = false := by decide
example : mustOrganizeReconstructionPlan false .aboveMajor = false := by decide

/- 原文
第三十八条　在永定河干流、支流、湖泊、水库新建、改建或者扩大入河排污口，应当报有审批权的生态环境部门或者政务服务管理部门审批。
生态环境部门应当加强对永定河流域入河排污口的现场检查，必要时可以会同有关部门开展联合监督检查，组织开展入河排污口排查整治。
-/

/- 第一款入河排污口审批。在永定河干流、支流、湖泊、水库新建、改建或扩大入河排污口，应报有审批权的部门审批 -/
def mustSubmitOutletForApproval
    (inListedWaterbody newOutlet rebuiltOutlet expandedOutlet : Bool) : Bool :=
  inListedWaterbody && (newOutlet || rebuiltOutlet || expandedOutlet)

theorem listedWaterbodyOutletApproval (newOutlet rebuiltOutlet expandedOutlet : Bool) :
    mustSubmitOutletForApproval true newOutlet rebuiltOutlet expandedOutlet = true ↔
      newOutlet = true ∨ rebuiltOutlet = true ∨ expandedOutlet = true := by
  cases newOutlet <;> cases rebuiltOutlet <;> cases expandedOutlet <;> decide

example : mustSubmitOutletForApproval true false false true = true := by decide
example : mustSubmitOutletForApproval true false false false = false := by decide
example : mustSubmitOutletForApproval false true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省永定河保护条例»
