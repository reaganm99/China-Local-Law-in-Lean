import Std

/- 《昆明市特种行业和公共场所治安管理条例》
昆明市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市特种行业和公共场所治安管理条例»

/- 原文
第九条　开锁服务业从业人员需经公安机关采集信息和治安培训。
-/

/- 从业人员的信息采集和治安培训义务。开锁服务业从业人员须经公安机关采集信息及治安培训 -/
def locksmithEmploymentAdministrativeRequirement (locksmithWorker informationCollectedByPolice publicSecurityTraining : Bool) : Bool :=
  locksmithWorker && informationCollectedByPolice && publicSecurityTraining

theorem locksmithEmploymentAdministrativeRequirementBoundary :
    locksmithEmploymentAdministrativeRequirement true true true = true ∧ locksmithEmploymentAdministrativeRequirement true true false = false := by decide

example : locksmithEmploymentAdministrativeRequirement true true true = true := by decide
example : locksmithEmploymentAdministrativeRequirement true true false = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市特种行业和公共场所治安管理条例»
