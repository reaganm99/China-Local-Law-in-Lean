import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十二条（节选）　自贸试验区应当公布法律、法规规定实施的行政许可目录，
公示公开要求
-/
def check_fa197034e485_12 : Rule := ⟨"自贸试验区", none, "", none, .publish, "公布", "法律、法规规定实施的行政许可目录"⟩
theorem rule_fa197034e485_12 (e : Evidence) :
    review check_fa197034e485_12 e = .missing ↔ gap check_fa197034e485_12 e :=
  gap_iff check_fa197034e485_12 e
example : tests check_fa197034e485_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十六条（节选）　自贸试验区应当将本市制定的有关自贸试验区的地方性法规、政府规章、规范性文件、办事程序等信息及时公开，
公示公开要求
-/
def check_fa197034e485_56 : Rule := ⟨"自贸试验区", none, "将本市制定的有关自贸试验区的地方性法规、政府规章、规范性文件、办事程序等信息", some "及时", .publish, "公开", ""⟩
theorem rule_fa197034e485_56 (e : Evidence) :
    review check_fa197034e485_56 e = .missing ↔ gap check_fa197034e485_56 e :=
  gap_iff check_fa197034e485_56 e
example : tests check_fa197034e485_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第十九条（节选）　专业技术人员和管理人员的所在单位应当将其学习情况和考核结果在继续教育证书上登记。
登记备案要求
-/
def check_3045d1dfb912_19 : Rule := ⟨"专业技术人员和管理人员的所在单位", none, "将其学习情况和考核结果在继续教育证书上", none, .register, "登记", ""⟩
theorem rule_3045d1dfb912_19 (e : Evidence) :
    review check_3045d1dfb912_19 e = .missing ↔ gap check_3045d1dfb912_19 e :=
  gap_iff check_3045d1dfb912_19 e
example : tests check_3045d1dfb912_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十六条（节选）　乡镇人民政府应当向本级人民代表大会报告乡村振兴促进工作情况。
报告报送要求
-/
def check_a8975c7c9aa4_66 : Rule := ⟨"乡镇人民政府", none, "向本级人民代表大会", none, .report, "报告", "乡村振兴促进工作情况"⟩
theorem rule_a8975c7c9aa4_66 (e : Evidence) :
    review check_a8975c7c9aa4_66 e = .missing ↔ gap check_a8975c7c9aa4_66 e :=
  gap_iff check_a8975c7c9aa4_66 e
example : tests check_a8975c7c9aa4_66 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二十一条（节选）　有关机关对常务委员会决定交付办理的专门委员会关于代表议案的审议结果报告，应当自交办之日起三个月内向常务委员会提出办理情况的报告，
报告报送要求
-/
def check_8b7fb74b7800_21 : Rule := ⟨"有关机关对常务委员会决定交付办理的专门委员会关于代表议案的审议结果报告，", none, "自交办之日起三个月内向常务委员会提出办理情况的", none, .report, "报告", ""⟩
theorem rule_8b7fb74b7800_21 (e : Evidence) :
    review check_8b7fb74b7800_21 e = .missing ↔ gap check_8b7fb74b7800_21 e :=
  gap_iff check_8b7fb74b7800_21 e
example : tests check_8b7fb74b7800_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十五条（节选）　市人大常委会任命的国家工作人员，在就职时应当公开进行宪法宣誓。
公示公开要求
-/
def check_989fe93b7488_25 : Rule := ⟨"市人大常委会任命的国家工作人员，在就职时", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_989fe93b7488_25 (e : Evidence) :
    review check_989fe93b7488_25 e = .missing ↔ gap check_989fe93b7488_25 e :=
  gap_iff check_989fe93b7488_25 e
example : tests check_989fe93b7488_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十一条（节选）　依照地方性法规的明确要求对专门事项作出的配套规范性文件，文件制定机关应当报送市人大常委会备案；
登记备案要求
-/
def check_0c36f6d1d318_11 : Rule := ⟨"依照地方性法规的明确要求对专门事项作出的配套规范性文件，文件制定机关", none, "报送市人大常委会", none, .register, "备案", ""⟩
theorem rule_0c36f6d1d318_11 (e : Evidence) :
    review check_0c36f6d1d318_11 e = .missing ↔ gap check_0c36f6d1d318_11 e :=
  gap_iff check_0c36f6d1d318_11 e
