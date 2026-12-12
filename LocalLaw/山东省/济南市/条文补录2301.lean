import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十七条（节选）　来电人反映问题应当客观理性、具体详实，并对反映问题的真实性负责。
并列行为核对
-/
def check_55188a4fd589_17 : Rule := ⟨"来电人反映问题", "客观理性、具体详实", .none, "对反映问题的真实性负责"⟩
theorem rule_55188a4fd589_17 (e : Evidence) :
    review check_55188a4fd589_17 e = .met ↔ fulfilled check_55188a4fd589_17 e :=
  met_iff check_55188a4fd589_17 e
example : tests check_55188a4fd589_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第三十七条（节选）　对提出的意见建议，热线工作机构和承办单位应当研究整改，并将整改情况予以反馈。
并列行为核对
-/
def check_55188a4fd589_37 : Rule := ⟨"对提出的意见建议，热线工作机构和承办单位", "研究整改", .none, "将整改情况予以反馈"⟩
theorem rule_55188a4fd589_37 (e : Evidence) :
    review check_55188a4fd589_37 e = .met ↔ fulfilled check_55188a4fd589_37 e :=
  met_iff check_55188a4fd589_37 e
example : tests check_55188a4fd589_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第七条（节选）　市、县（市、区）总工会应当支持、指导企业职工依法参与民主管理，并依法对企业开展民主管理情况进行监督。
并列依据核对
-/
def check_441b8cf717e2_7 : Rule := ⟨"市、县（市、区）总工会", "支持、指导企业职工依法参与民主管理", .legalBasis "依法", "对企业开展民主管理情况进行监督"⟩
theorem rule_441b8cf717e2_7 (e : Evidence) :
    review check_441b8cf717e2_7 e = .met ↔ fulfilled check_441b8cf717e2_7 e :=
  met_iff check_441b8cf717e2_7 e
example : tests check_441b8cf717e2_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c6e29f0666d5_60 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c6e29f0666d5_60 (e : Evidence) :
    review check_c6e29f0666d5_60 e = .met ↔ fulfilled check_c6e29f0666d5_60 e :=
  met_iff check_c6e29f0666d5_60 e
example : tests check_c6e29f0666d5_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三十条（节选）　市、县人民政府应当组织制定年度建设计划并向社会公布，
并列公开核对
-/
def check_e171b07aa5df_30 : Rule := ⟨"市、县人民政府", "组织制定年度建设计划", .audience "向社会", "公布"⟩
theorem rule_e171b07aa5df_30 (e : Evidence) :
    review check_e171b07aa5df_30 e = .met ↔ fulfilled check_e171b07aa5df_30 e :=
  met_iff check_e171b07aa5df_30 e
example : tests check_e171b07aa5df_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十一条（节选）　编制历史文化名城、名镇、名村和历史文化街区保护规划，应当划定古城区、商埠区、历史文化街区和特色街区、风景名胜区（公园）、文物保护单位、登记的不可移动文物、名泉泉水出露区、优秀历史建筑的保护范围，并明确保护要求和保护措施。
并列行为核对
-/
def check_e171b07aa5df_71 : Rule := ⟨"编制历史文化名城、名镇、名村和历史文化街区保护规划，", "划定古城区、商埠区、历史文化街区和特色街区、风景名胜区（公园）、文物保护单位、登记的不可移动文物、名泉泉水出露区、优秀历史建筑的保护范围", .none, "明确保护要求和保护措施"⟩
theorem rule_e171b07aa5df_71 (e : Evidence) :
    review check_e171b07aa5df_71 e = .met ↔ fulfilled check_e171b07aa5df_71 e :=
  met_iff check_e171b07aa5df_71 e
example : tests check_e171b07aa5df_71 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十条（节选）　城市供水设施工程的设计、施工、监理，应当由具有相应资质的单位承担，并遵守国家有关技术标准及规范。
并列行为核对
-/
def check_9af1d8333214_10 : Rule := ⟨"城市供水设施工程的设计、施工、监理，", "由具有相应资质的单位承担", .none, "遵守国家有关技术标准及规范"⟩
theorem rule_9af1d8333214_10 (e : Evidence) :
    review check_9af1d8333214_10 e = .met ↔ fulfilled check_9af1d8333214_10 e :=
  met_iff check_9af1d8333214_10 e
example : tests check_9af1d8333214_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十六条（节选）　供水企业、自建设施供水单位、二次供水单位应当对其供应的水的水质负责，建立健全水质管理和检测制度，并将检测结果向城市供水主管部门报告。
并列行为核对
-/
def check_9af1d8333214_26 : Rule := ⟨"供水企业、自建设施供水单位、二次供水单位", "对其供应的水的水质负责，建立健全水质管理和检测制度", .none, "将检测结果向城市供水主管部门报告"⟩
theorem rule_9af1d8333214_26 (e : Evidence) :
    review check_9af1d8333214_26 e = .met ↔ fulfilled check_9af1d8333214_26 e :=
  met_iff check_9af1d8333214_26 e
