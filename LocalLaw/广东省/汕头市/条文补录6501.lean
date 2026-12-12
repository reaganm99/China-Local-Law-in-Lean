import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十九条（节选）　专项工作报告由主任会议提请常务委员会审议。
明示承办与办理环节
-/
def check_bc010170df86_29 : Rule :=
  ⟨"专项工作报告", false, .meeting, "主任会议", .submission, "提请常务委员会审议"⟩
theorem rule_bc010170df86_29 (e : Evidence) :
    review check_bc010170df86_29 e = .matched ↔ confirmed check_bc010170df86_29 e :=
  matched_iff check_bc010170df86_29 e
example : tests check_bc010170df86_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十九条（节选）　施工影响公共供水设施安全的，建设单位或者施工单位应当与供水企业商定相应的保护措施，由施工单位负责实施。
明示承办与办理环节
-/
def check_1483ca679844_19 : Rule :=
  ⟨"施工影响公共供水设施安全的，建设单位或者施工单位应当与供水企业商定相应的保护措施，", false, .unit, "施工单位", .operation, "负责实施"⟩
theorem rule_1483ca679844_19 (e : Evidence) :
    review check_1483ca679844_19 e = .matched ↔ confirmed check_1483ca679844_19 e :=
  matched_iff check_1483ca679844_19 e
example : tests check_1483ca679844_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十四条（节选）　墓主逾期未迁移的，由民政部门组织殡葬服务单位起葬火化，
明示承办与办理环节
-/
def check_f739e30f605d_24 : Rule :=
  ⟨"墓主逾期未迁移的，", false, .department, "民政部门", .operation, "组织殡葬服务单位起葬火化"⟩
theorem rule_f739e30f605d_24 (e : Evidence) :
    review check_f739e30f605d_24 e = .matched ↔ confirmed check_f739e30f605d_24 e :=
  matched_iff check_f739e30f605d_24 e
example : tests check_f739e30f605d_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十五条（节选）　青年志愿服务活动应当使用统一标识，具体办法由市青年志愿者行动指导机构制定。
明示承办与办理环节
-/
def check_5c67d4ab7ea2_25 : Rule :=
  ⟨"青年志愿服务活动应当使用统一标识，具体办法", false, .agency, "市青年志愿者行动指导机构", .drafting, "制定"⟩
theorem rule_5c67d4ab7ea2_25 (e : Evidence) :
    review check_5c67d4ab7ea2_25 e = .matched ↔ confirmed check_5c67d4ab7ea2_25 e :=
  matched_iff check_5c67d4ab7ea2_25 e
example : tests check_5c67d4ab7ea2_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
