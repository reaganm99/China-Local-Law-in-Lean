import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第八条（节选）　办公厅负责将每次会议出席情况印发常务委员会组成人员；
分工和事项分别核对
-/
def check_2301ab315eea_8 : Rule :=
  ⟨"办公厅", "", .responsible, none, "将每次会议出席情况印发常务委员会组成人员"⟩
theorem rule_2301ab315eea_8 (e : Evidence) :
    review check_2301ab315eea_8 e = .matched ↔ confirmed check_2301ab315eea_8 e :=
  matched_iff check_2301ab315eea_8 e
example : tests check_2301ab315eea_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
