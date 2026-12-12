import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十二条（节选）　知识城管委会应当根据土地管理法律、法规和知识城城乡规划、产业发展需要，制定国有土地使用权出让、转让和租赁的条件、标准和程序，并向社会公布。
并列公开核对
-/
def check_49c462488d24_22 : Rule := ⟨"知识城管委会", "根据土地管理法律、法规和知识城城乡规划、产业发展需要，制定国有土地使用权出让、转让和租赁的条件、标准和程序", .audience "向社会", "公布"⟩
theorem rule_49c462488d24_22 (e : Evidence) :
    review check_49c462488d24_22 e = .met ↔ fulfilled check_49c462488d24_22 e :=
  met_iff check_49c462488d24_22 e
example : tests check_49c462488d24_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十六条（节选）　对财政资金予以扶持的产业、技术、项目等，知识城管委会应当组织专家对其经济效益、发展潜力等进行评审，并将评审结果作为是否扶持的依据。
并列行为核对
-/
def check_49c462488d24_36 : Rule := ⟨"对财政资金予以扶持的产业、技术、项目等，知识城管委会", "组织专家对其经济效益、发展潜力等进行评审", .none, "将评审结果作为是否扶持的依据"⟩
theorem rule_49c462488d24_36 (e : Evidence) :
    review check_49c462488d24_36 e = .met ↔ fulfilled check_49c462488d24_36 e :=
  met_iff check_49c462488d24_36 e
example : tests check_49c462488d24_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第十四条（节选）　供水、住房和城乡建设等行政管理部门应当按照其管理职责，采取资料审核、现场检查等措施，对本行政区域内供水设施建设材料的使用情况进行监督检查，并向社会公开监督检查结果。
并列公开核对
-/
def check_4e2181b9fd90_14 : Rule := ⟨"供水、住房和城乡建设等行政管理部门", "按照其管理职责，采取资料审核、现场检查等措施，对本行政区域内供水设施建设材料的使用情况进行监督检查", .audience "向社会", "公开监督检查结果"⟩
theorem rule_4e2181b9fd90_14 (e : Evidence) :
    review check_4e2181b9fd90_14 e = .met ↔ fulfilled check_4e2181b9fd90_14 e :=
  met_iff check_4e2181b9fd90_14 e
example : tests check_4e2181b9fd90_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十二条（节选）　供水单位的工作人员因抄表、检测、设施维护以及用水稽查需要进入用户住所时，应当向用户出示有效工作证件，并说明目的、所需时间等情况，
并列行为核对
-/
def check_4e2181b9fd90_32 : Rule := ⟨"供水单位的工作人员因抄表、检测、设施维护以及用水稽查需要进入用户住所时，", "向用户出示有效工作证件", .none, "说明目的、所需时间等情况"⟩
theorem rule_4e2181b9fd90_32 (e : Evidence) :
    review check_4e2181b9fd90_32 e = .met ↔ fulfilled check_4e2181b9fd90_32 e :=
  met_iff check_4e2181b9fd90_32 e
example : tests check_4e2181b9fd90_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第四条（节选）　市发展和改革行政管理部门应当按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段的原则，对实行政府指导价、政府定价的停车场制定差别化的收费标准，并设置合理的免费停放时长。
并列行为核对
-/
def check_bf1f06d0e7b9_4 : Rule := ⟨"市发展和改革行政管理部门", "按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段的原则，对实行政府指导价、政府定价的停车场制定差别化的收费标准", .none, "设置合理的免费停放时长"⟩
theorem rule_bf1f06d0e7b9_4 (e : Evidence) :
    review check_bf1f06d0e7b9_4 e = .met ↔ fulfilled check_bf1f06d0e7b9_4 e :=
  met_iff check_bf1f06d0e7b9_4 e
