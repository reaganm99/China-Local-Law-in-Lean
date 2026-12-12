import Std

/-
《北京市实施《中华人民共和国妇女权益保障法》办法》 · 1994年5月21日通过，2009年9月25日修订，2009年11月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
-/

namespace LocalLaw.«北京市».«妇女权益保障»

/- 原文
第十五条
学校在录取学生时应当坚持男女平等的原则，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。

学校应当进行男女平等基本国策教育，并根据女性青少年特点，进行青春期的心理、生理卫生教育，开展适合女性青少年特点的体育、文化娱乐活动，保障女性青少年身心健康发展。
-/

-- 限于学校录取。后两个参数均指以性别为由的行为。
-- 此处表达第一款的具体禁止及例外，第二款职责另由条文规定。
@[reducible]
def admissionPracticeProhibited
    (nationallyDesignatedSpecialMajor rejectedWoman raisedStandardForWomen : Bool) : Prop :=
  nationallyDesignatedSpecialMajor = false ∧
    (rejectedWoman = true ∨ raisedStandardForWomen = true)

theorem ordinaryMajorProhibitsEitherAdmissionPractice (rejected raised : Bool) :
    admissionPracticeProhibited false rejected raised ↔
      rejected = true ∨ raised = true := by
  simp [admissionPracticeProhibited]

example : admissionPracticeProhibited false true false := by decide
example : admissionPracticeProhibited false false true := by decide
example : ¬ admissionPracticeProhibited true true false := by decide
example : ¬ admissionPracticeProhibited false false false := by decide

end LocalLaw.«北京市».«妇女权益保障»
