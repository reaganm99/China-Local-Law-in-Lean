import Std

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-03-26
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会组成人员守则»

/- 原文
第十三条　常务委员会组成人员应当全程出席常务委员会会议。因病或者其他特殊原因不能出席的，应当通过常务委员会办公厅向秘书长书面请假。
常务委员会办公厅向常务委员会主任或者主持日常工作的副主任报告常务委员会组成人员出席会议的情况和缺席的原因，每年度统计通报常委会组成人员本年度出席常务委员会会议情况。
-/

/- 常委会会议出席和请假。不能出席须有因病或其他特殊原因，并经办公厅向秘书长书面请假。 -/
def attendanceCompliant (fullAttendance illness specialReason writtenViaOfficeToSecretaryGeneral : Bool) : Prop :=
  fullAttendance = true ∨
    ((illness = true ∨ specialReason = true) ∧ writtenViaOfficeToSecretaryGeneral = true)

theorem absence_requires_reason_and_written_leave
    (illness specialReason written : Bool)
    (h : attendanceCompliant false illness specialReason written) :
    (illness = true ∨ specialReason = true) ∧ written = true := by
  rcases h with h | h
  · cases h
  · exact h

example : attendanceCompliant false false true true := by
  exact Or.inr ⟨Or.inr rfl, rfl⟩

example : ¬ attendanceCompliant false true false false := by
  intro h
  cases (absence_requires_reason_and_written_leave true false false h).2

/- 原文
第十七条　出席会议的常务委员会组成人员应当履行参加表决的法定职责，并服从依法表决的结果。
会议主持人宣布议案交付表决后，常务委员会组成人员不得再对该议案发表意见，但与表决有关的程序问题除外。
-/

/- 交付表决后的发言。宣布交付表决后，禁止再对该议案发表非表决程序意见。 -/
def opinionBarred (voteAnnounced concernsVotingProcedure : Bool) : Bool :=
  voteAnnounced && !concernsVotingProcedure

theorem voting_procedure_exception :
    opinionBarred true true = false := rfl

example : opinionBarred true false = true := rfl

example : opinionBarred false false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会组成人员守则»
