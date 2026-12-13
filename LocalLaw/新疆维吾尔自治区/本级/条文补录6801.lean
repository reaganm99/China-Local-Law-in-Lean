import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第八条（节选）　自治区人民政府依法组织编制自治区乡村振兴规划。
分工和事项分别核对
-/
def check_bf45ff4b7389_8 : Rule :=
  ⟨"自治区人民政府", "依法", .organize, none, "编制自治区乡村振兴规划"⟩
theorem rule_bf45ff4b7389_8 (e : Evidence) :
    review check_bf45ff4b7389_8 e = .matched ↔ confirmed check_bf45ff4b7389_8 e :=
  matched_iff check_bf45ff4b7389_8 e
example : tests check_bf45ff4b7389_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
