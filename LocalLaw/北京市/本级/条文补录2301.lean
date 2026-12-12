import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十一条（节选）　开放、利用北京中轴线世界文化遗产的，应当进行风险评估，并采取相应措施，
并列行为核对
-/
def check_b7cac74d8305_21 : Rule := ⟨"开放、利用北京中轴线世界文化遗产的，", "进行风险评估", .none, "采取相应措施"⟩
theorem rule_b7cac74d8305_21 (e : Evidence) :
    review check_b7cac74d8305_21 e = .met ↔ fulfilled check_b7cac74d8305_21 e :=
  met_iff check_b7cac74d8305_21 e
example : tests check_b7cac74d8305_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十条（节选）　市医疗保障部门确定中医医疗服务的收费项目和标准应当听取各方面意见，组织中医药专家评审论证，体现中医医疗服务成本和专业技术价值，并建立动态调整机制。
并列行为核对
-/
def check_45fd5cbb52ca_20 : Rule := ⟨"市医疗保障部门确定中医医疗服务的收费项目和标准", "听取各方面意见，组织中医药专家评审论证，体现中医医疗服务成本和专业技术价值", .none, "建立动态调整机制"⟩
theorem rule_45fd5cbb52ca_20 (e : Evidence) :
    review check_45fd5cbb52ca_20 e = .met ↔ fulfilled check_45fd5cbb52ca_20 e :=
  met_iff check_45fd5cbb52ca_20 e
example : tests check_45fd5cbb52ca_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第七条（节选）　市、区人民政府应当根据上一级人民政府的人口发展规划，结合本地实际，编制本行政区域人口发展的中、长期规划，并将其纳入国民经济和社会发展计划。
并列行为核对
-/
def check_5640cfd8d364_7 : Rule := ⟨"市、区人民政府", "根据上一级人民政府的人口发展规划，结合本地实际，编制本行政区域人口发展的中、长期规划", .none, "将其纳入国民经济和社会发展计划"⟩
theorem rule_5640cfd8d364_7 (e : Evidence) :
    review check_5640cfd8d364_7 e = .met ↔ fulfilled check_5640cfd8d364_7 e :=
  met_iff check_5640cfd8d364_7 e
example : tests check_5640cfd8d364_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十五条（节选）　有关重大事项的决议、决定草案，应当由市人大常委会主任会议、市人民代表大会有关专门委员会负责提出，并向市人大常委会会议作出说明。
并列行为核对
-/
def check_e3ac9ceea7c0_15 : Rule := ⟨"有关重大事项的决议、决定草案，", "由市人大常委会主任会议、市人民代表大会有关专门委员会负责提出", .none, "向市人大常委会会议作出说明"⟩
theorem rule_e3ac9ceea7c0_15 (e : Evidence) :
    review check_e3ac9ceea7c0_15 e = .met ↔ fulfilled check_e3ac9ceea7c0_15 e :=
  met_iff check_e3ac9ceea7c0_15 e
example : tests check_e3ac9ceea7c0_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十四条（节选）　市人民政府及其发展改革、财政、统计、国有资产监督管理、人力资源社会保障、税务等部门的相关负责人应当到会对发展规划草案、年度计划草案初步方案、市级预算草案初步方案进行说明，并听取意见、回答询问。
并列行为核对
-/
def check_c1a93b6a9d2c_24 : Rule := ⟨"市人民政府及其发展改革、财政、统计、国有资产监督管理、人力资源社会保障、税务等部门的相关负责人", "到会对发展规划草案、年度计划草案初步方案、市级预算草案初步方案进行说明", .none, "听取意见、回答询问"⟩
theorem rule_c1a93b6a9d2c_24 (e : Evidence) :
    review check_c1a93b6a9d2c_24 e = .met ↔ fulfilled check_c1a93b6a9d2c_24 e :=
  met_iff check_c1a93b6a9d2c_24 e
example : tests check_c1a93b6a9d2c_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五十二条（节选）　财政经济委员会召开初步审查会议时，市财政、审计、发展改革、国有资产监督管理和人力资源社会保障等部门的相关负责人应当到会对决算草案、审计工作报告的主要内容进行说明，并听取意见、回答询问。
并列行为核对
-/
def check_c1a93b6a9d2c_52 : Rule := ⟨"财政经济委员会召开初步审查会议时，市财政、审计、发展改革、国有资产监督管理和人力资源社会保障等部门的相关负责人", "到会对决算草案、审计工作报告的主要内容进行说明", .none, "听取意见、回答询问"⟩
theorem rule_c1a93b6a9d2c_52 (e : Evidence) :
    review check_c1a93b6a9d2c_52 e = .met ↔ fulfilled check_c1a93b6a9d2c_52 e :=
  met_iff check_c1a93b6a9d2c_52 e
example : tests check_c1a93b6a9d2c_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五十五条（节选）　常务委员会审查和批准市级决算草案时，市人民政府相关负责人及财政、审计、发展改革、国有资产监督管理和人力资源社会保障等部门主要负责人应当到会对审议涉及的相关问题进行说明，并听取意见、回答询问。
并列行为核对
-/
def check_c1a93b6a9d2c_55 : Rule := ⟨"常务委员会审查和批准市级决算草案时，市人民政府相关负责人及财政、审计、发展改革、国有资产监督管理和人力资源社会保障等部门主要负责人", "到会对审议涉及的相关问题进行说明", .none, "听取意见、回答询问"⟩
theorem rule_c1a93b6a9d2c_55 (e : Evidence) :
    review check_c1a93b6a9d2c_55 e = .met ↔ fulfilled check_c1a93b6a9d2c_55 e :=
  met_iff check_c1a93b6a9d2c_55 e
