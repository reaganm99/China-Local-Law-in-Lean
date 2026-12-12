import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十八条（节选）　对不属于人力资源社会保障部门职责的，应当及时移送有权处理的部门处理并书面告知举报、投诉人。
履行时间限定核对
-/
def check_06004adb6b71_28 : Rule :=
  ⟨"对不属于人力资源社会保障部门职责的，应当", "移送有权处理的部门处理并书面告知举报、投诉人", .timely, none⟩
theorem rule_06004adb6b71_28 (e : Evidence) :
    review check_06004adb6b71_28 e = .met ↔ fulfilled check_06004adb6b71_28 e :=
  met_iff check_06004adb6b71_28 e
example : tests check_06004adb6b71_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十条（节选）　对捐赠数额较大的捐赠人，募捐人应当主动向捐赠人通报其捐赠财产的使用情况。
履行方式限定核对
-/
def check_34028403cd11_30 : Rule :=
  ⟨"对捐赠数额较大的捐赠人，募捐人应当", "向捐赠人通报其捐赠财产的使用情况", .proactive, none⟩
theorem rule_34028403cd11_30 (e : Evidence) :
    review check_34028403cd11_30 e = .met ↔ fulfilled check_34028403cd11_30 e :=
  met_iff check_34028403cd11_30 e
example : tests check_34028403cd11_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第三十二条（节选）　地方金融组织及其业务活动可能形成重大金融风险隐患的，县级以上人民政府地方金融监督管理部门应当立即开展风险研判、评估，
履行时间限定核对
-/
def check_3267d4dc36fb_32 : Rule :=
  ⟨"地方金融组织及其业务活动可能形成重大金融风险隐患的，县级以上人民政府地方金融监督管理部门应当", "开展风险研判、评估", .immediate, none⟩
theorem rule_3267d4dc36fb_32 (e : Evidence) :
    review check_3267d4dc36fb_32 e = .met ↔ fulfilled check_3267d4dc36fb_32 e :=
  met_iff check_3267d4dc36fb_32 e
example : tests check_3267d4dc36fb_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第九条（节选）　学生实际报名人数超过学校招生人数的，学校应当优先招收居住地距学校较近的学生，
履行方式限定核对
-/
def check_86fa7b368847_9 : Rule :=
  ⟨"学生实际报名人数超过学校招生人数的，学校应当", "招收居住地距学校较近的学生", .priority, none⟩
theorem rule_86fa7b368847_9 (e : Evidence) :
    review check_86fa7b368847_9 e = .met ↔ fulfilled check_86fa7b368847_9 e :=
  met_iff check_86fa7b368847_9 e
example : tests check_86fa7b368847_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十四条（节选）　县级以上人民政府及其自然资源主管部门、土地征收实施机构、乡（镇）人民政府等应当主动及时公开涉及土地征收的相关政府信息，
履行方式限定核对
-/
def check_291b9d3cfd4d_34 : Rule :=
  ⟨"县级以上人民政府及其自然资源主管部门、土地征收实施机构、乡（镇）人民政府等应当", "及时公开涉及土地征收的相关政府信息", .proactive, none⟩
theorem rule_291b9d3cfd4d_34 (e : Evidence) :
    review check_291b9d3cfd4d_34 e = .met ↔ fulfilled check_291b9d3cfd4d_34 e :=
  met_iff check_291b9d3cfd4d_34 e
example : tests check_291b9d3cfd4d_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第九条（节选）　县级以上人民政府有关行政主管部门对清洁生产工艺和设备研究、开发、推广、应用的项目，应当优先安排或者推荐申报有关专项资金扶持。
履行方式限定核对
-/
def check_60933b87521f_9 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门对清洁生产工艺和设备研究、开发、推广、应用的项目，应当", "安排或者推荐申报有关专项资金扶持", .priority, none⟩
theorem rule_60933b87521f_9 (e : Evidence) :
    review check_60933b87521f_9 e = .met ↔ fulfilled check_60933b87521f_9 e :=
  met_iff check_60933b87521f_9 e
