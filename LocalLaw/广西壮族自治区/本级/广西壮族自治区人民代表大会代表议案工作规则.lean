import Std

/- 《广西壮族自治区人民代表大会代表议案工作规则》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2008-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会代表议案工作规则»

/- 原文
第二条　本规则所称代表议案，是指在自治区人民代表大会会议期间，大会主席团决定的议案截止时间前，由自治区人民代表大会代表十人以上联名或者一个代表团向自治区人民代表大会提出属于自治区人民代表大会及其常务委员会职权范围内的议事原案。
-/

/- 自治区人民代表大会代表议案的提出资格。须在会议期间、主席团所定截止时间前，向自治区人民代表大会提出其或常委会职权内的议事原案，并由至少十名代表联名或一个代表团提出。 -/
def representativeMotion (duringSession beforeDeadline submittedToCongress withinPowers delegation : Bool)
    (cosponsors : Nat) : Prop :=
  duringSession = true ∧ beforeDeadline = true ∧ submittedToCongress = true ∧
    withinPowers = true ∧ (10 ≤ cosponsors ∨ delegation = true)

theorem tenCosponsorsQualify :
    representativeMotion true true true true false 10 := by
  unfold representativeMotion
  decide

example : representativeMotion true true true true true 0 := by
  unfold representativeMotion
  decide

example : ¬ representativeMotion true true true true false 9 := by
  unfold representativeMotion
  decide

/- 原文
第十五条　议案审查委员会应当在议案截止时间后的二日内召开会议，对代表议案进行审查后，向自治区人民代表大会主席团提出关于议案处理意见的报告。
议案审查委员会会议有三分之二以上组成人员出席，始得举行。会议由主任委员主持，主任委员因故不能出席会议的，由其委托的副主任委员主持。
对代表议案的处理意见，以议案审查委员会全体组成人员的过半数通过。
-/

/- 议案审查委员会会议出席与处理意见表决门槛。出席人数须达到全体组成人员三分之二，赞成人数须超过全体组成人员半数。 -/
def reviewThresholds (members present approving : Nat) : Prop :=
  3 * present ≥ 2 * members ∧ 2 * approving > members

theorem sixAttendFiveApprove : reviewThresholds 9 6 5 := by
  unfold reviewThresholds
  decide

example : reviewThresholds 6 4 4 := by
  unfold reviewThresholds
  decide

example : ¬ reviewThresholds 6 4 3 := by
  unfold reviewThresholds
  decide

example : ¬ reviewThresholds 9 5 5 := by
  unfold reviewThresholds
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会代表议案工作规则»