example : tests check_9af1d8333214_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三十条（节选）　热用户必须严格执行用热计划，并按照物价部门核定的采暖价格和蒸汽价格按时向供热单位缴纳用热费；
并列行为核对
-/
def check_85792f03d51e_30 : Rule := ⟨"热用户", "严格执行用热计划", .none, "按照物价部门核定的采暖价格和蒸汽价格按时向供热单位缴纳用热费"⟩
theorem rule_85792f03d51e_30 (e : Evidence) :
    review check_85792f03d51e_30 e = .met ↔ fulfilled check_85792f03d51e_30 e :=
  met_iff check_85792f03d51e_30 e
example : tests check_85792f03d51e_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十一条（节选）　红十字会依法兴办的与其宗旨相符的企事业单位，各级人民政府及有关部门应当给予扶持，并按照国家有关规定给予优惠。
并列行为核对
-/
def check_f609506ae778_11 : Rule := ⟨"红十字会依法兴办的与其宗旨相符的企事业单位，各级人民政府及有关部门", "给予扶持", .none, "按照国家有关规定给予优惠"⟩
theorem rule_f609506ae778_11 (e : Evidence) :
    review check_f609506ae778_11 e = .met ↔ fulfilled check_f609506ae778_11 e :=
  met_iff check_f609506ae778_11 e
example : tests check_f609506ae778_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十五条（节选）　红十字会应当建立和实行财产、经费审查监督制度，每年对所管理的财产、经费收支和所属企事业单位的经济活动审核一次，并向理事会报告。
并列行为核对
-/
def check_f609506ae778_15 : Rule := ⟨"红十字会", "建立和实行财产、经费审查监督制度，每年对所管理的财产、经费收支和所属企事业单位的经济活动审核一次", .none, "向理事会报告"⟩
theorem rule_f609506ae778_15 (e : Evidence) :
    review check_f609506ae778_15 e = .met ↔ fulfilled check_f609506ae778_15 e :=
  met_iff check_f609506ae778_15 e
example : tests check_f609506ae778_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十一条（节选）　设置方案应当明确户外广告的点位数量、载体部位、详细尺寸、结构形式、广告性质等，并对公益广告设施点位等作出具体规定。
并列行为核对
-/
def check_3dd15d4afca7_11 : Rule := ⟨"设置方案", "明确户外广告的点位数量、载体部位、详细尺寸、结构形式、广告性质等", .none, "对公益广告设施点位等作出具体规定"⟩
theorem rule_3dd15d4afca7_11 (e : Evidence) :
    review check_3dd15d4afca7_11 e = .met ↔ fulfilled check_3dd15d4afca7_11 e :=
  met_iff check_3dd15d4afca7_11 e
example : tests check_3dd15d4afca7_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第五十四条（节选）　抵押期间，抵押人转让已办理抵押登记的房屋的，应当征得抵押权人书面同意，并书面告知受让人转让房屋已经抵押的情况。
并列方式核对
-/
def check_94a182d77e32_54 : Rule := ⟨"抵押期间，抵押人转让已办理抵押登记的房屋的，", "征得抵押权人书面同意", .form "书面", "告知受让人转让房屋已经抵押的情况"⟩
theorem rule_94a182d77e32_54 (e : Evidence) :
    review check_94a182d77e32_54 e = .met ↔ fulfilled check_94a182d77e32_54 e :=
  met_iff check_94a182d77e32_54 e
example : tests check_94a182d77e32_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第二十四条（节选）　市和区县精神文明建设工作机构，应当会同有关部门采取多种方式和途径，开展社会主义核心价值观教育和公民道德教育，提升公民文明道德素养，并做好道德模范等评选表彰、帮扶礼遇等工作。
并列行为核对
-/
def check_4a785150e67e_24 : Rule := ⟨"市和区县精神文明建设工作机构，", "会同有关部门采取多种方式和途径，开展社会主义核心价值观教育和公民道德教育，提升公民文明道德素养", .none, "做好道德模范等评选表彰、帮扶礼遇等工作"⟩
theorem rule_4a785150e67e_24 (e : Evidence) :
    review check_4a785150e67e_24 e = .met ↔ fulfilled check_4a785150e67e_24 e :=
  met_iff check_4a785150e67e_24 e
