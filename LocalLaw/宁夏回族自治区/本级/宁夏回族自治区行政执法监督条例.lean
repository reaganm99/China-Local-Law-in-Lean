import Std

/- 《宁夏回族自治区行政执法监督条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2021-11-30
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区行政执法监督条例»

/- 原文
第十五条　行政执法主体应当建立举报、投诉制度，确定受理举报、投诉的机构和人员，公布举报、投诉电话，接受公民、法人和其他组织对其行政执法活动的监督。
行政执法主体收到举报、投诉后应当在法定期限内予以答复，没有法定期限的，应当在七个工作日内予以答复。
-/

/- 第二款。收到举报、投诉后依法定期限答复；没有法定期限时，七个工作日内答复。 -/
def oversightReplyTimely (statutoryLimit : Option Nat) (elapsedDays : Nat) : Prop :=
  match statutoryLimit with
  | some limit => elapsedDays ≤ limit
  | none => elapsedDays ≤ 7

theorem defaultReplyLimitIsSevenWorkingDays {elapsedWorkingDays : Nat}
    (h : oversightReplyTimely none elapsedWorkingDays) : elapsedWorkingDays ≤ 7 := h

example : oversightReplyTimely none 7 := by
  unfold oversightReplyTimely
  decide

example : ¬ oversightReplyTimely (some 5) 6 := by
  unfold oversightReplyTimely
  decide

/- 原文
第二十四条　在实施行政执法监督过程中，监督机关或监督机构认为需要举行听证的；公民、法人和其他组织要求举行听证，监督机关、监督机构认为有必要的，应当举行听证。
-/

/- 听证义务。监督机关或机构认为需要听证，或者收到公民、法人或其他组织的申请并认为有必要时，应当举行听证。 -/
def hearingRequired
    (authorityInitiates qualifyingRequest authorityFindsNecessary : Bool) : Prop :=
  authorityInitiates = true ∨
    (qualifyingRequest = true ∧ authorityFindsNecessary = true)

theorem requestAloneDoesNotRequireHearing :
    ¬ hearingRequired false true false := by
  unfold hearingRequired
  decide

example : hearingRequired false true true := by
  unfold hearingRequired
  decide

example : ¬ hearingRequired false false true := by
  unfold hearingRequired
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区行政执法监督条例»
