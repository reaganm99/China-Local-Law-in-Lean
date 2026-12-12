import Std

/-
《北京市乡、民族乡、镇人民代表大会工作条例》 · 2026年7月31日通过，2026年9月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
-/

namespace LocalLaw.«北京市».«乡镇人大工作»

/- 原文
第十四条　乡、民族乡、镇人民代表大会会议，每半年至少举行一次；每年的第一次会议，应当不迟于三月底举行。

会议召开的日期由主席团决定，并予以公布。遇有特殊情况，主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，主席团可以另行决定，并予以公布。

主席团认为必要，或者经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。

乡、民族乡、镇人民代表大会会议，必须有三分之二以上代表出席，始得举行。
-/

/- 分别检验临时召集的事由和举行会议的最低出席人数。 -/
def temporaryConvocationAllowed (bureauDeemsNecessary : Bool) (total proposing : Nat) : Prop :=
  bureauDeemsNecessary = true ∨ total ≤ 5 * proposing

def meetingQuorum (total attending : Nat) : Prop :=
  2 * total ≤ 3 * attending

theorem proposalThresholdSuffices (total proposing : Nat)
    (enough : total ≤ 5 * proposing) :
    temporaryConvocationAllowed false total proposing :=
  Or.inr enough

example : temporaryConvocationAllowed false 30 6 := by
  unfold temporaryConvocationAllowed
  decide
example : ¬ temporaryConvocationAllowed false 30 5 := by
  unfold temporaryConvocationAllowed
  decide
example : meetingQuorum 30 20 := by
  unfold meetingQuorum
  decide
example : ¬ meetingQuorum 30 19 := by
  unfold meetingQuorum
  decide

/- 原文
第十七条　乡、民族乡、镇人民代表大会会议召开三日前，主席团将会议时间和主要事项通知代表，并至少提前一日将会议文件送交代表。临时召集的会议，不受上述时间规定限制。
-/

/- 输入通知和送交文件各自提前的天数，仅检验本条时限。 -/
def meetingLeadTimesMet (temporary : Bool) (noticeDays documentDays : Nat) : Prop :=
  temporary = true ∨ (3 ≤ noticeDays ∧ 1 ≤ documentDays)

theorem temporaryMeetingExemptFromLeadTimes (noticeDays documentDays : Nat) :
    meetingLeadTimesMet true noticeDays documentDays :=
  Or.inl rfl

example : meetingLeadTimesMet false 3 1 := by
  unfold meetingLeadTimesMet
  decide
example : ¬ meetingLeadTimesMet false 2 1 := by
  unfold meetingLeadTimesMet
  decide
example : ¬ meetingLeadTimesMet false 3 0 := by
  unfold meetingLeadTimesMet
  decide
example : meetingLeadTimesMet true 0 0 := by
  unfold meetingLeadTimesMet
  decide

/- 原文
第二十三条　乡、民族乡、镇人民代表大会进行选举和通过决议、决定，以全体代表的过半数通过，选举和表决结果由会议主持人当场宣布。
-/

/- total 是全体代表人数，输入已核定的赞成票数。 -/
def resolutionPassesThreshold (total votes : Nat) : Prop :=
  total < 2 * votes

theorem exactlyHalfDoesNotPass (votes : Nat) :
    ¬ resolutionPassesThreshold (2 * votes) votes := by
  simp [resolutionPassesThreshold]

example : resolutionPassesThreshold 30 16 := by
  unfold resolutionPassesThreshold
  decide
example : ¬ resolutionPassesThreshold 30 15 := by
  unfold resolutionPassesThreshold
  decide

/- 原文
第三十二条　补选乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，应当召开人民代表大会会议。补选时，候选人数可以多于应选人数，也可以同应选人数相等。选举办法由本级人民代表大会决定。
-/

/- 用于本条列举职务的补选，检验是否召开会议及候选人是否足额。 -/
def officeByElectionConditions (meetingHeld : Bool) (seats candidates : Nat) : Prop :=
  meetingHeld = true ∧ seats ≤ candidates

theorem officeByElectionRequiresMeeting (meetingHeld : Bool) (seats candidates : Nat)
    (conditions : officeByElectionConditions meetingHeld seats candidates) :
    meetingHeld = true :=
  conditions.1

example : officeByElectionConditions true 2 2 := by
  unfold officeByElectionConditions
  decide
example : officeByElectionConditions true 2 3 := by
  unfold officeByElectionConditions
  decide
example : ¬ officeByElectionConditions false 2 2 := by
  unfold officeByElectionConditions
  decide
example : ¬ officeByElectionConditions true 2 1 := by
  unfold officeByElectionConditions
  decide

end LocalLaw.«北京市».«乡镇人大工作»
