import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十五条（节选）　依法设立并在本市从事专利代理业务的专利中介服务机构应当按照规定将机构及其执业人员的情况向市专利管理部门备案，
登记备案要求
-/
def check_a8bf81800eda_45 : Rule := ⟨"依法设立并在本市从事专利代理业务的专利中介服务机构", none, "按照规定将机构及其执业人员的情况向市专利管理部门", none, .register, "备案", ""⟩
theorem rule_a8bf81800eda_45 (e : Evidence) :
    review check_a8bf81800eda_45 e = .missing ↔ gap check_a8bf81800eda_45 e :=
  gap_iff check_a8bf81800eda_45 e
example : tests check_a8bf81800eda_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十三条（节选）　有关机关、组织及其承办单位应当主动公开本系统、本单位办理代表建议、批评和意见的总体工作情况以及吸收采纳代表建议、批评和意见的情况。
公示公开要求
-/
def check_c744bcdb48a6_33 : Rule := ⟨"有关机关、组织及其承办单位", some "主动", "", none, .publish, "公开", "本系统、本单位办理代表建议、批评和意见的总体工作情况以及吸收采纳代表建议、批评和意见的情况"⟩
theorem rule_c744bcdb48a6_33 (e : Evidence) :
    review check_c744bcdb48a6_33 e = .missing ↔ gap check_c744bcdb48a6_33 e :=
  gap_iff check_c744bcdb48a6_33 e
example : tests check_c744bcdb48a6_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十六条（节选）　在市人民代表大会闭会期间，市人大常委会认为市高级人民法院院长需要撤换，应当报请全国人民代表大会常务委员会批准。
报告报送要求
-/
def check_95b0e28bf0f0_26 : Rule := ⟨"在市人民代表大会闭会期间，市人大常委会认为市高级人民法院院长需要撤换，", none, "", none, .report, "报请", "全国人民代表大会常务委员会批准"⟩
theorem rule_95b0e28bf0f0_26 (e : Evidence) :
    review check_95b0e28bf0f0_26 e = .missing ↔ gap check_95b0e28bf0f0_26 e :=
  gap_iff check_95b0e28bf0f0_26 e
example : tests check_95b0e28bf0f0_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第二十条（节选）　市人大常委会讨论、决定重大事项的主要情况，应当在每年的市人大常委会工作报告中向市人民代表大会会议报告。
报告报送要求
-/
def check_e3ac9ceea7c0_20 : Rule := ⟨"市人大常委会讨论、决定重大事项的主要情况，", none, "在每年的市人大常委会工作报告中向市人民代表大会会议", none, .report, "报告", ""⟩
theorem rule_e3ac9ceea7c0_20 (e : Evidence) :
    review check_e3ac9ceea7c0_20 e = .missing ↔ gap check_e3ac9ceea7c0_20 e :=
  gap_iff check_e3ac9ceea7c0_20 e
example : tests check_e3ac9ceea7c0_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十五条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_69b9fa6a7fff_25 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_69b9fa6a7fff_25 (e : Evidence) :
    review check_69b9fa6a7fff_25 e = .missing ↔ gap check_69b9fa6a7fff_25 e :=
  gap_iff check_69b9fa6a7fff_25 e
example : tests check_69b9fa6a7fff_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十三条（节选）　常务委员会有关工作机构应当记录常务委员会组成人员和列席人员在常务委员会会议上的发言，
登记备案要求
-/
def check_69b9fa6a7fff_43 : Rule := ⟨"常务委员会有关工作机构", none, "", none, .register, "记录", "常务委员会组成人员和列席人员在常务委员会会议上的发言"⟩
theorem rule_69b9fa6a7fff_43 (e : Evidence) :
    review check_69b9fa6a7fff_43 e = .missing ↔ gap check_69b9fa6a7fff_43 e :=
  gap_iff check_69b9fa6a7fff_43 e
example : tests check_69b9fa6a7fff_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第四十八条（节选）　经常务委员会批准的发展规划、计划调整方案，市人民政府应当向市人民代表大会下次会议报告。
报告报送要求
-/
def check_c1a93b6a9d2c_48 : Rule := ⟨"经常务委员会批准的发展规划、计划调整方案，市人民政府", none, "向市人民代表大会下次会议", none, .report, "报告", ""⟩
theorem rule_c1a93b6a9d2c_48 (e : Evidence) :
    review check_c1a93b6a9d2c_48 e = .missing ↔ gap check_c1a93b6a9d2c_48 e :=
  gap_iff check_c1a93b6a9d2c_48 e
