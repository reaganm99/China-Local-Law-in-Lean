import Std

/- 《济南市保障老年人合法权益若干规定》
济南市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
-/

namespace LocalLaw.«山东省».«济南市».«济南市保障老年人合法权益若干规定»

/- 原文
第七条　农历九月初九（重阳节）为本市老人节。
-/

/- 全条。本市老人节是农历九月初九。 -/
def isSeniorsDay (lunarMonth lunarDay : Nat) : Bool :=
  lunarMonth == 9 && lunarDay == 9

theorem seniorsDayOnDoubleNinth (month day : Nat) :
    isSeniorsDay month day = true ↔ month = 9 ∧ day = 9 := by
  simp [isSeniorsDay]

example : isSeniorsDay 9 9 = true := by decide
example : isSeniorsDay 9 8 = false := by decide

/- 原文
第十八条　老年人不承担义务工、劳动积累工和各种集资。农村丧失劳动能力或生活特别困难的老年人以及七十周岁以上的老年人免除村提留、乡统筹费。
-/

/- 全条。老年人不承担义务工、劳动积累工和集资；农村丧失劳动能力或生活特别困难的老年人，以及年满七十周岁的老年人免除村提留和乡统筹费。 -/
inductive ContributionKind where
  | obligatoryLabor | laborAccumulation | fundraising | villageRetention | townshipPooling
  deriving DecidableEq

def contributionExempt (kind : ContributionKind)
    (isOlderPerson rural unableToWork severeHardship : Bool) (age : Nat) : Bool :=
  isOlderPerson &&
    match kind with
    | .obligatoryLabor | .laborAccumulation | .fundraising => true
    | .villageRetention | .townshipPooling =>
      decide (70 ≤ age) || (rural && (unableToWork || severeHardship))

theorem ageSeventyQualifiesForLocalFeeExemption :
    contributionExempt .villageRetention true false false false 70 = true ∧
    contributionExempt .townshipPooling true false false false 70 = true := by decide

example : contributionExempt .townshipPooling true true false true 69 = true := by decide
example : contributionExempt .villageRetention true true false false 69 = false := by decide

/- 原文
第二十条　为老年人提供优待的场所，应当设置"老年人优先"、"老年人优惠"、"老年人免费"、"老年人座席"等明显标志。
-/

/- 全条。提供老年人优待的场所须设置明显标志；条文列举优先、优惠、免费和座席等标志。 -/
def satisfiesSignRequirement (offersPreferentialTreatment hasConspicuousSign : Bool) : Bool :=
  !offersPreferentialTreatment || hasConspicuousSign

theorem inconspicuousSignFailsAtPreferentialVenue :
    satisfiesSignRequirement true false = false := by decide

example : satisfiesSignRequirement true true = true := by decide
example : satisfiesSignRequirement false false = true := by decide

end LocalLaw.«山东省».«济南市».«济南市保障老年人合法权益若干规定»
