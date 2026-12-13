import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第六条（节选）　乡镇人民政府具体负责村庄规划和村民建房的监督管理和服务工作，
分工和事项分别核对
-/
def check_d61771679628_6 : Rule :=
  ⟨"乡镇人民政府", "具体", .responsible, none, "村庄规划和村民建房的监督管理和服务工作"⟩
theorem rule_d61771679628_6 (e : Evidence) :
    review check_d61771679628_6 e = .matched ↔ confirmed check_d61771679628_6 e :=
  matched_iff check_d61771679628_6 e
example : tests check_d61771679628_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