example : tests check_4a785150e67e_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第九条（节选）　村集体财务的年度计划和收益分配方案，应当由村民委员会提请村民会议讨论决定后执行，并报乡（镇）经管机构备案。
并列行为核对
-/
def check_d3bbc6e4d1fc_9 : Rule := ⟨"村集体财务的年度计划和收益分配方案，", "由村民委员会提请村民会议讨论决定后执行", .none, "报乡（镇）经管机构备案"⟩
theorem rule_d3bbc6e4d1fc_9 (e : Evidence) :
    review check_d3bbc6e4d1fc_9 e = .met ↔ fulfilled check_d3bbc6e4d1fc_9 e :=
  met_iff check_d3bbc6e4d1fc_9 e
example : tests check_d3bbc6e4d1fc_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三十四条（节选）　多数村民对公布账目提出质疑的，民主理财小组应当查阅审核有关财务账目，并公布结果。
并列行为核对
-/
def check_d3bbc6e4d1fc_34 : Rule := ⟨"多数村民对公布账目提出质疑的，民主理财小组", "查阅审核有关财务账目", .none, "公布结果"⟩
theorem rule_d3bbc6e4d1fc_34 (e : Evidence) :
    review check_d3bbc6e4d1fc_34 e = .met ↔ fulfilled check_d3bbc6e4d1fc_34 e :=
  met_iff check_d3bbc6e4d1fc_34 e
example : tests check_d3bbc6e4d1fc_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十七条（节选）　气象灾害预警信息发布后，活动的组织者、承办者应当适时调整活动方案、计划，并采取相应的安全保障措施。
并列行为核对
-/
def check_556720ee47d8_17 : Rule := ⟨"气象灾害预警信息发布后，活动的组织者、承办者", "适时调整活动方案、计划", .none, "采取相应的安全保障措施"⟩
theorem rule_556720ee47d8_17 (e : Evidence) :
    review check_556720ee47d8_17 e = .met ↔ fulfilled check_556720ee47d8_17 e :=
  met_iff check_556720ee47d8_17 e
example : tests check_556720ee47d8_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十九条（节选）　在河道管理范围内敷设输气输油等管道，管线权属单位应当采取防护措施，并定期进行检测、维修，
并列时效核对
-/
def check_6699a2a37f4b_29 : Rule := ⟨"在河道管理范围内敷设输气输油等管道，管线权属单位", "采取防护措施", .timing "定期", "进行检测、维修"⟩
theorem rule_6699a2a37f4b_29 (e : Evidence) :
    review check_6699a2a37f4b_29 e = .met ↔ fulfilled check_6699a2a37f4b_29 e :=
  met_iff check_6699a2a37f4b_29 e
example : tests check_6699a2a37f4b_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第九条（节选）　烟草制品零售经营者，应当在发证机关所在地的烟草专卖批发企业进货，建立烟草制品购进、销售账目，并在烟草专卖零售许可证注明的地点亮证经营。
并列行为核对
-/
def check_9a2180065b06_9 : Rule := ⟨"烟草制品零售经营者，", "在发证机关所在地的烟草专卖批发企业进货，建立烟草制品购进、销售账目", .none, "在烟草专卖零售许可证注明的地点亮证经营"⟩
theorem rule_9a2180065b06_9 (e : Evidence) :
    review check_9a2180065b06_9 e = .met ↔ fulfilled check_9a2180065b06_9 e :=
  met_iff check_9a2180065b06_9 e
example : tests check_9a2180065b06_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十八条（节选）　物业服务人应当根据业主大会授权，利用公共停车位建设相对集中的公共充电基础设施并提供充电服务。
并列行为核对
-/
def check_6a0924ef5b6d_78 : Rule := ⟨"物业服务人", "根据业主大会授权，利用公共停车位建设相对集中的公共充电基础设施", .none, "提供充电服务"⟩
theorem rule_6a0924ef5b6d_78 (e : Evidence) :
    review check_6a0924ef5b6d_78 e = .met ↔ fulfilled check_6a0924ef5b6d_78 e :=
  met_iff check_6a0924ef5b6d_78 e
example : tests check_6a0924ef5b6d_78 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第九十四条（节选）　对配套设施不齐全、环境质量较差的旧住宅区，市、区县人民政府应当组织进行改造整治，并制定政策鼓励和支持业主自主开展改造提升，
并列行为核对
-/
def check_6a0924ef5b6d_94 : Rule := ⟨"对配套设施不齐全、环境质量较差的旧住宅区，市、区县人民政府", "组织进行改造整治", .none, "制定政策鼓励和支持业主自主开展改造提升"⟩
theorem rule_6a0924ef5b6d_94 (e : Evidence) :
    review check_6a0924ef5b6d_94 e = .met ↔ fulfilled check_6a0924ef5b6d_94 e :=
  met_iff check_6a0924ef5b6d_94 e