example : tests check_c1a93b6a9d2c_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十六条（节选）　供水、排水、供电、供气、供热、通信等公用企业事业单位，应当公开服务范围、标准、收费、流程、完成时限等信息。
公示公开要求
-/
def check_00d0640f5c72_46 : Rule := ⟨"供水、排水、供电、供气、供热、通信等公用企业事业单位，", none, "", none, .publish, "公开", "服务范围、标准、收费、流程、完成时限等信息"⟩
theorem rule_00d0640f5c72_46 (e : Evidence) :
    review check_00d0640f5c72_46 e = .missing ↔ gap check_00d0640f5c72_46 e :=
  gap_iff check_00d0640f5c72_46 e
example : tests check_00d0640f5c72_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十七条（节选）　清理结果应当向社会公布。
公示公开要求
-/
def check_00d0640f5c72_77 : Rule := ⟨"清理结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_00d0640f5c72_77 (e : Evidence) :
    review check_00d0640f5c72_77 e = .missing ↔ gap check_00d0640f5c72_77 e :=
  gap_iff check_00d0640f5c72_77 e
example : tests check_00d0640f5c72_77 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十六条（节选）　承租他人住房从事转租业务的，应当依法向区市场监督管理部门申请办理市场主体登记，
登记备案要求
-/
def check_22d355d9b812_26 : Rule := ⟨"承租他人住房从事转租业务的，", some "依法", "向区市场监督管理部门申请办理市场主体", none, .register, "登记", ""⟩
theorem rule_22d355d9b812_26 (e : Evidence) :
    review check_22d355d9b812_26 e = .missing ↔ gap check_22d355d9b812_26 e :=
  gap_iff check_22d355d9b812_26 e
example : tests check_22d355d9b812_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第十一条（节选）　公共体育设施和居住区配套体育设施的竣工验收，住房和城乡建设部门应当通知体育部门参加。
通知告知要求
-/
def check_4ef847ad2add_11 : Rule := ⟨"公共体育设施和居住区配套体育设施的竣工验收，住房和城乡建设部门", none, "", none, .notify, "通知", "体育部门参加"⟩
theorem rule_4ef847ad2add_11 (e : Evidence) :
    review check_4ef847ad2add_11 e = .missing ↔ gap check_4ef847ad2add_11 e :=
  gap_iff check_4ef847ad2add_11 e
example : tests check_4ef847ad2add_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十八条（节选）　需要共同受理的，出现争议时，应当上报其共同的上一级行政机关决定主办机关。
报告报送要求
-/
def check_dc11849470fc_38 : Rule := ⟨"需要共同受理的，出现争议时，", none, "", none, .report, "上报", "其共同的上一级行政机关决定主办机关"⟩
theorem rule_dc11849470fc_38 (e : Evidence) :
    review check_dc11849470fc_38 e = .missing ↔ gap check_dc11849470fc_38 e :=
  gap_iff check_dc11849470fc_38 e
example : tests check_dc11849470fc_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第十二条（节选）　市、区人民政府应当公布本行政区域内的公共文化设施目录及有关信息。
公示公开要求
-/
def check_70b7445c1a91_12 : Rule := ⟨"市、区人民政府", none, "", none, .publish, "公布", "本行政区域内的公共文化设施目录及有关信息"⟩
theorem rule_70b7445c1a91_12 (e : Evidence) :
    review check_70b7445c1a91_12 e = .missing ↔ gap check_70b7445c1a91_12 e :=
  gap_iff check_70b7445c1a91_12 e
example : tests check_70b7445c1a91_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十条（节选）　乡道、村道的年度养护计划应当报市公路管理机构备案。
登记备案要求
-/
def check_45c91a7b44e6_50 : Rule := ⟨"乡道、村道的年度养护计划", none, "报市公路管理机构", none, .register, "备案", ""⟩
theorem rule_45c91a7b44e6_50 (e : Evidence) :
    review check_45c91a7b44e6_50 e = .missing ↔ gap check_45c91a7b44e6_50 e :=
  gap_iff check_45c91a7b44e6_50 e
