import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十七条（节选）　机动车在同方向划设两条以上机动车道且未设定限速标志、标线的道路行驶的最高时速，在城市封闭的机动车专用道路为九十公里；在城市未封闭的机动车道路为六十公里；在公路为八十公里。
机动车最高时速的道路类型
-/
-- 机动车最高时速的道路类型。依次为城市封闭机动车专用道路、城市未封闭机动车道路和公路，限同向车道数和标志标线条件均符合时。
def roadSpeed_50416c5d08e1_27 (noLimitSignOrMark : Bool) (sameDirectionLanes roadType maximumKph : Nat) : Bool :=
  noLimitSignOrMark && decide (2 ≤ sameDirectionLanes) && ((roadType == 1 && maximumKph == 90) || (roadType == 2 && maximumKph == 60) || (roadType == 3 && maximumKph == 80))
theorem rule_50416c5d08e1_27 : roadSpeed_50416c5d08e1_27 true 2 1 90 = true ∧ roadSpeed_50416c5d08e1_27 true 1 1 90 = false := by decide
example : roadSpeed_50416c5d08e1_27 true 2 1 90 = true := by decide
example : roadSpeed_50416c5d08e1_27 true 3 2 60 = true := by decide
example : roadSpeed_50416c5d08e1_27 true 2 3 80 = true := by decide
example : roadSpeed_50416c5d08e1_27 true 1 1 90 = false := by decide
example : roadSpeed_50416c5d08e1_27 false 2 2 60 = false := by decide
example : roadSpeed_50416c5d08e1_27 true 3 3 90 = false := by decide

end LocalLaw.Supplement
