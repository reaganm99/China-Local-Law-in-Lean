import Std

/- 《包头市妇女权益保障条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市妇女权益保障条例»

/- 原文
第十一条　嘎查村民委员会、社区居民委员会成员中，应当有女性成员。嘎查村民委员会妇代会主任、社区居民委员会妇联主席的政治待遇和工作报酬应当得到保障。
-/

/- 基层自治组织女性成员和有关职务待遇。嘎查村民委员会和社区居民委员会应当有女性成员，并保障条文所列对应妇女组织负责人的政治待遇和工作报酬。 -/
def committeeProtection (womenMembers : Nat) (politicalTreatment workPay : Bool) : Bool :=
  decide (1 ≤ womenMembers) && politicalTreatment && workPay

theorem oneMemberWithBothProtections (womenMembers : Nat) (h : 1 ≤ womenMembers) :
    committeeProtection womenMembers true true = true := by
  simp [committeeProtection, h]

example : committeeProtection 2 true true = true := by decide
example : committeeProtection 0 true true = false := by decide
example : committeeProtection 1 true false = false := by decide

/- 原文
第十七条　除国家规定的特殊专业外，学校不得以性别为由拒绝录取女学生，不得提高女学生的录取标准，不得限制女学生的录取比例。
-/

/- 学校录取中的性别限制及特殊专业例外。除国家规定的特殊专业外，学校不得以性别为由拒收女学生、提高其录取标准或限制其录取比例。 -/
def prohibitedAdmissionAction (nationalSpecialMajor sexBasedRefusal sexBasedHigherStandard sexBasedQuota : Bool) : Bool :=
  !nationalSpecialMajor && (sexBasedRefusal || sexBasedHigherStandard || sexBasedQuota)

theorem quotaRestrictionOutsideException (refusal higherStandard : Bool) :
    prohibitedAdmissionAction false refusal higherStandard true = true := by
  cases refusal <;> cases higherStandard <;> decide

example : prohibitedAdmissionAction false false true false = true := by decide
example : prohibitedAdmissionAction false false false false = false := by decide
example : prohibitedAdmissionAction true true false false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市妇女权益保障条例»