example : tests check_bf1f06d0e7b9_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第十五条（节选）　经营国家高危险性体育项目目录中的体育项目的，应当按照《全民健身条例》的有关规定，取得区以上体育主管部门的行政许可，并办理相关的商事登记手续。
并列行为核对
-/
def check_f8e710213dd4_15 : Rule := ⟨"经营国家高危险性体育项目目录中的体育项目的，", "按照《全民健身条例》的有关规定，取得区以上体育主管部门的行政许可", .none, "办理相关的商事登记手续"⟩
theorem rule_f8e710213dd4_15 (e : Evidence) :
    review check_f8e710213dd4_15 e = .met ↔ fulfilled check_f8e710213dd4_15 e :=
  met_iff check_f8e710213dd4_15 e
example : tests check_f8e710213dd4_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二十条（节选）　儿童公园和游乐公园新建、改建大型游乐设施的，公园管理机构应当听取公众意见，并通过座谈会、论证会等方式组织专家对公园景观、环境的影响进行分析预测，
并列行为核对
-/
def check_7f49e8eb3eca_20 : Rule := ⟨"儿童公园和游乐公园新建、改建大型游乐设施的，公园管理机构", "听取公众意见", .none, "通过座谈会、论证会等方式组织专家对公园景观、环境的影响进行分析预测"⟩
theorem rule_7f49e8eb3eca_20 (e : Evidence) :
    review check_7f49e8eb3eca_20 e = .met ↔ fulfilled check_7f49e8eb3eca_20 e :=
  met_iff check_7f49e8eb3eca_20 e
example : tests check_7f49e8eb3eca_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第十九条（节选）　南沙新区管理机构应当根据土地管理法律、法规和南沙新区城乡规划、南沙新区土地利用总体规划、产业发展需要，制定国有土地使用权出让、转让和租赁的条件、标准和程序，并向社会公布。
并列公开核对
-/
def check_2779f59e98d6_19 : Rule := ⟨"南沙新区管理机构", "根据土地管理法律、法规和南沙新区城乡规划、南沙新区土地利用总体规划、产业发展需要，制定国有土地使用权出让、转让和租赁的条件、标准和程序", .audience "向社会", "公布"⟩
theorem rule_2779f59e98d6_19 (e : Evidence) :
    review check_2779f59e98d6_19 e = .met ↔ fulfilled check_2779f59e98d6_19 e :=
  met_iff check_2779f59e98d6_19 e
example : tests check_2779f59e98d6_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十九条（节选）　南沙新区应当划定本辖区内重点生态功能区、生态环境敏感区和脆弱区等区域的生态保护红线，向社会公布，并建立配套保护机制。
并列行为核对
-/
def check_2779f59e98d6_39 : Rule := ⟨"南沙新区", "划定本辖区内重点生态功能区、生态环境敏感区和脆弱区等区域的生态保护红线，向社会公布", .none, "建立配套保护机制"⟩
theorem rule_2779f59e98d6_39 (e : Evidence) :
    review check_2779f59e98d6_39 e = .met ↔ fulfilled check_2779f59e98d6_39 e :=
  met_iff check_2779f59e98d6_39 e
example : tests check_2779f59e98d6_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十条（节选）　市人民政府、南沙新区应当根据财力情况逐步加大对南沙新区科技研究与开发的经费投入，用于支持科技研究与开发工作，并创新科技投入的机制，
并列行为核对
-/
def check_2779f59e98d6_50 : Rule := ⟨"市人民政府、南沙新区", "根据财力情况逐步加大对南沙新区科技研究与开发的经费投入，用于支持科技研究与开发工作", .none, "创新科技投入的机制"⟩
theorem rule_2779f59e98d6_50 (e : Evidence) :
    review check_2779f59e98d6_50 e = .met ↔ fulfilled check_2779f59e98d6_50 e :=
  met_iff check_2779f59e98d6_50 e
