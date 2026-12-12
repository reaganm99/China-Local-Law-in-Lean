import Std

/- 《宁夏回族自治区厂务公开条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2006-07-21
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区厂务公开条例»

/- 原文
第九条　厂务公开的基本形式是职工大会或者职工代表大会。在职工大会或者职工代表大会闭会期间，可以通过职工代表团（组）长联席会、厂情发布会、情况通报会等形式公开。
企业应当设立固定的厂务公开栏，及时公布应当公开的事项，公布的时间不得少于十五日。
厂务公开的一般性和临时性事项可以通过内部信息网络、广播、电视、内部报刊、墙报等形式进行。
-/

/- 企业在固定厂务公开栏公布应当公开的事项。企业须在固定厂务公开栏及时公布应当公开的事项，公布时间至少十五日。 -/
def noticeBoardPostingCompliant (fixedBoard timely : Bool) (days : Nat) : Prop :=
  fixedBoard = true ∧ timely = true ∧ 15 ≤ days

theorem noticeBoardCompliancePreservedByLongerPosting
    (fixedBoard timely : Bool) (days longer : Nat)
    (compliant : noticeBoardPostingCompliant fixedBoard timely days)
    (extended : days ≤ longer) :
    noticeBoardPostingCompliant fixedBoard timely longer :=
  ⟨compliant.1, compliant.2.1, Nat.le_trans compliant.2.2 extended⟩

example : noticeBoardPostingCompliant true true 15 := by
  unfold noticeBoardPostingCompliant
  decide
example : ¬ noticeBoardPostingCompliant true true 14 := by
  unfold noticeBoardPostingCompliant
  decide

/- 原文
第十条　企业的工会应当采取多种形式组织职工对本单位厂务公开工作情况进行经常性监督，并将职工的意见和建议及时反馈给单位厂务公开工作机构。
企业的厂务公开工作机构对工会反馈的意见和建议，应当在三十日内给予答复或者说明，对需要整改的事项提出整改措施。
-/

/- 企业厂务公开工作机构处理工会反馈的意见和建议。机构应在三十日内答复或者说明，对需要整改的事项提出整改措施。 -/
def unionFeedbackHandled (days : Nat) (answered explained needsRemediation proposedMeasures : Bool) : Prop :=
  days ≤ 30 ∧ (answered = true ∨ explained = true) ∧
    (needsRemediation = true → proposedMeasures = true)

theorem requiredRemediationCannotBeOmitted (days : Nat) (answered explained : Bool) :
    ¬ unionFeedbackHandled days answered explained true false := by
  intro handled
  have impossible : false = true := handled.2.2 rfl
  cases impossible

example : unionFeedbackHandled 30 false true true true := by
  unfold unionFeedbackHandled
  decide
example : ¬ unionFeedbackHandled 30 true false true false := by
  unfold unionFeedbackHandled
  decide
example : ¬ unionFeedbackHandled 31 true false false false := by
  unfold unionFeedbackHandled
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区厂务公开条例»
