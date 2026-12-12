import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十二条（节选）　经批准后，由市口岸服务部门协调保障口岸查验机构开展检查检验和监督管理工作。
明示承办与办理环节
-/
def check_762eb46939fe_12 : Rule :=
  ⟨"经批准后，", false, .department, "市口岸服务部门", .response, "协调保障口岸查验机构开展检查检验和监督管理工作"⟩
theorem rule_762eb46939fe_12 (e : Evidence) :
    review check_762eb46939fe_12 e = .matched ↔ confirmed check_762eb46939fe_12 e :=
  matched_iff check_762eb46939fe_12 e
example : tests check_762eb46939fe_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第二十六条（节选）　对工作协同中遇到的问题，必要时由常务委员会办事机构提请常务委员会秘书长协调。
明示承办与办理环节
-/
def check_67e45eb19923_26 : Rule :=
  ⟨"对工作协同中遇到的问题，必要时", false, .agency, "常务委员会办事机构", .submission, "提请常务委员会秘书长协调"⟩
theorem rule_67e45eb19923_26 (e : Evidence) :
    review check_67e45eb19923_26 e = .matched ↔ confirmed check_67e45eb19923_26 e :=
  matched_iff check_67e45eb19923_26 e
example : tests check_67e45eb19923_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第十二条（节选）　市人民代表大会主席团决定列入本次大会议程的代表议案，提出议案的代表应当向会议提出关于议案的说明，由主席团提交各代表团进行审议，
明示承办与办理环节
-/
def check_8b14ba6289a5_12 : Rule :=
  ⟨"市人民代表大会主席团决定列入本次大会议程的代表议案，提出议案的代表应当向会议提出关于议案的说明，", false, .presidium, "主席团", .submission, "提交各代表团进行审议"⟩
theorem rule_8b14ba6289a5_12 (e : Evidence) :
    review check_8b14ba6289a5_12 e = .matched ↔ confirmed check_8b14ba6289a5_12 e :=
  matched_iff check_8b14ba6289a5_12 e
example : tests check_8b14ba6289a5_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十九条（节选）　市人大常委会任命的本条例第五条第一款第三项，第六条第二项，第七条第二项、第三项、第四项、第五项、第六项，第八条第二项的人员，由市人大常委会颁发任命书。
明示承办与办理环节
-/
def check_01c31fa0278a_19 : Rule :=
  ⟨"市人大常委会任命的本条例第五条第一款第三项，第六条第二项，第七条第二项、第三项、第四项、第五项、第六项，第八条第二项的人员，", false, .standing, "市人大常委会", .operation, "颁发任命书"⟩
theorem rule_01c31fa0278a_19 (e : Evidence) :
    review check_01c31fa0278a_19 e = .matched ↔ confirmed check_01c31fa0278a_19 e :=
  matched_iff check_01c31fa0278a_19 e
example : tests check_01c31fa0278a_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第三十一条（节选）　本条例的具体应用问题，由市人大常委会人事任免工作委员会负责解释。
明示承办与办理环节
-/
def check_01c31fa0278a_31 : Rule :=
  ⟨"本条例的具体应用问题，", false, .committee, "市人大常委会人事任免工作委员会", .response, "负责解释"⟩
theorem rule_01c31fa0278a_31 (e : Evidence) :
    review check_01c31fa0278a_31 e = .matched ↔ confirmed check_01c31fa0278a_31 e :=
  matched_iff check_01c31fa0278a_31 e
example : tests check_01c31fa0278a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十九条（节选）　质询案由主任会议决定交受质询机关的负责人在常务委员会会议上或者有关的专门委员会会议上口头答复，
明示承办与办理环节
-/
def check_38835c5162f5_39 : Rule :=
  ⟨"质询案", false, .meeting, "主任会议", .decision, "决定交受质询机关的负责人在常务委员会会议上或者有关的专门委员会会议上口头答复"⟩
theorem rule_38835c5162f5_39 (e : Evidence) :
    review check_38835c5162f5_39 e = .matched ↔ confirmed check_38835c5162f5_39 e :=
  matched_iff check_38835c5162f5_39 e