example : tests check_2779f59e98d6_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十六条（节选）　博物馆应当根据本馆的宗旨、性质和任务编制藏品征集规划和年度计划，并向社会公布。
并列公开核对
-/
def check_a7d4bffbd845_26 : Rule := ⟨"博物馆", "根据本馆的宗旨、性质和任务编制藏品征集规划和年度计划", .audience "向社会", "公布"⟩
theorem rule_a7d4bffbd845_26 (e : Evidence) :
    review check_a7d4bffbd845_26 e = .met ↔ fulfilled check_a7d4bffbd845_26 e :=
  met_iff check_a7d4bffbd845_26 e
example : tests check_a7d4bffbd845_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五条（节选）　历史文化名城保护委员会建立专家咨询机制和公众参与机制，历史文化名城保护重大事项的评审、论证应当邀请有关专家参加，并通过适当方式听取人大代表、政协委员和社会公众的意见。
并列行为核对
-/
def check_f9130055c8cc_5 : Rule := ⟨"历史文化名城保护委员会建立专家咨询机制和公众参与机制，历史文化名城保护重大事项的评审、论证", "邀请有关专家参加", .none, "通过适当方式听取人大代表、政协委员和社会公众的意见"⟩
theorem rule_f9130055c8cc_5 (e : Evidence) :
    review check_f9130055c8cc_5 e = .met ↔ fulfilled check_f9130055c8cc_5 e :=
  met_iff check_f9130055c8cc_5 e
example : tests check_f9130055c8cc_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第六十条（节选）　市人民代表大会主席团、常务委员会、专门委员会、常务委员会主任会议以及市人民政府等提出地方性法规案，应当同时提出地方性法规草案文本及其说明、草案文本注释稿，并提供必要的资料。
并列行为核对
-/
def check_c864b564e634_60 : Rule := ⟨"市人民代表大会主席团、常务委员会、专门委员会、常务委员会主任会议以及市人民政府等提出地方性法规案，", "同时提出地方性法规草案文本及其说明、草案文本注释稿", .none, "提供必要的资料"⟩
theorem rule_c864b564e634_60 (e : Evidence) :
    review check_c864b564e634_60 e = .met ↔ fulfilled check_c864b564e634_60 e :=
  met_iff check_c864b564e634_60 e
example : tests check_c864b564e634_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第十条（节选）　综合开发收益应当用于城市轨道交通发展，并依法接受市财政、国有资产、审计等部门的监督。
并列依据核对
-/
def check_bd6d64d17615_10 : Rule := ⟨"综合开发收益", "用于城市轨道交通发展", .legalBasis "依法", "接受市财政、国有资产、审计等部门的监督"⟩
theorem rule_bd6d64d17615_10 (e : Evidence) :
    review check_bd6d64d17615_10 e = .met ↔ fulfilled check_bd6d64d17615_10 e :=
  met_iff check_bd6d64d17615_10 e
example : tests check_bd6d64d17615_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十五条（节选）　安全警示说明应当载明危险因素和可能产生的后果，并告知从业人员相应的防范措施。
并列行为核对
-/
def check_bf01e52da037_35 : Rule := ⟨"安全警示说明", "载明危险因素和可能产生的后果", .none, "告知从业人员相应的防范措施"⟩
theorem rule_bf01e52da037_35 (e : Evidence) :
    review check_bf01e52da037_35 e = .met ↔ fulfilled check_bf01e52da037_35 e :=
  met_iff check_bf01e52da037_35 e
example : tests check_bf01e52da037_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第六条（节选）　平安建设组织协调机构的成员单位应当根据平安建设中长期工作目标和年度工作目标确定本单位的工作目标、工作任务并落实目标管理责任。
并列行为核对
-/
def check_139a36455d9b_6 : Rule := ⟨"平安建设组织协调机构的成员单位", "根据平安建设中长期工作目标和年度工作目标确定本单位的工作目标、工作任务", .none, "落实目标管理责任"⟩
theorem rule_139a36455d9b_6 (e : Evidence) :
    review check_139a36455d9b_6 e = .met ↔ fulfilled check_139a36455d9b_6 e :=
  met_iff check_139a36455d9b_6 e
