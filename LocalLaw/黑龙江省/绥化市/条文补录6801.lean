import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第四条（节选）　肇东市人民政府具体负责组织生态环境等部门做好松花江新发饮用水水源保护区生态环境保护和水污染防治监督管理工作。
分工和事项分别核对
-/
def check_bd0653492104_4 : Rule :=
  ⟨"肇东市人民政府", "具体", .responsible, none, "组织生态环境等部门做好松花江新发饮用水水源保护区生态环境保护和水污染防治监督管理工作"⟩
theorem rule_bd0653492104_4 (e : Evidence) :
    review check_bd0653492104_4 e = .matched ↔ confirmed check_bd0653492104_4 e :=
  matched_iff check_bd0653492104_4 e
example : tests check_bd0653492104_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
