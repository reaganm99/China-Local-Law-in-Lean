import Std

/- 《新疆维吾尔自治区体育发展条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d716a504b2d9d
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区体育发展条例»

/- 原文
第十六条　学校的体育场地、设施在法定节假日和学校寒、暑假期间也应当向学生开放。
学校用于开展体育活动的经费不得低于自治区规定的标准。
-/

/- 学校假期设施开放及体育经费下限。法定节假日和学校寒暑假期间向学生开放体育设施；体育活动经费达到自治区标准。 -/
def schoolSportsCompliant
    (holidayOpen winterOpen summerOpen : Bool)
    (funding minimum : Nat) : Prop :=
  holidayOpen = true ∧ winterOpen = true ∧ summerOpen = true ∧ minimum ≤ funding

theorem failsIfWinterClosedOrUnderfunded
    (holidayOpen winterOpen summerOpen : Bool) (funding minimum : Nat)
    (failure : winterOpen = false ∨ funding < minimum) :
    ¬ schoolSportsCompliant holidayOpen winterOpen summerOpen funding minimum := by
  intro compliant
  rcases failure with closed | insufficient
  · exact Bool.noConfusion (closed.symm.trans compliant.2.1)
  · exact (Nat.not_lt_of_ge compliant.2.2.2) insufficient

example : schoolSportsCompliant true true true 100 100 := by
  unfold schoolSportsCompliant
  decide

example : ¬ schoolSportsCompliant true true true 99 100 := by
  unfold schoolSportsCompliant
  decide

/- 原文
第十八条　鼓励国家机关、企事业单位和其他组织将其体育设施向社会开放，提高体育设施的利用率。国家投资兴建的公共体育场所对进行健身活动的残疾人和65岁以上老年人免费开放。
-/

/- 国家投资公共体育场所的强制免费开放。针对在国家投资兴建的公共体育场所进行健身活动者，残疾或年满65岁可触发免费开放义务。 -/
def freeAccessRequired
    (stateFundedPublicVenue exercising disabled : Bool) (age : Nat) : Prop :=
  stateFundedPublicVenue = true ∧ exercising = true ∧ (disabled = true ∨ 65 ≤ age)

theorem under65QualifiesByDisability (disabled : Bool) (age : Nat) (young : age < 65) :
    freeAccessRequired true true disabled age ↔ disabled = true := by
  constructor
  · intro eligible
    exact eligible.2.2.resolve_right (Nat.not_le_of_gt young)
  · intro qualifies
    exact ⟨rfl, rfl, Or.inl qualifies⟩

example : freeAccessRequired true true false 65 := by
  unfold freeAccessRequired
  decide

example : ¬ freeAccessRequired true true false 64 := by
  unfold freeAccessRequired
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区体育发展条例»
