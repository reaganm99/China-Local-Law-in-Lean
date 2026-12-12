import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第五十条（节选）　乡镇人民政府应当向本级人民代表大会报告乡村振兴促进工作情况。
报告报送要求
-/
def check_eb0bbe4c8b6d_50 : Rule := ⟨"乡镇人民政府", none, "向本级人民代表大会", none, .report, "报告", "乡村振兴促进工作情况"⟩
theorem rule_eb0bbe4c8b6d_50 (e : Evidence) :
    review check_eb0bbe4c8b6d_50 e = .missing ↔ gap check_eb0bbe4c8b6d_50 e :=
  gap_iff check_eb0bbe4c8b6d_50 e
example : tests check_eb0bbe4c8b6d_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十三条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_645dd113abd4_13 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_645dd113abd4_13 (e : Evidence) :
    review check_645dd113abd4_13 e = .missing ↔ gap check_645dd113abd4_13 e :=
  gap_iff check_645dd113abd4_13 e
example : tests check_645dd113abd4_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十九条（节选）　受质询的机关必须在会议期间负责答复。
通知告知要求
-/
def check_645dd113abd4_19 : Rule := ⟨"受质询的机关", none, "在会议期间负责", none, .notify, "答复", ""⟩
theorem rule_645dd113abd4_19 (e : Evidence) :
    review check_645dd113abd4_19 e = .missing ↔ gap check_645dd113abd4_19 e :=
  gap_iff check_645dd113abd4_19 e
example : tests check_645dd113abd4_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十六条（节选）　省人民政府、省高级人民法院和省人民检察院每年年末应当向省人大常委会报告代表建议、批评和意见的办理情况，
报告报送要求
-/
def check_e9a340d2d2fb_26 : Rule := ⟨"省人民政府、省高级人民法院和省人民检察院每年年末", none, "向省人大常委会", none, .report, "报告", "代表建议、批评和意见的办理情况"⟩
theorem rule_e9a340d2d2fb_26 (e : Evidence) :
    review check_e9a340d2d2fb_26 e = .missing ↔ gap check_e9a340d2d2fb_26 e :=
  gap_iff check_e9a340d2d2fb_26 e
example : tests check_e9a340d2d2fb_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_98337048664b_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_98337048664b_39 (e : Evidence) :
    review check_98337048664b_39 e = .missing ↔ gap check_98337048664b_39 e :=
  gap_iff check_98337048664b_39 e
example : tests check_98337048664b_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十二条（节选）　常务委员会法制工作机构应当通过新闻媒体和省人民代表大会常务委员会网站发布公告，
公示公开要求
-/
def check_98337048664b_72 : Rule := ⟨"常务委员会法制工作机构", none, "通过新闻媒体和省人民代表大会常务委员会网站发布", none, .publish, "公告", ""⟩
theorem rule_98337048664b_72 (e : Evidence) :
    review check_98337048664b_72 e = .missing ↔ gap check_98337048664b_72 e :=
  gap_iff check_98337048664b_72 e
example : tests check_98337048664b_72 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十九条（节选）　年度立法计划项目不能提请常务委员会会议审议的，法规案提案人应当向主任会议作出书面报告，
报告报送要求
-/
def check_98337048664b_79 : Rule := ⟨"年度立法计划项目不能提请常务委员会会议审议的，法规案提案人", none, "向主任会议作出", some "书面", .report, "报告", ""⟩
theorem rule_98337048664b_79 (e : Evidence) :
    review check_98337048664b_79 e = .missing ↔ gap check_98337048664b_79 e :=
  gap_iff check_98337048664b_79 e
example : tests check_98337048664b_79 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第三十条（节选）　在省人民代表大会闭会期间，常务委员会认为省高级人民法院院长需要撤换的，应当报请全国人民代表大会常务委员会批准。
报告报送要求
-/
def check_8b1f4985a375_30 : Rule := ⟨"在省人民代表大会闭会期间，常务委员会认为省高级人民法院院长需要撤换的，", none, "", none, .report, "报请", "全国人民代表大会常务委员会批准"⟩
theorem rule_8b1f4985a375_30 (e : Evidence) :
    review check_8b1f4985a375_30 e = .missing ↔ gap check_8b1f4985a375_30 e :=
  gap_iff check_8b1f4985a375_30 e