example : tests check_38835c5162f5_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_7de648ef3620_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_7de648ef3620_7 (e : Evidence) :
    review check_7de648ef3620_7 e = .matched ↔ confirmed check_7de648ef3620_7 e :=
  matched_iff check_7de648ef3620_7 e
example : tests check_7de648ef3620_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十三条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_7de648ef3620_13 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_7de648ef3620_13 (e : Evidence) :
    review check_7de648ef3620_13 e = .matched ↔ confirmed check_7de648ef3620_13 e :=
  matched_iff check_7de648ef3620_13 e
example : tests check_7de648ef3620_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十四条（节选）　选举或者表决结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_7de648ef3620_54 : Rule :=
  ⟨"选举或者表决结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_7de648ef3620_54 (e : Evidence) :
    review check_7de648ef3620_54 e = .matched ↔ confirmed check_7de648ef3620_54 e :=
  matched_iff check_7de648ef3620_54 e
example : tests check_7de648ef3620_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十五条（节选）　市人民代表大会会议选举的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_7de648ef3620_55 : Rule :=
  ⟨"市人民代表大会会议选举的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_7de648ef3620_55 (e : Evidence) :
    review check_7de648ef3620_55 e = .matched ↔ confirmed check_7de648ef3620_55 e :=
  matched_iff check_7de648ef3620_55 e
example : tests check_7de648ef3620_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十五条（节选）　表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_7de648ef3620_75 : Rule :=
  ⟨"表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_7de648ef3620_75 (e : Evidence) :
    review check_7de648ef3620_75 e = .matched ↔ confirmed check_7de648ef3620_75 e :=
  matched_iff check_7de648ef3620_75 e
example : tests check_7de648ef3620_75 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十八条（节选）　市人民代表大会通过的地方性法规，由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_7de648ef3620_78 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_7de648ef3620_78 (e : Evidence) :
    review check_7de648ef3620_78 e = .matched ↔ confirmed check_7de648ef3620_78 e :=
  matched_iff check_7de648ef3620_78 e
example : tests check_7de648ef3620_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第八十条（节选）　本规则在市人民代表大会会议期间，由主席团解释；
明示承办与办理环节
-/
def check_7de648ef3620_80 : Rule :=
  ⟨"本规则在市人民代表大会会议期间，", false, .presidium, "主席团", .response, "解释"⟩
theorem rule_7de648ef3620_80 (e : Evidence) :
    review check_7de648ef3620_80 e = .matched ↔ confirmed check_7de648ef3620_80 e :=
  matched_iff check_7de648ef3620_80 e
example : tests check_7de648ef3620_80 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十五条（节选）　物业管理区域内的房屋外墙应当保持整洁和完好，并定期进行清洗或者粉刷，具体办法由市人民政府另行制定。
明示承办与办理环节
-/
def check_8951bc663b8b_75 : Rule :=
  ⟨"物业管理区域内的房屋外墙应当保持整洁和完好，并定期进行清洗或者粉刷，具体办法", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_8951bc663b8b_75 (e : Evidence) :
    review check_8951bc663b8b_75 e = .matched ↔ confirmed check_8951bc663b8b_75 e :=
  matched_iff check_8951bc663b8b_75 e
example : tests check_8951bc663b8b_75 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十二条（节选）　市水务局或者市水务执法总队或者区供水行政主管部门违法审批，或者作出其他错误决定，由上级行政机关责令其纠正，
明示承办与办理环节
-/
def check_40a5d7374c2c_42 : Rule :=
  ⟨"市水务局或者市水务执法总队或者区供水行政主管部门违法审批，或者作出其他错误决定，", false, .body, "上级行政机关", .order, "责令其纠正"⟩
theorem rule_40a5d7374c2c_42 (e : Evidence) :
    review check_40a5d7374c2c_42 e = .matched ↔ confirmed check_40a5d7374c2c_42 e :=
  matched_iff check_40a5d7374c2c_42 e
