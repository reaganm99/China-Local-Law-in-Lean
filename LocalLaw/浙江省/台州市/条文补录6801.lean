import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第六条（节选）　长潭水库管理机构负责饮用水水源保护设施的管理、运行和维护，
分工和事项分别核对
-/
def check_b34c6488b7fd_6 : Rule :=
  ⟨"长潭水库管理机构", "", .responsible, none, "饮用水水源保护设施的管理、运行和维护"⟩
theorem rule_b34c6488b7fd_6 (e : Evidence) :
    review check_b34c6488b7fd_6 e = .matched ↔ confirmed check_b34c6488b7fd_6 e :=
  matched_iff check_b34c6488b7fd_6 e
example : tests check_b34c6488b7fd_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