example : tests check_8b1f4985a375_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十五条（节选）　有关机关应当将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_fce6857bffaa_35 : Rule := ⟨"有关机关", none, "将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_fce6857bffaa_35 (e : Evidence) :
    review check_fce6857bffaa_35 e = .missing ↔ gap check_fce6857bffaa_35 e :=
  gap_iff check_fce6857bffaa_35 e
example : tests check_fce6857bffaa_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十七条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_43e1d2b81e64_17 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_43e1d2b81e64_17 (e : Evidence) :
    review check_43e1d2b81e64_17 e = .missing ↔ gap check_43e1d2b81e64_17 e :=
  gap_iff check_43e1d2b81e64_17 e
example : tests check_43e1d2b81e64_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第八条（节选）　会计从业资格证书应当按照国家有关规定在财政部门办理注册登记。
登记备案要求
-/
def check_b2252afcbf85_8 : Rule := ⟨"会计从业资格证书", none, "按照国家有关规定在财政部门办理注册", none, .register, "登记", ""⟩
theorem rule_b2252afcbf85_8 (e : Evidence) :
    review check_b2252afcbf85_8 e = .missing ↔ gap check_b2252afcbf85_8 e :=
  gap_iff check_b2252afcbf85_8 e
example : tests check_b2252afcbf85_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十二条（节选）　选民名单应当在选举日的二十日以前公布，
公示公开要求
-/
def check_d2e74a1f21c2_22 : Rule := ⟨"选民名单", none, "在选举日的二十日以前", none, .publish, "公布", ""⟩
theorem rule_d2e74a1f21c2_22 (e : Evidence) :
    review check_d2e74a1f21c2_22 e = .missing ↔ gap check_d2e74a1f21c2_22 e :=
  gap_iff check_d2e74a1f21c2_22 e
example : tests check_d2e74a1f21c2_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十六条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_882c7199b59d_26 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_882c7199b59d_26 (e : Evidence) :
    review check_882c7199b59d_26 e = .missing ↔ gap check_882c7199b59d_26 e :=
  gap_iff check_882c7199b59d_26 e
example : tests check_882c7199b59d_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_2f9819b82902_3 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_2f9819b82902_3 (e : Evidence) :
    review check_2f9819b82902_3 e = .missing ↔ gap check_2f9819b82902_3 e :=
  gap_iff check_2f9819b82902_3 e
example : tests check_2f9819b82902_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第二十五条（节选）　巡游车电召服务运营商应当向道路运输管理机构备案，
登记备案要求
-/
def check_88b55be550a7_25 : Rule := ⟨"巡游车电召服务运营商", none, "向道路运输管理机构", none, .register, "备案", ""⟩
theorem rule_88b55be550a7_25 (e : Evidence) :
    review check_88b55be550a7_25 e = .missing ↔ gap check_88b55be550a7_25 e :=
  gap_iff check_88b55be550a7_25 e
example : tests check_88b55be550a7_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第二十五条（节选）　行政管理部门应当记录中介组织及其从业人员的从业行为信用事项，
登记备案要求
-/
def check_08781e342b86_25 : Rule := ⟨"行政管理部门", none, "", none, .register, "记录", "中介组织及其从业人员的从业行为信用事项"⟩
theorem rule_08781e342b86_25 (e : Evidence) :
    review check_08781e342b86_25 e = .missing ↔ gap check_08781e342b86_25 e :=
  gap_iff check_08781e342b86_25 e
example : tests check_08781e342b86_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十九条（节选）　志愿服务经费的筹集、使用和管理，应当公开透明，
公示公开要求
-/
def check_64cbf5323ab4_29 : Rule := ⟨"志愿服务经费的筹集、使用和管理，", none, "", none, .publish, "公开", "透明"⟩
theorem rule_64cbf5323ab4_29 (e : Evidence) :
    review check_64cbf5323ab4_29 e = .missing ↔ gap check_64cbf5323ab4_29 e :=
  gap_iff check_64cbf5323ab4_29 e
example : tests check_64cbf5323ab4_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十七条（节选）　省、市、县人民政府及有关部门应当依法对水利工程进行确权登记。
登记备案要求
-/
def check_9e757a629462_27 : Rule := ⟨"省、市、县人民政府及有关部门", some "依法", "对水利工程进行确权", none, .register, "登记", ""⟩
theorem rule_9e757a629462_27 (e : Evidence) :
    review check_9e757a629462_27 e = .missing ↔ gap check_9e757a629462_27 e :=
  gap_iff check_9e757a629462_27 e
