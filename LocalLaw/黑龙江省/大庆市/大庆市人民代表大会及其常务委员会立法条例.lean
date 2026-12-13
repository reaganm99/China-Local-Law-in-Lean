import Std

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«黑龙江省».«大庆市».«草案征求意见»

/- 原文 · 第五十九条
第五十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案修改文稿向相关领域的市人民代表大会代表以及有关部门、组织、专家和基层立法联系点征求意见，并向社会公布征求意见，但经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日，但特殊情况的除外。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«黑龙江省».«大庆市».«草案征求意见»


/- 《大庆市人民代表大会及其常务委员会立法条例》
大庆市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市人民代表大会及其常务委员会立法条例».Extra45

/- 原文
第四十五条　经市人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以依照本章规定的程序重新提出。
-/

/- 市人民代表大会全体会议表决未通过的地方性法规案。提案人认为必须制定的，可以依照本章程序重新提出。 -/
def mayResubmitAfterPlenaryVote (rejectedByPlenaryVote proponentDeemsNecessary : Bool) : Prop :=
  rejectedByPlenaryVote = true ∧ proponentDeemsNecessary = true

theorem plenary_resubmission_eligible
    (proponentDeemsNecessary : Bool) (h : proponentDeemsNecessary = true) :
    mayResubmitAfterPlenaryVote true proponentDeemsNecessary := ⟨rfl, h⟩

example : mayResubmitAfterPlenaryVote true true := by
  unfold mayResubmitAfterPlenaryVote
  decide
example : ¬ mayResubmitAfterPlenaryVote true false := by
  unfold mayResubmitAfterPlenaryVote
  decide
example : ¬ mayResubmitAfterPlenaryVote false true := by
  unfold mayResubmitAfterPlenaryVote
  decide

/- 原文
第七十四条　经常务委员会会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以依照本章规定的程序重新提出。
-/

/- 市人大常委会会议表决未通过的地方性法规案。提案人认为必须制定的，可以依照本章程序重新提出。 -/
def mayResubmitAfterCommitteeVote (rejectedByCommitteeVote proponentDeemsNecessary : Bool) : Prop :=
  rejectedByCommitteeVote = true ∧ proponentDeemsNecessary = true

theorem committee_resubmission_eligible (rejectedByCommitteeVote : Bool) :
    mayResubmitAfterCommitteeVote rejectedByCommitteeVote true ↔
      rejectedByCommitteeVote = true := by
  simp [mayResubmitAfterCommitteeVote]

example : mayResubmitAfterCommitteeVote true true := by
  unfold mayResubmitAfterCommitteeVote
  decide
example : ¬ mayResubmitAfterCommitteeVote true false := by
  unfold mayResubmitAfterCommitteeVote
  decide
example : ¬ mayResubmitAfterCommitteeVote false true := by
  unfold mayResubmitAfterCommitteeVote
  decide

/- 原文
第八十条　地方性法规适用中，如果与部门规章对同一事项的规定不一致，不能确定如何适用时，执行机关应当向市人民代表大会常务委员会及时报告，由市人民代表大会常务委员会履行有关程序，依法报请国务院提出处理意见。
-/

/- 地方性法规适用中与部门规章对同一事项的规定不一致，且不能确定如何适用的情形。执行机关须及时报告市人大常委会，由该常委会履行有关程序并依法报请国务院提出处理意见。 -/
def conflictReferralRequired
    (localRegulationInApplication sameMatter inconsistent applicationUndetermined : Bool) : Prop :=
  localRegulationInApplication = true ∧ sameMatter = true ∧ inconsistent = true ∧
    applicationUndetermined = true

theorem unresolved_conflict_triggers_referral (applicationUndetermined : Bool) :
    conflictReferralRequired true true true applicationUndetermined ↔
      applicationUndetermined = true := by
  simp [conflictReferralRequired]

example : conflictReferralRequired true true true true := by
  unfold conflictReferralRequired
  decide
example : ¬ conflictReferralRequired true true true false := by
  unfold conflictReferralRequired
  decide
example : ¬ conflictReferralRequired true false true true := by
  unfold conflictReferralRequired
  decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市人民代表大会及其常务委员会立法条例».Extra45
