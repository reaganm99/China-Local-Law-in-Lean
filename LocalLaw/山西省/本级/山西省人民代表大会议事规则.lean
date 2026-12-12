import Std

/- 《山西省人民代表大会议事规则》
山西省人民代表大会 · 索引公布日 2024-01-27，施行日 2024-01-27
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会议事规则»

/- 原文
第六条　代表大会会议每年至少举行一次，一般于每年第一季度举行。会议召开的日期由省人民代表大会常务委员会（以下简称常务委员会）决定并予以公布。
遇有特殊情况，常务委员会可以决定提前或者推迟召开会议。提前或者推迟召开会议的日期不能在当次会议上决定的，常务委员会可以另行决定，或者授权常务委员会主任会议决定并予以公布。
常务委员会认为必要，或者经过五分之一以上代表提议，可以临时召开代表大会会议。
-/

/- 临时召开代表大会会议的启动条件。常委会认为必要或五分之一以上代表提议，可以临时召开会议。 -/
def specialMeetingAllowed (committeeDeemsNecessary : Bool) (proposers total : Nat) : Bool :=
  committeeDeemsNecessary || decide (total ≤ 5 * proposers)

theorem specialMeetingOfCommittee (proposers total : Nat) :
    specialMeetingAllowed true proposers total = true := by
  rfl

example : specialMeetingAllowed false 20 100 = true := by decide
example : specialMeetingAllowed false 19 100 = false := by decide

/- 原文
第二十九条　代表十人以上联名可以对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案，由主席团决定是否提交代表团审议和提请全体会议表决。
-/

/- 书面修正案的提出条件。十名以上代表联名可就已列入议程的议案或者准备交付表决的决议草案提出书面修正案。 -/
def writtenAmendmentAllowed (signers : Nat) (isWritten onAgenda readyDraftResolution : Bool) : Bool :=
  decide (10 ≤ signers) && isWritten && (onAgenda || readyDraftResolution)

theorem amendmentNeedsTen (signers : Nat) (isWritten onAgenda readyDraftResolution : Bool)
    (tooFew : signers < 10) :
    writtenAmendmentAllowed signers isWritten onAgenda readyDraftResolution = false := by
  have belowThreshold : ¬ 10 ≤ signers := Nat.not_le_of_lt tooFew
  simp [writtenAmendmentAllowed, belowThreshold]

example : writtenAmendmentAllowed 10 true false true = true := by decide
example : writtenAmendmentAllowed 11 true false false = false := by decide

/- 原文
第五十九条　主席团认为必要时，可以召开全体会议进行大会发言。
代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名；临时要求发言的，应当经大会执行主席同意。
代表在全体会议上发言的，每人可以就同一议题发言两次，每次不超过十分钟；经大会执行主席同意，可以适当延长发言时间。
-/

/- 全体会议同一议题发言的次数和时间。同一议题每人至多发言两次，每次至多十分钟，经大会执行主席同意可以延长时间。 -/
def plenarySpeechWithinLimits
    (priorSpeeches minutes : Nat) (extensionApproved : Bool) : Bool :=
  decide (priorSpeeches < 2) && (decide (minutes ≤ 10) || extensionApproved)

theorem extensionDoesNotPermitThirdSpeech (minutes : Nat) :
    plenarySpeechWithinLimits 2 minutes true = false := by
  rfl

example : plenarySpeechWithinLimits 1 11 true = true := by decide
example : plenarySpeechWithinLimits 1 11 false = false := by decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会议事规则»
