import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十九条（节选）　政务服务机构负责本级政务服务平台的日常监督管理，
分工和事项分别核对
-/
def check_0e9bc235eedd_19 : Rule :=
  ⟨"政务服务机构", "", .responsible, none, "本级政务服务平台的日常监督管理"⟩
theorem rule_0e9bc235eedd_19 (e : Evidence) :
    review check_0e9bc235eedd_19 e = .matched ↔ confirmed check_0e9bc235eedd_19 e :=
  matched_iff check_0e9bc235eedd_19 e
example : tests check_0e9bc235eedd_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第五条（节选）　市房地产行政主管部门具体负责本市保障性住房工作的实施和管理。
分工和事项分别核对
-/
def check_9e2aeb89dcff_5 : Rule :=
  ⟨"市房地产行政主管部门", "具体", .responsible, none, "本市保障性住房工作的实施和管理"⟩
theorem rule_9e2aeb89dcff_5 (e : Evidence) :
    review check_9e2aeb89dcff_5 e = .matched ↔ confirmed check_9e2aeb89dcff_5 e :=
  matched_iff check_9e2aeb89dcff_5 e
example : tests check_9e2aeb89dcff_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第七条（节选）　司法行政部门负责组织、协调、指导和检查法治宣传教育工作，
分工和事项分别核对
-/
def check_ab71613475ed_7 : Rule :=
  ⟨"司法行政部门", "", .responsible, none, "组织、协调、指导和检查法治宣传教育工作"⟩
theorem rule_ab71613475ed_7 (e : Evidence) :
    review check_ab71613475ed_7 e = .matched ↔ confirmed check_ab71613475ed_7 e :=
  matched_iff check_ab71613475ed_7 e
example : tests check_ab71613475ed_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第三十一条（节选）　司法行政部门组织开展法治宣传教育年度计划实施情况的考核。
分工和事项分别核对
-/
def check_ab71613475ed_31 : Rule :=
  ⟨"司法行政部门", "", .organize, none, "开展法治宣传教育年度计划实施情况的考核"⟩
theorem rule_ab71613475ed_31 (e : Evidence) :
    review check_ab71613475ed_31 e = .matched ↔ confirmed check_ab71613475ed_31 e :=
  matched_iff check_ab71613475ed_31 e
example : tests check_ab71613475ed_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
