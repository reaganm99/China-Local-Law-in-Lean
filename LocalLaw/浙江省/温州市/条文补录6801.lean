import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第五条（节选）　市人民政府组织全面评审，
分工和事项分别核对
-/
def check_3539a86ca16b_5 : Rule :=
  ⟨"市人民政府", "", .organize, none, "全面评审"⟩
theorem rule_3539a86ca16b_5 (e : Evidence) :
    review check_3539a86ca16b_5 e = .matched ↔ confirmed check_3539a86ca16b_5 e :=
  matched_iff check_3539a86ca16b_5 e
example : tests check_3539a86ca16b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
