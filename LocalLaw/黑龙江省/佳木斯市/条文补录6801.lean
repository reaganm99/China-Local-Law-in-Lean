import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十八条（节选）　常务委员会法制工作机构负责编制立法规划草案和立法计划草案，
分工和事项分别核对
-/
def check_90be3d8a3bbb_18 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划草案和立法计划草案"⟩
theorem rule_90be3d8a3bbb_18 (e : Evidence) :
    review check_90be3d8a3bbb_18 e = .matched ↔ confirmed check_90be3d8a3bbb_18 e :=
  matched_iff check_90be3d8a3bbb_18 e
example : tests check_90be3d8a3bbb_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十七条（节选）　建设单位负责选聘物业服务企业实行前期物业管理，
分工和事项分别核对
-/
def check_1e496df3e292_27 : Rule :=
  ⟨"建设单位", "", .responsible, none, "选聘物业服务企业实行前期物业管理"⟩
theorem rule_1e496df3e292_27 (e : Evidence) :
    review check_1e496df3e292_27 e = .matched ↔ confirmed check_1e496df3e292_27 e :=
  matched_iff check_1e496df3e292_27 e
example : tests check_1e496df3e292_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
