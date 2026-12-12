import Std

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第十三条　居民委员会实行差额选举，候选人一般应当多于应选名额一至二人。
居民选举委员会应当在选举日的七日前，以姓名笔画为序公布被提名的候选人名单。
-/

/- 差额选举及候选人名单公布。差额一般为一至二人，候选人名单须按姓名笔画排序并于选举日七日前公布。 -/
def ordinaryCandidateProcedure (seats candidates daysBefore : Nat) (strokeOrder : Bool) : Prop :=
  seats + 1 ≤ candidates ∧ candidates ≤ seats + 2 ∧ 7 ≤ daysBefore ∧ strokeOrder = true

theorem twoExtraCandidatesMeetOrdinaryProcedure (seats daysBefore : Nat)
    (timely : 7 ≤ daysBefore) :
    ordinaryCandidateProcedure seats (seats + 2) daysBefore true := by
  exact ⟨Nat.le_succ _, Nat.le_refl _, timely, rfl⟩

example : ordinaryCandidateProcedure 5 7 7 true := by
  unfold ordinaryCandidateProcedure
  decide
example : ¬ ordinaryCandidateProcedure 5 7 6 true := by
  unfold ordinaryCandidateProcedure
  decide

/- 原文
第十六条　居民会议由本社区十八周岁以上的居民组成。召开居民会议，应当有全体十八周岁以上的本社区居民或者户的代表的过半数参加。居民会议所作决定，应当经到会人员的过半数通过。
居民代表会议由居民委员会成员和居民代表组成，有三分之二以上的组成人员参加方可召开。居民代表会议所作决定，应当经到会组成人员的过半数通过。
召开居民会议、居民代表会议，根据需要可以邀请驻本社区的机关、团体、部队、企业事业组织等派代表列席。
-/

/- 居民代表会议召开与决定通过。居民代表会议须有三分之二以上的组成人员参加，决定须经到会组成人员过半数通过。 -/
def representativeDecisionThresholds (members present inFavor : Nat) : Prop :=
  2 * members ≤ 3 * present ∧ present < 2 * inFavor

theorem exactTwoThirdsAttendanceSufficesWithMajority (members present inFavor : Nat)
    (quorum : 2 * members = 3 * present) (majority : present < 2 * inFavor) :
    representativeDecisionThresholds members present inFavor :=
  ⟨Nat.le_of_eq quorum, majority⟩

example : representativeDecisionThresholds 15 10 6 := by
  unfold representativeDecisionThresholds
  decide
example : ¬ representativeDecisionThresholds 15 10 5 := by
  unfold representativeDecisionThresholds
  decide
example : ¬ representativeDecisionThresholds 15 9 6 := by
  unfold representativeDecisionThresholds
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法»
