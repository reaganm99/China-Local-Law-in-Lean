import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第六条（节选）　市人民政府城市管理主管部门负责统筹推进市区排水防涝、园林绿化、城市节水、中水回用、污水处理提质增效等海绵城市设施建设；
分工和事项分别核对
-/
def check_8fd637efd0d6_6 : Rule :=
  ⟨"市人民政府城市管理主管部门", "", .responsible, none, "统筹推进市区排水防涝、园林绿化、城市节水、中水回用、污水处理提质增效等海绵城市设施建设"⟩
theorem rule_8fd637efd0d6_6 (e : Evidence) :
    review check_8fd637efd0d6_6 e = .matched ↔ confirmed check_8fd637efd0d6_6 e :=
  matched_iff check_8fd637efd0d6_6 e
example : tests check_8fd637efd0d6_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
