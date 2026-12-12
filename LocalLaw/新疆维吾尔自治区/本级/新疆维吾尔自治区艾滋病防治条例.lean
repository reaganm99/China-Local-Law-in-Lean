import Std

/- 《新疆维吾尔自治区艾滋病防治条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2019-07-26，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区艾滋病防治条例»

/- 原文
第五条　县级以上人民政府应当将艾滋病防治工作经费列入本级财政预算，保障宣传教育、预防控制、监测检测、科学研究、关怀救助、监督管理所需的各项经费。
自治区人民政府应当对艾滋病流行严重地区的艾滋病防治工作给予经费补助。
任何单位、组织、个人不得挤占、截留、挪用艾滋病防治专项经费。
艾滋病流行严重地区的确定，由自治区卫生健康行政部门根据国务院卫生健康行政部门的规定公布。
-/

/- 第三款专项经费管理。专项经费禁止挤占、截留和挪用。 -/
def violatesSpecialFundsRestriction (earmarked occupied withheld diverted : Bool) : Prop :=
  earmarked = true ∧ (occupied = true ∨ withheld = true ∨ diverted = true)

theorem violatesSpecialFundsRestriction_iff (earmarked occupied withheld diverted : Bool) :
    violatesSpecialFundsRestriction earmarked occupied withheld diverted ↔
      (earmarked && (occupied || withheld || diverted)) = true := by
  simp [violatesSpecialFundsRestriction, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : violatesSpecialFundsRestriction true false true false := by
  unfold violatesSpecialFundsRestriction
  decide

example : ¬ violatesSpecialFundsRestriction true false false false := by
  unfold violatesSpecialFundsRestriction
  decide

/- 原文
第八条　任何单位和个人不得歧视艾滋病病毒感染者、艾滋病病人及其家属。艾滋病病毒感染者、艾滋病病人及其家属享有的婚姻、就业、就医、入学等合法权益受法律保护。
-/

/- 第一句禁止歧视。单位和个人均不得歧视条文保护的本人及其家属。 -/
def violatesNondiscrimination (protectedPerson familyMember discriminates : Bool) : Prop :=
  (protectedPerson = true ∨ familyMember = true) ∧ discriminates = true

theorem violatesNondiscrimination_iff (protectedPerson familyMember discriminates : Bool) :
    violatesNondiscrimination protectedPerson familyMember discriminates ↔
      ((protectedPerson || familyMember) && discriminates) = true := by
  simp [violatesNondiscrimination, Bool.and_eq_true, Bool.or_eq_true]

example : violatesNondiscrimination false true true := by
  unfold violatesNondiscrimination
  decide

example : ¬ violatesNondiscrimination true false false := by
  unfold violatesNondiscrimination
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区艾滋病防治条例»
