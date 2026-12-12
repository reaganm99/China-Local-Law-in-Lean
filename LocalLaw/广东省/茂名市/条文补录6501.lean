import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十六条（节选）　市人民代表大会法制委员会根据常务委员会组成人员、市人民代表大会有关的专门委员会的审议意见或者常务委员会有关的工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_ef6133525b40_46 : Rule :=
  ⟨"市人民代表大会法制委员会根据常务委员会组成人员、市人民代表大会有关的专门委员会的审议意见或者常务委员会有关的工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_ef6133525b40_46 (e : Evidence) :
    review check_ef6133525b40_46 e = .matched ↔ confirmed check_ef6133525b40_46 e :=
  matched_iff check_ef6133525b40_46 e
example : tests check_ef6133525b40_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第二十二条（节选）　古荔枝树死亡的，由认定该古荔枝树的古荔枝树主管部门组织确认、查明原因并提出处置意见报本级人民政府；
明示承办与办理环节
-/
def check_d84363101a41_22 : Rule :=
  ⟨"古荔枝树死亡的，", false, .department, "认定该古荔枝树的古荔枝树主管部门", .operation, "组织确认、查明原因并提出处置意见报本级人民政府"⟩
theorem rule_d84363101a41_22 (e : Evidence) :
    review check_d84363101a41_22 e = .matched ↔ confirmed check_d84363101a41_22 e :=
  matched_iff check_d84363101a41_22 e
example : tests check_d84363101a41_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第十四条（节选）　村庄规划由镇人民政府组织编制，
明示承办与办理环节
-/
def check_666a5303770d_14 : Rule :=
  ⟨"村庄规划", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_666a5303770d_14 (e : Evidence) :
    review check_666a5303770d_14 e = .matched ↔ confirmed check_666a5303770d_14 e :=
  matched_iff check_666a5303770d_14 e
example : tests check_666a5303770d_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第三条（节选）　具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_1bec510dfbeb_3 : Rule :=
  ⟨"具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_1bec510dfbeb_3 (e : Evidence) :
    review check_1bec510dfbeb_3 e = .matched ↔ confirmed check_1bec510dfbeb_3 e :=
  matched_iff check_1bec510dfbeb_3 e
example : tests check_1bec510dfbeb_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
