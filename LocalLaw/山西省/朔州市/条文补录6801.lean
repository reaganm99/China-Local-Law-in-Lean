import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十三条（节选）　生态环境主管部门组织实施饮用水水源保护区水环境保护规划，
分工和事项分别核对
-/
def check_98f323d8612d_23 : Rule :=
  ⟨"生态环境主管部门", "", .organize, none, "实施饮用水水源保护区水环境保护规划"⟩
theorem rule_98f323d8612d_23 (e : Evidence) :
    review check_98f323d8612d_23 e = .matched ↔ confirmed check_98f323d8612d_23 e :=
  matched_iff check_98f323d8612d_23 e
example : tests check_98f323d8612d_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十四条（节选）　水行政主管部门负责组织实施饮用水水源地和水资源保护规划、取水许可制度，
分工和事项分别核对
-/
def check_98f323d8612d_24 : Rule :=
  ⟨"水行政主管部门", "", .responsible, none, "组织实施饮用水水源地和水资源保护规划、取水许可制度"⟩
theorem rule_98f323d8612d_24 (e : Evidence) :
    review check_98f323d8612d_24 e = .matched ↔ confirmed check_98f323d8612d_24 e :=
  matched_iff check_98f323d8612d_24 e
example : tests check_98f323d8612d_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
