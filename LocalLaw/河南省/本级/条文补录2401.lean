import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第二十二条（节选）　专门委员会应当向省人民代表大会报告年度工作和下一年度工作计划；
报告报送要求
-/
def check_5030e1fb82bc_22 : Rule := ⟨"专门委员会", none, "向省人民代表大会", none, .report, "报告", "年度工作和下一年度工作计划"⟩
theorem rule_5030e1fb82bc_22 (e : Evidence) :
    review check_5030e1fb82bc_22 e = .missing ↔ gap check_5030e1fb82bc_22 e :=
  gap_iff check_5030e1fb82bc_22 e
example : tests check_5030e1fb82bc_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第六条（节选）　济源示范区人大工委的年度工作计划和年度工作情况，应当向省人大常委会报告。
报告报送要求
-/
def check_c4b9f16e0b73_6 : Rule := ⟨"济源示范区人大工委的年度工作计划和年度工作情况，", none, "向省人大常委会", none, .report, "报告", ""⟩
theorem rule_c4b9f16e0b73_6 (e : Evidence) :
    review check_c4b9f16e0b73_6 e = .missing ↔ gap check_c4b9f16e0b73_6 e :=
  gap_iff check_c4b9f16e0b73_6 e
example : tests check_c4b9f16e0b73_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第四条（节选）　省人大常委会讨论、决定重大事项的情况，应当向省人民代表大会报告。
报告报送要求
-/
def check_3f32698cdd79_4 : Rule := ⟨"省人大常委会讨论、决定重大事项的情况，", none, "向省人民代表大会", none, .report, "报告", ""⟩
theorem rule_3f32698cdd79_4 (e : Evidence) :
    review check_3f32698cdd79_4 e = .missing ↔ gap check_3f32698cdd79_4 e :=
  gap_iff check_3f32698cdd79_4 e
example : tests check_3f32698cdd79_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十七条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_f58f26040028_17 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_f58f26040028_17 (e : Evidence) :
    review check_f58f26040028_17 e = .missing ↔ gap check_f58f26040028_17 e :=
  gap_iff check_f58f26040028_17 e
example : tests check_f58f26040028_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十九条（节选）　省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院和省人民检察院应当向会议提出工作报告。
报告报送要求
-/
def check_f58f26040028_39 : Rule := ⟨"省人民代表大会每年举行会议时，省人民代表大会常务委员会、省人民政府、省高级人民法院和省人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_f58f26040028_39 (e : Evidence) :
    review check_f58f26040028_39 e = .missing ↔ gap check_f58f26040028_39 e :=
  gap_iff check_f58f26040028_39 e
example : tests check_f58f26040028_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三十六条（节选）　经协商一致依法签订的行业性、区域性工资专项集体合同，应当向本行业、本区域内企业、职工公布，
公示公开要求
-/
def check_1cd99d1303c2_36 : Rule := ⟨"经协商一致依法签订的行业性、区域性工资专项集体合同，", none, "向本行业、本区域内企业、职工", none, .publish, "公布", ""⟩
theorem rule_1cd99d1303c2_36 (e : Evidence) :
    review check_1cd99d1303c2_36 e = .missing ↔ gap check_1cd99d1303c2_36 e :=
  gap_iff check_1cd99d1303c2_36 e
example : tests check_1cd99d1303c2_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十三条（节选）　国家设立的研究开发机构、高等院校应当向其主管部门提交上一年度科技成果转化情况报告，
报告报送要求
-/
def check_42ea0b1b1720_23 : Rule := ⟨"国家设立的研究开发机构、高等院校", none, "向其主管部门", none, .report, "提交", "上一年度科技成果转化情况报告"⟩
theorem rule_42ea0b1b1720_23 (e : Evidence) :
    review check_42ea0b1b1720_23 e = .missing ↔ gap check_42ea0b1b1720_23 e :=
  gap_iff check_42ea0b1b1720_23 e
example : tests check_42ea0b1b1720_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第三十七条（节选）　从事港口理货、船舶代理、水路旅客运输代理和水路货物运输代理业务活动，应当依法向所在地设区的市人民政府交通运输主管部门备案。
登记备案要求
-/
def check_35f68b6191dd_37 : Rule := ⟨"从事港口理货、船舶代理、水路旅客运输代理和水路货物运输代理业务活动，", some "依法", "向所在地设区的市人民政府交通运输主管部门", none, .register, "备案", ""⟩
theorem rule_35f68b6191dd_37 (e : Evidence) :
    review check_35f68b6191dd_37 e = .missing ↔ gap check_35f68b6191dd_37 e :=
  gap_iff check_35f68b6191dd_37 e
