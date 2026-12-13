import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十三条（节选）　道路没有划分机动车道、非机动车道、人行道的，机动车在道路中间通行，非机动车、行人在道路两侧通行。路面宽度7米以上的，从道路右侧边缘线算起，行人在1米的范围内通行，自行车、电动自行车在1.5米的范围内通行，三轮车、残疾人机动轮椅车在2.2米的范围内通行，畜力车在2.6米的范围内通行。
未划车道路面右侧边缘线距离
-/
-- 未划车道路面右侧边缘线距离。按厘米输入，依次为行人、自行车与电动自行车、三轮车与残疾人机动轮椅车、畜力车。
def edgeLimits_d4eb0b0ee6bd_43 (undivided : Bool) (widthCm category distanceCm : Nat) : Bool :=
  undivided && decide (700 ≤ widthCm) && ((category == 1 && decide (distanceCm ≤ 100)) || (category == 2 && decide (distanceCm ≤ 150)) || (category == 3 && decide (distanceCm ≤ 220)) || (category == 4 && decide (distanceCm ≤ 260)))
theorem rule_d4eb0b0ee6bd_43 : edgeLimits_d4eb0b0ee6bd_43 true 700 1 100 = true ∧ edgeLimits_d4eb0b0ee6bd_43 true 699 1 90 = false := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 700 1 100 = true := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 701 2 150 = true := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 700 3 220 = true := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 700 4 260 = true := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 699 1 90 = false := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 700 2 151 = false := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 700 3 221 = false := by decide
example : edgeLimits_d4eb0b0ee6bd_43 true 700 4 261 = false := by decide

end LocalLaw.Supplement