example : tests check_40a5d7374c2c_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十七条（节选）　涉及两个或者两个以上机关职责范围的信访事项，由首先收到该信访事项的机关受理并牵头办理；
明示承办与办理环节
-/
def check_aed97cad5d74_27 : Rule :=
  ⟨"涉及两个或者两个以上机关职责范围的信访事项，", false, .body, "首先收到该信访事项的机关", .operation, "受理并牵头办理"⟩
theorem rule_aed97cad5d74_27 (e : Evidence) :
    review check_aed97cad5d74_27 e = .matched ↔ confirmed check_aed97cad5d74_27 e :=
  matched_iff check_aed97cad5d74_27 e
example : tests check_aed97cad5d74_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三十三条（节选）　本条例实施的应用问题由市绿化行政管理部门负责解释。
明示承办与办理环节
-/
def check_90f9289fdf52_33 : Rule :=
  ⟨"本条例实施的应用问题", false, .department, "市绿化行政管理部门", .response, "负责解释"⟩
theorem rule_90f9289fdf52_33 (e : Evidence) :
    review check_90f9289fdf52_33 e = .matched ↔ confirmed check_90f9289fdf52_33 e :=
  matched_iff check_90f9289fdf52_33 e
example : tests check_90f9289fdf52_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十二条（节选）　经批准的省道规划、县道（含乡道、村道）规划和专用公路规划需要修改的，应当由原编制单位提出修改方案，
明示承办与办理环节
-/
def check_a738fb39af4d_12 : Rule :=
  ⟨"经批准的省道规划、县道（含乡道、村道）规划和专用公路规划需要修改的，应当", false, .unit, "原编制单位", .drafting, "提出修改方案"⟩
theorem rule_a738fb39af4d_12 (e : Evidence) :
    review check_a738fb39af4d_12 e = .matched ↔ confirmed check_a738fb39af4d_12 e :=
  matched_iff check_a738fb39af4d_12 e
example : tests check_a738fb39af4d_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第六十三条（节选）　收费公路的收费期限，由市人民政府批准，
明示承办与办理环节
-/
def check_a738fb39af4d_63 : Rule :=
  ⟨"收费公路的收费期限，", false, .government, "市人民政府", .approval, "批准"⟩
theorem rule_a738fb39af4d_63 (e : Evidence) :
    review check_a738fb39af4d_63 e = .matched ↔ confirmed check_a738fb39af4d_63 e :=
  matched_iff check_a738fb39af4d_63 e
example : tests check_a738fb39af4d_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十二条（节选）　市人民代表大会通过的地方性法规，由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_46784262d050_22 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_46784262d050_22 (e : Evidence) :
    review check_46784262d050_22 e = .matched ↔ confirmed check_46784262d050_22 e :=
  matched_iff check_46784262d050_22 e
example : tests check_46784262d050_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十三条（节选）　法制委员会根据常务委员会组成人员和有关的专门委员会的审议意见，对地方性法规案进行统一审议，提出审议结果报告和法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决。
明示承办与办理环节
-/
def check_46784262d050_33 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员和有关的专门委员会的审议意见，对地方性法规案进行统一审议，提出审议结果报告和法规草案表决稿，", false, .meeting, "主任会议", .decision, "决定提请该次常务委员会全体会议表决"⟩
theorem rule_46784262d050_33 (e : Evidence) :
    review check_46784262d050_33 e = .matched ↔ confirmed check_46784262d050_33 e :=
  matched_iff check_46784262d050_33 e
example : tests check_46784262d050_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十九条（节选）　地方性法规的规定需要进一步明确具体含义的，或者法规制定后出现新的情况需要明确适用法规依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_46784262d050_49 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义的，或者法规制定后出现新的情况需要明确适用法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_46784262d050_49 (e : Evidence) :
    review check_46784262d050_49 e = .matched ↔ confirmed check_46784262d050_49 e :=
  matched_iff check_46784262d050_49 e
example : tests check_46784262d050_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十七条（节选）　用人单位使用劳动者不按照本条例规定办理用工登记手续的，由劳动保障行政部门责令限期补办；
明示承办与办理环节
-/
def check_0c5515efa38c_57 : Rule :=
  ⟨"用人单位使用劳动者不按照本条例规定办理用工登记手续的，", false, .department, "劳动保障行政部门", .order, "责令限期补办"⟩