example : tests check_6a0924ef5b6d_94 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十三条（节选）　对公告前已有的农作物、树木等植物，需损毁、修剪、砍伐的，电力企业应当依法办理相关手续，并按照国家和省有关规定进行补偿。
并列行为核对
-/
def check_65a54c721f6f_13 : Rule := ⟨"对公告前已有的农作物、树木等植物，需损毁、修剪、砍伐的，电力企业", "依法办理相关手续", .none, "按照国家和省有关规定进行补偿"⟩
theorem rule_65a54c721f6f_13 (e : Evidence) :
    review check_65a54c721f6f_13 e = .met ↔ fulfilled check_65a54c721f6f_13 e :=
  met_iff check_65a54c721f6f_13 e
example : tests check_65a54c721f6f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第十七条（节选）　县、区国土资源主管部门对未取得采矿许可证擅自开采矿产资源的,应当责令其停止开采，并依法予以处理。
并列依据核对
-/
def check_beff04350110_17 : Rule := ⟨"县、区国土资源主管部门对未取得采矿许可证擅自开采矿产资源的,", "责令其停止开采", .legalBasis "依法", "予以处理"⟩
theorem rule_beff04350110_17 (e : Evidence) :
    review check_beff04350110_17 e = .met ↔ fulfilled check_beff04350110_17 e :=
  met_iff check_beff04350110_17 e
example : tests check_beff04350110_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十七条（节选）　建设项目的附属绿化工程设计方案，按照基本建设流程审批时，绿化主管部门应当参加审查并出具意见书。
并列行为核对
-/
def check_d875caf8823f_17 : Rule := ⟨"建设项目的附属绿化工程设计方案，按照基本建设流程审批时，绿化主管部门", "参加审查", .none, "出具意见书"⟩
theorem rule_d875caf8823f_17 (e : Evidence) :
    review check_d875caf8823f_17 e = .met ↔ fulfilled check_d875caf8823f_17 e :=
  met_iff check_d875caf8823f_17 e
example : tests check_d875caf8823f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十八条（节选）　镇人民政府、街道办事处应当对村庄广场、村庄道路两侧、沟渠河道沿岸等公共区域进行绿化美化，并明确绿化管理人员。
并列行为核对
-/
def check_d875caf8823f_28 : Rule := ⟨"镇人民政府、街道办事处", "对村庄广场、村庄道路两侧、沟渠河道沿岸等公共区域进行绿化美化", .none, "明确绿化管理人员"⟩
theorem rule_d875caf8823f_28 (e : Evidence) :
    review check_d875caf8823f_28 e = .met ↔ fulfilled check_d875caf8823f_28 e :=
  met_iff check_d875caf8823f_28 e
example : tests check_d875caf8823f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十一条（节选）　政府投资建设的公园绿地、道路附属绿地等经验收合格后，应当落实管护经费，具备条件的移交绿化主管部门进行管护，并签署移交备忘录。
并列行为核对
-/
def check_d875caf8823f_41 : Rule := ⟨"政府投资建设的公园绿地、道路附属绿地等经验收合格后，", "落实管护经费，具备条件的移交绿化主管部门进行管护", .none, "签署移交备忘录"⟩
theorem rule_d875caf8823f_41 (e : Evidence) :
    review check_d875caf8823f_41 e = .met ↔ fulfilled check_d875caf8823f_41 e :=
  met_iff check_d875caf8823f_41 e
example : tests check_d875caf8823f_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第六条（节选）　行政村应当指定人员负责管理本村各类档案，并对所属企业、事业单位的档案工作进行指导。
并列行为核对
-/
def check_3e43724c290b_6 : Rule := ⟨"行政村", "指定人员负责管理本村各类档案", .none, "对所属企业、事业单位的档案工作进行指导"⟩
theorem rule_3e43724c290b_6 (e : Evidence) :
    review check_3e43724c290b_6 e = .met ↔ fulfilled check_3e43724c290b_6 e :=
  met_iff check_3e43724c290b_6 e
example : tests check_3e43724c290b_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十条（节选）　公路营运载客汽车、危险货物运输车、重型载货汽车、半挂牵引车、工程渣土运输车和校车，应当安装、使用符合国家标准的行驶记录仪，并保证其正常运行。
并列行为核对
-/
def check_4e3e1f2a03cc_10 : Rule := ⟨"公路营运载客汽车、危险货物运输车、重型载货汽车、半挂牵引车、工程渣土运输车和校车，", "安装、使用符合国家标准的行驶记录仪", .none, "保证其正常运行"⟩
theorem rule_4e3e1f2a03cc_10 (e : Evidence) :
    review check_4e3e1f2a03cc_10 e = .met ↔ fulfilled check_4e3e1f2a03cc_10 e :=
  met_iff check_4e3e1f2a03cc_10 e
example : tests check_4e3e1f2a03cc_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
