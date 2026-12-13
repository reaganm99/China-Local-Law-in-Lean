import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十六条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划和拟订年度立法计划，
分工和事项分别核对
-/
def check_de3dc0281809_16 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "编制立法规划和拟订年度立法计划"⟩
theorem rule_de3dc0281809_16 (e : Evidence) :
    review check_de3dc0281809_16 e = .matched ↔ confirmed check_de3dc0281809_16 e :=
  matched_iff check_de3dc0281809_16 e
example : tests check_de3dc0281809_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
