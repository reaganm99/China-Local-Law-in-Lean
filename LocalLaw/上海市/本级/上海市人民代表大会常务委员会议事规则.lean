import Std

/- 《上海市人民代表大会常务委员会议事规则》
上海市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-09-22
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
-/

namespace LocalLaw.«上海市».«上海市人民代表大会常务委员会议事规则»

/- 原文
第四十四条　常务委员会组成人员和列席会议的人员在全体会议上对会议议题的审议发言，第一次不超过八分钟，经主持人同意的，可以延长五分钟；第二次对同一议题的发言不超过五分钟。
对于超过时间或者与议题无关的发言，会议主持人可以加以制止。
在常务委员会会议上的发言，由常务委员会办事机构工作人员记录、存档。在分组会议上的发言，经发言人核对签字后，编印会议简报。会议简报可以为纸质版或者电子版。
-/

/- 全体会议上对同一会议议题的第一、第二次审议发言。首次通常限八分钟，主持人同意可延长五分钟；第二次限五分钟。 -/
def firstSpeechWithinTime (minutes : Nat) (chairConsents : Bool) : Prop :=
  minutes ≤ (if chairConsents then 13 else 8)

def secondSpeechWithinTime (minutes : Nat) : Prop :=
  minutes ≤ 5

theorem longFirstSpeechNeedsConsent (minutes : Nat) (chairConsents : Bool)
    (over : 8 < minutes) (within : minutes ≤ 13) :
    firstSpeechWithinTime minutes chairConsents ↔ chairConsents = true := by
  cases chairConsents <;> simp [firstSpeechWithinTime, Nat.not_le.mpr over, within]

example : firstSpeechWithinTime 13 true := by
  unfold firstSpeechWithinTime
  decide

example : ¬ firstSpeechWithinTime 9 false := by
  unfold firstSpeechWithinTime
  decide

example : secondSpeechWithinTime 5 := by
  unfold secondSpeechWithinTime
  decide

example : ¬ secondSpeechWithinTime 6 := by
  unfold secondSpeechWithinTime
  decide

end LocalLaw.«上海市».«上海市人民代表大会常务委员会议事规则»


/- 《上海市人民代表大会常务委员会议事规则》
上海市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-09-22
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
-/

namespace LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会议事规则».Extra13

/- 原文
第十三条　列席常务委员会会议的人员有发言权，没有表决权。
-/

/- 全文。列席常委会会议人员可发言，无表决权。 -/
def standingCommitteeObserverRights13 (observer maySpeak mayVote : Bool) : Bool := observer && maySpeak && !mayVote
theorem standingCommitteeObserverRights13Positive : standingCommitteeObserverRights13 true true false = true := rfl
example : standingCommitteeObserverRights13 true true false = true := rfl
example : standingCommitteeObserverRights13 true true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会议事规则».Extra13