example : tests check_35f68b6191dd_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十九条（节选）　县级以上人民代表大会会议举行的三十日前，发展规划主管部门应当将发展规划编制的基本情况、初步方案、本级人民代表大会决议贯彻落实情况、主要目标和重点任务的编制依据、重大工程项目安排等向本级人民代表大会财政经济委员会和有关专门委员会汇报，
报告报送要求
-/
def check_d8803f276de1_19 : Rule := ⟨"县级以上人民代表大会会议举行的三十日前，发展规划主管部门", none, "将发展规划编制的基本情况、初步方案、本级人民代表大会决议贯彻落实情况、主要目标和重点任务的编制依据、重大工程项目安排等向本级人民代表大会财政经济委员会和有关专门委员会", none, .report, "汇报", ""⟩
theorem rule_d8803f276de1_19 (e : Evidence) :
    review check_d8803f276de1_19 e = .missing ↔ gap check_d8803f276de1_19 e :=
  gap_iff check_d8803f276de1_19 e
example : tests check_d8803f276de1_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第九条（节选）　集中视察结束后，代表应当向组织视察的单位提出视察报告，
报告报送要求
-/
def check_79487aff9e8d_9 : Rule := ⟨"集中视察结束后，代表", none, "向组织视察的单位提出视察", none, .report, "报告", ""⟩
theorem rule_79487aff9e8d_9 (e : Evidence) :
    review check_79487aff9e8d_9 e = .missing ↔ gap check_79487aff9e8d_9 e :=
  gap_iff check_79487aff9e8d_9 e
example : tests check_79487aff9e8d_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十九条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_044d9136fc0b_19 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_044d9136fc0b_19 (e : Evidence) :
    review check_044d9136fc0b_19 e = .missing ↔ gap check_044d9136fc0b_19 e :=
  gap_iff check_044d9136fc0b_19 e
example : tests check_044d9136fc0b_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第九条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_e299141fd178_9 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_e299141fd178_9 (e : Evidence) :
    review check_e299141fd178_9 e = .missing ↔ gap check_e299141fd178_9 e :=
  gap_iff check_e299141fd178_9 e
example : tests check_e299141fd178_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_8f72b9c1c125_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8f72b9c1c125_48 (e : Evidence) :
    review check_8f72b9c1c125_48 e = .missing ↔ gap check_8f72b9c1c125_48 e :=
  gap_iff check_8f72b9c1c125_48 e
example : tests check_8f72b9c1c125_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_770015c23e98_5 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_770015c23e98_5 (e : Evidence) :
    review check_770015c23e98_5 e = .missing ↔ gap check_770015c23e98_5 e :=
  gap_iff check_770015c23e98_5 e
example : tests check_770015c23e98_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第二十二条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_770015c23e98_22 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_770015c23e98_22 (e : Evidence) :
    review check_770015c23e98_22 e = .missing ↔ gap check_770015c23e98_22 e :=
  gap_iff check_770015c23e98_22 e
example : tests check_770015c23e98_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第九条（节选）　安阳殷墟保护管理机构应当公布投诉、举报联系方式，
公示公开要求
-/
def check_76fb7f13717f_9 : Rule := ⟨"安阳殷墟保护管理机构", none, "", none, .publish, "公布", "投诉、举报联系方式"⟩
theorem rule_76fb7f13717f_9 (e : Evidence) :
    review check_76fb7f13717f_9 e = .missing ↔ gap check_76fb7f13717f_9 e :=
  gap_iff check_76fb7f13717f_9 e
example : tests check_76fb7f13717f_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十七条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_8ac7202f8442_37 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_8ac7202f8442_37 (e : Evidence) :
    review check_8ac7202f8442_37 e = .missing ↔ gap check_8ac7202f8442_37 e :=
  gap_iff check_8ac7202f8442_37 e
example : tests check_8ac7202f8442_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第八条（节选）　农民个人或合伙从事工商业经营，符合企业条件的，工商行政管理部门应当依法登记为企业，
登记备案要求
-/
def check_40d2b33f9872_8 : Rule := ⟨"农民个人或合伙从事工商业经营，符合企业条件的，工商行政管理部门", some "依法", "", none, .register, "登记", "为企业"⟩
theorem rule_40d2b33f9872_8 (e : Evidence) :
    review check_40d2b33f9872_8 e = .missing ↔ gap check_40d2b33f9872_8 e :=
  gap_iff check_40d2b33f9872_8 e
example : tests check_40d2b33f9872_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十条（节选）　选民名单应当在选举日的二十日以前公布，
公示公开要求
-/
def check_e172c3ca7463_30 : Rule := ⟨"选民名单", none, "在选举日的二十日以前", none, .publish, "公布", ""⟩
theorem rule_e172c3ca7463_30 (e : Evidence) :
    review check_e172c3ca7463_30 e = .missing ↔ gap check_e172c3ca7463_30 e :=
  gap_iff check_e172c3ca7463_30 e
example : tests check_e172c3ca7463_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十三条（节选）　本省各级人民代表大会常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_139da42093eb_13 : Rule := ⟨"本省各级人民代表大会常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_139da42093eb_13 (e : Evidence) :
    review check_139da42093eb_13 e = .missing ↔ gap check_139da42093eb_13 e :=
  gap_iff check_139da42093eb_13 e