theorem rule_0c5515efa38c_57 (e : Evidence) :
    review check_0c5515efa38c_57 e = .matched ↔ confirmed check_0c5515efa38c_57 e :=
  matched_iff check_0c5515efa38c_57 e
example : tests check_0c5515efa38c_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十二条（节选）　经批准确定的历史风貌区由市人民政府公布，
明示承办与办理环节
-/
def check_2fb566997ab1_12 : Rule :=
  ⟨"经批准确定的历史风貌区", false, .government, "市人民政府", .publication, "公布"⟩
theorem rule_2fb566997ab1_12 (e : Evidence) :
    review check_2fb566997ab1_12 e = .matched ↔ confirmed check_2fb566997ab1_12 e :=
  matched_iff check_2fb566997ab1_12 e
example : tests check_2fb566997ab1_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十九条（节选）　违反本条例规定，擅自迁移优秀历史建筑的，由市规划资源管理部门责令其限期改正或者恢复原状，
明示承办与办理环节
-/
def check_2fb566997ab1_49 : Rule :=
  ⟨"违反本条例规定，擅自迁移优秀历史建筑的，", false, .department, "市规划资源管理部门", .order, "责令其限期改正或者恢复原状"⟩
theorem rule_2fb566997ab1_49 (e : Evidence) :
    review check_2fb566997ab1_49 e = .matched ↔ confirmed check_2fb566997ab1_49 e :=
  matched_iff check_2fb566997ab1_49 e
example : tests check_2fb566997ab1_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第五十一条（节选）　违反本条例规定，未及时报送优秀历史建筑修缮、迁移、拆除或者复建工程档案资料的，由市规划资源管理部门责令其限期报送；
明示承办与办理环节
-/
def check_2fb566997ab1_51 : Rule :=
  ⟨"违反本条例规定，未及时报送优秀历史建筑修缮、迁移、拆除或者复建工程档案资料的，", false, .department, "市规划资源管理部门", .order, "责令其限期报送"⟩
theorem rule_2fb566997ab1_51 (e : Evidence) :
    review check_2fb566997ab1_51 e = .matched ↔ confirmed check_2fb566997ab1_51 e :=
  matched_iff check_2fb566997ab1_51 e
example : tests check_2fb566997ab1_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第三十一条（节选）　本条例具体应用中的问题，由市工商行政管理局负责解释。
明示承办与办理环节
-/
def check_e8af45c92c0a_31 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .office, "市工商行政管理局", .response, "负责解释"⟩
theorem rule_e8af45c92c0a_31 (e : Evidence) :
    review check_e8af45c92c0a_31 e = .matched ↔ confirmed check_e8af45c92c0a_31 e :=
  matched_iff check_e8af45c92c0a_31 e
example : tests check_e8af45c92c0a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十九条（节选）　违反本条例规定，越权审批或者违法审批地名的，由上级主管部门责令纠正或者予以撤销；
明示承办与办理环节
-/
def check_ca0bdcdcb82c_39 : Rule :=
  ⟨"违反本条例规定，越权审批或者违法审批地名的，", false, .department, "上级主管部门", .order, "责令纠正或者予以撤销"⟩
theorem rule_ca0bdcdcb82c_39 (e : Evidence) :
    review check_ca0bdcdcb82c_39 e = .matched ↔ confirmed check_ca0bdcdcb82c_39 e :=
  matched_iff check_ca0bdcdcb82c_39 e
example : tests check_ca0bdcdcb82c_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十九条（节选）　本条例规定的临时占路费、掘路修复费等的收费标准和收费办法，由市建设行政管理部门提出方案，
明示承办与办理环节
-/
def check_228b198d9dc6_39 : Rule :=
  ⟨"本条例规定的临时占路费、掘路修复费等的收费标准和收费办法，", false, .department, "市建设行政管理部门", .drafting, "提出方案"⟩
theorem rule_228b198d9dc6_39 (e : Evidence) :
    review check_228b198d9dc6_39 e = .matched ↔ confirmed check_228b198d9dc6_39 e :=
  matched_iff check_228b198d9dc6_39 e
