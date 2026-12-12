import Std

/- 《泰州市住宅物业管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2025-06-10，施行日 2025-06-10
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市住宅物业管理条例»

/- 原文
第六条　市、县级市（区）住宅物业管理主管部门应当对在住宅物业服务中取得显著成绩的物业服务人和在住宅物业管理中有突出贡献的业主委员会、业主，给予表彰和奖励。
-/

/- 住宅物业管理主管部门的表彰奖励职责。按物业服务人、业主委员会和业主分别判断成绩或贡献条件。 -/
inductive PropertyRecognitionRecipient where
  | serviceProvider | ownersCommittee | owner | other

def propertyRecognitionRequired (recipient : PropertyRecognitionRecipient)
    (significantService outstandingManagementContribution : Bool) : Bool :=
  match recipient with
  | .serviceProvider => significantService
  | .ownersCommittee | .owner => outstandingManagementContribution
  | .other => false

theorem propertyRecognitionByRecipient
    (recipient : PropertyRecognitionRecipient) (service contribution : Bool) :
    propertyRecognitionRequired recipient service contribution = true ↔
      (recipient = .serviceProvider ∧ service = true) ∨
      ((recipient = .ownersCommittee ∨ recipient = .owner) ∧ contribution = true) := by
  cases recipient <;> simp [propertyRecognitionRequired]

example : propertyRecognitionRequired .ownersCommittee false true = true := rfl
example : propertyRecognitionRequired .serviceProvider false true = false := rfl

/- 原文
第六十四条　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
-/

/- 相对集中行政处罚权下的执行主体。同时属于条例行政处罚且相对集中规定要求其他执法主体实施时，适用该规定。 -/
def applyCentralizedEnforcement
    (penaltyUnderRegulation assignedToOtherByCentralization : Bool) : Bool :=
  penaltyUnderRegulation && assignedToOtherByCentralization

theorem centralizedPenaltyRequiresBothConditions (covered assigned : Bool) :
    applyCentralizedEnforcement covered assigned = true ↔
      covered = true ∧ assigned = true := by
  simp [applyCentralizedEnforcement]

example : applyCentralizedEnforcement true true = true := rfl
example : applyCentralizedEnforcement true false = false := rfl

end LocalLaw.«江苏省».«泰州市».«泰州市住宅物业管理条例»