example : tests check_c1a93b6a9d2c_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十五条（节选）　市人民政府应当强化国有资本经营预算对国有资本总体布局、投资运作、收益管理等的统筹约束和支撑保障作用，并加强资产管理和预算管理的衔接，
并列行为核对
-/
def check_c1a93b6a9d2c_65 : Rule := ⟨"市人民政府", "强化国有资本经营预算对国有资本总体布局、投资运作、收益管理等的统筹约束和支撑保障作用", .none, "加强资产管理和预算管理的衔接"⟩
theorem rule_c1a93b6a9d2c_65 (e : Evidence) :
    review check_c1a93b6a9d2c_65 e = .met ↔ fulfilled check_c1a93b6a9d2c_65 e :=
  met_iff check_c1a93b6a9d2c_65 e
example : tests check_c1a93b6a9d2c_65 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十条（节选）　市人民代表大会常务委员会一般应当在市人民代表大会会议举行的三十日前，将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表。
并列行为核对
-/
def check_0c0e9e376f6f_10 : Rule := ⟨"市人民代表大会常务委员会一般", "在市人民代表大会会议举行的三十日前，将开会日期和建议会议讨论的主要事项通知代表", .none, "将准备提请会议审议的地方性法规草案发给代表"⟩
theorem rule_0c0e9e376f6f_10 (e : Evidence) :
    review check_0c0e9e376f6f_10 e = .met ↔ fulfilled check_0c0e9e376f6f_10 e :=
  met_iff check_0c0e9e376f6f_10 e
example : tests check_0c0e9e376f6f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十一条（节选）　从业人员应当持卡实名从业，并在其提供服务的住房租赁合同上签字、注明从业信息卡号。
并列行为核对
-/
def check_22d355d9b812_31 : Rule := ⟨"从业人员", "持卡实名从业", .none, "在其提供服务的住房租赁合同上签字、注明从业信息卡号"⟩
theorem rule_22d355d9b812_31 (e : Evidence) :
    review check_22d355d9b812_31 e = .met ↔ fulfilled check_22d355d9b812_31 e :=
  met_iff check_22d355d9b812_31 e
example : tests check_22d355d9b812_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第四十二条（节选）　从业人员应当持卡实名从业，并在其提供服务的住房租赁合同、房地产经纪合同上签字、注明从业信息卡号。
并列行为核对
-/
def check_22d355d9b812_42 : Rule := ⟨"从业人员", "持卡实名从业", .none, "在其提供服务的住房租赁合同、房地产经纪合同上签字、注明从业信息卡号"⟩
theorem rule_22d355d9b812_42 (e : Evidence) :
    review check_22d355d9b812_42 e = .met ↔ fulfilled check_22d355d9b812_42 e :=
  met_iff check_22d355d9b812_42 e
example : tests check_22d355d9b812_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十七条（节选）　市、区知识产权部门应当为中小企业提供知识产权咨询辅导和专业培训，提高中小企业知识产权创造、运用、保护和管理水平，并通过补贴、托管、奖励等措施，
并列行为核对
-/
def check_6c2c6488da41_37 : Rule := ⟨"市、区知识产权部门", "为中小企业提供知识产权咨询辅导和专业培训，提高中小企业知识产权创造、运用、保护和管理水平", .none, "通过补贴、托管、奖励等措施"⟩
theorem rule_6c2c6488da41_37 (e : Evidence) :
    review check_6c2c6488da41_37 e = .met ↔ fulfilled check_6c2c6488da41_37 e :=
  met_iff check_6c2c6488da41_37 e
example : tests check_6c2c6488da41_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十一条（节选）　恢复历史文化遗址、遗迹必须经过专家论证，并按照有关文物保护的规定进行。
并列行为核对
-/
def check_ddf273c16e37_31 : Rule := ⟨"恢复历史文化遗址、遗迹", "经过专家论证", .none, "按照有关文物保护的规定进行"⟩
theorem rule_ddf273c16e37_31 (e : Evidence) :
    review check_ddf273c16e37_31 e = .met ↔ fulfilled check_ddf273c16e37_31 e :=
  met_iff check_ddf273c16e37_31 e
example : tests check_ddf273c16e37_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十四条（节选）　市公路管理机构对失去使用功能的市道、县道，区、县人民政府对失去使用功能的乡道、村道，应当宣布废弃，及时向社会公告，并设立明显标志。
并列行为核对
-/
def check_45c91a7b44e6_14 : Rule := ⟨"市公路管理机构对失去使用功能的市道、县道，区、县人民政府对失去使用功能的乡道、村道，", "宣布废弃，及时向社会公告", .none, "设立明显标志"⟩
theorem rule_45c91a7b44e6_14 (e : Evidence) :
    review check_45c91a7b44e6_14 e = .met ↔ fulfilled check_45c91a7b44e6_14 e :=
  met_iff check_45c91a7b44e6_14 e
example : tests check_45c91a7b44e6_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十二条（节选）　乡道、村道养护资金应当专款专用、专项专用，并接受财政、审计、发展改革、交通等行政管理部门的监督。
并列行为核对
-/
def check_45c91a7b44e6_52 : Rule := ⟨"乡道、村道养护资金", "专款专用、专项专用", .none, "接受财政、审计、发展改革、交通等行政管理部门的监督"⟩
theorem rule_45c91a7b44e6_52 (e : Evidence) :
    review check_45c91a7b44e6_52 e = .met ↔ fulfilled check_45c91a7b44e6_52 e :=
  met_iff check_45c91a7b44e6_52 e
example : tests check_45c91a7b44e6_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六十八条（节选）　接到投诉、举报的部门应当依法及时处理并向投诉、举报人反馈。
并列行为核对
-/
def check_a5d1e412c3da_68 : Rule := ⟨"接到投诉、举报的部门", "依法及时处理", .none, "向投诉、举报人反馈"⟩
theorem rule_a5d1e412c3da_68 (e : Evidence) :
    review check_a5d1e412c3da_68 e = .met ↔ fulfilled check_a5d1e412c3da_68 e :=
  met_iff check_a5d1e412c3da_68 e