example : tests check_139a36455d9b_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十八条（节选）　区教育行政部门实施年度检查，应当明确检查标准和要求，并向社会公布本年度检查结果。
并列公开核对
-/
def check_9d783a2744d0_48 : Rule := ⟨"区教育行政部门实施年度检查，", "明确检查标准和要求", .audience "向社会", "公布本年度检查结果"⟩
theorem rule_9d783a2744d0_48 (e : Evidence) :
    review check_9d783a2744d0_48 e = .met ↔ fulfilled check_9d783a2744d0_48 e :=
  met_iff check_9d783a2744d0_48 e
example : tests check_9d783a2744d0_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第二十六条（节选）　快递企业在处理用户个人信息时，应当对快递运单中个人敏感信息采取去标识化等保护措施，定期对快递运单实物进行集中销毁，并在停止经营时主动删除用户个人信息。
并列行为核对
-/
def check_66dcc5a3f5d9_26 : Rule := ⟨"快递企业在处理用户个人信息时，", "对快递运单中个人敏感信息采取去标识化等保护措施，定期对快递运单实物进行集中销毁", .none, "在停止经营时主动删除用户个人信息"⟩
theorem rule_66dcc5a3f5d9_26 (e : Evidence) :
    review check_66dcc5a3f5d9_26 e = .met ↔ fulfilled check_66dcc5a3f5d9_26 e :=
  met_iff check_66dcc5a3f5d9_26 e
example : tests check_66dcc5a3f5d9_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第三条（节选）　市、区人民政府应当将慈善事业发展作为社会保障体系建设和精神文明建设的重要内容，纳入本级国民经济和社会发展规划，制定促进慈善事业发展的政策和措施，并将促进慈善事业发展所需经费列入本级财政预算。
并列行为核对
-/
def check_c057acaf272e_3 : Rule := ⟨"市、区人民政府", "将慈善事业发展作为社会保障体系建设和精神文明建设的重要内容，纳入本级国民经济和社会发展规划，制定促进慈善事业发展的政策和措施", .none, "将促进慈善事业发展所需经费列入本级财政预算"⟩
theorem rule_c057acaf272e_3 (e : Evidence) :
    review check_c057acaf272e_3 e = .met ↔ fulfilled check_c057acaf272e_3 e :=
  met_iff check_c057acaf272e_3 e
example : tests check_c057acaf272e_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十四条（节选）　具有公开募捐资格的慈善组织开展公开募捐，应当依法制定募捐方案，并在开展公开募捐活动前报送其登记的民政部门备案。
并列行为核对
-/
def check_c057acaf272e_14 : Rule := ⟨"具有公开募捐资格的慈善组织开展公开募捐，", "依法制定募捐方案", .none, "在开展公开募捐活动前报送其登记的民政部门备案"⟩
theorem rule_c057acaf272e_14 (e : Evidence) :
    review check_c057acaf272e_14 e = .met ↔ fulfilled check_c057acaf272e_14 e :=
  met_iff check_c057acaf272e_14 e
example : tests check_c057acaf272e_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第二十三条（节选）　从事工业、建筑、餐饮、医疗等行业以及经营机动车清洗和修理、畜禽养殖、垃圾收集处理、洗涤、农贸市场等项目的排水单位和个人，应当按照国家和地方有关规定配套建设相应的污水预处理设施，并定期清疏，
并列时效核对
-/
def check_a15888d3b283_23 : Rule := ⟨"从事工业、建筑、餐饮、医疗等行业以及经营机动车清洗和修理、畜禽养殖、垃圾收集处理、洗涤、农贸市场等项目的排水单位和个人，", "按照国家和地方有关规定配套建设相应的污水预处理设施", .timing "定期", "清疏"⟩
theorem rule_a15888d3b283_23 (e : Evidence) :
    review check_a15888d3b283_23 e = .met ↔ fulfilled check_a15888d3b283_23 e :=
  met_iff check_a15888d3b283_23 e
