import Std

/- 《哈尔滨市立法听证规定》
哈尔滨市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281aeef55bff
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市立法听证规定»

/- 原文
第二条　市人民代表大会及其常务委员会在制定地方性法规或者市人民政府在制定规章过程中，以举行听证会的形式，直接听取公民、法人或者其他组织对地方性法规草案、规章草案意见的活动，适用本规定。
-/

/- 听证规定适用范围。制定地方性法规或市政府规章过程中，以听证会直接听取所列主体的草案意见 -/
inductive DraftProcess
  | cityCongressLegislation | standingCommitteeLegislation | cityGovernmentRule | other

def coveredDraftProcess : DraftProcess → Bool
  | .cityCongressLegislation | .standingCommitteeLegislation | .cityGovernmentRule => true
  | .other => false

def coveredLegislativeHearing (process : DraftProcess)
    (hearingMeeting directDraftOpinions : Bool) : Bool :=
  coveredDraftProcess process && hearingMeeting && directDraftOpinions

theorem legislativeHearing_requiresMeeting (process : DraftProcess) (opinions : Bool) :
    coveredLegislativeHearing process false opinions = false := by
  simp [coveredLegislativeHearing]

example : coveredLegislativeHearing .cityGovernmentRule true true = true := by decide
example : coveredLegislativeHearing .other true true = false := by decide

/- 原文
第二十六条　听证陈述人享有平等的发言权。
-/

/- 听证陈述人的发言资格。听证陈述人享有平等的发言权 -/
def hasHearingSpeakingRight (isPresenter : Bool) : Prop :=
  isPresenter = true

theorem hearingPresenters_equalSpeakingRights (first second : Bool)
    (firstPresenter : first = true) (secondPresenter : second = true) :
    hasHearingSpeakingRight first ↔ hasHearingSpeakingRight second := by
  simp [hasHearingSpeakingRight, firstPresenter, secondPresenter]

example : hasHearingSpeakingRight true := by simp [hasHearingSpeakingRight]
example : ¬ hasHearingSpeakingRight false := by simp [hasHearingSpeakingRight]

/- 原文
第三十五条　听证会的全部活动应当记入听证记录，由听证主持人、听证陈述人或者其代理人、证人和记录人员签名，并存档备查。
-/

/- 听证记录与存档。全部活动入记录，相关人员签名并存档备查 -/
def completeHearingRecord (allActivities chair presenterOrAgent witness
    recorder archived : Bool) : Bool :=
  allActivities && chair && presenterOrAgent && witness && recorder && archived

theorem hearingRecord_requiresArchiving (activities chair presenter witness recorder : Bool) :
    completeHearingRecord activities chair presenter witness recorder false = false := by
  simp [completeHearingRecord]

example : completeHearingRecord true true true true true true = true := by decide
example : completeHearingRecord true true true false true true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市立法听证规定»