example : tests check_139da42093eb_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十八条（节选）　教育部门应当将照顾对象情况予以公示，
公示公开要求
-/
def check_89606e9ec8ea_18 : Rule := ⟨"教育部门", none, "将照顾对象情况", some "予以", .publish, "公示", ""⟩
theorem rule_89606e9ec8ea_18 (e : Evidence) :
    review check_89606e9ec8ea_18 e = .missing ↔ gap check_89606e9ec8ea_18 e :=
  gap_iff check_89606e9ec8ea_18 e
example : tests check_89606e9ec8ea_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第十九条（节选）　开垦荒坡地面积在一万平方米以上的，其开垦方案中的水土保持措施应当报当地县级人民政府水行政主管部门备案，
登记备案要求
-/
def check_2b68b592b27e_19 : Rule := ⟨"开垦荒坡地面积在一万平方米以上的，其开垦方案中的水土保持措施", none, "报当地县级人民政府水行政主管部门", none, .register, "备案", ""⟩
theorem rule_2b68b592b27e_19 (e : Evidence) :
    review check_2b68b592b27e_19 e = .missing ↔ gap check_2b68b592b27e_19 e :=
  gap_iff check_2b68b592b27e_19 e
example : tests check_2b68b592b27e_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十条（节选）　施工单位应当向建设单位提交完整的施工技术资料。
报告报送要求
-/
def check_904001405ac8_30 : Rule := ⟨"施工单位", none, "向建设单位", none, .report, "提交", "完整的施工技术资料"⟩
theorem rule_904001405ac8_30 (e : Evidence) :
    review check_904001405ac8_30 e = .missing ↔ gap check_904001405ac8_30 e :=
  gap_iff check_904001405ac8_30 e
example : tests check_904001405ac8_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第十二条（节选）　档案机构的变更和撤销，应当向同级档案主管部门报告。
报告报送要求
-/
def check_072672fd3846_12 : Rule := ⟨"档案机构的变更和撤销，", none, "向同级档案主管部门", none, .report, "报告", ""⟩
theorem rule_072672fd3846_12 (e : Evidence) :
    review check_072672fd3846_12 e = .missing ↔ gap check_072672fd3846_12 e :=
  gap_iff check_072672fd3846_12 e
example : tests check_072672fd3846_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十二条（节选）　遗体火化后，殡仪馆应当通知丧事承办人领回骨灰。
通知告知要求
-/
def check_64bafba1d763_22 : Rule := ⟨"遗体火化后，殡仪馆", none, "", none, .notify, "通知", "丧事承办人领回骨灰"⟩
theorem rule_64bafba1d763_22 (e : Evidence) :
    review check_64bafba1d763_22 e = .missing ↔ gap check_64bafba1d763_22 e :=
  gap_iff check_64bafba1d763_22 e
example : tests check_64bafba1d763_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第七条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_59572cad7cb7_7 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_59572cad7cb7_7 (e : Evidence) :
    review check_59572cad7cb7_7 e = .missing ↔ gap check_59572cad7cb7_7 e :=
  gap_iff check_59572cad7cb7_7 e
example : tests check_59572cad7cb7_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第十八条（节选）　依照法律、法规、规章规定应当公开发布的社会信用信息，
公示公开要求
-/
def check_d26d6050f7b1_18 : Rule := ⟨"依照法律、法规、规章规定", none, "", none, .publish, "公开", "发布的社会信用信息"⟩
theorem rule_d26d6050f7b1_18 (e : Evidence) :
    review check_d26d6050f7b1_18 e = .missing ↔ gap check_d26d6050f7b1_18 e :=
  gap_iff check_d26d6050f7b1_18 e
example : tests check_d26d6050f7b1_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第十九条（节选）　民办职业院校和职业培训机构面向社会发布的培训招生简章和广告应当报审批机关备案。
登记备案要求
-/
def check_04015588d653_19 : Rule := ⟨"民办职业院校和职业培训机构面向社会发布的培训招生简章和广告", none, "报审批机关", none, .register, "备案", ""⟩
theorem rule_04015588d653_19 (e : Evidence) :
    review check_04015588d653_19 e = .missing ↔ gap check_04015588d653_19 e :=
  gap_iff check_04015588d653_19 e
example : tests check_04015588d653_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第九条（节选）　省辖市、县（市、区）编制和调整高标准粮田建设规划，应当报上一级人民政府备案。
登记备案要求
-/
def check_5a858afb2679_9 : Rule := ⟨"省辖市、县（市、区）编制和调整高标准粮田建设规划，", none, "报上一级人民政府", none, .register, "备案", ""⟩
theorem rule_5a858afb2679_9 (e : Evidence) :
    review check_5a858afb2679_9 e = .missing ↔ gap check_5a858afb2679_9 e :=
  gap_iff check_5a858afb2679_9 e
example : tests check_5a858afb2679_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
