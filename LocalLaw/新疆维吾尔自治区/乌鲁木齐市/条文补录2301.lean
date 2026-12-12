import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，
并列行为核对
-/
def check_4fb05441b184_39 : Rule := ⟨"列入常务委员会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_4fb05441b184_39 (e : Evidence) :
    review check_4fb05441b184_39 e = .met ↔ fulfilled check_4fb05441b184_39 e :=
  met_iff check_4fb05441b184_39 e
example : tests check_4fb05441b184_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十五条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提出法规草案文本及其说明，并提供与法规草案相关的法律、法规、规章及国家、自治区、本市的政策性文件和其他省区市立法的情况等必要的参阅资料。
并列行为核对
-/
def check_4fb05441b184_55 : Rule := ⟨"向市人民代表大会及其常务委员会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供与法规草案相关的法律、法规、规章及国家、自治区、本市的政策性文件和其他省区市立法的情况等必要的参阅资料"⟩
theorem rule_4fb05441b184_55 (e : Evidence) :
    review check_4fb05441b184_55 e = .met ↔ fulfilled check_4fb05441b184_55 e :=
  met_iff check_4fb05441b184_55 e
example : tests check_4fb05441b184_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第十六条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_4c38efe96492_16 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_4c38efe96492_16 (e : Evidence) :
    review check_4c38efe96492_16 e = .met ↔ fulfilled check_4c38efe96492_16 e :=
  met_iff check_4c38efe96492_16 e
example : tests check_4c38efe96492_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十条（节选）　城市供水工程建设，应当由具有相应资质的设计、施工单位承担，并符合国家相关技术标准和规范。
并列行为核对
-/
def check_59caad0b5898_10 : Rule := ⟨"城市供水工程建设，", "由具有相应资质的设计、施工单位承担", .none, "符合国家相关技术标准和规范"⟩
theorem rule_59caad0b5898_10 (e : Evidence) :
    review check_59caad0b5898_10 e = .met ↔ fulfilled check_59caad0b5898_10 e :=
  met_iff check_59caad0b5898_10 e
example : tests check_59caad0b5898_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十六条（节选）　从事自建设施供水经营的企业应当经市水务行政土管部门批准，并取得城市供水企业经营许可证。
并列行为核对
-/
def check_59caad0b5898_16 : Rule := ⟨"从事自建设施供水经营的企业", "经市水务行政土管部门批准", .none, "取得城市供水企业经营许可证"⟩
theorem rule_59caad0b5898_16 (e : Evidence) :
    review check_59caad0b5898_16 e = .met ↔ fulfilled check_59caad0b5898_16 e :=
  met_iff check_59caad0b5898_16 e
example : tests check_59caad0b5898_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十七条（节选）　建筑施工单位在施工前必须到市市容环境卫生行政管理部门申报建筑垃圾处置计划，并签订环境卫生责任书。
并列行为核对
-/
def check_c566d4a0ec6d_17 : Rule := ⟨"建筑施工单位在施工前", "到市市容环境卫生行政管理部门申报建筑垃圾处置计划", .none, "签订环境卫生责任书"⟩
theorem rule_c566d4a0ec6d_17 (e : Evidence) :
    review check_c566d4a0ec6d_17 e = .met ↔ fulfilled check_c566d4a0ec6d_17 e :=
  met_iff check_c566d4a0ec6d_17 e
example : tests check_c566d4a0ec6d_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第九条（节选）　市水务行政主管部门应当按照城市排水专项规划，分期提出城市公共排水设施的建设计划，并监督建设单位组织实施。
并列行为核对
-/
def check_50a753d7c8bd_9 : Rule := ⟨"市水务行政主管部门", "按照城市排水专项规划，分期提出城市公共排水设施的建设计划", .none, "监督建设单位组织实施"⟩
theorem rule_50a753d7c8bd_9 (e : Evidence) :
    review check_50a753d7c8bd_9 e = .met ↔ fulfilled check_50a753d7c8bd_9 e :=
  met_iff check_50a753d7c8bd_9 e
example : tests check_50a753d7c8bd_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十五条（节选）　用热户应当履行供用热合同，爱护管道、散热器等供热设施，并对房屋采取保温措施，
并列行为核对
-/
def check_b5316fb27c78_35 : Rule := ⟨"用热户", "履行供用热合同，爱护管道、散热器等供热设施", .none, "对房屋采取保温措施"⟩
theorem rule_b5316fb27c78_35 (e : Evidence) :
    review check_b5316fb27c78_35 e = .met ↔ fulfilled check_b5316fb27c78_35 e :=
  met_iff check_b5316fb27c78_35 e