example : tests check_a15888d3b283_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第十三条（节选）　数据处理者通过公共数据运营平台实施数据开发利用，应当遵守公共数据运营管理合规审查、安全审查、算法审查等相关规定，符合约定的用途、范围、方式、期限等，并履行数据安全保护义务。
并列行为核对
-/
def check_97846c2bffa8_13 : Rule := ⟨"数据处理者通过公共数据运营平台实施数据开发利用，", "遵守公共数据运营管理合规审查、安全审查、算法审查等相关规定，符合约定的用途、范围、方式、期限等", .none, "履行数据安全保护义务"⟩
theorem rule_97846c2bffa8_13 (e : Evidence) :
    review check_97846c2bffa8_13 e = .met ↔ fulfilled check_97846c2bffa8_13 e :=
  met_iff check_97846c2bffa8_13 e
example : tests check_97846c2bffa8_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第三十六条（节选）　重要数据的处理者应当按照规定对其数据处理活动定期开展风险评估，并向有关行业主管部门报送风险评估报告。
并列行为核对
-/
def check_97846c2bffa8_36 : Rule := ⟨"重要数据的处理者", "按照规定对其数据处理活动定期开展风险评估", .none, "向有关行业主管部门报送风险评估报告"⟩
theorem rule_97846c2bffa8_36 (e : Evidence) :
    review check_97846c2bffa8_36 e = .met ↔ fulfilled check_97846c2bffa8_36 e :=
  met_iff check_97846c2bffa8_36 e
example : tests check_97846c2bffa8_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十八条（节选）　市旅游行政主管部门对本市商务会展游、工业游、自驾游、乡村游等旅游新类型，应当会同有关部门及时制定相关的旅游服务技术规范，指导并监督相关旅游经营者规范旅游服务行为、提高旅游服务质量。
并列行为核对
-/
def check_f7b9a5611aae_28 : Rule := ⟨"市旅游行政主管部门对本市商务会展游、工业游、自驾游、乡村游等旅游新类型，", "会同有关部门及时制定相关的旅游服务技术规范，指导", .none, "监督相关旅游经营者规范旅游服务行为、提高旅游服务质量"⟩
theorem rule_f7b9a5611aae_28 (e : Evidence) :
    review check_f7b9a5611aae_28 e = .met ↔ fulfilled check_f7b9a5611aae_28 e :=
  met_iff check_f7b9a5611aae_28 e
example : tests check_f7b9a5611aae_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第十五条（节选）　教育行政管理部门应当建立健全义务教育阶段教师、校长定期交流制度并组织实施。
并列行为核对
-/
def check_d166b0c88325_15 : Rule := ⟨"教育行政管理部门", "建立健全义务教育阶段教师、校长定期交流制度", .none, "组织实施"⟩
theorem rule_d166b0c88325_15 (e : Evidence) :
    review check_d166b0c88325_15 e = .met ↔ fulfilled check_d166b0c88325_15 e :=
  met_iff check_d166b0c88325_15 e
example : tests check_d166b0c88325_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十九条（节选）　进入森林公园的交通工具，应当按照森林公园管理机构规定的路线行驶，并在指定地点停放。
并列行为核对
-/
def check_0b64f3448075_19 : Rule := ⟨"进入森林公园的交通工具，", "按照森林公园管理机构规定的路线行驶", .none, "在指定地点停放"⟩
theorem rule_0b64f3448075_19 (e : Evidence) :
    review check_0b64f3448075_19 e = .met ↔ fulfilled check_0b64f3448075_19 e :=
  met_iff check_0b64f3448075_19 e
example : tests check_0b64f3448075_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十四条（节选）　依法征收集体所有的土地的，征收单位应当保障被征地残疾人的生活，并且在安置补助费等方面，
并列行为核对
-/
def check_44d37c6babfb_44 : Rule := ⟨"依法征收集体所有的土地的，征收单位", "保障被征地残疾人的生活", .none, "在安置补助费等方面"⟩
theorem rule_44d37c6babfb_44 (e : Evidence) :
    review check_44d37c6babfb_44 e = .met ↔ fulfilled check_44d37c6babfb_44 e :=
  met_iff check_44d37c6babfb_44 e
