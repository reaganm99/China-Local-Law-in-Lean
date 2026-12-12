import Std

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128877f093ee1
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第八条　县（市、区）人民政府民政部门和乡（镇）人民政府负责组织实施村民委员会成员的培训工作，保障每届村民委员会成员在任期内至少参加一次培训，累计培训时间不少于7天。培训不得收费。
-/

/- 每届村民委员会成员任期内的培训最低要求。以任期内参加次数及累计培训天数核对，同时核对培训免费。 -/
def TermTrainingMet (sessions days : Nat) (freeTraining : Bool) : Prop :=
  1 ≤ sessions ∧ 7 ≤ days ∧ freeTraining = true

theorem paidTrainingFails (sessions days : Nat) :
    ¬ TermTrainingMet sessions days false := by
  intro compliance
  cases compliance.2.2

example : TermTrainingMet 1 7 true := by unfold TermTrainingMet; decide
example : ¬ TermTrainingMet 2 6 true := by unfold TermTrainingMet; decide
example : ¬ TermTrainingMet 0 7 true := by unfold TermTrainingMet; decide

/- 原文
第十五条　村民代表会议由村民委员会召集，每个季度召开一次。有五分之一以上村民代表提议，应当召集村民代表会议。
召开村民代表会议，应当有三分之二以上的组成人员参加，村民代表会议作出决定，应当经参加会议人员过半数同意。村民代表会议作出的决定不得与村民会议的决定相抵触。
-/

/- 村民代表会议作出决定的到会、表决及决议相容性。到会达到全体组成人员的三分之二，到会人员过半数同意，且决定不得与村民会议决定相抵触。 -/
def RepresentativeDecisionMet (members attendees yesVotes : Nat) (conflicts : Bool) : Prop :=
  2 * members ≤ 3 * attendees ∧ attendees < 2 * yesVotes ∧ conflicts = false

theorem halfOfAttendeesInsufficient (members attendees yesVotes : Nat)
    (conflicts : Bool) (exactHalf : 2 * yesVotes = attendees) :
    ¬ RepresentativeDecisionMet members attendees yesVotes conflicts := by
  intro compliance
  have majority := compliance.2.1
  rw [exactHalf] at majority
  exact Nat.lt_irrefl _ majority

example : RepresentativeDecisionMet 30 20 11 false := by unfold RepresentativeDecisionMet; decide
example : ¬ RepresentativeDecisionMet 30 20 10 false := by unfold RepresentativeDecisionMet; decide
example : ¬ RepresentativeDecisionMet 30 19 11 false := by unfold RepresentativeDecisionMet; decide
example : ¬ RepresentativeDecisionMet 30 20 11 true := by unfold RepresentativeDecisionMet; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法»