example : tests check_a5d1e412c3da_68 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第三十八条（节选）　明令淘汰和达到报废条件的农业机械应当停止使用并依法实行回收。
并列依据核对
-/
def check_7a1870422274_38 : Rule := ⟨"明令淘汰和达到报废条件的农业机械", "停止使用", .legalBasis "依法", "实行回收"⟩
theorem rule_7a1870422274_38 (e : Evidence) :
    review check_7a1870422274_38 e = .met ↔ fulfilled check_7a1870422274_38 e :=
  met_iff check_7a1870422274_38 e
example : tests check_7a1870422274_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三十八条（节选）　听证情况应当向主任会议报告，并向社会公布。
并列公开核对
-/
def check_8d2ac0144783_38 : Rule := ⟨"听证情况", "向主任会议报告", .audience "向社会", "公布"⟩
theorem rule_8d2ac0144783_38 (e : Evidence) :
    review check_8d2ac0144783_38 e = .met ↔ fulfilled check_8d2ac0144783_38 e :=
  met_iff check_8d2ac0144783_38 e
example : tests check_8d2ac0144783_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十七条（节选）　选区内的机关、团体、企业事业单位和其他组织，应当积极主动协助做好选举工作，并确定专人配合做好有关工作。
并列行为核对
-/
def check_ca5e1d356da0_17 : Rule := ⟨"选区内的机关、团体、企业事业单位和其他组织，", "积极主动协助做好选举工作", .none, "确定专人配合做好有关工作"⟩
theorem rule_ca5e1d356da0_17 (e : Evidence) :
    review check_ca5e1d356da0_17 e = .met ↔ fulfilled check_ca5e1d356da0_17 e :=
  met_iff check_ca5e1d356da0_17 e
example : tests check_ca5e1d356da0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三十六条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_7b82e8237dfb_36 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_7b82e8237dfb_36 (e : Evidence) :
    review check_7b82e8237dfb_36 e = .met ↔ fulfilled check_7b82e8237dfb_36 e :=
  met_iff check_7b82e8237dfb_36 e
example : tests check_7b82e8237dfb_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十四条（节选）　图书馆应当根据读者需要设置读者目录，并逐步设置馆藏文献信息资源检索终端。
并列行为核对
-/
def check_f4d13b260f20_24 : Rule := ⟨"图书馆", "根据读者需要设置读者目录", .none, "逐步设置馆藏文献信息资源检索终端"⟩
theorem rule_f4d13b260f20_24 (e : Evidence) :
    review check_f4d13b260f20_24 e = .met ↔ fulfilled check_f4d13b260f20_24 e :=
  met_iff check_f4d13b260f20_24 e
example : tests check_f4d13b260f20_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十四条（节选）　新建涉及汽车整车制造行业、显示器件制造行业、集成电路制造行业的建设项目，建设单位应当在开工建设前按照国家有关技术规范完成土壤环境现状调查，并将土壤环境现状调查报告报区生态环境部门。
并列行为核对
-/
def check_d51425112e1d_24 : Rule := ⟨"新建涉及汽车整车制造行业、显示器件制造行业、集成电路制造行业的建设项目，建设单位", "在开工建设前按照国家有关技术规范完成土壤环境现状调查", .none, "将土壤环境现状调查报告报区生态环境部门"⟩
theorem rule_d51425112e1d_24 (e : Evidence) :
    review check_d51425112e1d_24 e = .met ↔ fulfilled check_d51425112e1d_24 e :=
  met_iff check_d51425112e1d_24 e
example : tests check_d51425112e1d_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第四十四条（节选）　开展后期管理的地块，土壤污染责任人应当编制后期管理计划，报区生态环境部门备案后实施，并定期将后期管理实施情况报区生态环境、规划自然资源等有关部门。
并列时效核对
-/
def check_d51425112e1d_44 : Rule := ⟨"开展后期管理的地块，土壤污染责任人", "编制后期管理计划，报区生态环境部门备案后实施", .timing "定期", "将后期管理实施情况报区生态环境、规划自然资源等有关部门"⟩
theorem rule_d51425112e1d_44 (e : Evidence) :
    review check_d51425112e1d_44 e = .met ↔ fulfilled check_d51425112e1d_44 e :=
  met_iff check_d51425112e1d_44 e
example : tests check_d51425112e1d_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二十二条（节选）　地方金融组织解散，应当依法成立清算组进行清算，并对未到期债务及相关责任承接等作出明确安排。
并列行为核对
-/
def check_29dd9e4fd8af_22 : Rule := ⟨"地方金融组织解散，", "依法成立清算组进行清算", .none, "对未到期债务及相关责任承接等作出明确安排"⟩
theorem rule_29dd9e4fd8af_22 (e : Evidence) :
    review check_29dd9e4fd8af_22 e = .met ↔ fulfilled check_29dd9e4fd8af_22 e :=
  met_iff check_29dd9e4fd8af_22 e
example : tests check_29dd9e4fd8af_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十五条（节选）　市、区商务部门对跨部门、跨区域诉求应当加强统筹协调，有关部门按照各自职责推进解决并将处理结果向市、区商务部门反馈。
并列行为核对
-/
def check_2139762f0f55_25 : Rule := ⟨"市、区商务部门对跨部门、跨区域诉求", "加强统筹协调，有关部门按照各自职责推进解决", .none, "将处理结果向市、区商务部门反馈"⟩
theorem rule_2139762f0f55_25 (e : Evidence) :
    review check_2139762f0f55_25 e = .met ↔ fulfilled check_2139762f0f55_25 e :=
  met_iff check_2139762f0f55_25 e
example : tests check_2139762f0f55_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第二十五条（节选）　变更、取消已向社会公布的大型活动的，承办者应当通过报纸、电视、广播等媒体予以公告，并做好善后工作。
并列行为核对
-/
def check_6975d7e377d9_25 : Rule := ⟨"变更、取消已向社会公布的大型活动的，承办者", "通过报纸、电视、广播等媒体予以公告", .none, "做好善后工作"⟩
theorem rule_6975d7e377d9_25 (e : Evidence) :
    review check_6975d7e377d9_25 e = .met ↔ fulfilled check_6975d7e377d9_25 e :=
  met_iff check_6975d7e377d9_25 e
