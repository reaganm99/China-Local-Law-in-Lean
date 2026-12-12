import Std

/- 《丽水市制定地方性法规条例》
丽水市人民代表大会 · 索引公布日 2024-12-18，施行日 2024-12-18
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市制定地方性法规条例»

/- 原文
第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的五日前将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 常委会会议议程内法规案的草案和有关材料分发。一般情况下，常委会办公室须至少提前五日向常委会组成人员分发草案及有关材料；特殊情况不触发本条的一般时限 -/
def meetingDispatchCompliant (onAgenda specialCase sentDraft sentMaterials : Bool)
    (daysAhead : Nat) : Prop :=
  onAgenda = true → specialCase = false →
    sentDraft = true ∧ sentMaterials = true ∧ 5 ≤ daysAhead

theorem missingMeetingMaterialsFails (daysAhead : Nat) :
    ¬ meetingDispatchCompliant true false true false daysAhead := by
  intro compliant
  have h := (compliant rfl rfl).2.1
  cases h

example : meetingDispatchCompliant true false true true 5 := by
  unfold meetingDispatchCompliant
  decide
example : ¬ meetingDispatchCompliant true false true true 4 := by
  unfold meetingDispatchCompliant
  decide
example : meetingDispatchCompliant true true true true 4 := by
  unfold meetingDispatchCompliant
  decide

/- 原文
第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 一次常委会会议审议后交付表决的准入条件。由主任会议决定；紧急情形，或调整事项较单一、仅部分修改之一且各方面意见较一致，可以采用一次审议路径 -/
def singleReviewPermitted (directorDecision simpleSubject partialAmendment
    relativelyConsistent urgent : Bool) : Prop :=
  directorDecision = true ∧
    (((simpleSubject = true ∨ partialAmendment = true) ∧
      relativelyConsistent = true) ∨ urgent = true)

theorem urgencySufficesAfterDirectorDecision
    (simpleSubject partialAmendment relativelyConsistent : Bool) :
    singleReviewPermitted true simpleSubject partialAmendment relativelyConsistent true :=
  ⟨rfl, Or.inr rfl⟩

example : singleReviewPermitted true false true true false := by
  unfold singleReviewPermitted
  decide
example : ¬ singleReviewPermitted true true false false false := by
  unfold singleReviewPermitted
  decide
example : ¬ singleReviewPermitted false true true true true := by
  unfold singleReviewPermitted
  decide

end LocalLaw.«浙江省».«丽水市».«丽水市制定地方性法规条例»