example : tests check_45c91a7b44e6_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六十二条（节选）　养老机构、养老服务中心、养老服务站应当依法登记备案，
登记备案要求
-/
def check_a5d1e412c3da_62 : Rule := ⟨"养老机构、养老服务中心、养老服务站", some "依法", "", none, .register, "登记", "备案"⟩
theorem rule_a5d1e412c3da_62 (e : Evidence) :
    review check_a5d1e412c3da_62 e = .missing ↔ gap check_a5d1e412c3da_62 e :=
  gap_iff check_a5d1e412c3da_62 e
example : tests check_a5d1e412c3da_62 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第九条（节选）　农业机械试验鉴定机构应当公布具有适用性、安全性、可靠性的农业机械产品的检测结果，
公示公开要求
-/
def check_7a1870422274_9 : Rule := ⟨"农业机械试验鉴定机构", none, "", none, .publish, "公布", "具有适用性、安全性、可靠性的农业机械产品的检测结果"⟩
theorem rule_7a1870422274_9 (e : Evidence) :
    review check_7a1870422274_9 e = .missing ↔ gap check_7a1870422274_9 e :=
  gap_iff check_7a1870422274_9 e
example : tests check_7a1870422274_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十条（节选）　正式代表候选人名单及代表候选人的基本情况应当在投票选举日的七日以前公布。
公示公开要求
-/
def check_ca5e1d356da0_40 : Rule := ⟨"正式代表候选人名单及代表候选人的基本情况", none, "在投票选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_ca5e1d356da0_40 (e : Evidence) :
    review check_ca5e1d356da0_40 e = .missing ↔ gap check_ca5e1d356da0_40 e :=
  gap_iff check_ca5e1d356da0_40 e
example : tests check_ca5e1d356da0_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第九条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_40a96db71e92_9 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_40a96db71e92_9 (e : Evidence) :
    review check_40a96db71e92_9 e = .missing ↔ gap check_40a96db71e92_9 e :=
  gap_iff check_40a96db71e92_9 e
example : tests check_40a96db71e92_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第四十二条（节选）　本市各级监察委员会、人民法院、人民检察院在办理案件中认为有关规范性文件不合法，依法向制定机关提出监察建议、司法建议、检察建议的，应当抄送接受规范性文件备案的人民代表大会常务委员会。
报告报送要求
-/
def check_7b82e8237dfb_42 : Rule := ⟨"本市各级监察委员会、人民法院、人民检察院在办理案件中认为有关规范性文件不合法，依法向制定机关提出监察建议、司法建议、检察建议的，", none, "", none, .report, "抄送", "接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_7b82e8237dfb_42 (e : Evidence) :
    review check_7b82e8237dfb_42 e = .missing ↔ gap check_7b82e8237dfb_42 e :=
  gap_iff check_7b82e8237dfb_42 e
example : tests check_7b82e8237dfb_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第五条（节选）　市人民政府、市监察委员会、市高级人民法院、市各中级人民法院、北京知识产权法院、北京铁路运输法院、市人民检察院、市人民检察院各分院、北京铁路运输检察院任命的国家工作人员，任命后应当公开进行宪法宣誓。
公示公开要求
-/
def check_8019fab44716_5 : Rule := ⟨"市人民政府、市监察委员会、市高级人民法院、市各中级人民法院、北京知识产权法院、北京铁路运输法院、市人民检察院、市人民检察院各分院、北京铁路运输检察院任命的国家工作人员，任命后", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_8019fab44716_5 (e : Evidence) :
    review check_8019fab44716_5 e = .missing ↔ gap check_8019fab44716_5 e :=
  gap_iff check_8019fab44716_5 e
example : tests check_8019fab44716_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十九条（节选）　执法机关应当对行政执法的启动、调查取证、审核决定、送达执行等全部过程进行记录；
登记备案要求
-/
def check_6265f046b122_69 : Rule := ⟨"执法机关", none, "对行政执法的启动、调查取证、审核决定、送达执行等全部过程", some "进行", .register, "记录", ""⟩
theorem rule_6265f046b122_69 (e : Evidence) :
    review check_6265f046b122_69 e = .missing ↔ gap check_6265f046b122_69 e :=
  gap_iff check_6265f046b122_69 e
example : tests check_6265f046b122_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十三条（节选）　编制城市更新专项规划，应当向社会公开，
公示公开要求
-/
def check_491eeed24ef3_13 : Rule := ⟨"编制城市更新专项规划，", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_491eeed24ef3_13 (e : Evidence) :
    review check_491eeed24ef3_13 e = .missing ↔ gap check_491eeed24ef3_13 e :=
  gap_iff check_491eeed24ef3_13 e
