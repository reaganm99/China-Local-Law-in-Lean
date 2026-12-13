import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十三条（节选）　生态环境主管部门负责组织建设和管理大气环境质量和大气污染源监测网，
分工和事项分别核对
-/
def check_2de1d706e95b_13 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "组织建设和管理大气环境质量和大气污染源监测网"⟩
theorem rule_2de1d706e95b_13 (e : Evidence) :
    review check_2de1d706e95b_13 e = .matched ↔ confirmed check_2de1d706e95b_13 e :=
  matched_iff check_2de1d706e95b_13 e
example : tests check_2de1d706e95b_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十九条（节选）　城市管理综合行政执法部门负责无障碍设施的日常监督管理，
分工和事项分别核对
-/
def check_dce70bc5af7f_19 : Rule :=
  ⟨"城市管理综合行政执法部门", "", .responsible, none, "无障碍设施的日常监督管理"⟩
theorem rule_dce70bc5af7f_19 (e : Evidence) :
    review check_dce70bc5af7f_19 e = .matched ↔ confirmed check_dce70bc5af7f_19 e :=
  matched_iff check_dce70bc5af7f_19 e
example : tests check_dce70bc5af7f_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
