import Std

/- 《江苏省实施《中华人民共和国教师法》办法》
江苏省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161283b59da7ac7
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国教师法》办法»

/- 原文
第二十条　为了保证教师有一定时间总结教学经验，开展学术交流和研究，中小学特级教师和有条件的高等学校教学任务较重的副教授以上的教师，实行学术休假制度。
-/

/- 学术休假适用范围。特级中小学教师适用，高校教师须同时满足学校具备条件、教学任务较重及副教授以上。 -/
def academicLeaveApplies
    (schoolSpecialGrade eligibleUniversity heavyTeaching associateProfessorOrHigher : Bool) : Bool :=
  schoolSpecialGrade || (eligibleUniversity && heavyTeaching && associateProfessorOrHigher)

theorem higherEducationLeaveConditions (eligible heavy rank : Bool) :
    academicLeaveApplies false eligible heavy rank = true ↔
      eligible = true ∧ heavy = true ∧ rank = true := by
  simp [academicLeaveApplies, Bool.and_eq_true, and_assoc]

example : academicLeaveApplies false true true true = true := by decide
example : academicLeaveApplies false true false true = false := by decide

/- 原文
第三十二条　教龄满三十年的教师或者教龄满二十五年实行五十五周岁退休的女教师，其退休金可以补足到本人退休前原工资的百分之百。
-/

/- 退休金补足资格。教龄满三十年，或者女教师教龄满二十五年且实行五十五周岁退休，可以补足。 -/
def pensionTopUpEligible (years : Nat) (female retiresAtFiftyFive : Bool) : Bool :=
  decide (30 ≤ years) || (female && retiresAtFiftyFive && decide (25 ≤ years))

theorem pensionTopUpBelowThirtyYears {years : Nat} (h : years < 30)
    (female retiresAtFiftyFive : Bool) :
    pensionTopUpEligible years female retiresAtFiftyFive = true ↔
      female = true ∧ retiresAtFiftyFive = true ∧ 25 ≤ years := by
  simp [pensionTopUpEligible, Nat.not_le.mpr h, Bool.and_eq_true, and_assoc]

example : pensionTopUpEligible 25 true true = true := by decide
example : pensionTopUpEligible 25 true false = false := by decide
example : pensionTopUpEligible 30 false false = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国教师法》办法»