example : tests check_6975d7e377d9_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十五条（节选）　列入本市自动监控计划的向大气排放污染物的企业事业单位和其他生产经营者，应当配备大气污染物排放自动监控设备，并纳入环境保护行政主管部门的统一监控系统。
并列行为核对
-/
def check_070b03337fb1_35 : Rule := ⟨"列入本市自动监控计划的向大气排放污染物的企业事业单位和其他生产经营者，", "配备大气污染物排放自动监控设备", .none, "纳入环境保护行政主管部门的统一监控系统"⟩
theorem rule_070b03337fb1_35 (e : Evidence) :
    review check_070b03337fb1_35 e = .met ↔ fulfilled check_070b03337fb1_35 e :=
  met_iff check_070b03337fb1_35 e
example : tests check_070b03337fb1_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十二条（节选）　纳入排污许可证管理的排污单位，应当按照规定向市、区环境保护行政主管部门申请核发排污许可证，并按照排污许可证载明的污染物种类、排放总量指标等要求排放污染物，
并列行为核对
-/
def check_070b03337fb1_42 : Rule := ⟨"纳入排污许可证管理的排污单位，", "按照规定向市、区环境保护行政主管部门申请核发排污许可证", .none, "按照排污许可证载明的污染物种类、排放总量指标等要求排放污染物"⟩
theorem rule_070b03337fb1_42 (e : Evidence) :
    review check_070b03337fb1_42 e = .met ↔ fulfilled check_070b03337fb1_42 e :=
  met_iff check_070b03337fb1_42 e
example : tests check_070b03337fb1_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十八条（节选）　石油、化工及其他生产和使用有机溶剂的企业，应当采取措施对管道、设备进行日常维护、维修，减少物料泄漏，并对已经泄漏的物料及时收集处理。
并列行为核对
-/
def check_070b03337fb1_58 : Rule := ⟨"石油、化工及其他生产和使用有机溶剂的企业，", "采取措施对管道、设备进行日常维护、维修，减少物料泄漏", .none, "对已经泄漏的物料及时收集处理"⟩
theorem rule_070b03337fb1_58 (e : Evidence) :
    review check_070b03337fb1_58 e = .met ↔ fulfilled check_070b03337fb1_58 e :=
  met_iff check_070b03337fb1_58 e
example : tests check_070b03337fb1_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十四条（节选）　在本市销售的机动车和非道路移动机械，应当符合国家和本市规定的排放标准并在耐久性期限内稳定达标。
并列行为核对
-/
def check_070b03337fb1_64 : Rule := ⟨"在本市销售的机动车和非道路移动机械，", "符合国家和本市规定的排放标准", .none, "在耐久性期限内稳定达标"⟩
theorem rule_070b03337fb1_64 (e : Evidence) :
    review check_070b03337fb1_64 e = .met ↔ fulfilled check_070b03337fb1_64 e :=
  met_iff check_070b03337fb1_64 e
example : tests check_070b03337fb1_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十八条（节选）　本市销售的车用燃料应当达到国家和本市规定的标准，并按照规定添加车用油品清净剂。
并列行为核对
-/
def check_070b03337fb1_78 : Rule := ⟨"本市销售的车用燃料", "达到国家和本市规定的标准", .none, "按照规定添加车用油品清净剂"⟩
theorem rule_070b03337fb1_78 (e : Evidence) :
    review check_070b03337fb1_78 e = .met ↔ fulfilled check_070b03337fb1_78 e :=
  met_iff check_070b03337fb1_78 e
example : tests check_070b03337fb1_78 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第十八条（节选）　非本市宗教教职人员到本市宗教活动场所临时居住，应当遵守该宗教活动场所的各项制度，并按照国家和本市有关规定办理暂住登记。
并列行为核对
-/
def check_30bb351ee42a_18 : Rule := ⟨"非本市宗教教职人员到本市宗教活动场所临时居住，", "遵守该宗教活动场所的各项制度", .none, "按照国家和本市有关规定办理暂住登记"⟩
theorem rule_30bb351ee42a_18 (e : Evidence) :
    review check_30bb351ee42a_18 e = .met ↔ fulfilled check_30bb351ee42a_18 e :=
  met_iff check_30bb351ee42a_18 e
example : tests check_30bb351ee42a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十三条（节选）　宗教活动场所应当成立管理组织，实行民主管理，并按照规定建立健全各项内部管理制度。
并列行为核对
-/
def check_30bb351ee42a_23 : Rule := ⟨"宗教活动场所", "成立管理组织，实行民主管理", .none, "按照规定建立健全各项内部管理制度"⟩
theorem rule_30bb351ee42a_23 (e : Evidence) :
    review check_30bb351ee42a_23 e = .met ↔ fulfilled check_30bb351ee42a_23 e :=
  met_iff check_30bb351ee42a_23 e
example : tests check_30bb351ee42a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四十四条（节选）　宗教团体、宗教院校、宗教活动场所应当执行国家统一的财务、资产、会计制度，坚持公开透明的原则，以适当方式定期向本宗教信教公民公布财务收支状况，并接受宗教事务、民政等部门的监督管理。
并列行为核对
-/
def check_30bb351ee42a_44 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", "执行国家统一的财务、资产、会计制度，坚持公开透明的原则，以适当方式定期向本宗教信教公民公布财务收支状况", .none, "接受宗教事务、民政等部门的监督管理"⟩
theorem rule_30bb351ee42a_44 (e : Evidence) :
    review check_30bb351ee42a_44 e = .met ↔ fulfilled check_30bb351ee42a_44 e :=
  met_iff check_30bb351ee42a_44 e
