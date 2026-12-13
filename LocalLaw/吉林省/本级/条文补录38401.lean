import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十条（节选）　在没有划设非机动车道的道路上，自行车、电动自行车应当在距离道路右侧边缘线向左1.5米的范围内行驶，人力三轮车、残疾人机动轮椅车应当在距离道路右侧边缘线向左2.2米的范围内行驶，畜力车应当在距离道路右侧边缘线向左2.6米的范围内行驶。
未划非机动车道路段的分档距离
-/
-- 未划非机动车道路段的分档距离。自右侧边缘线向左量厘米，类别一为自行车与电动自行车，二为人力三轮车与残疾人机动轮椅车，三为畜力车。
def rightEdge_cf489207f45e_60 (noLane : Bool) (vehicle distanceCm : Nat) : Bool :=
  noLane && ((vehicle == 1 && decide (distanceCm ≤ 150)) || (vehicle == 2 && decide (distanceCm ≤ 220)) || (vehicle == 3 && decide (distanceCm ≤ 260)))
theorem rule_cf489207f45e_60 : rightEdge_cf489207f45e_60 true 1 150 = true ∧ rightEdge_cf489207f45e_60 true 1 151 = false := by decide
example : rightEdge_cf489207f45e_60 true 1 150 = true := by decide
example : rightEdge_cf489207f45e_60 true 2 220 = true := by decide
example : rightEdge_cf489207f45e_60 true 3 260 = true := by decide
example : rightEdge_cf489207f45e_60 true 1 151 = false := by decide
example : rightEdge_cf489207f45e_60 true 2 221 = false := by decide
example : rightEdge_cf489207f45e_60 true 3 261 = false := by decide
example : rightEdge_cf489207f45e_60 false 2 200 = false := by decide

end LocalLaw.Supplement