example : tests check_b5316fb27c78_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二十四条（节选）　在城市绿地内开设商业、服务摊点的，应当持市场监督管理部门批准的营业执照，在城市绿地管理单位指定的地点从事经营活动，并遵守城市绿地和市场监督管理部门的相关规定。
并列行为核对
-/
def check_ac4ce39fa7fc_24 : Rule := ⟨"在城市绿地内开设商业、服务摊点的，", "持市场监督管理部门批准的营业执照，在城市绿地管理单位指定的地点从事经营活动", .none, "遵守城市绿地和市场监督管理部门的相关规定"⟩
theorem rule_ac4ce39fa7fc_24 (e : Evidence) :
    review check_ac4ce39fa7fc_24 e = .met ↔ fulfilled check_ac4ce39fa7fc_24 e :=
  met_iff check_ac4ce39fa7fc_24 e
example : tests check_ac4ce39fa7fc_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第九条（节选）　城市道路照明设施的设计、施工应当由具有相应资质等级的单位承担，并遵守国家有关技术标准和规范。
并列行为核对
-/
def check_8486c41c8afe_9 : Rule := ⟨"城市道路照明设施的设计、施工", "由具有相应资质等级的单位承担", .none, "遵守国家有关技术标准和规范"⟩
theorem rule_8486c41c8afe_9 (e : Evidence) :
    review check_8486c41c8afe_9 e = .met ↔ fulfilled check_8486c41c8afe_9 e :=
  met_iff check_8486c41c8afe_9 e
example : tests check_8486c41c8afe_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十三条（节选）　城市道路照明设施维护责任单位，应当保证城市道路照明设施完好，运行正常，并按规定时间启闭城市道路照明设施。
并列行为核对
-/
def check_8486c41c8afe_13 : Rule := ⟨"城市道路照明设施维护责任单位，", "保证城市道路照明设施完好，运行正常", .none, "按规定时间启闭城市道路照明设施"⟩
theorem rule_8486c41c8afe_13 (e : Evidence) :
    review check_8486c41c8afe_13 e = .met ↔ fulfilled check_8486c41c8afe_13 e :=
  met_iff check_8486c41c8afe_13 e
example : tests check_8486c41c8afe_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第二十一条（节选）　市、区（县）交通运输主管部门应当会同有关单位建设客运出租汽车综合服务区、停车场、停靠点等，并设置明显标识；
并列行为核对
-/
def check_1593c14a785c_21 : Rule := ⟨"市、区（县）交通运输主管部门", "会同有关单位建设客运出租汽车综合服务区、停车场、停靠点等", .none, "设置明显标识"⟩
theorem rule_1593c14a785c_21 (e : Evidence) :
    review check_1593c14a785c_21 e = .met ↔ fulfilled check_1593c14a785c_21 e :=
  met_iff check_1593c14a785c_21 e
example : tests check_1593c14a785c_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十四条（节选）　房地产开发企业销售商品房，应当在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明所售商品房的能源消耗指标、节能措施和保护要求、保温工程保修期等信息，并在销售现场显著位置予以公布。
并列行为核对
-/
def check_fcff33f0bec0_14 : Rule := ⟨"房地产开发企业销售商品房，", "在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明所售商品房的能源消耗指标、节能措施和保护要求、保温工程保修期等信息", .none, "在销售现场显著位置予以公布"⟩
theorem rule_fcff33f0bec0_14 (e : Evidence) :
    review check_fcff33f0bec0_14 e = .met ↔ fulfilled check_fcff33f0bec0_14 e :=
  met_iff check_fcff33f0bec0_14 e
example : tests check_fcff33f0bec0_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第二十八条（节选）　从事民用建筑节能咨询、评估、审计、检测服务机构应当真实客观地出具测评结果，并依法对其测评结果承担相应责任。
并列依据核对
-/
def check_fcff33f0bec0_28 : Rule := ⟨"从事民用建筑节能咨询、评估、审计、检测服务机构", "真实客观地出具测评结果", .legalBasis "依法", "对其测评结果承担相应责任"⟩
theorem rule_fcff33f0bec0_28 (e : Evidence) :
    review check_fcff33f0bec0_28 e = .met ↔ fulfilled check_fcff33f0bec0_28 e :=
  met_iff check_fcff33f0bec0_28 e