example : tests check_0c36f6d1d318_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十八条（节选）　提请市和区人民代表大会审议的人大常委会工作报告应当报告开展备案审查工作的有关情况。
报告报送要求
-/
def check_0c36f6d1d318_48 : Rule := ⟨"提请市和区人民代表大会审议的人大常委会工作报告", none, "", none, .report, "报告", "开展备案审查工作的有关情况"⟩
theorem rule_0c36f6d1d318_48 (e : Evidence) :
    review check_0c36f6d1d318_48 e = .missing ↔ gap check_0c36f6d1d318_48 e :=
  gap_iff check_0c36f6d1d318_48 e
example : tests check_0c36f6d1d318_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第四条（节选）　常务委员会应当将常务委员会年度工作要点、立法工作计划、监督工作计划、代表工作计划和讨论、决定重大事项清单向代表通报。
通知告知要求
-/
def check_a6680a482672_4 : Rule := ⟨"常务委员会", none, "将常务委员会年度工作要点、立法工作计划、监督工作计划、代表工作计划和讨论、决定重大事项清单向代表", none, .notify, "通报", ""⟩
theorem rule_a6680a482672_4 (e : Evidence) :
    review check_a6680a482672_4 e = .missing ↔ gap check_a6680a482672_4 e :=
  gap_iff check_a6680a482672_4 e
example : tests check_a6680a482672_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十八条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_afc2181346ad_18 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_afc2181346ad_18 (e : Evidence) :
    review check_afc2181346ad_18 e = .missing ↔ gap check_afc2181346ad_18 e :=
  gap_iff check_afc2181346ad_18 e
example : tests check_afc2181346ad_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十四条（节选）　调查委员会应当向市人民代表大会提出调查报告。
报告报送要求
-/
def check_afc2181346ad_64 : Rule := ⟨"调查委员会", none, "向市人民代表大会提出调查", none, .report, "报告", ""⟩
theorem rule_afc2181346ad_64 (e : Evidence) :
    review check_afc2181346ad_64 e = .missing ↔ gap check_afc2181346ad_64 e :=
  gap_iff check_afc2181346ad_64 e
example : tests check_afc2181346ad_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第十二条（节选）　会议议题应当提前通知参加会议人员。
通知告知要求
-/
def check_4b0d181c5d4e_12 : Rule := ⟨"会议议题", some "提前", "", none, .notify, "通知", "参加会议人员"⟩
theorem rule_4b0d181c5d4e_12 (e : Evidence) :
    review check_4b0d181c5d4e_12 e = .missing ↔ gap check_4b0d181c5d4e_12 e :=
  gap_iff check_4b0d181c5d4e_12 e
example : tests check_4b0d181c5d4e_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十六条（节选）　研究开发机构、高等院校应当将其获得奖励和报酬的情况在本单位公示。
公示公开要求
-/
def check_6fa23c517bf7_26 : Rule := ⟨"研究开发机构、高等院校", none, "将其获得奖励和报酬的情况在本单位", none, .publish, "公示", ""⟩
theorem rule_6fa23c517bf7_26 (e : Evidence) :
    review check_6fa23c517bf7_26 e = .missing ↔ gap check_6fa23c517bf7_26 e :=
  gap_iff check_6fa23c517bf7_26 e
example : tests check_6fa23c517bf7_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十一条（节选）　市和区人民政府应当将本行政区域内的公共文化设施目录及有关信息予以公布。
公示公开要求
-/
def check_41fc1e2ce7db_11 : Rule := ⟨"市和区人民政府", none, "将本行政区域内的公共文化设施目录及有关信息", some "予以", .publish, "公布", ""⟩
theorem rule_41fc1e2ce7db_11 (e : Evidence) :
    review check_41fc1e2ce7db_11 e = .missing ↔ gap check_41fc1e2ce7db_11 e :=
  gap_iff check_41fc1e2ce7db_11 e
