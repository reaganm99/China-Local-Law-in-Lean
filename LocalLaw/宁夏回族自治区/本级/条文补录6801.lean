import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第十一条（节选）　自治区人民政府组织编制自治区国土空间规划，
分工和事项分别核对
-/
def check_14ccc0c73646_11 : Rule :=
  ⟨"自治区人民政府", "", .organize, none, "编制自治区国土空间规划"⟩
theorem rule_14ccc0c73646_11 (e : Evidence) :
    review check_14ccc0c73646_11 e = .matched ↔ confirmed check_14ccc0c73646_11 e :=
  matched_iff check_14ccc0c73646_11 e
example : tests check_14ccc0c73646_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第五十八条（节选）　自治区人民政府组织制定碳达峰碳中和实施方案，
分工和事项分别核对
-/
def check_14ccc0c73646_58 : Rule :=
  ⟨"自治区人民政府", "", .organize, none, "制定碳达峰碳中和实施方案"⟩
theorem rule_14ccc0c73646_58 (e : Evidence) :
    review check_14ccc0c73646_58 e = .matched ↔ confirmed check_14ccc0c73646_58 e :=
  matched_iff check_14ccc0c73646_58 e
example : tests check_14ccc0c73646_58 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
