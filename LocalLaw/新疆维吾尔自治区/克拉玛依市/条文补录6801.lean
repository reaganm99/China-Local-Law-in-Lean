import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第五条（节选）　数字化发展部门主管智慧城市建设工作，
分工和事项分别核对
-/
def check_5c48229f8231_5 : Rule :=
  ⟨"数字化发展部门", "", .inCharge, none, "智慧城市建设工作"⟩
theorem rule_5c48229f8231_5 (e : Evidence) :
    review check_5c48229f8231_5 e = .matched ↔ confirmed check_5c48229f8231_5 e :=
  matched_iff check_5c48229f8231_5 e
example : tests check_5c48229f8231_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
