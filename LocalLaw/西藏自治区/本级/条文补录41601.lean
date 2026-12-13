import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十四条（节选）　公路两侧边沟（截水沟、坡脚护坡道）外缘起，国道、省道不少于3米范围的土地和县道、乡道、村道、专用公路不少于2米范围的土地为公路用地。
公路用地宽度下限
-/
-- 公路用地宽度下限。按单侧指定外缘起算的整厘米数，真为国省道，假限县乡村道及专用公路。
def highwayWidth_e82a8b2dd0b1_44 (nationalOrProvincial : Bool) (cm : Nat) : Bool :=
  decide ((if nationalOrProvincial then 300 else 200) ≤ cm)
theorem rule_e82a8b2dd0b1_44 : highwayWidth_e82a8b2dd0b1_44 true 300 = true ∧ highwayWidth_e82a8b2dd0b1_44 true 299 = false := by decide
example : highwayWidth_e82a8b2dd0b1_44 true 300 = true := by decide
example : highwayWidth_e82a8b2dd0b1_44 false 200 = true := by decide
example : highwayWidth_e82a8b2dd0b1_44 true 299 = false := by decide
example : highwayWidth_e82a8b2dd0b1_44 false 199 = false := by decide

end LocalLaw.Supplement