example : tests check_41fc1e2ce7db_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十七条（节选）　公共文化设施管理单位应当对其免费服务项目、收费服务项目及标准、服务规范、开放时间等进行公示。
公示公开要求
-/
def check_41fc1e2ce7db_27 : Rule := ⟨"公共文化设施管理单位", none, "对其免费服务项目、收费服务项目及标准、服务规范、开放时间等", some "进行", .publish, "公示", ""⟩
theorem rule_41fc1e2ce7db_27 (e : Evidence) :
    review check_41fc1e2ce7db_27 e = .missing ↔ gap check_41fc1e2ce7db_27 e :=
  gap_iff check_41fc1e2ce7db_27 e
example : tests check_41fc1e2ce7db_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十六条（节选）　设立经营性养老机构，应当在市场监管部门办理登记。
登记备案要求
-/
def check_c1f051990a50_26 : Rule := ⟨"设立经营性养老机构，", none, "在市场监管部门办理", none, .register, "登记", ""⟩
theorem rule_c1f051990a50_26 (e : Evidence) :
    review check_c1f051990a50_26 e = .missing ↔ gap check_c1f051990a50_26 e :=
  gap_iff check_c1f051990a50_26 e
example : tests check_c1f051990a50_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十一条（节选）　养老机构的服务收费项目和标准应当向社会公开，
公示公开要求
-/
def check_c1f051990a50_31 : Rule := ⟨"养老机构的服务收费项目和标准", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_c1f051990a50_31 (e : Evidence) :
    review check_c1f051990a50_31 e = .missing ↔ gap check_c1f051990a50_31 e :=
  gap_iff check_c1f051990a50_31 e
example : tests check_c1f051990a50_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十二条（节选）　本市土壤污染风险管控标准应当报国务院生态环境主管部门备案。
登记备案要求
-/
def check_3edf90c2581f_12 : Rule := ⟨"本市土壤污染风险管控标准", none, "报国务院生态环境主管部门", none, .register, "备案", ""⟩
theorem rule_3edf90c2581f_12 (e : Evidence) :
    review check_3edf90c2581f_12 e = .missing ↔ gap check_3edf90c2581f_12 e :=
  gap_iff check_3edf90c2581f_12 e
example : tests check_3edf90c2581f_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_2f5eb3d9452c_33 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2f5eb3d9452c_33 (e : Evidence) :
    review check_2f5eb3d9452c_33 e = .missing ↔ gap check_2f5eb3d9452c_33 e :=
  gap_iff check_2f5eb3d9452c_33 e
example : tests check_2f5eb3d9452c_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十五条（节选）　督导结果应当向社会公布。
公示公开要求
-/
def check_14e681cbdce0_35 : Rule := ⟨"督导结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_14e681cbdce0_35 (e : Evidence) :
    review check_14e681cbdce0_35 e = .missing ↔ gap check_14e681cbdce0_35 e :=
  gap_iff check_14e681cbdce0_35 e
example : tests check_14e681cbdce0_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十一条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_8b3b780d39d7_31 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_8b3b780d39d7_31 (e : Evidence) :
    review check_8b3b780d39d7_31 e = .missing ↔ gap check_8b3b780d39d7_31 e :=
  gap_iff check_8b3b780d39d7_31 e
example : tests check_8b3b780d39d7_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十三条（节选）　市和区人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团，应当向下一次人民代表大会印发关于代表议案处理情况的报告。
文件送达要求
-/
def check_05ecc0f8c64e_13 : Rule := ⟨"市和区人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团，", none, "向下一次人民代表大会", none, .deliver, "印发", "关于代表议案处理情况的报告"⟩
theorem rule_05ecc0f8c64e_13 (e : Evidence) :
    review check_05ecc0f8c64e_13 e = .missing ↔ gap check_05ecc0f8c64e_13 e :=
  gap_iff check_05ecc0f8c64e_13 e
example : tests check_05ecc0f8c64e_13 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第十七条（节选）　村民委员会应当依法公开本村村务，
公示公开要求
-/
def check_0cb8576f97a7_17 : Rule := ⟨"村民委员会", some "依法", "", none, .publish, "公开", "本村村务"⟩
theorem rule_0cb8576f97a7_17 (e : Evidence) :
    review check_0cb8576f97a7_17 e = .missing ↔ gap check_0cb8576f97a7_17 e :=
  gap_iff check_0cb8576f97a7_17 e
