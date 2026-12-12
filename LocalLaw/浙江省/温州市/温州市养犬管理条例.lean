import Std

/- 《温州市养犬管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2020-04-07，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
-/

namespace LocalLaw.«浙江省».«温州市».«温州市养犬管理条例»

/- 原文
第二十二条　限养区内，因犬只生育超过限养数量或者其他原因不符合登记条件，不能办理养犬登记的，养犬人应当将犬只自行妥善处置或者送交犬只收容留检场所。
-/

/- 限养区内不能办理的养犬登记。因生育超量或因其他原因不符合登记条件，且不能登记时，须自行妥善处置或送收容留检场所。 -/
def article22DisposalOK (restricted excessFromBirth otherwiseIneligible
    cannotRegister disposedProperly delivered : Bool) : Bool :=
  !(restricted && (excessFromBirth || otherwiseIneligible) && cannotRegister) ||
    disposedProperly || delivered

theorem article22_disposal_alternatives (disposedProperly delivered : Bool) :
    article22DisposalOK true true false true disposedProperly delivered =
      (disposedProperly || delivered) := rfl

example : article22DisposalOK true false true true false true = true := rfl
example : article22DisposalOK true true false true false false = false := rfl

/- 原文
第三十六条　养犬人违反本条例规定，一年内被行政处罚三次以上或者被没收犬只的，自最后一次行政处罚作出之日起三年内不予办理养犬登记。
-/

/- 违法养犬人的登记限制。违反条例且一年内被行政处罚至少三次或被没收犬只的，以最后一次行政处罚作出日为起点，在三年内不办理登记。 -/
def article36RegistrationBar (violated confiscated withinThreeYears : Bool)
    (penaltiesWithinOneYear : Nat) : Bool :=
  violated && (decide (3 ≤ penaltiesWithinOneYear) || confiscated) && withinThreeYears

theorem article36_threshold_or_confiscation (confiscated : Bool) (penalties : Nat) :
    article36RegistrationBar true confiscated true 3 = true ∧
      article36RegistrationBar true true true penalties = true := by
  constructor
  · rfl
  · simp [article36RegistrationBar]

example : article36RegistrationBar true true true 1 = true := rfl
example : article36RegistrationBar true false true 2 = false := rfl
example : article36RegistrationBar true true false 4 = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市养犬管理条例»