example : tests check_491eeed24ef3_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第十九条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记，
登记备案要求
-/
def check_30bb351ee42a_19 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_30bb351ee42a_19 (e : Evidence) :
    review check_30bb351ee42a_19 e = .missing ↔ gap check_30bb351ee42a_19 e :=
  gap_iff check_30bb351ee42a_19 e
example : tests check_30bb351ee42a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十五条（节选）　有关督导报告应当向社会公布。
公示公开要求
-/
def check_92bcc0147d61_55 : Rule := ⟨"有关督导报告", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_92bcc0147d61_55 (e : Evidence) :
    review check_92bcc0147d61_55 e = .missing ↔ gap check_92bcc0147d61_55 e :=
  gap_iff check_92bcc0147d61_55 e
example : tests check_92bcc0147d61_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十八条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况，应当自交办之日起三个月内以书面方式向代表和交办机关反馈。
通知告知要求
-/
def check_c2c574d595ee_28 : Rule := ⟨"有关机关、组织对报告中提出的意见和建议的研究处理情况，", none, "自交办之日起三个月内以书面方式向代表和交办机关", none, .notify, "反馈", ""⟩
theorem rule_c2c574d595ee_28 (e : Evidence) :
    review check_c2c574d595ee_28 e = .missing ↔ gap check_c2c574d595ee_28 e :=
  gap_iff check_c2c574d595ee_28 e
example : tests check_c2c574d595ee_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第十四条（节选）　农民专业合作社成员的出资方式、出资额及成员出资总额，应当在出资清单上载明，
登记备案要求
-/
def check_964a54902e2e_14 : Rule := ⟨"农民专业合作社成员的出资方式、出资额及成员出资总额，", none, "在出资清单上", none, .register, "载明", ""⟩
theorem rule_964a54902e2e_14 (e : Evidence) :
    review check_964a54902e2e_14 e = .missing ↔ gap check_964a54902e2e_14 e :=
  gap_iff check_964a54902e2e_14 e
example : tests check_964a54902e2e_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十一条（节选）　农民专业合作社应当向成员实行社务公开。
公示公开要求
-/
def check_964a54902e2e_21 : Rule := ⟨"农民专业合作社", none, "向成员实行社务", none, .publish, "公开", ""⟩
theorem rule_964a54902e2e_21 (e : Evidence) :
    review check_964a54902e2e_21 e = .missing ↔ gap check_964a54902e2e_21 e :=
  gap_iff check_964a54902e2e_21 e
example : tests check_964a54902e2e_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十条（节选）　藏品档案应当报与批准其设立的部门级别相应的文物部门备案。
登记备案要求
-/
def check_d7fd767c9e16_20 : Rule := ⟨"藏品档案", none, "报与批准其设立的部门级别相应的文物部门", none, .register, "备案", ""⟩
theorem rule_d7fd767c9e16_20 (e : Evidence) :
    review check_d7fd767c9e16_20 e = .missing ↔ gap check_d7fd767c9e16_20 e :=
  gap_iff check_d7fd767c9e16_20 e
example : tests check_d7fd767c9e16_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第六条（节选）　市卫生健康部门应当将婚检单位的名单送市民政部门备案。
登记备案要求
-/
def check_2d953da17fac_6 : Rule := ⟨"市卫生健康部门", none, "将婚检单位的名单送市民政部门", none, .register, "备案", ""⟩
theorem rule_2d953da17fac_6 (e : Evidence) :
    review check_2d953da17fac_6 e = .missing ↔ gap check_2d953da17fac_6 e :=
  gap_iff check_2d953da17fac_6 e
example : tests check_2d953da17fac_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十一条（节选）　教育、劳动和社会保障行政部门对民办学校进行监督时，应当将监督的情况和处理结果予以记录，
登记备案要求
-/
def check_637859406bb9_31 : Rule := ⟨"教育、劳动和社会保障行政部门对民办学校进行监督时，", none, "将监督的情况和处理结果", some "予以", .register, "记录", ""⟩
theorem rule_637859406bb9_31 (e : Evidence) :
    review check_637859406bb9_31 e = .missing ↔ gap check_637859406bb9_31 e :=
  gap_iff check_637859406bb9_31 e