example : tests check_0cb8576f97a7_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十条（节选）　取用公共自来水的，办理用水计划指标时，应当提交建设项目用水报告书。
报告报送要求
-/
def check_47bcc89184c6_20 : Rule := ⟨"取用公共自来水的，办理用水计划指标时，", none, "", none, .report, "提交", "建设项目用水报告书"⟩
theorem rule_47bcc89184c6_20 (e : Evidence) :
    review check_47bcc89184c6_20 e = .missing ↔ gap check_47bcc89184c6_20 e :=
  gap_iff check_47bcc89184c6_20 e
example : tests check_47bcc89184c6_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十四条（节选）　封填时应当通知水行政主管部门派人现场监督。
通知告知要求
-/
def check_47bcc89184c6_24 : Rule := ⟨"封填时", none, "", none, .notify, "通知", "水行政主管部门派人现场监督"⟩
theorem rule_47bcc89184c6_24 (e : Evidence) :
    review check_47bcc89184c6_24 e = .missing ↔ gap check_47bcc89184c6_24 e :=
  gap_iff check_47bcc89184c6_24 e
example : tests check_47bcc89184c6_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十二条（节选）　市场主体应当在歇业前向市场监督管理部门办理备案。
登记备案要求
-/
def check_7ca75783b055_12 : Rule := ⟨"市场主体", none, "在歇业前向市场监督管理部门办理", none, .register, "备案", ""⟩
theorem rule_7ca75783b055_12 (e : Evidence) :
    review check_7ca75783b055_12 e = .missing ↔ gap check_7ca75783b055_12 e :=
  gap_iff check_7ca75783b055_12 e
example : tests check_7ca75783b055_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十六条（节选）　建设工程在保修期限内出现质量缺陷，建设单位应当向施工单位发出保修通知。
通知告知要求
-/
def check_300eb0c46c61_26 : Rule := ⟨"建设工程在保修期限内出现质量缺陷，建设单位", none, "向施工单位发出保修", none, .notify, "通知", ""⟩
theorem rule_300eb0c46c61_26 (e : Evidence) :
    review check_300eb0c46c61_26 e = .missing ↔ gap check_300eb0c46c61_26 e :=
  gap_iff check_300eb0c46c61_26 e
example : tests check_300eb0c46c61_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第七条（节选）　人力资源和社会保障部门应当主动公开社会保障卡的申领条件、办理方式和时限、服务流程等信息，
公示公开要求
-/
def check_40bc20663135_7 : Rule := ⟨"人力资源和社会保障部门", some "主动", "", none, .publish, "公开", "社会保障卡的申领条件、办理方式和时限、服务流程等信息"⟩
theorem rule_40bc20663135_7 (e : Evidence) :
    review check_40bc20663135_7 e = .missing ↔ gap check_40bc20663135_7 e :=
  gap_iff check_40bc20663135_7 e
example : tests check_40bc20663135_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十七条（节选）　初步设计中提出的投资概算超过经批准的可行性研究报告投资估算百分之十的，项目单位应当向市发展改革部门报告，
报告报送要求
-/
def check_b1a2fea0e82d_17 : Rule := ⟨"初步设计中提出的投资概算超过经批准的可行性研究报告投资估算百分之十的，项目单位", none, "向市发展改革部门", none, .report, "报告", ""⟩
theorem rule_b1a2fea0e82d_17 (e : Evidence) :
    review check_b1a2fea0e82d_17 e = .missing ↔ gap check_b1a2fea0e82d_17 e :=
  gap_iff check_b1a2fea0e82d_17 e
example : tests check_b1a2fea0e82d_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二十一条（节选）　按照国家规定应当上报国家审批的市级政府投资项目，
报告报送要求
-/
def check_b1a2fea0e82d_21 : Rule := ⟨"按照国家规定", none, "", none, .report, "上报", "国家审批的市级政府投资项目"⟩
theorem rule_b1a2fea0e82d_21 (e : Evidence) :
    review check_b1a2fea0e82d_21 e = .missing ↔ gap check_b1a2fea0e82d_21 e :=
  gap_iff check_b1a2fea0e82d_21 e
example : tests check_b1a2fea0e82d_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二十八条（节选）　市级政府投资年度计划草案应当报请市人民政府审查批准。
报告报送要求
-/
def check_b1a2fea0e82d_28 : Rule := ⟨"市级政府投资年度计划草案", none, "", none, .report, "报请", "市人民政府审查批准"⟩
theorem rule_b1a2fea0e82d_28 (e : Evidence) :
    review check_b1a2fea0e82d_28 e = .missing ↔ gap check_b1a2fea0e82d_28 e :=
  gap_iff check_b1a2fea0e82d_28 e
