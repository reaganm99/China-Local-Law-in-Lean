import Std

/- 《宁夏回族自治区公民举报保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1991-12-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公民举报保护条例»

/- 原文
第七条　各级举报机构应在接到举报后的十五日内做出处理决定。属于举报机构受理范围，举报事实基本清楚的署名举报，告知举报人予以受理；不属举报机构受理范围的，告知举报人向有管辖权的单位投诉，也可经举报人同意转办。
属于举报机构受理范围，举报事实基本清楚的匿名举报，应及时办理。
-/

/- 署名举报的受理告知。处理决定以接到举报后十五日内为限，对属受理范围、事实基本清楚的署名举报告知予以受理。 -/
def timelyNamedAcceptance (days : Nat) (inScope clearFacts signed : Bool) : Prop :=
  days ≤ 15 ∧ inScope = true ∧ clearFacts = true ∧ signed = true

theorem timelyNamedAcceptanceConditions (days : Nat) (inScope clearFacts signed : Bool)
    (h : timelyNamedAcceptance days inScope clearFacts signed) :
    days ≤ 15 ∧ inScope = true :=
  ⟨h.1, h.2.1⟩

example : timelyNamedAcceptance 15 true true true := by
  unfold timelyNamedAcceptance
  decide

example : ¬ timelyNamedAcceptance 16 true true true := by
  unfold timelyNamedAcceptance
  decide

example : ¬ timelyNamedAcceptance 15 true true false := by
  unfold timelyNamedAcceptance
  decide

/- 原文
第九条　举报人对举报案件处理结果有异议的，可在接到答复后十五日内，向办案单位申请复议。办案单位应在接到复议申请后的一个月内，将复议结果告知举报人。
-/

/- 举报处理结果复议申请与复议结果告知期限。举报人对处理结果有异议的，可在接到答复后十五日内向办案单位申请复议；办案单位应自收到申请起一个月内告知结果。 -/
def complaintReviewTimely (disagrees : Bool) (daysFromReply monthsFromApplication : Nat) :
    Prop :=
  disagrees = true ∧ daysFromReply ≤ 15 ∧ monthsFromApplication ≤ 1

theorem reviewNoticeWithinOneMonth (disagrees : Bool) (days months : Nat)
    (h : complaintReviewTimely disagrees days months) : months ≤ 1 :=
  h.2.2

example : complaintReviewTimely true 15 1 := by
  unfold complaintReviewTimely
  decide

example : ¬ complaintReviewTimely true 16 1 := by
  unfold complaintReviewTimely
  decide

example : ¬ complaintReviewTimely true 15 2 := by
  unfold complaintReviewTimely
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公民举报保护条例»