example : tests check_228b198d9dc6_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十八条（节选）　涉及外商投资的重大、复杂、疑难行政复议案件，应当由行政复议委员会审议，
明示承办与办理环节
-/
def check_c9d2e14e3855_38 : Rule :=
  ⟨"涉及外商投资的重大、复杂、疑难行政复议案件，应当", false, .committee, "行政复议委员会", .approval, "审议"⟩
theorem rule_c9d2e14e3855_38 (e : Evidence) :
    review check_c9d2e14e3855_38 e = .matched ↔ confirmed check_c9d2e14e3855_38 e :=
  matched_iff check_c9d2e14e3855_38 e
example : tests check_c9d2e14e3855_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十四条（节选）　情节严重的，由相关主管部门撤销其资格证书，
明示承办与办理环节
-/
def check_c1af9d7fab8a_64 : Rule :=
  ⟨"情节严重的，", false, .department, "相关主管部门", .response, "撤销其资格证书"⟩
theorem rule_c1af9d7fab8a_64 (e : Evidence) :
    review check_c1af9d7fab8a_64 e = .matched ↔ confirmed check_c1af9d7fab8a_64 e :=
  matched_iff check_c1af9d7fab8a_64 e
example : tests check_c1af9d7fab8a_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十六条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_862463fa6200_46 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_862463fa6200_46 (e : Evidence) :
    review check_862463fa6200_46 e = .matched ↔ confirmed check_862463fa6200_46 e :=
  matched_iff check_862463fa6200_46 e
example : tests check_862463fa6200_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第三十三条（节选）　违反本办法第二十五条第二款规定的，由农业技术推广行政主管部门责令退还或者赔偿，
明示承办与办理环节
-/
def check_ddc7d9b8d56c_33 : Rule :=
  ⟨"违反本办法第二十五条第二款规定的，", false, .department, "农业技术推广行政主管部门", .order, "责令退还或者赔偿"⟩
theorem rule_ddc7d9b8d56c_33 (e : Evidence) :
    review check_ddc7d9b8d56c_33 e = .matched ↔ confirmed check_ddc7d9b8d56c_33 e :=
  matched_iff check_ddc7d9b8d56c_33 e
example : tests check_ddc7d9b8d56c_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第九条（节选）　集体宣誓的，由主任会议指定一人领誓。
明示承办与办理环节
-/
def check_4984a0d410fb_9 : Rule :=
  ⟨"集体宣誓的，", false, .meeting, "主任会议", .decision, "指定一人领誓"⟩
theorem rule_4984a0d410fb_9 (e : Evidence) :
    review check_4984a0d410fb_9 e = .matched ↔ confirmed check_4984a0d410fb_9 e :=
  matched_iff check_4984a0d410fb_9 e
example : tests check_4984a0d410fb_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三十七条（节选）　居民委员会未按照本条例规定履行义务的，由居民会议予以纠正；
明示承办与办理环节
-/
def check_142b5a1330fc_37 : Rule :=
  ⟨"居民委员会未按照本条例规定履行义务的，", false, .meeting, "居民会议", .response, "予以纠正"⟩
theorem rule_142b5a1330fc_37 (e : Evidence) :
    review check_142b5a1330fc_37 e = .matched ↔ confirmed check_142b5a1330fc_37 e :=
  matched_iff check_142b5a1330fc_37 e
example : tests check_142b5a1330fc_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五十一条（节选）　违反本条例规定，不依照《中国工会章程》组建，以工会名义开展活动，或者替代工会行使职权的组织，由社会团体登记管理部门依法取缔。
明示承办与办理环节
-/
def check_104aa92e6ec7_51 : Rule :=
  ⟨"违反本条例规定，不依照《中国工会章程》组建，以工会名义开展活动，或者替代工会行使职权的组织，", false, .organization, "社会团体", .operation, "登记管理部门依法取缔"⟩
theorem rule_104aa92e6ec7_51 (e : Evidence) :
    review check_104aa92e6ec7_51 e = .matched ↔ confirmed check_104aa92e6ec7_51 e :=
  matched_iff check_104aa92e6ec7_51 e