example : tests check_44d37c6babfb_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第十九条（节选）　水务行政主管部门应当对划定的河道、河涌管理范围进行勘界，设立界桩，并向社会公告。
并列公开核对
-/
def check_ec3525720597_19 : Rule := ⟨"水务行政主管部门", "对划定的河道、河涌管理范围进行勘界，设立界桩", .audience "向社会", "公告"⟩
theorem rule_ec3525720597_19 (e : Evidence) :
    review check_ec3525720597_19 e = .met ↔ fulfilled check_ec3525720597_19 e :=
  met_iff check_ec3525720597_19 e
example : tests check_ec3525720597_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十四条（节选）　湿地所在地的区林业行政主管部门应当提出湿地保护小区的保护方案，报区人民政府批准后实施，并报市林业行政主管部门备案。
并列行为核对
-/
def check_67d15eb20b3b_24 : Rule := ⟨"湿地所在地的区林业行政主管部门", "提出湿地保护小区的保护方案，报区人民政府批准后实施", .none, "报市林业行政主管部门备案"⟩
theorem rule_67d15eb20b3b_24 (e : Evidence) :
    review check_67d15eb20b3b_24 e = .met ↔ fulfilled check_67d15eb20b3b_24 e :=
  met_iff check_67d15eb20b3b_24 e
example : tests check_67d15eb20b3b_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第六条（节选）　从事燃气经营活动的，应当符合法律、法规规定的条件，依法取得市燃气管理部门颁发的燃气经营许可证，并按照许可的经营范围、期限、供气区域和燃气种类等从事燃气经营活动。
并列行为核对
-/
def check_bec106dd19b2_6 : Rule := ⟨"从事燃气经营活动的，", "符合法律、法规规定的条件，依法取得市燃气管理部门颁发的燃气经营许可证", .none, "按照许可的经营范围、期限、供气区域和燃气种类等从事燃气经营活动"⟩
theorem rule_bec106dd19b2_6 (e : Evidence) :
    review check_bec106dd19b2_6 e = .met ↔ fulfilled check_bec106dd19b2_6 e :=
  met_iff check_bec106dd19b2_6 e
example : tests check_bec106dd19b2_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第十九条（节选）　新建超高层住宅，建设单位应当安装燃气泄漏报警装置，将燃气泄漏报警信号接入物业消防控制中心，并在燃气引入管处设置紧急自动切断装置。
并列行为核对
-/
def check_bec106dd19b2_19 : Rule := ⟨"新建超高层住宅，建设单位", "安装燃气泄漏报警装置，将燃气泄漏报警信号接入物业消防控制中心", .none, "在燃气引入管处设置紧急自动切断装置"⟩
theorem rule_bec106dd19b2_19 (e : Evidence) :
    review check_bec106dd19b2_19 e = .met ↔ fulfilled check_bec106dd19b2_19 e :=
  met_iff check_bec106dd19b2_19 e
example : tests check_bec106dd19b2_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第五十五条（节选）　建设单位应当在销售物业时，将临时管理规约向物业买受人明示，并予以说明。
并列行为核对
-/
def check_0297df22a88d_55 : Rule := ⟨"建设单位", "在销售物业时，将临时管理规约向物业买受人明示", .none, "予以说明"⟩
theorem rule_0297df22a88d_55 (e : Evidence) :
    review check_0297df22a88d_55 e = .met ↔ fulfilled check_0297df22a88d_55 e :=
  met_iff check_0297df22a88d_55 e
