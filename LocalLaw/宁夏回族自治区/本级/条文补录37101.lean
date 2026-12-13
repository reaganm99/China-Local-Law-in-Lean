import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十一条（节选）　在投票选举中，委员候选人的得票数，将其获得的主任、副主任、委员的票数相加，计算为所得票数；副主任候选人的得票数，将其获得的主任、副主任的票数相加，计算为所得票数；主任候选人的得票数，只计算主任的得票数。
按候选职务合计所得票数
-/
-- 对同一候选人按参选职务选取票数分量，计入有效票数由外部给定。
def votesForPost_03e8974e4416_31 (candidate : String) (chair deputy member credited : Nat) : Bool :=
  (candidate == "委员" && credited == chair + deputy + member) ||
    (candidate == "副主任" && credited == chair + deputy) ||
    (candidate == "主任" && credited == chair)
theorem rule_03e8974e4416_31 : votesForPost_03e8974e4416_31 "委员" 5 3 2 10 = true ∧ votesForPost_03e8974e4416_31 "副主任" 5 3 2 10 = false := by decide
example : votesForPost_03e8974e4416_31 "委员" 5 3 2 10 = true := by decide
example : votesForPost_03e8974e4416_31 "副主任" 5 3 2 8 = true := by decide
example : votesForPost_03e8974e4416_31 "主任" 5 3 2 5 = true := by decide
example : votesForPost_03e8974e4416_31 "副主任" 5 3 2 10 = false := by decide
example : votesForPost_03e8974e4416_31 "委员" 5 3 2 8 = false := by decide
example : votesForPost_03e8974e4416_31 "主任" 5 3 2 8 = false := by decide

end LocalLaw.Supplement
