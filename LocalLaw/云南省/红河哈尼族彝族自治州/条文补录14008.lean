import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十四条（节选）　街道办事处组织协调居民委员会、村民委员会做好本辖区流浪犬、猫的控制和处置，
分工和事项分别核对
-/
def check_e574ee3bd24c_44 : Rule :=
  ⟨"街道办事处", "", .organize, none, "协调居民委员会、村民委员会做好本辖区流浪犬、猫的控制和处置"⟩
theorem rule_e574ee3bd24c_44 (e : Evidence) :
    review check_e574ee3bd24c_44 e = .matched ↔ confirmed check_e574ee3bd24c_44 e :=
  matched_iff check_e574ee3bd24c_44 e
example : tests check_e574ee3bd24c_44 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
