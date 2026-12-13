import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第四十二条（节选）　市园林绿化主管部门组织制定本市园林植物基准价值标准。
分工和事项分别核对
-/
def check_c0c1300d0bb2_42 : Rule :=
  ⟨"市园林绿化主管部门", "", .organize, none, "制定本市园林植物基准价值标准"⟩
theorem rule_c0c1300d0bb2_42 (e : Evidence) :
    review check_c0c1300d0bb2_42 e = .matched ↔ confirmed check_c0c1300d0bb2_42 e :=
  matched_iff check_c0c1300d0bb2_42 e
example : tests check_c0c1300d0bb2_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十五条（节选）　市热线工作机构统一组织受理诉求事项，
分工和事项分别核对
-/
def check_4ef4e43f5313_15 : Rule :=
  ⟨"市热线工作机构", "统一", .organize, none, "受理诉求事项"⟩
theorem rule_4ef4e43f5313_15 (e : Evidence) :
    review check_4ef4e43f5313_15 e = .matched ↔ confirmed check_4ef4e43f5313_15 e :=
  matched_iff check_4ef4e43f5313_15 e
example : tests check_4ef4e43f5313_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
