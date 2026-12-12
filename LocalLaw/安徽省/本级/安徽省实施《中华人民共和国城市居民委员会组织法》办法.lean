import Std

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
安徽省人民代表大会常务委员会 · 索引公布日 2020-04-30，施行日 2020-04-30
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
-/

namespace LocalLaw.«安徽省».«本级».«安徽省实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第十条　居民委员会成员候选人，由居民小组推荐；本居住地区有选举权的居民二十人以上或者户代表十人以上联名，也可以推荐。经过民主协商，由选举委员会根据较多数居民的意见，确定正式候选人，并于选举日前三天，以姓氏笔划为序张榜公布。
参加选举的选民对于正式候选人可以投赞成票，可以另选他人，也可以弃权。
-/

/- 候选人推荐。居民小组可以推荐，或者由本居住地区有选举权的居民二十人以上或户代表十人以上联名推荐。 -/
def canNominate (groupRecommended : Bool) (eligibleResidentSigners householdRepresentativeSigners : Nat) : Prop :=
  groupRecommended = true ∨ 20 ≤ eligibleResidentSigners ∨ 10 ≤ householdRepresentativeSigners

theorem nomination_threshold (groupRecommended : Bool) (residents households : Nat)
    (h : 20 ≤ residents ∨ 10 ≤ households) :
    canNominate groupRecommended residents households :=
  Or.inr h

example : canNominate false 20 0 := by unfold canNominate; decide
example : canNominate true 0 0 := by unfold canNominate; decide
example : canNominate false 0 10 := by unfold canNominate; decide
example : ¬ canNominate false 19 9 := by unfold canNominate; decide

/- 原文
第十一条　候选人得赞成票数超过参加选举人员的半数，始得当选。获得过半数赞成票的候选人超过应选名额时，以得赞成票多的当选。获得过半数赞成票的候选人数少于应选名额时，应当在没有当选的候选人中另行投票选举，以得赞成票多的当选，但是，所得的赞成票须超过投票人数的三分之一。
当选的居民委员会成员应报不设区的市、市辖区的人民政府备案，并发给居民委员会成员证书。
-/

/- 首轮与另行投票的最低票数。首轮须严格过半，另行投票须严格超过投票人数三分之一。这两个门槛均仅为最低票数条件。 -/
def firstBallotThreshold (participants approvals : Nat) : Prop :=
  participants < 2 * approvals

def furtherBallotThreshold (voters approvals : Nat) : Prop :=
  voters < 3 * approvals

theorem majority_exceeds_one_third (voters approvals : Nat)
    (h : firstBallotThreshold voters approvals) :
    furtherBallotThreshold voters approvals := by
  unfold firstBallotThreshold at h
  unfold furtherBallotThreshold
  omega

example : firstBallotThreshold 10 6 := by unfold firstBallotThreshold; decide
example : ¬ firstBallotThreshold 10 5 := by unfold firstBallotThreshold; decide
example : furtherBallotThreshold 12 5 := by unfold furtherBallotThreshold; decide
example : ¬ furtherBallotThreshold 12 4 := by unfold furtherBallotThreshold; decide

/- 原文
第十二条　居民会议由十八周岁以上的居民组成。
居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。
居民会议须由全体十八周岁以上的居民、户代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过。
-/

/- 居民会议出席与表决。以所选参会方式对应的全体参会主体计算出席人数，出席须严格过半，决定须获出席者严格过半数通过。 -/
def residentsMeetingDecision (eligible attending approvals : Nat) : Prop :=
  eligible < 2 * attending ∧ attending < 2 * approvals

theorem no_valid_decision_without_quorum (eligible attending approvals : Nat)
    (h : 2 * attending ≤ eligible) :
    ¬ residentsMeetingDecision eligible attending approvals := by
  intro decision
  exact (Nat.not_lt_of_ge h) decision.1

example : residentsMeetingDecision 10 6 4 := by unfold residentsMeetingDecision; decide
example : ¬ residentsMeetingDecision 10 5 5 := by unfold residentsMeetingDecision; decide
example : ¬ residentsMeetingDecision 10 6 3 := by unfold residentsMeetingDecision; decide

end LocalLaw.«安徽省».«本级».«安徽省实施《中华人民共和国城市居民委员会组织法》办法»
