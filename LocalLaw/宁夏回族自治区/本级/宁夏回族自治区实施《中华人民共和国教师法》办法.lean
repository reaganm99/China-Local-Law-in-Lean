import Std

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国教师法》办法»

/- 原文
第六条　各级各类学校及其他教育机构，应当执行国家规定的教师资格制度。教师资格的认定，按照国务院《教师资格条例》和自治区的有关规定办理。
取得教师资格的人员首次任教，应当试用六个月至一年。试用期满后，根据考核结果由学校决定是否聘任。
不具备教师资格的人员不得从事教学工作。
-/

/- 取得教师资格的人员首次任教试用期限。以整月表达试用期限，允许区间为六到十二个月，含两个端点。 -/
def validFirstTeachingProbation (months : Nat) : Prop :=
  6 ≤ months ∧ months ≤ 12

theorem firstTeachingProbationAboveMinimum {months : Nat}
    (valid : validFirstTeachingProbation months) : months - 6 ≤ 6 := by
  unfold validFirstTeachingProbation at valid
  omega

example : validFirstTeachingProbation 6 ∧ validFirstTeachingProbation 12 := by
  unfold validFirstTeachingProbation
  decide

example : ¬ validFirstTeachingProbation 5 ∧ ¬ validFirstTeachingProbation 13 := by
  unfold validFirstTeachingProbation
  decide

/- 原文
第十五条　在中小学从事教育教学工作满三十年以上的男性教师和满二十五年以上的女性教师，退休时享受其基本工资百分之百的退休金待遇，国家规定的其他津贴按照有关规定继续享受。
-/

/- 中小学教师退休时享受其基本工资百分之百的退休金待遇。以在中小学从事教育教学工作的整年为口径，男性至少三十年、女性至少二十五年，且处于退休时。 -/
def fullRetirementPension (retiring male : Bool) (schoolTeachingYears : Nat) : Prop :=
  retiring = true ∧ (if male then 30 else 25) ≤ schoolTeachingYears

theorem fullRetirementPensionRequiresService {retiring male : Bool} {years : Nat}
    (eligible : fullRetirementPension retiring male years) :
    retiring = true ∧ (male = true → 30 ≤ years) ∧ (male = false → 25 ≤ years) := by
  refine ⟨eligible.1, ?_, ?_⟩
  · intro isMale
    simpa [isMale] using eligible.2
  · intro isFemale
    simpa [isFemale] using eligible.2

example : fullRetirementPension true true 30 ∧ fullRetirementPension true false 25 := by
  unfold fullRetirementPension
  decide

example : ¬ fullRetirementPension true true 29 ∧ ¬ fullRetirementPension true false 24 := by
  unfold fullRetirementPension
  decide

example : ¬ fullRetirementPension false false 30 := by
  unfold fullRetirementPension
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国教师法》办法»