example : tests check_30bb351ee42a_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十二条（节选）　教师应当取得国家规定的教师资格，并符合本市规定的教师岗位聘任条件。
并列行为核对
-/
def check_92bcc0147d61_32 : Rule := ⟨"教师", "取得国家规定的教师资格", .none, "符合本市规定的教师岗位聘任条件"⟩
theorem rule_92bcc0147d61_32 (e : Evidence) :
    review check_92bcc0147d61_32 e = .met ↔ fulfilled check_92bcc0147d61_32 e :=
  met_iff check_92bcc0147d61_32 e
example : tests check_92bcc0147d61_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十六条（节选）　区、县教育行政部门应当均衡配置学校的师资力量，在教师培训、岗位设置、骨干教师配备、学科带头人培养等方面向农村学校和城镇地区薄弱学校倾斜，并组织学校校长、教师流动。
并列行为核对
-/
def check_92bcc0147d61_36 : Rule := ⟨"区、县教育行政部门", "均衡配置学校的师资力量，在教师培训、岗位设置、骨干教师配备、学科带头人培养等方面向农村学校和城镇地区薄弱学校倾斜", .none, "组织学校校长、教师流动"⟩
theorem rule_92bcc0147d61_36 (e : Evidence) :
    review check_92bcc0147d61_36 e = .met ↔ fulfilled check_92bcc0147d61_36 e :=
  met_iff check_92bcc0147d61_36 e
example : tests check_92bcc0147d61_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十条（节选）　成员资格终止的，农民专业合作社应当按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额，并依法将该成员资格终止前的可分配盈余向其返还。
并列依据核对
-/
def check_964a54902e2e_20 : Rule := ⟨"成员资格终止的，农民专业合作社", "按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额", .legalBasis "依法", "将该成员资格终止前的可分配盈余向其返还"⟩
theorem rule_964a54902e2e_20 (e : Evidence) :
    review check_964a54902e2e_20 e = .met ↔ fulfilled check_964a54902e2e_20 e :=
  met_iff check_964a54902e2e_20 e
example : tests check_964a54902e2e_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第二十六条（节选）　国防教育培训机构应当依法成立并开展国防教育活动。
并列行为核对
-/
def check_18b6bf551313_26 : Rule := ⟨"国防教育培训机构", "依法成立", .none, "开展国防教育活动"⟩
theorem rule_18b6bf551313_26 (e : Evidence) :
    review check_18b6bf551313_26 e = .met ↔ fulfilled check_18b6bf551313_26 e :=
  met_iff check_18b6bf551313_26 e
example : tests check_18b6bf551313_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第五条（节选）　市和区、县人民政府应当重视和加强妇女权益保障工作，制定本行政区域妇女发展规划，并将其纳入国民经济和社会发展规划；
并列行为核对
-/
def check_608c67bfe4b5_5 : Rule := ⟨"市和区、县人民政府", "重视和加强妇女权益保障工作，制定本行政区域妇女发展规划", .none, "将其纳入国民经济和社会发展规划"⟩
theorem rule_608c67bfe4b5_5 (e : Evidence) :
    review check_608c67bfe4b5_5 e = .met ↔ fulfilled check_608c67bfe4b5_5 e :=
  met_iff check_608c67bfe4b5_5 e
example : tests check_608c67bfe4b5_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十三条（节选）　本市有关部门在制定干部规划时，应当重视女干部的培养、选拔，确定女干部的比例并逐步提高；
并列行为核对
-/
def check_608c67bfe4b5_13 : Rule := ⟨"本市有关部门在制定干部规划时，", "重视女干部的培养、选拔，确定女干部的比例", .none, "逐步提高"⟩
theorem rule_608c67bfe4b5_13 (e : Evidence) :
    review check_608c67bfe4b5_13 e = .met ↔ fulfilled check_608c67bfe4b5_13 e :=
  met_iff check_608c67bfe4b5_13 e
example : tests check_608c67bfe4b5_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第十六条（节选）　从事康复工作的机构应当具备与开展康复服务相适应的场地、设备、设施和专业人员，并按照残疾人康复技术服务规范开展康复服务。
并列行为核对
-/
def check_d4c0b22ca88a_16 : Rule := ⟨"从事康复工作的机构", "具备与开展康复服务相适应的场地、设备、设施和专业人员", .none, "按照残疾人康复技术服务规范开展康复服务"⟩
theorem rule_d4c0b22ca88a_16 (e : Evidence) :
    review check_d4c0b22ca88a_16 e = .met ↔ fulfilled check_d4c0b22ca88a_16 e :=
  met_iff check_d4c0b22ca88a_16 e
example : tests check_d4c0b22ca88a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十五条（节选）　举办者的出资应当委托具有资质的验资机构进行验资，并出具验资报告。
并列行为核对
-/
def check_637859406bb9_15 : Rule := ⟨"举办者的出资", "委托具有资质的验资机构进行验资", .none, "出具验资报告"⟩
theorem rule_637859406bb9_15 (e : Evidence) :
    review check_637859406bb9_15 e = .met ↔ fulfilled check_637859406bb9_15 e :=
  met_iff check_637859406bb9_15 e
example : tests check_637859406bb9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十八条（节选）　市和区、县人民政府有关部门应当把职业教育教师的培养和培训工作，纳入教师队伍建设规划，并组织实施。
并列行为核对
-/
def check_27499f068498_18 : Rule := ⟨"市和区、县人民政府有关部门", "把职业教育教师的培养和培训工作，纳入教师队伍建设规划", .none, "组织实施"⟩
theorem rule_27499f068498_18 (e : Evidence) :
    review check_27499f068498_18 e = .met ↔ fulfilled check_27499f068498_18 e :=
  met_iff check_27499f068498_18 e
