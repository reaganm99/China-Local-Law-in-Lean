import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第三十六条（节选）　公路渡口和中型以上公路桥梁周围二百米，高路堤等特殊路段两侧二百米，公路隧道上方和洞口外一百米，国道、省道、县道的公路用地外缘起向外一百米，乡道的公路用地外缘起向外五十米范围内，禁止挖砂、取土、采石、采矿、倾倒废弃物、进行爆破作业及其他危及公路、公路桥梁、公路隧道、公路渡口安全的活动。
公路用地外缘挖砂取土禁令
-/
-- 公路用地外缘挖砂取土禁令。仅核对乡道与国省县道两档，输入同一公路用地外缘向外的距离，按整米计，桥梁渡口等另计。
def highwayLandStrip_e1ae4f51926f_36 (townshipRoad nationalProvincialOrCountyRoad listedExcavation : Bool) (outsideMetres : Nat) : Bool :=
  listedExcavation && ((townshipRoad && decide (outsideMetres ≤ 50)) || (nationalProvincialOrCountyRoad && decide (outsideMetres ≤ 100)))
theorem rule_e1ae4f51926f_36 : highwayLandStrip_e1ae4f51926f_36 true false true 50 = true ∧ highwayLandStrip_e1ae4f51926f_36 true false true 51 = false := by decide
example : highwayLandStrip_e1ae4f51926f_36 true false true 50 = true := by decide
example : highwayLandStrip_e1ae4f51926f_36 false true true 100 = true := by decide
example : highwayLandStrip_e1ae4f51926f_36 true false true 51 = false := by decide
example : highwayLandStrip_e1ae4f51926f_36 false true true 101 = false := by decide
example : highwayLandStrip_e1ae4f51926f_36 false false true 1 = false := by decide
example : highwayLandStrip_e1ae4f51926f_36 true false false 40 = false := by decide

end LocalLaw.Supplement
