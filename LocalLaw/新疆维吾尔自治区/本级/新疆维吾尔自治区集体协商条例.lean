import Std

/- 《新疆维吾尔自治区集体协商条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区集体协商条例»

/- 原文
第十九条　用人单位和职工方产生协商代表时，可以各自确定候补协商代表一至两名。候补协商代表的产生程序、任期与协商代表相同。
协商代表因故不能继续参与集体协商的，由候补协商代表递补。
-/

/- 第一款候补人数。双方可以各自确定一至两名候补代表，也可不设。 -/
def alternateCountComplies (selects : Bool) (count : Nat) : Prop :=
  if selects then 1 ≤ count ∧ count ≤ 2 else count = 0

theorem selectedAlternatesOutsideRange (count : Nat) (outside : count = 0 ∨ 3 ≤ count) :
    ¬ alternateCountComplies true count := by
  unfold alternateCountComplies
  simp only [if_true]
  omega

example : alternateCountComplies true 2 := by unfold alternateCountComplies; decide
example : ¬ alternateCountComplies true 3 := by unfold alternateCountComplies; decide
example : alternateCountComplies false 0 := by unfold alternateCountComplies; decide

/- 原文
第二十条　协商代表产生后，应当于五日内在本单位公布。
协商代表履行职责的期限由被代表方确定。协商代表劳动合同期限短于任期的，自动延长至任期期满。协商代表严重违反劳动纪律、用人单位规章制度或者对用人单位利益造成重大损害的，退休或者本人不愿延长劳动合同期限的除外。
-/

/- 第二款劳动合同自动延长。劳动合同期限短于代表任期且无法定例外时，合同自动延长至任期期满。 -/
def automaticExtension (contractEnd termEnd : Nat)
    (seriousDisciplineViolation seriousRulesViolation majorHarm retired declines : Bool) : Prop :=
  contractEnd < termEnd ∧ seriousDisciplineViolation = false ∧
    seriousRulesViolation = false ∧ majorHarm = false ∧ retired = false ∧ declines = false

theorem noAutomaticExtensionAtOrBeyondTerm (contractEnd termEnd : Nat)
    (discipline rules harm retired declines : Bool) (h : termEnd ≤ contractEnd) :
    ¬ automaticExtension contractEnd termEnd discipline rules harm retired declines := by
  intro extension
  exact (Nat.not_lt_of_ge h) extension.1

example : automaticExtension 6 12 false false false false false := by unfold automaticExtension; decide
example : ¬ automaticExtension 6 12 false false false false true := by unfold automaticExtension; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区集体协商条例»
