import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第七条（节选）　住房城乡建设主管部门负责指导物业管理纠纷调解工作，
分工和事项分别核对
-/
def check_fe565ba2ea69_7 : Rule :=
  ⟨"住房城乡建设主管部门", "", .responsible, none, "指导物业管理纠纷调解工作"⟩
theorem rule_fe565ba2ea69_7 (e : Evidence) :
    review check_fe565ba2ea69_7 e = .matched ↔ confirmed check_fe565ba2ea69_7 e :=
  matched_iff check_fe565ba2ea69_7 e
example : tests check_fe565ba2ea69_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
