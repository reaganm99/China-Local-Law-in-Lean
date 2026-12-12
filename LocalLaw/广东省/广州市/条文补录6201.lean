import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第三十一条（节选）　事件消除后，避险人员应当及时撤出，
履行时间限定核对
-/
def check_7f49e8eb3eca_31 : Rule :=
  ⟨"事件消除后，避险人员应当", "撤出", .timely, none⟩
theorem rule_7f49e8eb3eca_31 (e : Evidence) :
    review check_7f49e8eb3eca_31 e = .met ↔ fulfilled check_7f49e8eb3eca_31 e :=
  met_iff check_7f49e8eb3eca_31 e
example : tests check_7f49e8eb3eca_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十二条（节选）　鼓励养老服务组织购买责任保险、护理员等工作人员人身意外保险，政府资助资金应当优先用于购买养老服务组织责任保险、护理员等工作人员人身意外保险和提高护理人员待遇。
履行方式限定核对
-/
def check_9082bdd79955_62 : Rule :=
  ⟨"鼓励养老服务组织购买责任保险、护理员等工作人员人身意外保险，政府资助资金应当", "用于购买养老服务组织责任保险、护理员等工作人员人身意外保险和提高护理人员待遇", .priority, none⟩
theorem rule_9082bdd79955_62 (e : Evidence) :
    review check_9082bdd79955_62 e = .met ↔ fulfilled check_9082bdd79955_62 e :=
  met_iff check_9082bdd79955_62 e
example : tests check_9082bdd79955_62 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第七十五条（节选）　承接国土空间规划专业技术工作的单位和个人违法开展国土空间规划编制、测绘、勘察、设计、评估、施工图设计审查、施工、监理等活动，单位责任人或者个人属于监察对象的，有权查处机关应当及时向有权机关通报，
履行时间限定核对
-/
def check_394abda6a156_75 : Rule :=
  ⟨"承接国土空间规划专业技术工作的单位和个人违法开展国土空间规划编制、测绘、勘察、设计、评估、施工图设计审查、施工、监理等活动，单位责任人或者个人属于监察对象的，有权查处机关应当", "向有权机关通报", .timely, none⟩
theorem rule_394abda6a156_75 (e : Evidence) :
    review check_394abda6a156_75 e = .met ↔ fulfilled check_394abda6a156_75 e :=
  met_iff check_394abda6a156_75 e
example : tests check_394abda6a156_75 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第三十二条（节选）　违法建设的建设单位、施工单位和监理单位的直接责任人和主管人员，属于监察对象的，查处机关应当及时向有权机关通报，
履行时间限定核对
-/
def check_a4f4e0273283_32 : Rule :=
  ⟨"违法建设的建设单位、施工单位和监理单位的直接责任人和主管人员，属于监察对象的，查处机关应当", "向有权机关通报", .timely, none⟩
theorem rule_a4f4e0273283_32 (e : Evidence) :
    review check_a4f4e0273283_32 e = .met ↔ fulfilled check_a4f4e0273283_32 e :=
  met_iff check_a4f4e0273283_32 e
example : tests check_a4f4e0273283_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四十条（节选）　举报人应当如实举报。
履行方式限定核对
-/
def check_d5f65e098446_40 : Rule :=
  ⟨"举报人应当", "举报", .truthful, none⟩
theorem rule_d5f65e098446_40 (e : Evidence) :
    review check_d5f65e098446_40 e = .met ↔ fulfilled check_d5f65e098446_40 e :=
  met_iff check_d5f65e098446_40 e
example : tests check_d5f65e098446_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
