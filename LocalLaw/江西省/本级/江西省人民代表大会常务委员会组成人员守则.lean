import Std

/- 《江西省人民代表大会常务委员会组成人员守则》
江西省人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-09-28
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
-/

namespace LocalLaw.«江西省».«本级».«江西省人民代表大会常务委员会组成人员守则»

/- 原文
第十条　常委会组成人员出席每次常委会会议的情况由常委会办公厅印发常委会组成人员。每年年初，常委会办公厅将常委会组成人员上年度出席情况书面报省委并抄送省委组织部和本人所在单位。其中，非中共党员的常委会组成人员出席情况同时抄送省委统战部。
常委会组成人员未经批准不出席常委会全体会议、联组会议或者分组会议的，须向省人大常委会主任会议作出书面说明；一年内累计超过两次的，经省人大常委会主任会议研究同意，提出通报批评。
-/

/- 常委会组成人员未经批准缺席全体会议、联组会议或者分组会议后的通报批评。一年内累计超过两次且经主任会议研究同意，提出通报批评。 -/
def attendanceCriticism (unapprovedAbsences : Nat) (directorsAgree : Bool) : Bool :=
  decide (2 < unapprovedAbsences) && directorsAgree

theorem criticismExcludedAtMostTwo (count : Nat) (agree : Bool) (h : count ≤ 2) :
    attendanceCriticism count agree = false := by
  simp [attendanceCriticism, Nat.not_lt.mpr h]

example : attendanceCriticism 3 true = true := by decide
example : attendanceCriticism 3 false = false := by decide
example : attendanceCriticism 2 true = false := by decide

/- 原文
第十二条　常委会组成人员必须参加对议案的表决，服从依法表决的结果。
会议主持人宣布议案交付表决后，常委会组成人员不得再对该议案发表意见，但与表决程序有关的问题除外。
-/

/- 常委会会议中组成人员对议案发表意见的限制。主持人宣布议案交付表决后禁止继续发表意见，表决程序问题除外。 -/
def remarksBarredByVotingRule (submittedForVote aboutVotingProcedure : Bool) : Bool :=
  submittedForVote && !aboutVotingProcedure

theorem votingProcedureException : remarksBarredByVotingRule true true = false := by
  decide

example : remarksBarredByVotingRule true false = true := by decide
example : remarksBarredByVotingRule false false = false := by decide

end LocalLaw.«江西省».«本级».«江西省人民代表大会常务委员会组成人员守则»