example : tests check_60933b87521f_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第八条（节选）　父母或者其他监护人应当主动接受家庭教育培训，
履行方式限定核对
-/
def check_1a7c0d9fe3ff_8 : Rule :=
  ⟨"父母或者其他监护人应当", "接受家庭教育培训", .proactive, none⟩
theorem rule_1a7c0d9fe3ff_8 (e : Evidence) :
    review check_1a7c0d9fe3ff_8 e = .met ↔ fulfilled check_1a7c0d9fe3ff_8 e :=
  met_iff check_1a7c0d9fe3ff_8 e
example : tests check_1a7c0d9fe3ff_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十七条（节选）　设计单位进行设计时应当优先采用标准设计。
履行方式限定核对
-/
def check_3a45e4edce13_37 : Rule :=
  ⟨"设计单位进行设计时应当", "采用标准设计", .priority, none⟩
theorem rule_3a45e4edce13_37 (e : Evidence) :
    review check_3a45e4edce13_37 e = .met ↔ fulfilled check_3a45e4edce13_37 e :=
  met_iff check_3a45e4edce13_37 e
example : tests check_3a45e4edce13_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十二条（节选）　装载预拌混凝土、预拌砂浆的专用车辆发生交通违法行为的，有关部门应当及时处理，
履行时间限定核对
-/
def check_b23c350477b5_12 : Rule :=
  ⟨"装载预拌混凝土、预拌砂浆的专用车辆发生交通违法行为的，有关部门应当", "处理", .timely, none⟩
theorem rule_b23c350477b5_12 (e : Evidence) :
    review check_b23c350477b5_12 e = .met ↔ fulfilled check_b23c350477b5_12 e :=
  met_iff check_b23c350477b5_12 e
example : tests check_b23c350477b5_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第十一条（节选）　大型群众性活动的组织者、承办者、场所管理者应当主动联系当地气象主管机构，
履行方式限定核对
-/
def check_079f02ecaa64_11 : Rule :=
  ⟨"大型群众性活动的组织者、承办者、场所管理者应当", "联系当地气象主管机构", .proactive, none⟩
theorem rule_079f02ecaa64_11 (e : Evidence) :
    review check_079f02ecaa64_11 e = .met ↔ fulfilled check_079f02ecaa64_11 e :=
  met_iff check_079f02ecaa64_11 e
example : tests check_079f02ecaa64_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第二十八条（节选）　用户有权就燃气、燃气器具及其他相关服务的质量、收费等事项向有关企业提出查询，有关企业应当及时处理和答复。
履行时间限定核对
-/
def check_f34796336f02_28 : Rule :=
  ⟨"用户有权就燃气、燃气器具及其他相关服务的质量、收费等事项向有关企业提出查询，有关企业应当", "处理和答复", .timely, none⟩
theorem rule_f34796336f02_28 (e : Evidence) :
    review check_f34796336f02_28 e = .met ↔ fulfilled check_f34796336f02_28 e :=
  met_iff check_f34796336f02_28 e
example : tests check_f34796336f02_28 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十二条（节选）　县级人民政府对见义勇为人员的表彰、奖励，应当及时进行。
履行时间限定核对
-/
def check_8e02ce192b2c_12 : Rule :=
  ⟨"县级人民政府对见义勇为人员的表彰、奖励，应当", "进行", .timely, none⟩
theorem rule_8e02ce192b2c_12 (e : Evidence) :
    review check_8e02ce192b2c_12 e = .met ↔ fulfilled check_8e02ce192b2c_12 e :=
  met_iff check_8e02ce192b2c_12 e
example : tests check_8e02ce192b2c_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十五条（节选）　县级以上人民政府生态环境、水行政等主管部门应当公开举报电话和电子邮箱，
履行方式限定核对
-/
def check_f37370784f9c_35 : Rule :=
  ⟨"县级以上人民政府生态环境、水行政等主管部门应当", "举报电话和电子邮箱", .publicly, none⟩
theorem rule_f37370784f9c_35 (e : Evidence) :
    review check_f37370784f9c_35 e = .met ↔ fulfilled check_f37370784f9c_35 e :=
  met_iff check_f37370784f9c_35 e
example : tests check_f37370784f9c_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
