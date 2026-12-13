import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第十条（节选）　履行义务植树的公民，除对十一岁至十七岁的青少年，可根据实际情况，就近安排参加力所能及的义务植树活动外，每人每年应植树不少于３棵，或者完成相当于两个劳动日的绿化工作量。
年度绿化劳动的两种完成方式
-/
-- 核对每人每年普通分支。十一至十七岁另行安排，未通过普通分支不代表未履行义务。
def treeOrWork_79391f39f5c7_10 (obligated : Bool) (age trees : Nat) (twoDayEquivalent : Bool) : Bool :=
  obligated && !(decide (11 ≤ age ∧ age ≤ 17)) && (decide (3 ≤ trees) || twoDayEquivalent)
theorem rule_79391f39f5c7_10 : treeOrWork_79391f39f5c7_10 true 18 3 false = true ∧ treeOrWork_79391f39f5c7_10 true 17 3 true = false := by decide
example : treeOrWork_79391f39f5c7_10 true 18 3 false = true := by decide
example : treeOrWork_79391f39f5c7_10 true 22 0 true = true := by decide
example : treeOrWork_79391f39f5c7_10 true 17 3 true = false := by decide
example : treeOrWork_79391f39f5c7_10 true 11 3 false = false := by decide
example : treeOrWork_79391f39f5c7_10 true 20 2 false = false := by decide
example : treeOrWork_79391f39f5c7_10 false 20 3 true = false := by decide

end LocalLaw.Supplement
