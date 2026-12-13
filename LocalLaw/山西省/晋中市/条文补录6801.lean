import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十三条（节选）　集中式饮用水水源地管理单位负责水源地日常管理和水源保护，
分工和事项分别核对
-/
def check_a0f77e9bab36_23 : Rule :=
  ⟨"集中式饮用水水源地管理单位", "", .responsible, none, "水源地日常管理和水源保护"⟩
theorem rule_a0f77e9bab36_23 (e : Evidence) :
    review check_a0f77e9bab36_23 e = .matched ↔ confirmed check_a0f77e9bab36_23 e :=
  matched_iff check_a0f77e9bab36_23 e
example : tests check_a0f77e9bab36_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
