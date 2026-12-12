import Std

/- 《新疆维吾尔自治区厂务公开条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2008-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区厂务公开条例»

/- 原文
第十条　厂务公开的基本形式是职工（代表）大会。
在职工（代表）大会闭会期间，可以通过职工代表团（组）长联席会、厂情发布会、内部信息网络、内部广播电视、报刊、墙报等形式及时公开。
企事业单位应当设立固定的便于职工阅览的厂务公开栏，公布事项的时间不少于15日。
-/

/- 第三款固定公开栏的设置和公布期限。公开栏须固定、便于职工阅览，且事项公布不少于十五日。 -/
def noticeBoardMeets (fixed readable : Bool) (days : Nat) : Prop :=
  fixed = true ∧ readable = true ∧ 15 ≤ days

theorem shortPostingFails (fixed readable : Bool) (days : Nat)
    (short : days < 15) : ¬ noticeBoardMeets fixed readable days := by
  intro h
  have duration := h.2.2
  omega

example : noticeBoardMeets true true 15 := by unfold noticeBoardMeets; decide
example : ¬ noticeBoardMeets true true 14 := by unfold noticeBoardMeets; decide
example : ¬ noticeBoardMeets false true 30 := by unfold noticeBoardMeets; decide

/- 原文
第十三条　企事业单位的工会应当采取多种形式组织职工对本单位执行厂务公开制度的情况进行经常性监督，并将职工的意见和建议及时反馈给单位厂务公开责任人。
企事业单位厂务公开责任人对工会反馈的意见和建议应当在30日内给予答复或者说明，对需要整改的事项应当采取措施进行整改，并将整改情况及时公开。
-/

/- 第二款责任人收到工会反馈后的答复与整改。三十日内答复或说明；需要整改时，采取整改措施并及时公开整改情况。 -/
def feedbackHandled (days : Nat) (answered explained needsCorrection corrected disclosed : Bool) :
    Prop :=
  days ≤ 30 ∧ (answered = true ∨ explained = true) ∧
    (needsCorrection = true → corrected = true ∧ disclosed = true)

theorem neededCorrectionRequiresDisclosure (days : Nat) (answered explained corrected : Bool) :
    ¬ feedbackHandled days answered explained true corrected false := by
  intro h
  have disclosed := (h.2.2 rfl).2
  cases disclosed

example : feedbackHandled 30 false true true true true := by unfold feedbackHandled; decide
example : feedbackHandled 30 true false false false false := by unfold feedbackHandled; decide
example : ¬ feedbackHandled 30 true false true true false := by unfold feedbackHandled; decide
example : ¬ feedbackHandled 31 true false false false false := by unfold feedbackHandled; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区厂务公开条例»
