import Std

/- 《广西壮族自治区征兵工作条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区征兵工作条例»

/- 原文
第二十三条　普通高等学校学生被征集服现役的，按照国家和自治区有关规定享有复学升学、考研、学费资助和减免、就业创业扶持等权益保障和优惠政策；普通高等学校可以结合实际，制定鼓励学生应征入伍的优待措施。
-/

/- 普通高校学生的权益保障。普通高校学生被征集服现役后，依照国家和自治区有关规定享有权益保障和优惠政策。 -/
def studentBenefitApplies (ordinaryCollegeStudent calledToActiveService : Bool) : Bool :=
  ordinaryCollegeStudent && calledToActiveService

theorem studentBenefitRequiresBoth (student called : Bool) :
    studentBenefitApplies student called = true → student = true ∧ called = true := by
  cases student <;> cases called <;> decide

example : studentBenefitApplies true true = true := rfl
example : studentBenefitApplies true false = false := rfl
example : studentBenefitApplies false true = false := rfl

/- 原文
第二十八条　机关、团体、企业事业组织拒绝完成征兵工作任务、阻挠公民履行兵役义务或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处以一万元以上五万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法给予警告或者通报批评，并可以处以二千元以上一万元以下罚款。
-/

/- 单位与直接责任人员的可处罚款幅度。在符合本条处罚条件并决定处以罚款时，单位与直接责任人员分别适用不同的法定金额区间。 -/
def organizationFineInRange (yuan : Nat) : Prop :=
  10000 ≤ yuan ∧ yuan ≤ 50000

def responsiblePersonFineInRange (yuan : Nat) : Prop :=
  2000 ≤ yuan ∧ yuan ≤ 10000

theorem fineRangesIntersectAtTenThousand (yuan : Nat) :
    (organizationFineInRange yuan ∧ responsiblePersonFineInRange yuan) ↔ yuan = 10000 := by
  unfold organizationFineInRange responsiblePersonFineInRange
  omega

example : organizationFineInRange 50000 := by unfold organizationFineInRange; decide
example : ¬ organizationFineInRange 50001 := by unfold organizationFineInRange; decide
example : responsiblePersonFineInRange 2000 := by unfold responsiblePersonFineInRange; decide
example : ¬ responsiblePersonFineInRange 1999 := by unfold responsiblePersonFineInRange; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区征兵工作条例»