example : tests check_27499f068498_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十六条（节选）　使用空调采暖、制冷的公共建筑应当改进空调运行管理，充分利用自然通风，并按照国家规定实行室内温度控制制度。
并列行为核对
-/
def check_5f0023bddd78_36 : Rule := ⟨"使用空调采暖、制冷的公共建筑", "改进空调运行管理，充分利用自然通风", .none, "按照国家规定实行室内温度控制制度"⟩
theorem rule_5f0023bddd78_36 (e : Evidence) :
    review check_5f0023bddd78_36 e = .met ↔ fulfilled check_5f0023bddd78_36 e :=
  met_iff check_5f0023bddd78_36 e
example : tests check_5f0023bddd78_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第四十二条（节选）　区夜景照明规划应当根据本市夜景照明总体规划制定，并报市城市管理部门备案。
并列行为核对
-/
def check_eece1816ecf7_42 : Rule := ⟨"区夜景照明规划", "根据本市夜景照明总体规划制定", .none, "报市城市管理部门备案"⟩
theorem rule_eece1816ecf7_42 (e : Evidence) :
    review check_eece1816ecf7_42 e = .met ↔ fulfilled check_eece1816ecf7_42 e :=
  met_iff check_eece1816ecf7_42 e
example : tests check_eece1816ecf7_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十四条（节选）　工程质量检测单位、房屋安全鉴定单位应当按照法律法规、工程建设标准，在规定范围内开展检测、鉴定活动，并对检测、鉴定数据和检测、鉴定报告的真实性、准确性负责。
并列行为核对
-/
def check_635dcb8af2d1_14 : Rule := ⟨"工程质量检测单位、房屋安全鉴定单位", "按照法律法规、工程建设标准，在规定范围内开展检测、鉴定活动", .none, "对检测、鉴定数据和检测、鉴定报告的真实性、准确性负责"⟩
theorem rule_635dcb8af2d1_14 (e : Evidence) :
    review check_635dcb8af2d1_14 e = .met ↔ fulfilled check_635dcb8af2d1_14 e :=
  met_iff check_635dcb8af2d1_14 e
example : tests check_635dcb8af2d1_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十七条（节选）　义务兵入伍前是全日制高等学校的大学生，原就读学校应当保留其学籍，退伍后准予其复学，并在学费、升学等方面享受国家和本市的优惠政策。
并列行为核对
-/
def check_c8e0383d6045_37 : Rule := ⟨"义务兵入伍前是全日制高等学校的大学生，原就读学校", "保留其学籍，退伍后准予其复学", .none, "在学费、升学等方面享受国家和本市的优惠政策"⟩
theorem rule_c8e0383d6045_37 (e : Evidence) :
    review check_c8e0383d6045_37 e = .met ↔ fulfilled check_c8e0383d6045_37 e :=
  met_iff check_c8e0383d6045_37 e
example : tests check_c8e0383d6045_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第九条（节选）　在技术交易活动中，卖方应当是所提供技术的合法拥有者，并保证其所提供技术的真实性；
并列行为核对
-/
def check_c045ca4c6261_9 : Rule := ⟨"在技术交易活动中，卖方", "是所提供技术的合法拥有者", .none, "保证其所提供技术的真实性"⟩
theorem rule_c045ca4c6261_9 (e : Evidence) :
    review check_c045ca4c6261_9 e = .met ↔ fulfilled check_c045ca4c6261_9 e :=
  met_iff check_c045ca4c6261_9 e
example : tests check_c045ca4c6261_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十一条（节选）　承办单位应当为热线数据库的建立、运行、管理和维护提供便利，及时更新涉及本单位、本行业的信息，并向社会公布，
并列公开核对
-/
def check_d0b8878945dc_31 : Rule := ⟨"承办单位", "为热线数据库的建立、运行、管理和维护提供便利，及时更新涉及本单位、本行业的信息", .audience "向社会", "公布"⟩
theorem rule_d0b8878945dc_31 (e : Evidence) :
    review check_d0b8878945dc_31 e = .met ↔ fulfilled check_d0b8878945dc_31 e :=
  met_iff check_d0b8878945dc_31 e
example : tests check_d0b8878945dc_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十二条（节选）　市、区旅游行政部门应当会同规划国土、文化、文物、统计和园林绿化等有关部门，对本行政区域内的旅游资源进行普查、分类、评价，建立旅游资源数据库，并定期进行更新。
并列时效核对
-/
def check_4c578a87a59e_12 : Rule := ⟨"市、区旅游行政部门", "会同规划国土、文化、文物、统计和园林绿化等有关部门，对本行政区域内的旅游资源进行普查、分类、评价，建立旅游资源数据库", .timing "定期", "进行更新"⟩
theorem rule_4c578a87a59e_12 (e : Evidence) :
    review check_4c578a87a59e_12 e = .met ↔ fulfilled check_4c578a87a59e_12 e :=
  met_iff check_4c578a87a59e_12 e
example : tests check_4c578a87a59e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十七条（节选）　有关部门在组织编制基础设施建设、城镇建设、公共服务设施建设、旅游开发建设等规划时，应当结合本市气象灾害的特点和可能造成的危害，科学确定规划内容，依法进行气候可行性论证，并征求气象主管机构的意见。
并列行为核对
-/
def check_3672cad15814_17 : Rule := ⟨"有关部门在组织编制基础设施建设、城镇建设、公共服务设施建设、旅游开发建设等规划时，", "结合本市气象灾害的特点和可能造成的危害，科学确定规划内容，依法进行气候可行性论证", .none, "征求气象主管机构的意见"⟩
theorem rule_3672cad15814_17 (e : Evidence) :
    review check_3672cad15814_17 e = .met ↔ fulfilled check_3672cad15814_17 e :=
  met_iff check_3672cad15814_17 e