example : tests check_637859406bb9_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十三条（节选）　区、县突发事件总体应急预案、专项应急预案和应急保障预案，应当向市人民政府备案；
登记备案要求
-/
def check_c747a087ce4a_13 : Rule := ⟨"区、县突发事件总体应急预案、专项应急预案和应急保障预案，", none, "向市人民政府", none, .register, "备案", ""⟩
theorem rule_c747a087ce4a_13 (e : Evidence) :
    review check_c747a087ce4a_13 e = .missing ↔ gap check_c747a087ce4a_13 e :=
  gap_iff check_c747a087ce4a_13 e
example : tests check_c747a087ce4a_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六十二条（节选）　市和区、县人民政府及其部门应当将突发事件损失情况及时向保险监督管理机构和保险服务机构通报，
通知告知要求
-/
def check_c747a087ce4a_62 : Rule := ⟨"市和区、县人民政府及其部门", none, "将突发事件损失情况及时向保险监督管理机构和保险服务机构", none, .notify, "通报", ""⟩
theorem rule_c747a087ce4a_62 (e : Evidence) :
    review check_c747a087ce4a_62 e = .missing ↔ gap check_c747a087ce4a_62 e :=
  gap_iff check_c747a087ce4a_62 e
example : tests check_c747a087ce4a_62 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十五条（节选）　列入旅游行程中的收费景区，不安排进入游览的，应当在旅游合同中注明。
登记备案要求
-/
def check_4c578a87a59e_55 : Rule := ⟨"列入旅游行程中的收费景区，不安排进入游览的，", none, "在旅游合同中", none, .register, "注明", ""⟩
theorem rule_4c578a87a59e_55 (e : Evidence) :
    review check_4c578a87a59e_55 e = .missing ↔ gap check_4c578a87a59e_55 e :=
  gap_iff check_4c578a87a59e_55 e
example : tests check_4c578a87a59e_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十六条（节选）　施工单位对进出工程施工现场的非道路移动机械，应当在非道路移动机械信息管理平台上进行记录。
登记备案要求
-/
def check_bb673a918136_26 : Rule := ⟨"施工单位对进出工程施工现场的非道路移动机械，", none, "在非道路移动机械信息管理平台上", some "进行", .register, "记录", ""⟩
theorem rule_bb673a918136_26 (e : Evidence) :
    review check_bb673a918136_26 e = .missing ↔ gap check_bb673a918136_26 e :=
  gap_iff check_bb673a918136_26 e
example : tests check_bb673a918136_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十五条（节选）　市、区人民政府及有关部门应当依法公开水污染事故的预警信息和应对情况，
公示公开要求
-/
def check_c07088b7d566_55 : Rule := ⟨"市、区人民政府及有关部门", some "依法", "", none, .publish, "公开", "水污染事故的预警信息和应对情况"⟩
theorem rule_c07088b7d566_55 (e : Evidence) :
    review check_c07088b7d566_55 e = .missing ↔ gap check_c07088b7d566_55 e :=
  gap_iff check_c07088b7d566_55 e
example : tests check_c07088b7d566_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十二条（节选）　调查评价结论应当依法向社会公布。
公示公开要求
-/
def check_a1d28a3cc3d7_32 : Rule := ⟨"调查评价结论", some "依法", "向社会", none, .publish, "公布", ""⟩
theorem rule_a1d28a3cc3d7_32 (e : Evidence) :
    review check_a1d28a3cc3d7_32 e = .missing ↔ gap check_a1d28a3cc3d7_32 e :=
  gap_iff check_a1d28a3cc3d7_32 e
example : tests check_a1d28a3cc3d7_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三十六条（节选）　湿地资源专业调查结果应当向社会公布。
公示公开要求
-/
def check_89753a224609_36 : Rule := ⟨"湿地资源专业调查结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_89753a224609_36 (e : Evidence) :
    review check_89753a224609_36 e = .missing ↔ gap check_89753a224609_36 e :=
  gap_iff check_89753a224609_36 e
example : tests check_89753a224609_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十一条（节选）　筹备组成立七日内，筹备组组长应当将筹备组成员名单、分工、联系方式等在物业管理区域内显著位置公示。
公示公开要求
-/
def check_f6387d871123_31 : Rule := ⟨"筹备组成立七日内，筹备组组长", none, "将筹备组成员名单、分工、联系方式等在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_f6387d871123_31 (e : Evidence) :
    review check_f6387d871123_31 e = .missing ↔ gap check_f6387d871123_31 e :=
  gap_iff check_f6387d871123_31 e
