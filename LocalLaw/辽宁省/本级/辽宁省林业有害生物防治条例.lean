import Std

/- 《辽宁省林业有害生物防治条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-07-27，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省林业有害生物防治条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府应当将林业有害生物防治纳入防灾减灾体系和林业发展规划，并作为林长制考核的重要内容，建立健全林业有害生物防治工作协调机制，将防治经费纳入本级财政预算。
-/

/- 全条。省、市、县政府应履行规划、考核与协调职责，并将经费纳入本级财政预算。 -/
inductive GovernmentLevel where
  | province | city | county
  deriving DecidableEq

inductive AdministrativeDuty where
  | disasterPlanning | forestryPlanning | performanceEvaluation | coordination
  | budget (level : GovernmentLevel)
  deriving DecidableEq

def administrativeDuties (level : GovernmentLevel) : List AdministrativeDuty :=
  [.disasterPlanning, .forestryPlanning, .performanceEvaluation, .coordination, .budget level]

theorem countyPlanningAndBudget :
    .disasterPlanning ∈ administrativeDuties .county ∧
    .forestryPlanning ∈ administrativeDuties .county ∧
    .budget .county ∈ administrativeDuties .county := by decide

example : .coordination ∈ administrativeDuties .city := by decide
example : .budget .province ∉ administrativeDuties .city := by decide

/- 原文
第四十九条　违反本条例规定，破坏、擅自占用和移动林业有害生物防治监测站点和为林业有害生物防治服务的设施设备的，由林业主管部门责令停止违法行为，限期改正，恢复原状；逾期不恢复原状的，由林业主管部门代为恢复，所需费用由违法者承担。
-/

/- 全条。对条款规定的设施违法行为，林业主管部门责令停止、限期改正并恢复原状。逾期未恢复时，由部门代为恢复，费用由违法者承担。 -/
structure FacilityCase where
  violation : Bool
  deadlinePassed : Bool
  restored : Bool

inductive EnforcementAction where
  | orderCessation | orderTimelyCorrection | orderRestoration
  | departmentRestores | violatorPays
  deriving DecidableEq

def facilityEnforcement (matter : FacilityCase) : List EnforcementAction :=
  if matter.violation then
    [.orderCessation, .orderTimelyCorrection, .orderRestoration] ++
      (if matter.deadlinePassed && !matter.restored then
        [.departmentRestores, .violatorPays] else [])
  else []

theorem substituteRestorationRequiresMissedDeadline (matter : FacilityCase) :
    (.departmentRestores ∈ facilityEnforcement matter ∧
       .violatorPays ∈ facilityEnforcement matter) ↔
      (matter.violation = true ∧ matter.deadlinePassed = true ∧ matter.restored = false) := by
  rcases matter with ⟨violation, deadlinePassed, restored⟩
  cases violation <;> cases deadlinePassed <;> cases restored <;> decide

example : .violatorPays ∈ facilityEnforcement ⟨true, true, false⟩ := by decide
example : .departmentRestores ∉ facilityEnforcement ⟨true, false, false⟩ := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省林业有害生物防治条例»
