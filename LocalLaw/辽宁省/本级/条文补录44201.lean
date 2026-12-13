import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十六条（节选）　架空电力线路的保护区为导线边线向外侧水平延伸并垂直于地面所形成的两平行线内的区域。在一般地区各级电压导线的边线延伸距离如下：1至10千伏5米；35至66千伏10米；
一般地区架空电力线路前两档边线延伸范围
-/
-- 一般地区架空电力线路前两档边线延伸范围。仅核对导线边线外侧的水平距离，电压用整千伏，距离用厘米，其他档次不据此判定。
def overheadGeneralZone_28c7987d7db7_16 (generalArea : Bool) (kilovolts offsetCm : Nat) : Bool :=
  generalArea && ((decide (1 ≤ kilovolts ∧ kilovolts ≤ 10) && decide (offsetCm ≤ 500)) || (decide (35 ≤ kilovolts ∧ kilovolts ≤ 66) && decide (offsetCm ≤ 1000)))
theorem rule_28c7987d7db7_16 : overheadGeneralZone_28c7987d7db7_16 true 1 500 = true ∧ overheadGeneralZone_28c7987d7db7_16 true 10 501 = false := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 1 500 = true := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 10 0 = true := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 35 1000 = true := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 66 1000 = true := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 10 501 = false := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 35 1001 = false := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 34 500 = false := by decide
example : overheadGeneralZone_28c7987d7db7_16 true 67 0 = false := by decide
example : overheadGeneralZone_28c7987d7db7_16 false 10 10 = false := by decide

end LocalLaw.Supplement
