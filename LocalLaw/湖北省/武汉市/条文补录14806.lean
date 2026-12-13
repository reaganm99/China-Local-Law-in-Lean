import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第七条（节选）　区交通运输主管部门负责实施辖区内客运出租汽车监督检查工作，
分工和事项分别核对
-/
def check_4def67cc9945_7 : Rule :=
  ⟨"区交通运输主管部门", "", .responsible, none, "实施辖区内客运出租汽车监督检查工作"⟩
theorem rule_4def67cc9945_7 (e : Evidence) :
    review check_4def67cc9945_7 e = .matched ↔ confirmed check_4def67cc9945_7 e :=
  matched_iff check_4def67cc9945_7 e
example : tests check_4def67cc9945_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
