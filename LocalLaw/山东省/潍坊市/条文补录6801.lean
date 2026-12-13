import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十一条（节选）　市自然资源和规划主管部门组织建立统一信息平台，
分工和事项分别核对
-/
def check_25ca18dd5896_31 : Rule :=
  ⟨"市自然资源和规划主管部门", "", .organize, none, "建立统一信息平台"⟩
theorem rule_25ca18dd5896_31 (e : Evidence) :
    review check_25ca18dd5896_31 e = .matched ↔ confirmed check_25ca18dd5896_31 e :=
  matched_iff check_25ca18dd5896_31 e
example : tests check_25ca18dd5896_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
