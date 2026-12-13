import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十条（节选）　市人民政府组织编制市域城镇体系规划和城市总体规划，
分工和事项分别核对
-/
def check_adfa622165bf_10 : Rule :=
  ⟨"市人民政府", "", .organize, none, "编制市域城镇体系规划和城市总体规划"⟩
theorem rule_adfa622165bf_10 (e : Evidence) :
    review check_adfa622165bf_10 e = .matched ↔ confirmed check_adfa622165bf_10 e :=
  matched_iff check_adfa622165bf_10 e
example : tests check_adfa622165bf_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
