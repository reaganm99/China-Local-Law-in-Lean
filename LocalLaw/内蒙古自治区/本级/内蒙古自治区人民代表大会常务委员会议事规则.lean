import Std

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会议事规则»

/- 原文
第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
常务委员会举行会议的时候，常务委员会组成人员应当出席会议；因病或者其他特殊原因不能出席的，通过常委会办公厅向常务委员会主任书面请假。
常务委员会办公厅应当向常务委员会主任报告常务委员会组成人员出席会议的情况和缺席的原因。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
-/

/- 常委会会议出席人数门槛。出席人数须超过全体组成人员的一半。 -/
def hasQuorum (members present : Nat) : Bool :=
  decide (members < 2 * present)

theorem exact_half_fails_quorum (present : Nat) :
    hasQuorum (2 * present) present = false := by
  simp [hasQuorum]

example : hasQuorum 10 6 = true := by decide
example : hasQuorum 10 5 = false := by decide

/- 原文
第十六条　向自治区人民代表大会常务委员会提出的议案，应当在常务委员会会议举行三十日前，送交常务委员会办公厅。
临时召集的常务委员会会议不适用前款规定。
向常务委员会提出议案，应当同时提出议案文本和说明。
-/

/- 提交议案的期限与附送材料。常规会议议案须至少提前三十日送交办公厅，临时召集会议免适用该期限，两种会议均须同时提出议案文本和说明。 -/
def meetsSubmissionRequirements (temporary : Bool) (daysAhead : Nat)
    (textProvided explanationProvided : Bool) : Bool :=
  (temporary || decide (30 ≤ daysAhead)) && textProvided && explanationProvided

theorem temporary_meeting_still_requires_documents (daysAhead : Nat)
    (textProvided explanationProvided : Bool) :
    meetsSubmissionRequirements true daysAhead textProvided explanationProvided =
      (textProvided && explanationProvided) := by
  rfl

example : meetsSubmissionRequirements false 30 true true = true := by decide
example : meetsSubmissionRequirements false 29 true true = false := by decide
example : meetsSubmissionRequirements true 0 true false = false := by decide

/- 原文
第二十三条　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
调查委员会的主任委员、副主任委员和委员由主任会议在常务委员会组成人员和其他代表中提名，提请全体会议通过。调查委员会可以聘请有关专家参加调查工作。
调查委员会应当向常务委员会提出调查报告，常务委员会根据调查委员会的报告，可以作出相应的决议、决定，由有关机关执行。
-/

/- 提议组织关于特定问题的调查委员会。主任会议可以提出，常委会组成人员书面联名须达到全体五分之一以上，组织调查委员会由全体会议决定。 -/
def canProposeInquiry (fromChairsMeeting inWriting : Bool)
    (members signers : Nat) : Bool :=
  fromChairsMeeting || (inWriting && decide (members ≤ 5 * signers))

theorem member_proposal_requires_writing (members signers : Nat) :
    canProposeInquiry false false members signers = false := by
  rfl

example : canProposeInquiry false true 25 5 = true := by decide
example : canProposeInquiry false true 26 5 = false := by decide
example : canProposeInquiry true false 25 0 = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会议事规则»
