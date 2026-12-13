import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十七条（节选）　常务委员会法制工作机构负责编制立法规划草案和立法计划草案，
分工和事项分别核对
-/
def check_d623301e6458_17 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划草案和立法计划草案"⟩
theorem rule_d623301e6458_17 (e : Evidence) :
    review check_d623301e6458_17 e = .matched ↔ confirmed check_d623301e6458_17 e :=
  matched_iff check_d623301e6458_17 e
example : tests check_d623301e6458_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