example : tests check_104aa92e6ec7_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六十一条（节选）　邮政、供水、供电、电信、交通等公共设施的市容环境卫生，由其产权单位负责。
明示承办与办理环节
-/
def check_99d08ad3a950_61 : Rule :=
  ⟨"邮政、供水、供电、电信、交通等公共设施的市容环境卫生，", false, .unit, "其产权单位", .operation, "负责"⟩
theorem rule_99d08ad3a950_61 (e : Evidence) :
    review check_99d08ad3a950_61 e = .matched ↔ confirmed check_99d08ad3a950_61 e :=
  matched_iff check_99d08ad3a950_61 e
example : tests check_99d08ad3a950_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十五条（节选）　按照国家和本市技术规范需要由专业监测单位实施监测的建设工程，
明示承办与办理环节
-/
def check_d7062fcb715b_35 : Rule :=
  ⟨"按照国家和本市技术规范需要", false, .unit, "专业监测单位", .operation, "实施监测的建设工程"⟩
theorem rule_d7062fcb715b_35 (e : Evidence) :
    review check_d7062fcb715b_35 e = .matched ↔ confirmed check_d7062fcb715b_35 e :=
  matched_iff check_d7062fcb715b_35 e
example : tests check_d7062fcb715b_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十八条（节选）　本条例的具体应用问题，由市科学技术行政部门解释。
明示承办与办理环节
-/
def check_2c0142faf49a_28 : Rule :=
  ⟨"本条例的具体应用问题，", false, .department, "市科学技术行政部门", .response, "解释"⟩
theorem rule_2c0142faf49a_28 (e : Evidence) :
    review check_2c0142faf49a_28 e = .matched ↔ confirmed check_2c0142faf49a_28 e :=
  matched_iff check_2c0142faf49a_28 e
example : tests check_2c0142faf49a_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十八条（节选）　违反本条例规定，依法受到行政处罚的，相关信息纳入本市公共信用信息服务平台，由有关部门依法开展联合惩戒。
明示承办与办理环节
-/
def check_73ae098bb7c2_88 : Rule :=
  ⟨"违反本条例规定，依法受到行政处罚的，相关信息纳入本市公共信用信息服务平台，", false, .department, "有关部门", .operation, "依法开展联合惩戒"⟩
theorem rule_73ae098bb7c2_88 (e : Evidence) :
    review check_73ae098bb7c2_88 e = .matched ↔ confirmed check_73ae098bb7c2_88 e :=
  matched_iff check_73ae098bb7c2_88 e
example : tests check_73ae098bb7c2_88 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十九条（节选）　文化娱乐经纪机构和经纪人，一年内未从事经营活动的，由市文化行政管理部门取消其经营资格，
明示承办与办理环节
-/
def check_108575d75441_29 : Rule :=
  ⟨"文化娱乐经纪机构和经纪人，一年内未从事经营活动的，", false, .department, "市文化行政管理部门", .response, "取消其经营资格"⟩
theorem rule_108575d75441_29 (e : Evidence) :
    review check_108575d75441_29 e = .matched ↔ confirmed check_108575d75441_29 e :=
  matched_iff check_108575d75441_29 e
example : tests check_108575d75441_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第四十二条（节选）　本条例的实施细则由市人民政府制定并颁布施行。
明示承办与办理环节
-/
def check_108575d75441_42 : Rule :=
  ⟨"本条例的实施细则", false, .government, "市人民政府", .drafting, "制定并颁布施行"⟩
theorem rule_108575d75441_42 (e : Evidence) :
    review check_108575d75441_42 e = .matched ↔ confirmed check_108575d75441_42 e :=
  matched_iff check_108575d75441_42 e
example : tests check_108575d75441_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第四十条（节选）　市有关行政管理部门违反本条例有关规定，擅自发布地方标准的，由市标准化行政主管部门责令其及时撤回、消除影响。
明示承办与办理环节
-/
def check_d4b3f4024383_40 : Rule :=
  ⟨"市有关行政管理部门违反本条例有关规定，擅自发布地方标准的，", false, .department, "市标准化行政主管部门", .order, "责令其及时撤回、消除影响"⟩