example : tests check_f6387d871123_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第五十四条（节选）　物业管理委员会委员名单应当在物业管理区域内显著位置公示。
公示公开要求
-/
def check_f6387d871123_54 : Rule := ⟨"物业管理委员会委员名单", none, "在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_f6387d871123_54 (e : Evidence) :
    review check_f6387d871123_54 e = .missing ↔ gap check_f6387d871123_54 e :=
  gap_iff check_f6387d871123_54 e
example : tests check_f6387d871123_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十九条（节选）　渣土消纳许可应当在施工现场公示。
公示公开要求
-/
def check_1cbc7a1b3f49_39 : Rule := ⟨"渣土消纳许可", none, "在施工现场", none, .publish, "公示", ""⟩
theorem rule_1cbc7a1b3f49_39 (e : Evidence) :
    review check_1cbc7a1b3f49_39 e = .missing ↔ gap check_1cbc7a1b3f49_39 e :=
  gap_iff check_1cbc7a1b3f49_39 e
example : tests check_1cbc7a1b3f49_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第十一条（节选）　本市的勘查单位必须向市地质矿产行政主管部门申请资格登记，
登记备案要求
-/
def check_d3a0e77d33e0_11 : Rule := ⟨"本市的勘查单位", none, "向市地质矿产行政主管部门申请资格", none, .register, "登记", ""⟩
theorem rule_d3a0e77d33e0_11 (e : Evidence) :
    review check_d3a0e77d33e0_11 e = .missing ↔ gap check_d3a0e77d33e0_11 e :=
  gap_iff check_d3a0e77d33e0_11 e
example : tests check_d3a0e77d33e0_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十五条（节选）　机场、火车站、长途汽车站、城市轨道交通场站、公共汽电车场站以及娱乐场所、宾馆、餐饮服务场所、洗浴场所、互联网上网服务营业场所等公共场所的经营者、管理者，应当公布禁毒举报电话，
公示公开要求
-/
def check_ea0d759128f0_15 : Rule := ⟨"机场、火车站、长途汽车站、城市轨道交通场站、公共汽电车场站以及娱乐场所、宾馆、餐饮服务场所、洗浴场所、互联网上网服务营业场所等公共场所的经营者、管理者，", none, "", none, .publish, "公布", "禁毒举报电话"⟩
theorem rule_ea0d759128f0_15 (e : Evidence) :
    review check_ea0d759128f0_15 e = .missing ↔ gap check_ea0d759128f0_15 e :=
  gap_iff check_ea0d759128f0_15 e
example : tests check_ea0d759128f0_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十七条（节选）　街道办事处应当将诉求处理情况向当事人及时反馈。
通知告知要求
-/
def check_bb64a57ec8c1_17 : Rule := ⟨"街道办事处", none, "将诉求处理情况向当事人", some "及时", .notify, "反馈", ""⟩
theorem rule_bb64a57ec8c1_17 (e : Evidence) :
    review check_bb64a57ec8c1_17 e = .missing ↔ gap check_bb64a57ec8c1_17 e :=
  gap_iff check_bb64a57ec8c1_17 e
example : tests check_bb64a57ec8c1_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第六条（节选）　野生动物主管部门及其他有关部门应当依法公开信息，
公示公开要求
-/
def check_57c160480a31_6 : Rule := ⟨"野生动物主管部门及其他有关部门", some "依法", "", none, .publish, "公开", "信息"⟩
theorem rule_57c160480a31_6 (e : Evidence) :
    review check_57c160480a31_6 e = .missing ↔ gap check_57c160480a31_6 e :=
  gap_iff check_57c160480a31_6 e
example : tests check_57c160480a31_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第二十一条（节选）　区级代表性项目名录应当报市文化和旅游主管部门备案。
登记备案要求
-/
def check_b5d83e6244aa_21 : Rule := ⟨"区级代表性项目名录", none, "报市文化和旅游主管部门", none, .register, "备案", ""⟩
theorem rule_b5d83e6244aa_21 (e : Evidence) :
    review check_b5d83e6244aa_21 e = .missing ↔ gap check_b5d83e6244aa_21 e :=
  gap_iff check_b5d83e6244aa_21 e
example : tests check_b5d83e6244aa_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
