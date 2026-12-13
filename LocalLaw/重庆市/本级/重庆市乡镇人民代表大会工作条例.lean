import Std

/- 《重庆市乡镇人民代表大会工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-03-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
-/

namespace LocalLaw.«重庆市».«重庆市乡镇人民代表大会工作条例»

/- 原文
第八条　乡、民族乡、镇人民代表大会会议一般每年举行两次，其中的一次会议应当安排听取和审议专项工作报告等议题。每次会议不少于一天，有选举事项时，会期适当增加。会议文件应当提前送达与会代表。
经过五分之一以上代表提议，可以临时召集乡、民族乡、镇人民代表大会会议。
-/

/- 临时会议代表提议门槛。提议代表达到全体代表五分之一即可满足提议门槛。 -/
def temporaryMeetingProposal (total proposers : Nat) : Prop :=
  total ≤ 5 * proposers

theorem temporaryProposalOfFifteen (proposers : Nat) :
    temporaryMeetingProposal 15 proposers ↔ 3 ≤ proposers := by
  unfold temporaryMeetingProposal
  omega

example : temporaryMeetingProposal 15 3 := by
  unfold temporaryMeetingProposal
  decide
example : ¬ temporaryMeetingProposal 15 2 := by
  unfold temporaryMeetingProposal
  decide

/- 原文
第二十二条　乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人，由本级人民代表大会主席团或者代表十人以上书面联名提出。
主席团提名的候选人人数，每一代表与其他代表联合提名的候选人人数，均不得超过应选名额。
提名人应当如实介绍所提名的候选人的情况。
-/

/- 候选人书面联名提名和名额上限。主席团可以提名，代表提名须十人以上书面联名，两种方式均受应选名额限制。 -/
def nominationMeetsRequirements (byPresidium writtenJointly : Bool)
    (signers candidates seats : Nat) : Prop :=
  (byPresidium = true ∨ (writtenJointly = true ∧ 10 ≤ signers)) ∧ candidates ≤ seats

theorem jointNominationAtSeatLimit (signers seats : Nat) (enough : 10 ≤ signers) :
    nominationMeetsRequirements false true signers seats seats :=
  ⟨Or.inr ⟨rfl, enough⟩, Nat.le_refl seats⟩

example : nominationMeetsRequirements true false 0 2 2 := by
  unfold nominationMeetsRequirements
  decide
example : ¬ nominationMeetsRequirements false true 9 2 2 := by
  unfold nominationMeetsRequirements
  decide
example : ¬ nominationMeetsRequirements true false 0 3 2 := by
  unfold nominationMeetsRequirements
  decide

/- 原文
第二十四条　选举采用无记名投票方式。代表对确定的候选人，可以投赞成票，可以投反对票，可以依照选举办法的规定另选他人，也可以弃权。
每次选举所收回的选票数，等于或者少于发出的选票数的选举有效，多于发出的选票数的选举无效。
每一选票所选的人数，等于或者少于规定应选名额的有效，多于应选名额的作废。
-/

/- 收回票数与单票选择人数。分别检查收回票数是否超过发出票数，以及单票所选人数是否超过应选名额。 -/
def electionCountValid (issued returned : Nat) : Prop := returned ≤ issued

def individualBallotValid (seats selected : Nat) : Prop := selected ≤ seats

theorem ballotCountsAtLimits (issued seats : Nat) :
    electionCountValid issued issued ∧ individualBallotValid seats seats :=
  ⟨Nat.le_refl issued, Nat.le_refl seats⟩

example : electionCountValid 20 19 ∧ individualBallotValid 3 2 := by
  unfold electionCountValid individualBallotValid
  decide
example : ¬ electionCountValid 20 21 := by
  unfold electionCountValid
  decide
example : ¬ individualBallotValid 3 4 := by
  unfold individualBallotValid
  decide

/- 原文
第三十四条　乡、民族乡、镇人民代表大会主席团每个季度至少召开一次会议。主席团会议必须有全体成员的过半数出席，始得举行。主席团的决议和决定，以全体成员的过半数通过。
主席团召开会议时，根据需要，可以邀请本行政区域内的各级人民代表大会部分代表和有关单位负责人列席。
-/

/- 主席团会议和决议决定的票数。出席人数和赞成人数均须分别超过全体成员半数。 -/
def presidiumDecisionThresholds (members present affirmative : Nat) : Prop :=
  members < 2 * present ∧ members < 2 * affirmative

theorem halfAttendanceInsufficient (half : Nat) :
    ¬ presidiumDecisionThresholds (2 * half) half half := by
  unfold presidiumDecisionThresholds
  omega

example : presidiumDecisionThresholds 8 6 5 := by
  unfold presidiumDecisionThresholds
  decide
example : ¬ presidiumDecisionThresholds 8 6 4 := by
  unfold presidiumDecisionThresholds
  decide

end LocalLaw.«重庆市».«重庆市乡镇人民代表大会工作条例»


/- 《重庆市乡镇人民代表大会工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-03-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
-/

namespace LocalLaw.«重庆市».«本级».«重庆市乡镇人民代表大会工作条例».Extra44

/- 原文
第四十四条　乡、民族乡、镇人民代表大会代表根据主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，听取本级人民政府情况通报，对本级人民政府和有关单位的工作开展视察、执法检查、专题调研和评议等活动。
代表在前款各项活动中不直接处理问题。
-/

/- 代表活动范围。主席团安排乡镇人大代表听取汇报、监督调研、评议等；不得在活动中直接处理问题。 -/
def townshipConstituencyActivities (underPresidiumArrangement representativeCoveredActivity focusesOnPublicIssues doesNotHandleIssuesDirectly : Bool) : Bool :=
  !(underPresidiumArrangement && representativeCoveredActivity) || (focusesOnPublicIssues && doesNotHandleIssuesDirectly)
theorem townshipConstituencyActivitiesRequired (focusesOnPublicIssues doesNotHandleIssuesDirectly : Bool) :
    townshipConstituencyActivities true true focusesOnPublicIssues doesNotHandleIssuesDirectly = true ↔ focusesOnPublicIssues = true ∧ doesNotHandleIssuesDirectly = true := by
  simp [townshipConstituencyActivities, Bool.and_eq_true]
example : townshipConstituencyActivities true true true true = true := by decide
example : townshipConstituencyActivities true true false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市乡镇人民代表大会工作条例».Extra44