theorem rule_d4b3f4024383_40 (e : Evidence) :
    review check_d4b3f4024383_40 e = .matched ↔ confirmed check_d4b3f4024383_40 e :=
  matched_iff check_d4b3f4024383_40 e
example : tests check_d4b3f4024383_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第五十条（节选）　本条例的具体应用问题，由市水路运输行政管理部门负责解释。
明示承办与办理环节
-/
def check_8e8be50d9280_50 : Rule :=
  ⟨"本条例的具体应用问题，", false, .department, "市水路运输行政管理部门", .response, "负责解释"⟩
theorem rule_8e8be50d9280_50 (e : Evidence) :
    review check_8e8be50d9280_50 e = .matched ↔ confirmed check_8e8be50d9280_50 e :=
  matched_iff check_8e8be50d9280_50 e
example : tests check_8e8be50d9280_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第四十九条（节选）　本条例的具体应用问题，由市水行政主管部门负责解释。
明示承办与办理环节
-/
def check_b15b03ef2e8b_49 : Rule :=
  ⟨"本条例的具体应用问题，", false, .department, "市水行政主管部门", .response, "负责解释"⟩
theorem rule_b15b03ef2e8b_49 (e : Evidence) :
    review check_b15b03ef2e8b_49 e = .matched ↔ confirmed check_b15b03ef2e8b_49 e :=
  matched_iff check_b15b03ef2e8b_49 e
example : tests check_b15b03ef2e8b_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第四十三条（节选）　本条例的具体应用问题，由市测绘管理部门负责解释。
明示承办与办理环节
-/
def check_8babb139263a_43 : Rule :=
  ⟨"本条例的具体应用问题，", false, .department, "市测绘管理部门", .response, "负责解释"⟩
theorem rule_8babb139263a_43 (e : Evidence) :
    review check_8babb139263a_43 e = .matched ↔ confirmed check_8babb139263a_43 e :=
  matched_iff check_8babb139263a_43 e
example : tests check_8babb139263a_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四条（节选）　市和区人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
明示承办与办理环节
-/
def check_7fa2c991aff9_4 : Rule :=
  ⟨"市和区人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并", false, .agency, "本级人民政府消防救援机构", .operation, "负责实施"⟩
theorem rule_7fa2c991aff9_4 (e : Evidence) :
    review check_7fa2c991aff9_4 e = .matched ↔ confirmed check_7fa2c991aff9_4 e :=
  matched_iff check_7fa2c991aff9_4 e
example : tests check_7fa2c991aff9_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十七条（节选）　市绿化管理部门违反本条例规定作出的决定，由市人民政府责令其纠正或者予以撤销；
明示承办与办理环节
-/
def check_56ed3d6c96c9_47 : Rule :=
  ⟨"市绿化管理部门违反本条例规定作出的决定，", false, .government, "市人民政府", .order, "责令其纠正或者予以撤销"⟩
theorem rule_56ed3d6c96c9_47 (e : Evidence) :
    review check_56ed3d6c96c9_47 e = .matched ↔ confirmed check_56ed3d6c96c9_47 e :=
  matched_iff check_56ed3d6c96c9_47 e
example : tests check_56ed3d6c96c9_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第六条（节选）　市和区人民代表大会举行会议的时候，被提出罢免的代表有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_a0cea540447a_6 : Rule :=
  ⟨"市和区人民代表大会举行会议的时候，被提出罢免的代表有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_a0cea540447a_6 (e : Evidence) :
    review check_a0cea540447a_6 e = .matched ↔ confirmed check_a0cea540447a_6 e :=
  matched_iff check_a0cea540447a_6 e
example : tests check_a0cea540447a_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第七条（节选）　市和区人民代表大会常务委员会举行会议的时候，被提出罢免的代表有权在主任会议和常务委员会全体会议上提出申辩意见，或者书面提出申辩意见，由主任会议印发会议。
明示承办与办理环节
-/
def check_a0cea540447a_7 : Rule :=
  ⟨"市和区人民代表大会常务委员会举行会议的时候，被提出罢免的代表有权在主任会议和常务委员会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .publication, "印发会议"⟩