example : tests check_9e757a629462_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第十条（节选）　湿地名录应当载明湿地名称、行政区域、地理坐标、分布范围、面积、主要湿地类型、主要保护对象、责任主体等事项。
登记备案要求
-/
def check_bf7631348d3d_10 : Rule := ⟨"湿地名录", none, "", none, .register, "载明", "湿地名称、行政区域、地理坐标、分布范围、面积、主要湿地类型、主要保护对象、责任主体等事项"⟩
theorem rule_bf7631348d3d_10 (e : Evidence) :
    review check_bf7631348d3d_10 e = .missing ↔ gap check_bf7631348d3d_10 e :=
  gap_iff check_bf7631348d3d_10 e
example : tests check_bf7631348d3d_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第十三条（节选）　监察机关、司法机关以及行政执法机关在查处案件中依法没收与牛河梁遗址有关的文物，应当登记造册，
登记备案要求
-/
def check_0d324779ffc9_13 : Rule := ⟨"监察机关、司法机关以及行政执法机关在查处案件中依法没收与牛河梁遗址有关的文物，", none, "", none, .register, "登记", "造册"⟩
theorem rule_0d324779ffc9_13 (e : Evidence) :
    review check_0d324779ffc9_13 e = .missing ↔ gap check_0d324779ffc9_13 e :=
  gap_iff check_0d324779ffc9_13 e
example : tests check_0d324779ffc9_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十一条（节选）　有关部门和单位应当向上级部门和同级负责矛盾纠纷多元预防化解指导工作的机构通报。
通知告知要求
-/
def check_6eb7027b236e_31 : Rule := ⟨"有关部门和单位", none, "向上级部门和同级负责矛盾纠纷多元预防化解指导工作的机构", none, .notify, "通报", ""⟩
theorem rule_6eb7027b236e_31 (e : Evidence) :
    review check_6eb7027b236e_31 e = .missing ↔ gap check_6eb7027b236e_31 e :=
  gap_iff check_6eb7027b236e_31 e
example : tests check_6eb7027b236e_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第十条（节选）　投资主管部门出具的建设项目批准、核准文件应当载明绿色建筑等级要求。
登记备案要求
-/
def check_bed2fa4b6c06_10 : Rule := ⟨"投资主管部门出具的建设项目批准、核准文件", none, "", none, .register, "载明", "绿色建筑等级要求"⟩
theorem rule_bed2fa4b6c06_10 (e : Evidence) :
    review check_bed2fa4b6c06_10 e = .missing ↔ gap check_bed2fa4b6c06_10 e :=
  gap_iff check_bed2fa4b6c06_10 e
example : tests check_bed2fa4b6c06_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三十六条（节选）　省、市、县人民政府应当向本级人民代表大会及其常务委员会报告行政执法工作情况，
报告报送要求
-/
def check_3c0159d4cd24_36 : Rule := ⟨"省、市、县人民政府", none, "向本级人民代表大会及其常务委员会", none, .report, "报告", "行政执法工作情况"⟩
theorem rule_3c0159d4cd24_36 (e : Evidence) :
    review check_3c0159d4cd24_36 e = .missing ↔ gap check_3c0159d4cd24_36 e :=
  gap_iff check_3c0159d4cd24_36 e
example : tests check_3c0159d4cd24_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十五条（节选）　省、市、县人民政府审计部门应当依法向社会公开对预算执行和其他财政收支的审计工作报告。
报告报送要求
-/
def check_1310e570443d_45 : Rule := ⟨"省、市、县人民政府审计部门", some "依法", "向社会公开对预算执行和其他财政收支的审计工作", none, .report, "报告", ""⟩
theorem rule_1310e570443d_45 (e : Evidence) :
    review check_1310e570443d_45 e = .missing ↔ gap check_1310e570443d_45 e :=
  gap_iff check_1310e570443d_45 e
example : tests check_1310e570443d_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第十九条（节选）　为其提供服务的厨师应当在县市场监督管理部门登记。
登记备案要求
-/
def check_7eb974fe22eb_19 : Rule := ⟨"为其提供服务的厨师", none, "在县市场监督管理部门", none, .register, "登记", ""⟩
theorem rule_7eb974fe22eb_19 (e : Evidence) :
    review check_7eb974fe22eb_19 e = .missing ↔ gap check_7eb974fe22eb_19 e :=
  gap_iff check_7eb974fe22eb_19 e
example : tests check_7eb974fe22eb_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
