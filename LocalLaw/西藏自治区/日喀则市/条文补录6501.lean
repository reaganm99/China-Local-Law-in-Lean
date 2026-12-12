import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第六条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_64f67de40245_6 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_64f67de40245_6 (e : Evidence) :
    review check_64f67de40245_6 e = .matched ↔ confirmed check_64f67de40245_6 e :=
  matched_iff check_64f67de40245_6 e
example : tests check_64f67de40245_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十六条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，由主席团决定提请大会全体会议作出相应的决议。
明示承办与办理环节
-/
def check_64f67de40245_36 : Rule :=
  ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，", false, .presidium, "主席团", .decision, "决定提请大会全体会议作出相应的决议"⟩
theorem rule_64f67de40245_36 (e : Evidence) :
    review check_64f67de40245_36 e = .matched ↔ confirmed check_64f67de40245_36 e :=
  matched_iff check_64f67de40245_36 e
example : tests check_64f67de40245_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十三条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_64f67de40245_43 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_64f67de40245_43 (e : Evidence) :
    review check_64f67de40245_43 e = .matched ↔ confirmed check_64f67de40245_43 e :=
  matched_iff check_64f67de40245_43 e
example : tests check_64f67de40245_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十四条（节选）　城市规划区建设用地范围内的控制性详细规划由市城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_0ad143170747_14 : Rule :=
  ⟨"城市规划区建设用地范围内的控制性详细规划", false, .department, "市城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_0ad143170747_14 (e : Evidence) :
    review check_0ad143170747_14 e = .matched ↔ confirmed check_0ad143170747_14 e :=
  matched_iff check_0ad143170747_14 e
example : tests check_0ad143170747_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十四条（节选）　违反本条例规定，截留、挪用、挤占非物质文化遗产保护、保存经费的，由文化主管部门责令返还，
明示承办与办理环节
-/
def check_42c965811658_34 : Rule :=
  ⟨"违反本条例规定，截留、挪用、挤占非物质文化遗产保护、保存经费的，", false, .department, "文化主管部门", .order, "责令返还"⟩
theorem rule_42c965811658_34 (e : Evidence) :
    review check_42c965811658_34 e = .matched ↔ confirmed check_42c965811658_34 e :=
  matched_iff check_42c965811658_34 e
example : tests check_42c965811658_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