example : tests check_b1a2fea0e82d_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十六条（节选）　国有不可移动文物管理权、使用权的变更，应当报市文物行政管理部门备案，
登记备案要求
-/
def check_1168d93fa383_16 : Rule := ⟨"国有不可移动文物管理权、使用权的变更，", none, "报市文物行政管理部门", none, .register, "备案", ""⟩
theorem rule_1168d93fa383_16 (e : Evidence) :
    review check_1168d93fa383_16 e = .missing ↔ gap check_1168d93fa383_16 e :=
  gap_iff check_1168d93fa383_16 e
example : tests check_1168d93fa383_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十九条（节选）　村民选举委员会对选民提出的各职务候选人名单，应当在选举日的七日以前按提名人数多少的顺序公布。
公示公开要求
-/
def check_86e101a0c174_19 : Rule := ⟨"村民选举委员会对选民提出的各职务候选人名单，", none, "在选举日的七日以前按提名人数多少的顺序", none, .publish, "公布", ""⟩
theorem rule_86e101a0c174_19 (e : Evidence) :
    review check_86e101a0c174_19 e = .missing ↔ gap check_86e101a0c174_19 e :=
  gap_iff check_86e101a0c174_19 e
example : tests check_86e101a0c174_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十三条（节选）　渔业船舶租赁、抵押，应当向渔港监督机构办理登记。
登记备案要求
-/
def check_d30e0f7c973c_23 : Rule := ⟨"渔业船舶租赁、抵押，", none, "向渔港监督机构办理", none, .register, "登记", ""⟩
theorem rule_d30e0f7c973c_23 (e : Evidence) :
    review check_d30e0f7c973c_23 e = .missing ↔ gap check_d30e0f7c973c_23 e :=
  gap_iff check_d30e0f7c973c_23 e
example : tests check_d30e0f7c973c_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第十二条（节选）　湿地名录应当载明湿地的名称、地理位置、面积、范围、保护级别、类型、主要保护内容及标准、责任单位、主管部门等事项。
登记备案要求
-/
def check_39ebd596ca3b_12 : Rule := ⟨"湿地名录", none, "", none, .register, "载明", "湿地的名称、地理位置、面积、范围、保护级别、类型、主要保护内容及标准、责任单位、主管部门等事项"⟩
theorem rule_39ebd596ca3b_12 (e : Evidence) :
    review check_39ebd596ca3b_12 e = .missing ↔ gap check_39ebd596ca3b_12 e :=
  gap_iff check_39ebd596ca3b_12 e
example : tests check_39ebd596ca3b_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第二十四条（节选）　业主大会作出的决定，应当在物业管理区域内公告，
公示公开要求
-/
def check_d020bc3e5b24_24 : Rule := ⟨"业主大会作出的决定，", none, "在物业管理区域内", none, .publish, "公告", ""⟩
theorem rule_d020bc3e5b24_24 (e : Evidence) :
    review check_d020bc3e5b24_24 e = .missing ↔ gap check_d020bc3e5b24_24 e :=
  gap_iff check_d020bc3e5b24_24 e
example : tests check_d020bc3e5b24_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第八条（节选）　在电力设施遭到外力破坏，发生电力安全事故时，电力企业应当按照规定立即向有关政府部门报告，
报告报送要求
-/
def check_42d4e63e4bc2_8 : Rule := ⟨"在电力设施遭到外力破坏，发生电力安全事故时，电力企业", none, "按照规定立即向有关政府部门", none, .report, "报告", ""⟩
theorem rule_42d4e63e4bc2_8 (e : Evidence) :
    review check_42d4e63e4bc2_8 e = .missing ↔ gap check_42d4e63e4bc2_8 e :=
  gap_iff check_42d4e63e4bc2_8 e
