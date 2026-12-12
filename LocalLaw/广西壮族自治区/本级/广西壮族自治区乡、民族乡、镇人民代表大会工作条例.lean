import Std

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-05-13，施行日 2022-05-13
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区乡、民族乡、镇人民代表大会工作条例»

/- 原文
第二十四条　乡、民族乡、镇人民代表大会举行会议时，主席团或者五分之一以上代表联名，可以提出对主席、副主席，乡长、副乡长，镇长、副镇长的罢免案，由主席团提请大会审议。
-/

/- 开会期间的罢免案提案主体。主席团可以提出，代表联名人数须不少于全体代表五分之一。 -/
def removalProposalAllowed (inSession byPresidium : Bool) (signers total : Nat) : Prop :=
  inSession = true ∧ (byPresidium = true ∨ 0 < total ∧ signers ≤ total ∧ total ≤ 5 * signers)
theorem fiveOfTwentyOneMayPropose : removalProposalAllowed true false 5 21 := by
  unfold removalProposalAllowed
  decide
example : removalProposalAllowed true true 0 21 := by
  unfold removalProposalAllowed
  decide
example : ¬ removalProposalAllowed true false 4 21 := by
  unfold removalProposalAllowed
  decide
example : ¬ removalProposalAllowed false true 0 21 := by
  unfold removalProposalAllowed
  decide

/- 原文
第三十一条　主席团会议每季度至少举行一次，有三分之二以上的主席团成员出席，始得举行。主席团的决定，以主席团全体成员的过半数通过。
-/

/- 主席团季度会议频率、出席门槛和决定通过门槛。每季度至少开会一次。举行会议至少需三分之二成员出席，通过决定须获全体成员过半数同意。 -/
def quarterlyMeetingFrequency (meetings : Nat) : Prop :=
  1 ≤ meetings
def presidiumQuorum (attendance members : Nat) : Prop :=
  0 < members ∧ attendance ≤ members ∧ 2 * members ≤ 3 * attendance
def presidiumDecisionPasses (attendance approvals members : Nat) : Prop :=
  presidiumQuorum attendance members ∧ approvals ≤ attendance ∧ members < 2 * approvals
theorem sixPresentFiveApproveOfNine :
    quarterlyMeetingFrequency 1 ∧ presidiumDecisionPasses 6 5 9 := by
  unfold quarterlyMeetingFrequency presidiumDecisionPasses presidiumQuorum
  decide
example : ¬ presidiumDecisionPasses 5 5 9 := by
  unfold presidiumDecisionPasses presidiumQuorum
  decide
example : ¬ presidiumDecisionPasses 6 4 8 := by
  unfold presidiumDecisionPasses presidiumQuorum
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区乡、民族乡、镇人民代表大会工作条例»