theorem rule_a0cea540447a_7 (e : Evidence) :
    review check_a0cea540447a_7 e = .matched ↔ confirmed check_a0cea540447a_7 e :=
  matched_iff check_a0cea540447a_7 e
example : tests check_a0cea540447a_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第四十三条（节选）　本条例的具体应用问题由市卫生行政管理部门解释。
明示承办与办理环节
-/
def check_7e65e32e17f3_43 : Rule :=
  ⟨"本条例的具体应用问题", false, .department, "市卫生行政管理部门", .response, "解释"⟩
theorem rule_7e65e32e17f3_43 (e : Evidence) :
    review check_7e65e32e17f3_43 e = .matched ↔ confirmed check_7e65e32e17f3_43 e :=
  matched_iff check_7e65e32e17f3_43 e
example : tests check_7e65e32e17f3_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第三十八条（节选）　其中，对违法制造重要计量器具的行政处罚，由市计量行政部门的执法机构实施。
明示承办与办理环节
-/
def check_65e3201e740e_38 : Rule :=
  ⟨"其中，对违法制造重要计量器具的行政处罚，", false, .agency, "市计量行政部门的执法机构", .operation, "实施"⟩
theorem rule_65e3201e740e_38 (e : Evidence) :
    review check_65e3201e740e_38 e = .matched ↔ confirmed check_65e3201e740e_38 e :=
  matched_iff check_65e3201e740e_38 e
example : tests check_65e3201e740e_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十八条（节选）　擅自废除的，由水行政主管部门责令停止违法行为或者采取其他补救措施。
明示承办与办理环节
-/
def check_80cb2a349fed_28 : Rule :=
  ⟨"擅自废除的，", false, .department, "水行政主管部门", .order, "责令停止违法行为或者采取其他补救措施"⟩
theorem rule_80cb2a349fed_28 (e : Evidence) :
    review check_80cb2a349fed_28 e = .matched ↔ confirmed check_80cb2a349fed_28 e :=
  matched_iff check_80cb2a349fed_28 e
example : tests check_80cb2a349fed_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十五条（节选）　市、区政府财政部门编制本级决算草案，经本级政府审计部门审计后，报本级政府审定，由本级政府提请本级人大常委会审查和批准并作关于本级决算的报告。
明示承办与办理环节
-/
def check_9b22b1f1488f_45 : Rule :=
  ⟨"市、区政府财政部门编制本级决算草案，经本级政府审计部门审计后，报本级政府审定，", false, .government, "本级政府", .submission, "提请本级人大常委会审查和批准并作关于本级决算的报告"⟩
theorem rule_9b22b1f1488f_45 (e : Evidence) :
    review check_9b22b1f1488f_45 e = .matched ↔ confirmed check_9b22b1f1488f_45 e :=
  matched_iff check_9b22b1f1488f_45 e
example : tests check_9b22b1f1488f_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十八条（节选）　专业服务机构及其工作人员违反本条例规定，由相关部门依法处理。
明示承办与办理环节
-/
def check_861079669184_58 : Rule :=
  ⟨"专业服务机构及其工作人员违反本条例规定，", false, .department, "相关部门", .response, "依法处理"⟩
theorem rule_861079669184_58 (e : Evidence) :
    review check_861079669184_58 e = .matched ↔ confirmed check_861079669184_58 e :=
  matched_iff check_861079669184_58 e
example : tests check_861079669184_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百零九条（节选）　具体办法由市市场监督管理部门制定。
明示承办与办理环节
-/
def check_aabc3adf7d85_109 : Rule :=
  ⟨"具体办法", false, .department, "市市场监督管理部门", .drafting, "制定"⟩
theorem rule_aabc3adf7d85_109 (e : Evidence) :
    review check_aabc3adf7d85_109 e = .matched ↔ confirmed check_aabc3adf7d85_109 e :=
  matched_iff check_aabc3adf7d85_109 e
example : tests check_aabc3adf7d85_109 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
