import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第七条（节选）　市城市管理部门负责牵头组织县（市、区）人民政府、有关部门和单位，
分工和事项分别核对
-/
def check_ce0b4a0c23b1_7 : Rule :=
  ⟨"市城市管理部门", "", .responsible, none, "牵头组织县（市、区）人民政府、有关部门和单位"⟩
theorem rule_ce0b4a0c23b1_7 (e : Evidence) :
    review check_ce0b4a0c23b1_7 e = .matched ↔ confirmed check_ce0b4a0c23b1_7 e :=
  matched_iff check_ce0b4a0c23b1_7 e
example : tests check_ce0b4a0c23b1_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