example : tests check_0297df22a88d_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第六条（节选）　生产用于本市销售的电动自行车应当符合强制性国家标准并在出厂前获得强制性产品认证，
并列行为核对
-/
def check_4d4de3aad202_6 : Rule := ⟨"生产用于本市销售的电动自行车", "符合强制性国家标准", .none, "在出厂前获得强制性产品认证"⟩
theorem rule_4d4de3aad202_6 (e : Evidence) :
    review check_4d4de3aad202_6 e = .met ↔ fulfilled check_4d4de3aad202_6 e :=
  met_iff check_4d4de3aad202_6 e
example : tests check_4d4de3aad202_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十六条（节选）　科普基地、社会科学普及基地应当优先安排学生的科普活动，并给予门票、场租等优惠。
并列行为核对
-/
def check_4b067e99f7ea_26 : Rule := ⟨"科普基地、社会科学普及基地", "优先安排学生的科普活动", .none, "给予门票、场租等优惠"⟩
theorem rule_4b067e99f7ea_26 (e : Evidence) :
    review check_4b067e99f7ea_26 e = .met ↔ fulfilled check_4b067e99f7ea_26 e :=
  met_iff check_4b067e99f7ea_26 e
example : tests check_4b067e99f7ea_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五十九条（节选）　市、区人民政府应当优化知识产权公共服务体系，为企事业单位、创新平台提供知识产权保护知识、信息、培训和辅导等公共服务，引导并协助高等学校、科研机构、企业等单位加强知识产权管理和风险防范。
并列行为核对
-/
def check_ff3556877d73_59 : Rule := ⟨"市、区人民政府", "优化知识产权公共服务体系，为企事业单位、创新平台提供知识产权保护知识、信息、培训和辅导等公共服务，引导", .none, "协助高等学校、科研机构、企业等单位加强知识产权管理和风险防范"⟩
theorem rule_ff3556877d73_59 (e : Evidence) :
    review check_ff3556877d73_59 e = .met ↔ fulfilled check_ff3556877d73_59 e :=
  met_iff check_ff3556877d73_59 e
example : tests check_ff3556877d73_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十三条（节选）　市绿化行政主管部门应当经专家论证、听取公众意见后，编制永久保护绿地名录，报市人民政府批准后向社会公布，并在永久保护绿地的显著位置设置告示牌。
并列行为核对
-/
def check_68e198947cb1_13 : Rule := ⟨"市绿化行政主管部门", "经专家论证、听取公众意见后，编制永久保护绿地名录，报市人民政府批准后向社会公布", .none, "在永久保护绿地的显著位置设置告示牌"⟩
theorem rule_68e198947cb1_13 (e : Evidence) :
    review check_68e198947cb1_13 e = .met ↔ fulfilled check_68e198947cb1_13 e :=
  met_iff check_68e198947cb1_13 e
example : tests check_68e198947cb1_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十九条（节选）　市、区人民政府应当全面掌握已建成违法建设情况并依法制定治理计划和方案，
并列依据核对
-/
def check_a4f4e0273283_19 : Rule := ⟨"市、区人民政府", "全面掌握已建成违法建设情况", .legalBasis "依法", "制定治理计划和方案"⟩
theorem rule_a4f4e0273283_19 (e : Evidence) :
    review check_a4f4e0273283_19 e = .met ↔ fulfilled check_a4f4e0273283_19 e :=
  met_iff check_a4f4e0273283_19 e
example : tests check_a4f4e0273283_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第三十七条（节选）　国家机关和有关单位应当采集、分析、研究涉及预防职务犯罪的网络信息，并采取相应措施处理，
并列行为核对
-/
def check_d5f65e098446_37 : Rule := ⟨"国家机关和有关单位", "采集、分析、研究涉及预防职务犯罪的网络信息", .none, "采取相应措施处理"⟩
theorem rule_d5f65e098446_37 (e : Evidence) :
    review check_d5f65e098446_37 e = .met ↔ fulfilled check_d5f65e098446_37 e :=
  met_iff check_d5f65e098446_37 e
example : tests check_d5f65e098446_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
