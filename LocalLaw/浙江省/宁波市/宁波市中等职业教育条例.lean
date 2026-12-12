import Std

/- 《宁波市中等职业教育条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市中等职业教育条例»

/- 原文
第二十条　中等职业学校实行校长负责制。
校长的任期一般为三至四年，可以连任。
-/

/- 校长通常任期。校长通常任期为三至四年，连任不改变通常任期期限 -/
def ordinaryPrincipalTerm (years : Nat) : Prop := 3 ≤ years ∧ years ≤ 4
theorem ordinaryPrincipalTermYears (years : Nat) :
    ordinaryPrincipalTerm years ↔ years = 3 ∨ years = 4 := by
  unfold ordinaryPrincipalTerm
  omega
example : ordinaryPrincipalTerm 4 := by unfold ordinaryPrincipalTerm; decide
example : ¬ ordinaryPrincipalTerm 5 := by unfold ordinaryPrincipalTerm; decide

/- 原文
第二十二条　中等职业学校的教师应热爱教育事业，具有良好的师德修养，为人师表。
中等职业学校的文化和专业理论教师，应具有大学本科毕业及其以上学历。专业理论教师还应具有本专业的生产、业务实践能力。
实习、实验指导教师应具有中等职业学校毕业及其以上学历，并具有相应的技术业务水平。
不具有规定学历的现任教师，应按照国家规定，通过进修在规定期限内取得合格学历。
-/

/- 专业理论教师学历和实践条件。专业理论教师须具备本科及以上学历并具有本专业生产、业务实践能力 -/
def theoryTeacherEducationAndPractice (degreeAtLeastBachelor hasPractice : Bool) : Prop :=
  degreeAtLeastBachelor = true ∧ hasPractice = true
theorem practiceDoesNotReplaceDegree (hasPractice : Bool) :
    ¬ theoryTeacherEducationAndPractice false hasPractice := by
  simp [theoryTeacherEducationAndPractice]
example : theoryTeacherEducationAndPractice true true := by
  unfold theoryTeacherEducationAndPractice
  decide
example : ¬ theoryTeacherEducationAndPractice true false := by
  unfold theoryTeacherEducationAndPractice
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市中等职业教育条例»
