import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十一条（节选）　市侨务主管部门牵头组织开展华侨历史遗存认定工作。
分工和事项分别核对
-/
def check_498a603c3610_11 : Rule :=
  ⟨"市侨务主管部门", "牵头", .organize, none, "开展华侨历史遗存认定工作"⟩
theorem rule_498a603c3610_11 (e : Evidence) :
    review check_498a603c3610_11 e = .matched ↔ confirmed check_498a603c3610_11 e :=
  matched_iff check_498a603c3610_11 e
example : tests check_498a603c3610_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十条（节选）　市内沟河行政主管部门负责编制清淤疏浚工作方案，
分工和事项分别核对
-/
def check_e0bd56d29013_20 : Rule :=
  ⟨"市内沟河行政主管部门", "", .responsible, none, "编制清淤疏浚工作方案"⟩
theorem rule_e0bd56d29013_20 (e : Evidence) :
    review check_e0bd56d29013_20 e = .matched ↔ confirmed check_e0bd56d29013_20 e :=
  matched_iff check_e0bd56d29013_20 e
example : tests check_e0bd56d29013_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
