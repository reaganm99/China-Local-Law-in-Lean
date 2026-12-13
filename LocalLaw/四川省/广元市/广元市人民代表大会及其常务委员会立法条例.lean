import Std

/- 《广元市人民代表大会及其常务委员会立法条例》
广元市人民代表大会 · 索引公布日 2025-04-07，施行日 2025-04-07
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
-/

namespace LocalLaw.«四川省».«广元市».«广元市人民代表大会及其常务委员会立法条例»

/- 原文
第四十九条　市人民代表大会及其常务委员会制定、修改、废止地方性法规，应当在市人民代表大会或者常务委员会审议表决两个月前，将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作委员会征询意见。
-/

/- 地方性法规草案在审议表决前的送询。制定、修改或废止地方性法规时，以审议表决日的两个月前为截止日，草案须按期分别送省人大法制委员会和省人大常委会法制工作委员会征询意见。日期以同一日序表示，截止日由审议表决日按历月确定后输入。 -/
def draftSentBy (deadline : Nat) (sentOn : Option Nat) : Bool :=
  match sentOn with
  | none => false
  | some date => date <= deadline

def draftConsultationTimely
    (twoMonthCutoff : Nat) (legalCommitteeSent legislativeAffairsSent : Option Nat) : Bool :=
  draftSentBy twoMonthCutoff legalCommitteeSent &&
    draftSentBy twoMonthCutoff legislativeAffairsSent

theorem consultation_requires_both_timely_submissions
    (cutoff first second : Nat)
    (timely : draftConsultationTimely cutoff (some first) (some second) = true) :
    first ≤ cutoff ∧ second ≤ cutoff := by
  simpa [draftConsultationTimely, draftSentBy, Bool.and_eq_true] using timely

example : draftConsultationTimely 100 (some 99) (some 100) = true := by decide
example : draftConsultationTimely 100 (some 99) (some 101) = false := by decide
example : draftConsultationTimely 100 none (some 100) = false := by decide

end LocalLaw.«四川省».«广元市».«广元市人民代表大会及其常务委员会立法条例»