example : tests check_42d4e63e4bc2_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十九条（节选）　信用服务机构提供的信用报告应当注明社会信用信息的使用、查询情况。
登记备案要求
-/
def check_3f085cebdfae_39 : Rule := ⟨"信用服务机构提供的信用报告", none, "", none, .register, "注明", "社会信用信息的使用、查询情况"⟩
theorem rule_3f085cebdfae_39 (e : Evidence) :
    review check_3f085cebdfae_39 e = .missing ↔ gap check_3f085cebdfae_39 e :=
  gap_iff check_3f085cebdfae_39 e
example : tests check_3f085cebdfae_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十五条（节选）　红色资源名录应当载明红色资源的名称、类型、产权归属、文化内涵、历史价值、保护责任人。
登记备案要求
-/
def check_73ae437a02ae_15 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "红色资源的名称、类型、产权归属、文化内涵、历史价值、保护责任人"⟩
theorem rule_73ae437a02ae_15 (e : Evidence) :
    review check_73ae437a02ae_15 e = .missing ↔ gap check_73ae437a02ae_15 e :=
  gap_iff check_73ae437a02ae_15 e
example : tests check_73ae437a02ae_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十条（节选）　红色资源的保护范围应当记载于该红色资源的档案中。
登记备案要求
-/
def check_73ae437a02ae_20 : Rule := ⟨"红色资源的保护范围", none, "", none, .register, "记载", "于该红色资源的档案中"⟩
theorem rule_73ae437a02ae_20 (e : Evidence) :
    review check_73ae437a02ae_20 e = .missing ↔ gap check_73ae437a02ae_20 e :=
  gap_iff check_73ae437a02ae_20 e
example : tests check_73ae437a02ae_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十一条（节选）　使用说明书应当载明肥料的适用范围、使用方法和注意事项。
登记备案要求
-/
def check_f226822ee1b4_21 : Rule := ⟨"使用说明书", none, "", none, .register, "载明", "肥料的适用范围、使用方法和注意事项"⟩
theorem rule_f226822ee1b4_21 (e : Evidence) :
    review check_f226822ee1b4_21 e = .missing ↔ gap check_f226822ee1b4_21 e :=
  gap_iff check_f226822ee1b4_21 e
example : tests check_f226822ee1b4_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四十四条（节选）　重点用能单位应当于每年三月底前向市节能行政主管部门报送上一年度的能源利用状况报告，
报告报送要求
-/
def check_bd5974a5473a_44 : Rule := ⟨"重点用能单位", none, "于每年三月底前向市节能行政主管部门报送上一年度的能源利用状况", none, .report, "报告", ""⟩
theorem rule_bd5974a5473a_44 (e : Evidence) :
    review check_bd5974a5473a_44 e = .missing ↔ gap check_bd5974a5473a_44 e :=
  gap_iff check_bd5974a5473a_44 e
example : tests check_bd5974a5473a_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十七条（节选）　发生汛情、潮情、旱情紧急情况，市和区防汛抗旱指挥机构应当向有关单位通报。
通知告知要求
-/
def check_9a1738c56eb8_27 : Rule := ⟨"发生汛情、潮情、旱情紧急情况，市和区防汛抗旱指挥机构", none, "向有关单位", none, .notify, "通报", ""⟩
theorem rule_9a1738c56eb8_27 (e : Evidence) :
    review check_9a1738c56eb8_27 e = .missing ↔ gap check_9a1738c56eb8_27 e :=
  gap_iff check_9a1738c56eb8_27 e
example : tests check_9a1738c56eb8_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十二条（节选）　经认定的代表性传承人名单应当向社会公布。
公示公开要求
-/
def check_15cc1f10c5cf_22 : Rule := ⟨"经认定的代表性传承人名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_15cc1f10c5cf_22 (e : Evidence) :
    review check_15cc1f10c5cf_22 e = .missing ↔ gap check_15cc1f10c5cf_22 e :=
  gap_iff check_15cc1f10c5cf_22 e
example : tests check_15cc1f10c5cf_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十八条（节选）　各级人民政府及其各部门、各单位的预算信息应当依法向社会公开。
公示公开要求
-/
def check_83d7a4b95db2_38 : Rule := ⟨"各级人民政府及其各部门、各单位的预算信息", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_83d7a4b95db2_38 (e : Evidence) :
    review check_83d7a4b95db2_38 e = .missing ↔ gap check_83d7a4b95db2_38 e :=
  gap_iff check_83d7a4b95db2_38 e
example : tests check_83d7a4b95db2_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
