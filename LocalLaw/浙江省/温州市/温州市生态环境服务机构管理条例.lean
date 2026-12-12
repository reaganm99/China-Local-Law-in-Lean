import Std

/- 《温州市生态环境服务机构管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
-/

namespace LocalLaw.«浙江省».«温州市».«温州市生态环境服务机构管理条例»

/- 原文
第十条　生态环境服务机构提供污染防治设施和生态环境监测设施运营维护服务，应当保证设施正常运行，做好运行日志、维护检修台账和监测数据记录。
-/

/- 运营维护服务。运行正常并具备运行日志、维护检修台账及监测数据记录。 -/
def maintenanceComplete (normal operationLog repairRegister monitoringData : Bool) : Bool :=
  normal && operationLog && repairRegister && monitoringData

theorem maintenanceIncludesRegisterAndData
    (normal operationLog repairRegister monitoringData : Bool)
    (h : maintenanceComplete normal operationLog repairRegister monitoringData = true) :
    repairRegister = true ∧ monitoringData = true := by
  simp only [maintenanceComplete, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : maintenanceComplete true true true true = true := by decide
example : maintenanceComplete true true false true = false := by decide

/- 原文
第十四条　生态环境服务机构接受本市各级人民政府及其有关部门委托承担生态环境影响评价技术评估、监督性监测或者其他监管任务，与管理对象存在利害关系，可能影响客观公正、损害公共利益的，应当回避。
-/

/- 受托监管任务的回避。本市政府或有关部门委托的监管任务中，存在利害关系并可能影响客观公正、损害公共利益时回避。 -/
inductive CommissionedTask where
  | impactAssessment | supervisoryMonitoring | otherRegulatoryTask | unrelated

def isRegulatoryTask : CommissionedTask → Bool
  | .impactAssessment | .supervisoryMonitoring | .otherRegulatoryTask => true
  | .unrelated => false

def recusalRequired (task : CommissionedTask)
    (localCommission interest impartialityRisk publicInterestRisk : Bool) : Bool :=
  isRegulatoryTask task && localCommission && interest && impartialityRisk && publicInterestRisk

theorem recusalFailsWithoutEitherRisk (task : CommissionedTask)
    (localCommission interest impartialityRisk publicInterestRisk : Bool)
    (h : impartialityRisk = false ∨ publicInterestRisk = false) :
    recusalRequired task localCommission interest impartialityRisk publicInterestRisk = false := by
  rcases h with h | h <;> simp [recusalRequired, h]

example : recusalRequired .supervisoryMonitoring true true true true = true := by decide
example : recusalRequired .impactAssessment true false true true = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市生态环境服务机构管理条例»
