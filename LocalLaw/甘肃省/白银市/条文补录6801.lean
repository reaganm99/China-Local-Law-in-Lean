import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第六条（节选）　居（村）民委员会应当协助相关部门做好养犬管理工作，
分工和事项分别核对
-/
def check_c6cc90aee13c_6 : Rule :=
  ⟨"居（村）民委员会", "应当", .assist, none, "相关部门做好养犬管理工作"⟩
theorem rule_c6cc90aee13c_6 (e : Evidence) :
    review check_c6cc90aee13c_6 e = .matched ↔ confirmed check_c6cc90aee13c_6 e :=
  matched_iff check_c6cc90aee13c_6 e
example : tests check_c6cc90aee13c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第二十条（节选）　管线单位负责各自入廊管线设施的维护工作。
分工和事项分别核对
-/
def check_f63c41f8068a_20 : Rule :=
  ⟨"管线单位", "", .responsible, none, "各自入廊管线设施的维护工作"⟩
theorem rule_f63c41f8068a_20 (e : Evidence) :
    review check_f63c41f8068a_20 e = .matched ↔ confirmed check_f63c41f8068a_20 e :=
  matched_iff check_f63c41f8068a_20 e
example : tests check_f63c41f8068a_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