example : tests check_3672cad15814_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十一条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、旅游开发建设等方面的规划，组织编制部门应当在规划中编制水土保持篇章，根据国家和本市水土保持技术标准和用地竖向控制的要求，提出预防和治理水土流失的对策和措施，并在规划报请审批时附具水行政部门的意见。
并列行为核对
-/
def check_59c897e1fced_11 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、旅游开发建设等方面的规划，组织编制部门", "在规划中编制水土保持篇章，根据国家和本市水土保持技术标准和用地竖向控制的要求，提出预防和治理水土流失的对策和措施", .none, "在规划报请审批时附具水行政部门的意见"⟩
theorem rule_59c897e1fced_11 (e : Evidence) :
    review check_59c897e1fced_11 e = .met ↔ fulfilled check_59c897e1fced_11 e :=
  met_iff check_59c897e1fced_11 e
example : tests check_59c897e1fced_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第十九条（节选）　重点排污单位应当安装水污染物排放自动监测设备，与生态环境、水务部门的监控设备联网，并保证监测设备正常运行。
并列行为核对
-/
def check_c07088b7d566_19 : Rule := ⟨"重点排污单位", "安装水污染物排放自动监测设备，与生态环境、水务部门的监控设备联网", .none, "保证监测设备正常运行"⟩
theorem rule_c07088b7d566_19 (e : Evidence) :
    review check_c07088b7d566_19 e = .met ↔ fulfilled check_c07088b7d566_19 e :=
  met_iff check_c07088b7d566_19 e
example : tests check_c07088b7d566_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十一条（节选）　本市应当统筹规划、建设、完善污染源、水环境质量、水量和水位监测网络，并逐步实现生态环境、水务、规划和自然资源、卫生健康等有关部门之间监测数据的共享。
并列行为核对
-/
def check_c07088b7d566_21 : Rule := ⟨"本市", "统筹规划、建设、完善污染源、水环境质量、水量和水位监测网络", .none, "逐步实现生态环境、水务、规划和自然资源、卫生健康等有关部门之间监测数据的共享"⟩
theorem rule_c07088b7d566_21 (e : Evidence) :
    review check_c07088b7d566_21 e = .met ↔ fulfilled check_c07088b7d566_21 e :=
  met_iff check_c07088b7d566_21 e
example : tests check_c07088b7d566_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十六条（节选）　对在饮用水源保护区、河道两侧等重点区域的村庄，应当建设集中污水处理设施，并保证建设及运转资金。
并列行为核对
-/
def check_c07088b7d566_46 : Rule := ⟨"对在饮用水源保护区、河道两侧等重点区域的村庄，", "建设集中污水处理设施", .none, "保证建设及运转资金"⟩
theorem rule_c07088b7d566_46 (e : Evidence) :
    review check_c07088b7d566_46 e = .met ↔ fulfilled check_c07088b7d566_46 e :=
  met_iff check_c07088b7d566_46 e
example : tests check_c07088b7d566_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第三十二条（节选）　法律援助人员办结法律援助案件后应当制作结案报告，并按照归档规范将法律援助过程中形成的法律文书、资料归档，
并列行为核对
-/
def check_6e07009da71d_32 : Rule := ⟨"法律援助人员办结法律援助案件后", "制作结案报告", .none, "按照归档规范将法律援助过程中形成的法律文书、资料归档"⟩
theorem rule_6e07009da71d_32 (e : Evidence) :
    review check_6e07009da71d_32 e = .met ↔ fulfilled check_6e07009da71d_32 e :=
  met_iff check_6e07009da71d_32 e
example : tests check_6e07009da71d_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十三条（节选）　新建、改建和扩建燃气工程的，建设单位应当严格按照国家和本市有关档案管理的规定，收集、整理项目建设各环节的文件资料，建立健全项目建设档案，并在项目建设竣工验收后六个月内向城市建设档案机构移交齐全、准确的项目建设档案。
并列行为核对
-/
def check_5f15951357a5_13 : Rule := ⟨"新建、改建和扩建燃气工程的，建设单位", "严格按照国家和本市有关档案管理的规定，收集、整理项目建设各环节的文件资料，建立健全项目建设档案", .none, "在项目建设竣工验收后六个月内向城市建设档案机构移交齐全、准确的项目建设档案"⟩
theorem rule_5f15951357a5_13 (e : Evidence) :
    review check_5f15951357a5_13 e = .met ↔ fulfilled check_5f15951357a5_13 e :=
  met_iff check_5f15951357a5_13 e
example : tests check_5f15951357a5_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第二十八条（节选）　非居民用户应当接受燃气供应企业的业务指导，并对从事燃气设施运行、维护和安全管理的人员进行专业技术培训，
并列行为核对
-/
def check_5f15951357a5_28 : Rule := ⟨"非居民用户", "接受燃气供应企业的业务指导", .none, "对从事燃气设施运行、维护和安全管理的人员进行专业技术培训"⟩
theorem rule_5f15951357a5_28 (e : Evidence) :
    review check_5f15951357a5_28 e = .met ↔ fulfilled check_5f15951357a5_28 e :=
  met_iff check_5f15951357a5_28 e
example : tests check_5f15951357a5_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十三条（节选）　知识产权保护管理部门应当依法将有关行政处罚等信息，共享到本市公共信用信息服务平台，并向社会公布。
并列公开核对
-/
def check_37cf4ece56e5_33 : Rule := ⟨"知识产权保护管理部门", "依法将有关行政处罚等信息，共享到本市公共信用信息服务平台", .audience "向社会", "公布"⟩
theorem rule_37cf4ece56e5_33 (e : Evidence) :
    review check_37cf4ece56e5_33 e = .met ↔ fulfilled check_37cf4ece56e5_33 e :=
  met_iff check_37cf4ece56e5_33 e
example : tests check_37cf4ece56e5_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第十四条（节选）　在河道内开采砂、石，必须先经河道主管部门批准并办理河道砂石开采许可证，
并列行为核对
-/
def check_d3a0e77d33e0_14 : Rule := ⟨"在河道内开采砂、石，", "先经河道主管部门批准", .none, "办理河道砂石开采许可证"⟩
theorem rule_d3a0e77d33e0_14 (e : Evidence) :
    review check_d3a0e77d33e0_14 e = .met ↔ fulfilled check_d3a0e77d33e0_14 e :=
  met_iff check_d3a0e77d33e0_14 e
