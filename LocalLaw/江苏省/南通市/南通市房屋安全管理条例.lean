import Std

/- 《南通市房屋安全管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
-/

namespace LocalLaw.«江苏省».«南通市».«南通市房屋安全管理条例»

/- 原文
第十条　房屋装饰装修涉及改建、扩建或者改变外立面，依法需要办理规划许可和施工许可手续的，应当依照有关法律、法规的规定办理。
-/

/- 装饰装修许可手续。将改建、扩建和改变外立面建模为三种事实，并将依法需要办理规划许可和施工许可手续作为外部条件。 -/
def mustProcessRenovationPermits (rebuild expand exterior legallyRequired : Bool) : Bool :=
  (rebuild || expand || exterior) && legallyRequired

theorem exterior_change_with_legal_requirement (rebuild expand : Bool) :
    mustProcessRenovationPermits rebuild expand true true = true := by
  cases rebuild <;> cases expand <;> decide

example : mustProcessRenovationPermits false true false true = true := by decide
example : mustProcessRenovationPermits true false false false = false := by decide

/- 原文
第十九条　经鉴定属于危险房屋的，鉴定单位应当在向委托人出具鉴定报告的同时报告县级住房和城乡建设部门，县级住房和城乡建设部门应当及时向房屋使用安全责任人发出危险房屋治理通知书，并会同房屋所在地镇人民政府（街道办事处）督促指导房屋使用安全责任人及时治理。
-/

/- 危险房屋鉴定后的报告和治理督促。将同时报告、及时发出通知和会同所在地镇政府或街道办事处督促指导分别建模为履行事实。 -/
def dangerousHouseFollowupSatisfied
    (assessedDangerous reportedConcurrently timelyNotice jointGuidance : Bool) : Bool :=
  !assessedDangerous || (reportedConcurrently && timelyNotice && jointGuidance)

theorem dangerous_house_requires_concurrent_report :
    dangerousHouseFollowupSatisfied true false true true = false := by decide

example : dangerousHouseFollowupSatisfied true true true true = true := by decide
example : dangerousHouseFollowupSatisfied true true false true = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市房屋安全管理条例»


/- 《南通市房屋安全管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
-/

namespace LocalLaw.«江苏省».«南通市».«南通市房屋安全管理条例».Extra17

/- 原文
第十七条　进行地下设施、管线、桩基、深基坑、爆破以及降低地下水位等施工，可能对周边房屋造成损坏的，建设单位在工程建设开工前，应当委托开展施工对相邻房屋影响鉴定。
-/

/- 开工前鉴定。条文范围内施工可能损坏周边房屋时，建设单位须在工程开工前完成对相邻房屋影响鉴定的委托。 -/
def housingAssessmentCompliance (coveredWork mayDamageNeighbors : Bool)
    (commissionDate : Option Nat) (startDate : Nat) : Prop :=
  coveredWork = true → mayDamageNeighbors = true →
    match commissionDate with
    | some day => day < startDate
    | none => False

theorem housingAssessmentCommissionDeadline (day start : Nat) :
    housingAssessmentCompliance true true (some day) start ↔ day < start := by
  simp [housingAssessmentCompliance]

example : housingAssessmentCompliance true true (some 4) 5 := by
  unfold housingAssessmentCompliance
  decide
example : ¬ housingAssessmentCompliance true true (some 5) 5 := by
  unfold housingAssessmentCompliance
  decide
example : ¬ housingAssessmentCompliance true true none 5 := by
  unfold housingAssessmentCompliance
  decide

end LocalLaw.«江苏省».«南通市».«南通市房屋安全管理条例».Extra17
