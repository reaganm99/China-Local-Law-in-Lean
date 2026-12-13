import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六条（节选）　自治州人民政府生态环境主管部门负责安宁河流域环境污染防治的监督管理，
分工和事项分别核对
-/
def check_25d18bb74d44_6 : Rule :=
  ⟨"自治州人民政府生态环境主管部门", "", .responsible, none, "安宁河流域环境污染防治的监督管理"⟩
theorem rule_25d18bb74d44_6 (e : Evidence) :
    review check_25d18bb74d44_6 e = .matched ↔ confirmed check_25d18bb74d44_6 e :=
  matched_iff check_25d18bb74d44_6 e
example : tests check_25d18bb74d44_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