example : tests check_d3a0e77d33e0_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十九条（节选）　信息发布应当遵循及时、准确、公开、透明的原则，在突发公共卫生事件发生期间持续进行，并采取措施为残疾人等特殊群体提供无障碍信息服务。
并列行为核对
-/
def check_d0d3c410d074_29 : Rule := ⟨"信息发布", "遵循及时、准确、公开、透明的原则，在突发公共卫生事件发生期间持续进行", .none, "采取措施为残疾人等特殊群体提供无障碍信息服务"⟩
theorem rule_d0d3c410d074_29 (e : Evidence) :
    review check_d0d3c410d074_29 e = .met ↔ fulfilled check_d0d3c410d074_29 e :=
  met_iff check_d0d3c410d074_29 e
example : tests check_d0d3c410d074_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十条（节选）　统计调查对象应当按照统计调查制度规定的报送方式报送统计资料，并对统计资料的真实性、准确性、完整性和及时性负责。
并列行为核对
-/
def check_a87a2afb3323_20 : Rule := ⟨"统计调查对象", "按照统计调查制度规定的报送方式报送统计资料", .none, "对统计资料的真实性、准确性、完整性和及时性负责"⟩
theorem rule_a87a2afb3323_20 (e : Evidence) :
    review check_a87a2afb3323_20 e = .met ↔ fulfilled check_a87a2afb3323_20 e :=
  met_iff check_a87a2afb3323_20 e
example : tests check_a87a2afb3323_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十八条（节选）　道路应用试点主体应当按照有关规定记录和存储运营信息，并报送交通部门。
并列行为核对
-/
def check_ef82b6b0f7fb_28 : Rule := ⟨"道路应用试点主体", "按照有关规定记录和存储运营信息", .none, "报送交通部门"⟩
theorem rule_ef82b6b0f7fb_28 (e : Evidence) :
    review check_ef82b6b0f7fb_28 e = .met ↔ fulfilled check_ef82b6b0f7fb_28 e :=
  met_iff check_ef82b6b0f7fb_28 e
example : tests check_ef82b6b0f7fb_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三十条（节选）　个人乘用车驾驶人应当按照道路通行规定和车辆使用说明，掌握并规范使用自动驾驶功能。
并列行为核对
-/
def check_ef82b6b0f7fb_30 : Rule := ⟨"个人乘用车驾驶人", "按照道路通行规定和车辆使用说明，掌握", .none, "规范使用自动驾驶功能"⟩
theorem rule_ef82b6b0f7fb_30 (e : Evidence) :
    review check_ef82b6b0f7fb_30 e = .met ↔ fulfilled check_ef82b6b0f7fb_30 e :=
  met_iff check_ef82b6b0f7fb_30 e
example : tests check_ef82b6b0f7fb_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十一条（节选）　编制分区规划、控制性详细规划和乡镇域规划、村庄规划等国土空间规划，编制部门应当进行水资源论证，将水资源条件作为城乡规划建设的刚性约束条件，明确区、街道、乡镇和村庄用水总量、节水措施和供排水等条件，并按照国家规定由水务部门组织技术审查。
并列行为核对
-/
def check_a06122e15e49_11 : Rule := ⟨"编制分区规划、控制性详细规划和乡镇域规划、村庄规划等国土空间规划，编制部门", "进行水资源论证，将水资源条件作为城乡规划建设的刚性约束条件，明确区、街道、乡镇和村庄用水总量、节水措施和供排水等条件", .none, "按照国家规定由水务部门组织技术审查"⟩
theorem rule_a06122e15e49_11 (e : Evidence) :
    review check_a06122e15e49_11 e = .met ↔ fulfilled check_a06122e15e49_11 e :=
  met_iff check_a06122e15e49_11 e
example : tests check_a06122e15e49_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五十二条（节选）　供水单位、用水户应当依法使用经检定合格的水计量设施（含远传水计量设施），并保持正常使用；
并列行为核对
-/
def check_a06122e15e49_52 : Rule := ⟨"供水单位、用水户", "依法使用经检定合格的水计量设施（含远传水计量设施）", .none, "保持正常使用"⟩
theorem rule_a06122e15e49_52 (e : Evidence) :
    review check_a06122e15e49_52 e = .met ↔ fulfilled check_a06122e15e49_52 e :=
  met_iff check_a06122e15e49_52 e
example : tests check_a06122e15e49_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第九条（节选）　市交通主管部门、市发展改革部门应当共同组织编制本市交通发展规划，确定道路运输发展目标、重点项目及其保障措施等，并向社会公布。
并列公开核对
-/
def check_80728dd05c7f_9 : Rule := ⟨"市交通主管部门、市发展改革部门", "共同组织编制本市交通发展规划，确定道路运输发展目标、重点项目及其保障措施等", .audience "向社会", "公布"⟩
theorem rule_80728dd05c7f_9 (e : Evidence) :
    review check_80728dd05c7f_9 e = .met ↔ fulfilled check_80728dd05c7f_9 e :=
  met_iff check_80728dd05c7f_9 e
example : tests check_80728dd05c7f_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十二条（节选）　实行收费的非机动车停车场，应当设置存车收费价格公示牌，公示经营管理单位及监督电话，并安排专人负责服务和管理。
并列行为核对
-/
def check_3b6d4c5db074_32 : Rule := ⟨"实行收费的非机动车停车场，", "设置存车收费价格公示牌，公示经营管理单位及监督电话", .none, "安排专人负责服务和管理"⟩
theorem rule_3b6d4c5db074_32 (e : Evidence) :
    review check_3b6d4c5db074_32 e = .met ↔ fulfilled check_3b6d4c5db074_32 e :=
  met_iff check_3b6d4c5db074_32 e
example : tests check_3b6d4c5db074_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
