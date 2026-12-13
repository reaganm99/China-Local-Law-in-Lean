import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十五条（节选）　禁止在下列范围内从事采矿、采石、取土、爆破作业，停放装载危险物品的车辆等危及公路、公路桥梁、公路隧道、公路道口安全的行为：（一）国道、省道、县道的公路用地外缘起向外100米，乡道的公路用地外缘起向外50米；
危及公路安全的采石行为与外缘距离
-/
-- 危及公路安全的采石行为与外缘距离。仅译第一项国省县道及乡道，按用地外缘向外整米核对。
def roadsideQuarry_ac112346eb59_15 (nationalProvincialOrCounty township unsafeQuarry : Bool) (outsideMetres : Nat) : Bool :=
  unsafeQuarry && ((nationalProvincialOrCounty && decide (outsideMetres ≤ 100)) || (township && decide (outsideMetres ≤ 50)))
theorem rule_ac112346eb59_15 : roadsideQuarry_ac112346eb59_15 true false true 100 = true ∧ roadsideQuarry_ac112346eb59_15 true false true 101 = false := by decide
example : roadsideQuarry_ac112346eb59_15 true false true 100 = true := by decide
example : roadsideQuarry_ac112346eb59_15 false true true 50 = true := by decide
example : roadsideQuarry_ac112346eb59_15 true false true 101 = false := by decide
example : roadsideQuarry_ac112346eb59_15 false true true 51 = false := by decide
example : roadsideQuarry_ac112346eb59_15 false false true 1 = false := by decide
example : roadsideQuarry_ac112346eb59_15 false true false 1 = false := by decide

end LocalLaw.Supplement
