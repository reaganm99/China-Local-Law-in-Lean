import Std

/- 《辽宁省电梯安全管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省电梯安全管理条例»

/- 原文
第五条　省、市、县人民政府市场监督管理部门（以下简称市场监督管理部门）负责本行政区域内电梯安全监督管理工作。
发展改革、住房城乡建设、教育、自然资源、应急管理等有关部门，按照各自职责，依法做好电梯安全相关工作。
-/

/- 电梯监督管理部门的地域管辖。省、市、县人民政府市场监督管理部门负责本行政区域内电梯安全监督管理。 -/
inductive MarketAgencyLevel where
  | province | city | county | other

def elevatorSupervisoryDuty (level : MarketAgencyLevel) (withinTerritory : Bool) : Bool :=
  match level with
  | .province | .city | .county => withinTerritory
  | .other => false

theorem outsideTerritoryNoSupervisoryDuty (level : MarketAgencyLevel) :
    elevatorSupervisoryDuty level false = false := by
  cases level <;> rfl

example : elevatorSupervisoryDuty .county true = true := by decide
example : elevatorSupervisoryDuty .city false = false := by decide

/- 原文
第三十三条　电梯检验、检测工作应当全程录像记录。
-/

/- 检验和检测的工作记录。电梯检验、检测工作均须全程录像记录。 -/
def elevatorRecordDutyMet
    (inspection testing inspectionFullyRecorded testingFullyRecorded : Bool) : Prop :=
  (inspection = true → inspectionFullyRecorded = true) ∧
  (testing = true → testingFullyRecorded = true)

theorem bothActivitiesRequireCompleteRecords {inspectionRecorded testingRecorded : Bool}
    (h : elevatorRecordDutyMet true true inspectionRecorded testingRecorded) :
    inspectionRecorded = true ∧ testingRecorded = true :=
  ⟨h.1 rfl, h.2 rfl⟩

example : elevatorRecordDutyMet true true true true := by unfold elevatorRecordDutyMet; decide
example : ¬ elevatorRecordDutyMet true true true false := by unfold elevatorRecordDutyMet; decide

end LocalLaw.«辽宁省».«本级».«辽宁省电梯安全管理条例»