example : tests check_fcff33f0bec0_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十二条（节选）　建设机动车停车场应当根据需要配套建设照明、通讯、排水、通风、消防等设施，并按照机动车停车场设置标准和设计规范设置标志、标线及交通安全设施。
并列行为核对
-/
def check_3d742c8d7643_12 : Rule := ⟨"建设机动车停车场", "根据需要配套建设照明、通讯、排水、通风、消防等设施", .none, "按照机动车停车场设置标准和设计规范设置标志、标线及交通安全设施"⟩
theorem rule_3d742c8d7643_12 (e : Evidence) :
    review check_3d742c8d7643_12 e = .met ↔ fulfilled check_3d742c8d7643_12 e :=
  met_iff check_3d742c8d7643_12 e
example : tests check_3d742c8d7643_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十九条（节选）　实行政府指导价、政府定价的公共停车场，市价格行政主管部门应当会同有关部门，区别不同区域、不同时段，按照差别收费的原则制定停车服务费收费标准并向社会公示。
并列公开核对
-/
def check_3d742c8d7643_19 : Rule := ⟨"实行政府指导价、政府定价的公共停车场，市价格行政主管部门", "会同有关部门，区别不同区域、不同时段，按照差别收费的原则制定停车服务费收费标准", .audience "向社会", "公示"⟩
theorem rule_3d742c8d7643_19 (e : Evidence) :
    review check_3d742c8d7643_19 e = .met ↔ fulfilled check_3d742c8d7643_19 e :=
  met_iff check_3d742c8d7643_19 e
example : tests check_3d742c8d7643_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第二十一条（节选）　从事机动车排气污染治理的维修单位，应当取得法定资质，按照大气污染防治的要求和有关技术规范从事机动车排气污染治理的维修业务，并承担质量保证责任。
并列行为核对
-/
def check_bb0aee8de5a2_21 : Rule := ⟨"从事机动车排气污染治理的维修单位，", "取得法定资质，按照大气污染防治的要求和有关技术规范从事机动车排气污染治理的维修业务", .none, "承担质量保证责任"⟩
theorem rule_bb0aee8de5a2_21 (e : Evidence) :
    review check_bb0aee8de5a2_21 e = .met ↔ fulfilled check_bb0aee8de5a2_21 e :=
  met_iff check_bb0aee8de5a2_21 e
example : tests check_bb0aee8de5a2_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十一条（节选）　重点用水户应当安装用水计量自动监测设备，保持原始监测纪录，并保证监测设备正常运行。
并列行为核对
-/
def check_6ecc7719b904_21 : Rule := ⟨"重点用水户", "安装用水计量自动监测设备，保持原始监测纪录", .none, "保证监测设备正常运行"⟩
theorem rule_6ecc7719b904_21 (e : Evidence) :
    review check_6ecc7719b904_21 e = .met ↔ fulfilled check_6ecc7719b904_21 e :=
  met_iff check_6ecc7719b904_21 e
example : tests check_6ecc7719b904_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第九条（节选）　城市轨道交通经营单位在城市轨道综合开发获取的收益，应当用于城市轨道交通建设和运营，并依法接受市财政、国有资产、审计等部门的监督。
并列依据核对
-/
def check_5c8ff840c3c6_9 : Rule := ⟨"城市轨道交通经营单位在城市轨道综合开发获取的收益，", "用于城市轨道交通建设和运营", .legalBasis "依法", "接受市财政、国有资产、审计等部门的监督"⟩
theorem rule_5c8ff840c3c6_9 (e : Evidence) :
    review check_5c8ff840c3c6_9 e = .met ↔ fulfilled check_5c8ff840c3c6_9 e :=
  met_iff check_5c8ff840c3c6_9 e
example : tests check_5c8ff840c3c6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十三条（节选）　从事防雷装置设计、施工的单位，应当依法取得资质证，并按照相应的资质等级从事防雷装置设计、施工。
并列行为核对
-/
def check_4dbf274a3075_13 : Rule := ⟨"从事防雷装置设计、施工的单位，", "依法取得资质证", .none, "按照相应的资质等级从事防雷装置设计、施工"⟩
theorem rule_4dbf274a3075_13 (e : Evidence) :
    review check_4dbf274a3075_13 e = .met ↔ fulfilled check_4dbf274a3075_13 e :=
  met_iff check_4dbf274a3075_13 e
example : tests check_4dbf274a3075_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
