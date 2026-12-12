import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十二条（节选）　对实施人工影响天气作业使用的高炮、火箭发射装置，作业单位应当定期进行维护和保养,并由省气象主管机构组织年检，
履行时间限定核对
-/
def check_ee558237ce8d_22 : Rule :=
  ⟨"对实施人工影响天气作业使用的高炮、火箭发射装置，作业单位应当", "进行维护和保养,并由省气象主管机构组织年检", .periodic, none⟩
theorem rule_ee558237ce8d_22 (e : Evidence) :
    review check_ee558237ce8d_22 e = .met ↔ fulfilled check_ee558237ce8d_22 e :=
  met_iff check_ee558237ce8d_22 e
example : tests check_ee558237ce8d_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十六条（节选）　列入省人大常委会会议议程的议案或者报告，在交付表决前，提议案机关或者提议案人要求撤回的，应当书面说明理由，
履行方式限定核对
-/
def check_a4ac14d3c07d_16 : Rule :=
  ⟨"列入省人大常委会会议议程的议案或者报告，在交付表决前，提议案机关或者提议案人要求撤回的，应当", "说明理由", .written, none⟩
theorem rule_a4ac14d3c07d_16 (e : Evidence) :
    review check_a4ac14d3c07d_16 e = .met ↔ fulfilled check_a4ac14d3c07d_16 e :=
  met_iff check_a4ac14d3c07d_16 e
example : tests check_a4ac14d3c07d_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十八条（节选）　常务委员会通过的地方性法规及其说明、修改情况的说明、审议结果的报告，决议、决定及其说明，有关报告、审议审查意见，发布的公告，人事任免等，应当及时在常务委员会公报和常务委员会网站上刊载。
履行时间限定核对
-/
def check_8e9648ee3ad4_48 : Rule :=
  ⟨"常务委员会通过的地方性法规及其说明、修改情况的说明、审议结果的报告，决议、决定及其说明，有关报告、审议审查意见，发布的公告，人事任免等，应当", "在常务委员会公报和常务委员会网站上刊载", .timely, none⟩
theorem rule_8e9648ee3ad4_48 (e : Evidence) :
    review check_8e9648ee3ad4_48 e = .met ↔ fulfilled check_8e9648ee3ad4_48 e :=
  met_iff check_8e9648ee3ad4_48 e
example : tests check_8e9648ee3ad4_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第二十四条（节选）　企业职工代表大会或者工会下设的劳动法律监督委员会（组）对集体合同履行情况进行日常监督，发现问题应当及时报告，
履行时间限定核对
-/
def check_6b718a41a3f5_24 : Rule :=
  ⟨"企业职工代表大会或者工会下设的劳动法律监督委员会（组）对集体合同履行情况进行日常监督，发现问题应当", "报告", .timely, none⟩
theorem rule_6b718a41a3f5_24 (e : Evidence) :
    review check_6b718a41a3f5_24 e = .met ↔ fulfilled check_6b718a41a3f5_24 e :=
  met_iff check_6b718a41a3f5_24 e
example : tests check_6b718a41a3f5_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十四条（节选）　各级人民政府出资建设的养老机构、养老服务设施和城镇居住区配套建设的养老服务设施，应当优先用于提供基本养老服务。
履行方式限定核对
-/
def check_452161a4cf5b_24 : Rule :=
  ⟨"各级人民政府出资建设的养老机构、养老服务设施和城镇居住区配套建设的养老服务设施，应当", "用于提供基本养老服务", .priority, none⟩
theorem rule_452161a4cf5b_24 (e : Evidence) :
    review check_452161a4cf5b_24 e = .met ↔ fulfilled check_452161a4cf5b_24 e :=
  met_iff check_452161a4cf5b_24 e
example : tests check_452161a4cf5b_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十条（节选）　受赠人应当公开受赠财产的使用、管理情况，
履行方式限定核对
-/
def check_003ff34e21d9_10 : Rule :=
  ⟨"受赠人应当", "受赠财产的使用、管理情况", .publicly, none⟩
theorem rule_003ff34e21d9_10 (e : Evidence) :
    review check_003ff34e21d9_10 e = .met ↔ fulfilled check_003ff34e21d9_10 e :=
  met_iff check_003ff34e21d9_10 e
example : tests check_003ff34e21d9_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十四条（节选）　受赠人按照国家有关规定办理项目审批手续，有关部门应当及时办理，
履行时间限定核对
-/
def check_003ff34e21d9_14 : Rule :=
  ⟨"受赠人按照国家有关规定办理项目审批手续，有关部门应当", "办理", .timely, none⟩
theorem rule_003ff34e21d9_14 (e : Evidence) :
    review check_003ff34e21d9_14 e = .met ↔ fulfilled check_003ff34e21d9_14 e :=
  met_iff check_003ff34e21d9_14 e
example : tests check_003ff34e21d9_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十三条（节选）　提请各级人大常委会任免国家机关工作人员，提请机关应当书面提交人事任免案，
履行方式限定核对
-/
def check_9cd7689d1c35_23 : Rule :=
  ⟨"提请各级人大常委会任免国家机关工作人员，提请机关应当", "提交人事任免案", .written, none⟩
theorem rule_9cd7689d1c35_23 (e : Evidence) :
    review check_9cd7689d1c35_23 e = .met ↔ fulfilled check_9cd7689d1c35_23 e :=
  met_iff check_9cd7689d1c35_23 e
