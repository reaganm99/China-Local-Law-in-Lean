import Std

/- 《辽宁省电力设施保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-11-17
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省电力设施保护条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府应当加强对电力设施保护工作的领导，将电力设施保护工作纳入社会治安综合治理范围，及时协调、解决电力设施保护工作中的重大问题，支持有关部门和单位依法做好电力设施保护工作。
-/

/- 省、市、县政府协调解决重大问题。仅表达省、市、县人民政府对重大问题的及时协调和解决职责。 -/
inductive GovernmentLevel where
  | province | city | county | other

def hasMajorIssueDuty : GovernmentLevel → Bool
  | .province | .city | .county => true
  | .other => false

def majorIssueDuties (level : GovernmentLevel)
    (majorIssue timelyCoordination timelyResolution : Bool) : Bool :=
  !(hasMajorIssueDuty level && majorIssue) || (timelyCoordination && timelyResolution)

theorem article4_major_issue_duties_iff (level : GovernmentLevel)
    (coordination resolution : Bool) (covered : hasMajorIssueDuty level = true) :
    majorIssueDuties level true coordination resolution = true ↔
      coordination = true ∧ resolution = true := by
  simp [majorIssueDuties, covered, Bool.and_eq_true]

example : majorIssueDuties .county true true true = true := by decide
example : majorIssueDuties .city true true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省电力设施保护条例»
