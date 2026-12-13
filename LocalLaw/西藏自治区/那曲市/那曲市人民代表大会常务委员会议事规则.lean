import Std

/- 《那曲市人民代表大会常务委员会议事规则》
那曲市人民代表大会常务委员会 · 索引公布日 2024-06-03，施行日 2024-06-03
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
-/

namespace LocalLaw.«西藏自治区».«那曲市».«那曲市人民代表大会常务委员会议事规则»

/- 原文
第二条　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
-/

/- 常务委员会依法履职。会议和工作同时受法定职权与法定程序约束。 -/
def lawfulProceeding (withinPowers followsProcedure : Bool) : Bool :=
  withinPowers && followsProcedure
theorem procedure_required (p : Bool) : lawfulProceeding p false = false := by
  cases p <;> rfl
example : lawfulProceeding true true = true := by decide
example : lawfulProceeding true false = false := by decide

/- 原文
第三条　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
-/

/- 人民参与。密切联系、倾听意见建议、体现意志和保障权益均属于人民参与要求。 -/
def publicParticipation (contact listens reflects protects : Bool) : Bool :=
  contact && listens && reflects && protects
theorem rights_protection_required (a b c : Bool) :
    publicParticipation a b c false = false := by
  simp [publicParticipation]
example : publicParticipation true true true true = true := by decide
example : publicParticipation true true true false = false := by decide

/- 原文
第二十条　常务委员会全体会议听取议案说明后，召开分组会议进行审议；必要时，召开联组会议进行审议。
-/

/- 议案审议。全体会议听取说明后举行分组审议，必要时增开联组会议。 -/
inductive ReviewMeeting where
  | group | joint
  deriving DecidableEq
def reviewMeetings (heardExplanation necessary : Bool) : List ReviewMeeting :=
  if heardExplanation then
    if necessary then [.group, .joint] else [.group]
  else []
theorem joint_review_follows_group_review :
    reviewMeetings true true = [.group, .joint] := rfl
example : reviewMeetings true false = [.group] := by decide
example : reviewMeetings false true = [] := by decide

/- 原文
第三十二条　提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意时，经主任会议决定，可以提出要求，由受质询机关再作答复。
-/

/- 质询再答复。提案成员中不满意者过半数且主任会议决定时，可以要求受质询机关再答复。 -/
def mayRequestFurtherAnswer (proposers dissatisfied : Nat) (approved : Bool) : Bool :=
  decide (proposers < 2 * dissatisfied) && approved
theorem exactly_half_is_insufficient (n : Nat) :
    mayRequestFurtherAnswer (2 * n) n true = false := by
  simp [mayRequestFurtherAnswer]
example : mayRequestFurtherAnswer 5 3 true = true := by decide
example : mayRequestFurtherAnswer 5 3 false = false := by decide

/- 原文
第三十三条　质询案在主任会议作出交受质询机关答复的决定以前，提案人要求撤回的，该议案自行失效。
主任会议作出交受质询机关答复的决定以后，提案人要求撤回的，由主任会议决定是否允许撤回。
-/

/- 质询案撤回。交答决定前请求撤回则质询案自行失效，决定后须由主任会议决定是否允许。 -/
inductive WithdrawalResult where
  | unaffected | lapses | committeeDecision
  deriving DecidableEq
def withdrawalResult (requested referred : Bool) : WithdrawalResult :=
  if requested then
    if referred then .committeeDecision else .lapses
  else .unaffected
theorem later_withdrawal_needs_decision :
    withdrawalResult true true = .committeeDecision := rfl
example : withdrawalResult true false = .lapses := by decide
example : withdrawalResult false false ≠ .lapses := by decide

/- 原文
第三十四条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
-/

/- 调查委员会。职权内事项需要作出决议或决定且重大事实不清时，可以组织特定问题调查委员会。 -/
def mayOrganizeInquiry (withinPowers decisionNeeded factsUnclear : Bool) : Bool :=
  withinPowers && decisionNeeded && factsUnclear
theorem outside_powers_precludes_inquiry (a b : Bool) :
    mayOrganizeInquiry false a b = false := by
  simp [mayOrganizeInquiry]
example : mayOrganizeInquiry true true true = true := by decide
example : mayOrganizeInquiry true true false = false := by decide

/- 原文
第四十条　常务委员会会议表决议案，采用举手表决或者其他方式。
-/

/- 会议表决。常务委员会会议对议案表决，可选举手或其他表决方式。 -/
inductive MotionHandling where
  | showOfHands | otherVote | deliberation
  deriving DecidableEq
def motionVotingMethod : MotionHandling → Bool
  | .showOfHands | .otherVote => true
  | .deliberation => false
theorem recognized_voting_methods :
    motionVotingMethod .showOfHands = true ∧ motionVotingMethod .otherVote = true :=
  ⟨rfl, rfl⟩
example : motionVotingMethod .otherVote = true := by decide
example : motionVotingMethod .deliberation = false := by decide

end LocalLaw.«西藏自治区».«那曲市».«那曲市人民代表大会常务委员会议事规则»