example : tests check_9cd7689d1c35_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第十条（节选）　居民选举委员会成员推选产生后应当及时公布，
履行时间限定核对
-/
def check_4b702b7d787b_10 : Rule :=
  ⟨"居民选举委员会成员推选产生后应当", "公布", .timely, none⟩
theorem rule_4b702b7d787b_10 (e : Evidence) :
    review check_4b702b7d787b_10 e = .met ↔ fulfilled check_4b702b7d787b_10 e :=
  met_iff check_4b702b7d787b_10 e
example : tests check_4b702b7d787b_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二十四条（节选）　收支账目应当及时公布，
履行时间限定核对
-/
def check_39e9a4982da2_24 : Rule :=
  ⟨"收支账目应当", "公布", .timely, none⟩
theorem rule_39e9a4982da2_24 (e : Evidence) :
    review check_39e9a4982da2_24 e = .met ↔ fulfilled check_39e9a4982da2_24 e :=
  met_iff check_39e9a4982da2_24 e
example : tests check_39e9a4982da2_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十三条（节选）　对工会提出的意见，应当及时研究，
履行时间限定核对
-/
def check_43176c0f8570_23 : Rule :=
  ⟨"对工会提出的意见，应当", "研究", .timely, none⟩
theorem rule_43176c0f8570_23 (e : Evidence) :
    review check_43176c0f8570_23 e = .met ↔ fulfilled check_43176c0f8570_23 e :=
  met_iff check_43176c0f8570_23 e
example : tests check_43176c0f8570_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第十条（节选）　村民选举委员会成员推选产生后应当及时公布，
履行时间限定核对
-/
def check_62ffca8ef43f_10 : Rule :=
  ⟨"村民选举委员会成员推选产生后应当", "公布", .timely, none⟩
theorem rule_62ffca8ef43f_10 (e : Evidence) :
    review check_62ffca8ef43f_10 e = .met ↔ fulfilled check_62ffca8ef43f_10 e :=
  met_iff check_62ffca8ef43f_10 e
example : tests check_62ffca8ef43f_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二十五条（节选）　县级以上人民政府应当优先对民族乡辖区内难以有效改善生存条件的贫困村组实施整体易地扶贫搬迁，
履行方式限定核对
-/
def check_ed8ac5f24ffd_25 : Rule :=
  ⟨"县级以上人民政府应当", "对民族乡辖区内难以有效改善生存条件的贫困村组实施整体易地扶贫搬迁", .priority, none⟩
theorem rule_ed8ac5f24ffd_25 (e : Evidence) :
    review check_ed8ac5f24ffd_25 e = .met ↔ fulfilled check_ed8ac5f24ffd_25 e :=
  met_iff check_ed8ac5f24ffd_25 e
example : tests check_ed8ac5f24ffd_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十六条（节选）　对当地气象台站发布的灾害性天气警报和补充、订正的气象预报，广播、电视、报纸、互联网等媒体应当及时刊播。
履行时间限定核对
-/
def check_f284913e1242_16 : Rule :=
  ⟨"对当地气象台站发布的灾害性天气警报和补充、订正的气象预报，广播、电视、报纸、互联网等媒体应当", "刊播", .timely, none⟩
theorem rule_f284913e1242_16 (e : Evidence) :
    review check_f284913e1242_16 e = .met ↔ fulfilled check_f284913e1242_16 e :=
  met_iff check_f284913e1242_16 e
example : tests check_f284913e1242_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第四十三条（节选）　电梯检验检测机构收到电梯生产、使用单位提出的检验要求时，对不符合检验条件的，应当书面告知；
履行方式限定核对
-/
def check_66b9ba44518c_43 : Rule :=
  ⟨"电梯检验检测机构收到电梯生产、使用单位提出的检验要求时，对不符合检验条件的，应当", "告知", .written, none⟩
theorem rule_66b9ba44518c_43 (e : Evidence) :
    review check_66b9ba44518c_43 e = .met ↔ fulfilled check_66b9ba44518c_43 e :=
  met_iff check_66b9ba44518c_43 e
example : tests check_66b9ba44518c_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十九条（节选）　对因见义勇为致残的学生或者因家长见义勇为牺牲、致残导致家庭经济困难的在校生，学校应当优先落实教育资助政策。
履行方式限定核对
-/
def check_fd11b7e61055_29 : Rule :=
  ⟨"对因见义勇为致残的学生或者因家长见义勇为牺牲、致残导致家庭经济困难的在校生，学校应当", "落实教育资助政策", .priority, none⟩
theorem rule_fd11b7e61055_29 (e : Evidence) :
    review check_fd11b7e61055_29 e = .met ↔ fulfilled check_fd11b7e61055_29 e :=
  met_iff check_fd11b7e61055_29 e
example : tests check_fd11b7e61055_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十五条（节选）　使用政府财政性资金进行固定资产投资和采购的，在同等条件下，应当优先购买纳入政府采购目录的产品。
履行方式限定核对
-/
def check_bb0aaecca007_15 : Rule :=
  ⟨"使用政府财政性资金进行固定资产投资和采购的，在同等条件下，应当", "购买纳入政府采购目录的产品", .priority, none⟩
theorem rule_bb0aaecca007_15 (e : Evidence) :
    review check_bb0aaecca007_15 e = .met ↔ fulfilled check_bb0aaecca007_15 e :=
  met_iff check_bb0aaecca007_15 e
example : tests check_bb0aaecca007_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
