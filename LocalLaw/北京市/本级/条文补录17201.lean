import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六条（节选）　本市城乡规划和建设应当根据经济社会发展实际，以资源环境承载能力为刚性约束条件，注重减量集约，严守人口总量上限、生态控制线、城市开发边界，划定集中建设、限制建设和生态控制区域，实现全域空间管制，提升首都功能，优化产业结构，改善生态环境，提高资源利用效率，推动城市有机更新，推进城乡基础设施、公共服务设施和公共安全设施以及防灾减灾体系建设。
明确要求的主语或事项与履行记录
-/
def check_6265f046b122_6 : Rule :=
  ⟨"本市城乡规划和建设", .subject, "应当根据经济社会发展实际，以资源环境承载能力为刚性约束条件，注重减量集约，严守人口总量上限、生态控制线、城市开发边界，划定集中建设、限制建设和生态控制区域，实现全域空间管制，提升首都功能，优化产业结构，改善生态环境，提高资源利用效率，推动城市有机更新，推进城乡基础设施、公共服务设施和公共安全设施以及防灾减灾体系建设"⟩
theorem rule_6265f046b122_6 (e : Evidence) :
    review check_6265f046b122_6 e = .supports ↔ e.scope check_6265f046b122_6.lead = .yes ∧
      e.subject check_6265f046b122_6.lead = .yes ∧ frameMatches check_6265f046b122_6 e = .yes ∧ e.excepted = .no ∧
      found check_6265f046b122_6 e true = true ∧ found check_6265f046b122_6 e false = false :=
  support_iff check_6265f046b122_6 e
set_option maxRecDepth 4096 in
example : tests check_6265f046b122_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十条（节选）　向大气排放粉尘、有毒有害气体或恶臭气体的企业事业单位和其他生产经营者，应当安装净化装置或者采取其他措施，防止污染周边环境。
明确要求的主语或事项与履行记录
-/
def check_070b03337fb1_60 : Rule :=
  ⟨"向大气排放粉尘、有毒有害气体或恶臭气体的企业事业单位和其他生产经营者，", .subject, "应当安装净化装置或者采取其他措施，防止污染周边环境"⟩
theorem rule_070b03337fb1_60 (e : Evidence) :
    review check_070b03337fb1_60 e = .supports ↔ e.scope check_070b03337fb1_60.lead = .yes ∧
      e.subject check_070b03337fb1_60.lead = .yes ∧ frameMatches check_070b03337fb1_60 e = .yes ∧ e.excepted = .no ∧
      found check_070b03337fb1_60 e true = true ∧ found check_070b03337fb1_60 e false = false :=
  support_iff check_070b03337fb1_60 e
example : tests check_070b03337fb1_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第二十三条（节选）　生产经营单位新建、改建、扩建工程项目的安全设施，必须与主体工程同时设计、同时施工、同时投入生产和使用。
明确要求的主语或事项与履行记录
-/
def check_714a6aeecc12_23 : Rule :=
  ⟨"生产经营单位新建、改建、扩建工程项目的安全设施，", .subject, "必须与主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_714a6aeecc12_23 (e : Evidence) :
    review check_714a6aeecc12_23 e = .supports ↔ e.scope check_714a6aeecc12_23.lead = .yes ∧
      e.subject check_714a6aeecc12_23.lead = .yes ∧ frameMatches check_714a6aeecc12_23 e = .yes ∧ e.excepted = .no ∧
      found check_714a6aeecc12_23 e true = true ∧ found check_714a6aeecc12_23 e false = false :=
  support_iff check_714a6aeecc12_23 e
example : tests check_714a6aeecc12_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第十二条（节选）　各级人民政府应当加强监测预警、通信、防火道路、水源、电力等森林防灭火基础设施建设和物资装备配备，建设防火隔离带和生态防火体系，强化森林防火和森林消防救援力量。
明确要求的主语或事项与履行记录
-/
def check_663cc1b16af1_12 : Rule :=
  ⟨"各级人民政府", .subject, "应当加强监测预警、通信、防火道路、水源、电力等森林防灭火基础设施建设和物资装备配备，建设防火隔离带和生态防火体系，强化森林防火和森林消防救援力量"⟩
theorem rule_663cc1b16af1_12 (e : Evidence) :
    review check_663cc1b16af1_12 e = .supports ↔ e.scope check_663cc1b16af1_12.lead = .yes ∧
      e.subject check_663cc1b16af1_12.lead = .yes ∧ frameMatches check_663cc1b16af1_12 e = .yes ∧ e.excepted = .no ∧
      found check_663cc1b16af1_12 e true = true ∧ found check_663cc1b16af1_12 e false = false :=
  support_iff check_663cc1b16af1_12 e
example : tests check_663cc1b16af1_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十七条（节选）　机动车定期安全技术检验后，公安机关交通管理部门对符合国家机动车安全技术标准的车辆，应当发给检验合格标志。
明确要求的办理场合与履行记录
-/
def check_b63be49b9f98_17 : Rule :=
  ⟨"机动车定期安全技术检验后，公安机关交通管理部门对符合国家机动车安全技术标准的车辆，", .event, "应当发给检验合格标志"⟩
theorem rule_b63be49b9f98_17 (e : Evidence) :
    review check_b63be49b9f98_17 e = .supports ↔ e.scope check_b63be49b9f98_17.lead = .yes ∧
      e.subject check_b63be49b9f98_17.lead = .yes ∧ frameMatches check_b63be49b9f98_17 e = .yes ∧ e.excepted = .no ∧
      found check_b63be49b9f98_17 e true = true ∧ found check_b63be49b9f98_17 e false = false :=
  support_iff check_b63be49b9f98_17 e
example : tests check_b63be49b9f98_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第四十三条（节选）　市规划和自然资源、住房城乡建设、农业农村等部门和涉农区人民政府应当结合洪涝和地质灾害工程治理、避险搬迁、农村危房改造等工作，因地制宜采取分类处置措施，及时消除农村房屋建筑安全隐患。
明确要求的主语或事项与履行记录
-/
def check_0358d2cfdd3e_43 : Rule :=
  ⟨"市规划和自然资源、住房城乡建设、农业农村等部门和涉农区人民政府", .subject, "应当结合洪涝和地质灾害工程治理、避险搬迁、农村危房改造等工作，因地制宜采取分类处置措施，及时消除农村房屋建筑安全隐患"⟩
theorem rule_0358d2cfdd3e_43 (e : Evidence) :
    review check_0358d2cfdd3e_43 e = .supports ↔ e.scope check_0358d2cfdd3e_43.lead = .yes ∧
      e.subject check_0358d2cfdd3e_43.lead = .yes ∧ frameMatches check_0358d2cfdd3e_43 e = .yes ∧ e.excepted = .no ∧
      found check_0358d2cfdd3e_43 e true = true ∧ found check_0358d2cfdd3e_43 e false = false :=
  support_iff check_0358d2cfdd3e_43 e
example : tests check_0358d2cfdd3e_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十一条（节选）　本市发生自然灾害、事故灾难、公共卫生事件、社会安全事件或者其他可能危及旅游者人身和财产安全的事件，旅游行政部门应当依照有关部门的通告，及时、准确地向旅游者和旅游经营者发布旅游安全警示信息。
明确要求的主语或事项与履行记录
-/
def check_4c578a87a59e_21 : Rule :=
  ⟨"本市发生自然灾害、事故灾难、公共卫生事件、社会安全事件或者其他可能危及旅游者人身和财产安全的事件，旅游行政部门", .subject, "应当依照有关部门的通告，及时、准确地向旅游者和旅游经营者发布旅游安全警示信息"⟩
theorem rule_4c578a87a59e_21 (e : Evidence) :
    review check_4c578a87a59e_21 e = .supports ↔ e.scope check_4c578a87a59e_21.lead = .yes ∧
      e.subject check_4c578a87a59e_21.lead = .yes ∧ frameMatches check_4c578a87a59e_21 e = .yes ∧ e.excepted = .no ∧
      found check_4c578a87a59e_21 e true = true ∧ found check_4c578a87a59e_21 e false = false :=
  support_iff check_4c578a87a59e_21 e
example : tests check_4c578a87a59e_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十八条（节选）　报刊、广播、电视、网站等新闻媒体应当开设消防安全宣传教育栏目，开展公益性消防安全宣传教育，免费刊播消防监管部门提供的消防公益广告，定期开展消防安全提示性宣传、火灾安全警示教育和自救互救知识普及活动。
明确要求的主语或事项与履行记录
-/
def check_e9ae54ac125c_58 : Rule :=
  ⟨"报刊、广播、电视、网站等新闻媒体", .subject, "应当开设消防安全宣传教育栏目，开展公益性消防安全宣传教育，免费刊播消防监管部门提供的消防公益广告，定期开展消防安全提示性宣传、火灾安全警示教育和自救互救知识普及活动"⟩
theorem rule_e9ae54ac125c_58 (e : Evidence) :
    review check_e9ae54ac125c_58 e = .supports ↔ e.scope check_e9ae54ac125c_58.lead = .yes ∧
      e.subject check_e9ae54ac125c_58.lead = .yes ∧ frameMatches check_e9ae54ac125c_58 e = .yes ∧ e.excepted = .no ∧
      found check_e9ae54ac125c_58 e true = true ∧ found check_e9ae54ac125c_58 e false = false :=
  support_iff check_e9ae54ac125c_58 e
example : tests check_e9ae54ac125c_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十三条（节选）　市民防灾教育馆、市消防监管部门确定开放的消防站等应当向社会免费开放，普及消防安全知识。
明确要求的主语或事项与履行记录
-/
def check_e9ae54ac125c_63 : Rule :=
  ⟨"市民防灾教育馆、市消防监管部门确定开放的消防站等", .subject, "应当向社会免费开放，普及消防安全知识"⟩
theorem rule_e9ae54ac125c_63 (e : Evidence) :
    review check_e9ae54ac125c_63 e = .supports ↔ e.scope check_e9ae54ac125c_63.lead = .yes ∧
      e.subject check_e9ae54ac125c_63.lead = .yes ∧ frameMatches check_e9ae54ac125c_63 e = .yes ∧ e.excepted = .no ∧
      found check_e9ae54ac125c_63 e true = true ∧ found check_e9ae54ac125c_63 e false = false :=
  support_iff check_e9ae54ac125c_63 e
example : tests check_e9ae54ac125c_63 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十八条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分。
明确要求的前件与履行记录
-/
def check_04091771d681_48 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分"⟩
theorem rule_04091771d681_48 (e : Evidence) :
    review check_04091771d681_48 e = .supports ↔ e.scope check_04091771d681_48.lead = .yes ∧
      e.subject check_04091771d681_48.lead = .yes ∧ frameMatches check_04091771d681_48 e = .yes ∧ e.excepted = .no ∧
      found check_04091771d681_48 e true = true ∧ found check_04091771d681_48 e false = false :=
  support_iff check_04091771d681_48 e
example : tests check_04091771d681_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十条（节选）　具有戒毒治疗资质的医疗机构应当按照有关规定与自愿戒毒人员或者其监护人签订协议；
明确要求的主语或事项与履行记录
-/
def check_ea0d759128f0_30 : Rule :=
  ⟨"具有戒毒治疗资质的医疗机构", .subject, "应当按照有关规定与自愿戒毒人员或者其监护人签订协议"⟩
theorem rule_ea0d759128f0_30 (e : Evidence) :
    review check_ea0d759128f0_30 e = .supports ↔ e.scope check_ea0d759128f0_30.lead = .yes ∧
      e.subject check_ea0d759128f0_30.lead = .yes ∧ frameMatches check_ea0d759128f0_30 e = .yes ∧ e.excepted = .no ∧
      found check_ea0d759128f0_30 e true = true ∧ found check_ea0d759128f0_30 e false = false :=
  support_iff check_ea0d759128f0_30 e
example : tests check_ea0d759128f0_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十二条（节选）　接受社区戒毒的，应当与当地街道办事处、乡镇人民政府签订社区戒毒协议。
明确要求的前件与履行记录
-/
def check_ea0d759128f0_32 : Rule :=
  ⟨"接受社区戒毒的，", .condition, "应当与当地街道办事处、乡镇人民政府签订社区戒毒协议"⟩
theorem rule_ea0d759128f0_32 (e : Evidence) :
    review check_ea0d759128f0_32 e = .supports ↔ e.scope check_ea0d759128f0_32.lead = .yes ∧
      e.subject check_ea0d759128f0_32.lead = .yes ∧ frameMatches check_ea0d759128f0_32 e = .yes ∧ e.excepted = .no ∧
      found check_ea0d759128f0_32 e true = true ∧ found check_ea0d759128f0_32 e false = false :=
  support_iff check_ea0d759128f0_32 e
example : tests check_ea0d759128f0_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十条（节选）　科普工作者在参加相应系列的专业技术职称评审时，其所完成的科普方面的作品和直接参与指导的科普竞赛成绩以及获得的科普奖励，应当作为晋升专业技术职称的依据之一。
明确要求的办理场合与履行记录
-/
def check_d02355c26278_30 : Rule :=
  ⟨"科普工作者在参加相应系列的专业技术职称评审时，其所完成的科普方面的作品和直接参与指导的科普竞赛成绩以及获得的科普奖励，", .event, "应当作为晋升专业技术职称的依据之一"⟩
theorem rule_d02355c26278_30 (e : Evidence) :
    review check_d02355c26278_30 e = .supports ↔ e.scope check_d02355c26278_30.lead = .yes ∧
      e.subject check_d02355c26278_30.lead = .yes ∧ frameMatches check_d02355c26278_30 e = .yes ∧ e.excepted = .no ∧
      found check_d02355c26278_30 e true = true ∧ found check_d02355c26278_30 e false = false :=
  support_iff check_d02355c26278_30 e
example : tests check_d02355c26278_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十四条（节选）　精神疾病的诊断、治疗机构应当取得卫生行政部门核发的《医疗机构执业许可证》，具备与开展精神疾病诊断和治疗相适应的设备、设施以及专业技术人员，建立健全管理制度。
明确要求的主语或事项与履行记录
-/
def check_20a816d10e6c_24 : Rule :=
  ⟨"精神疾病的诊断、治疗机构", .subject, "应当取得卫生行政部门核发的《医疗机构执业许可证》，具备与开展精神疾病诊断和治疗相适应的设备、设施以及专业技术人员，建立健全管理制度"⟩
theorem rule_20a816d10e6c_24 (e : Evidence) :
    review check_20a816d10e6c_24 e = .supports ↔ e.scope check_20a816d10e6c_24.lead = .yes ∧
      e.subject check_20a816d10e6c_24.lead = .yes ∧ frameMatches check_20a816d10e6c_24 e = .yes ∧ e.excepted = .no ∧
      found check_20a816d10e6c_24 e true = true ∧ found check_20a816d10e6c_24 e false = false :=
  support_iff check_20a816d10e6c_24 e
example : tests check_20a816d10e6c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十六条（节选）　从事精神疾病诊断、治疗的人员应当具有医师执业证书；
明确要求的主语或事项与履行记录
-/
def check_20a816d10e6c_26 : Rule :=
  ⟨"从事精神疾病诊断、治疗的人员", .subject, "应当具有医师执业证书"⟩
theorem rule_20a816d10e6c_26 (e : Evidence) :
    review check_20a816d10e6c_26 e = .supports ↔ e.scope check_20a816d10e6c_26.lead = .yes ∧
      e.subject check_20a816d10e6c_26.lead = .yes ∧ frameMatches check_20a816d10e6c_26 e = .yes ∧ e.excepted = .no ∧
      found check_20a816d10e6c_26 e true = true ∧ found check_20a816d10e6c_26 e false = false :=
  support_iff check_20a816d10e6c_26 e
example : tests check_20a816d10e6c_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十六条（节选）　在有突发事件或者其他公共安全应急、重大活动保障需要的情况下，全市院前医疗急救机构、院内医疗急救机构、红十字会所属应急救援队伍及其他社会医疗救援力量参与医疗救援保障工作，应当接受政府的统一指挥调度。
明确要求的主语或事项与履行记录
-/
def check_07bdbb0617bb_16 : Rule :=
  ⟨"在有突发事件或者其他公共安全应急、重大活动保障需要的情况下，全市院前医疗急救机构、院内医疗急救机构、红十字会所属应急救援队伍及其他社会医疗救援力量参与医疗救援保障工作，", .subject, "应当接受政府的统一指挥调度"⟩
theorem rule_07bdbb0617bb_16 (e : Evidence) :
    review check_07bdbb0617bb_16 e = .supports ↔ e.scope check_07bdbb0617bb_16.lead = .yes ∧
      e.subject check_07bdbb0617bb_16.lead = .yes ∧ frameMatches check_07bdbb0617bb_16 e = .yes ∧ e.excepted = .no ∧
      found check_07bdbb0617bb_16 e true = true ∧ found check_07bdbb0617bb_16 e false = false :=
  support_iff check_07bdbb0617bb_16 e
example : tests check_07bdbb0617bb_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第二十四条（节选）　确因特殊情况需要转院治疗的，应当由首诊医生判断转运安全性，并联系接收医院，在保证患者安全的前提下转运至其他院内医疗急救机构；
明确要求的前件与履行记录
-/
def check_07bdbb0617bb_24 : Rule :=
  ⟨"确因特殊情况需要转院治疗的，", .condition, "应当由首诊医生判断转运安全性，并联系接收医院，在保证患者安全的前提下转运至其他院内医疗急救机构"⟩
theorem rule_07bdbb0617bb_24 (e : Evidence) :
    review check_07bdbb0617bb_24 e = .supports ↔ e.scope check_07bdbb0617bb_24.lead = .yes ∧
      e.subject check_07bdbb0617bb_24.lead = .yes ∧ frameMatches check_07bdbb0617bb_24 e = .yes ∧ e.excepted = .no ∧
      found check_07bdbb0617bb_24 e true = true ∧ found check_07bdbb0617bb_24 e false = false :=
  support_iff check_07bdbb0617bb_24 e
example : tests check_07bdbb0617bb_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十条（节选）　每辆院前救护车应当配齐包括驾驶员、医师、护士、担架员等急救人员，具备为有需要的患者提供搬抬服务的能力。
明确要求的主语或事项与履行记录
-/
def check_07bdbb0617bb_30 : Rule :=
  ⟨"每辆院前救护车", .subject, "应当配齐包括驾驶员、医师、护士、担架员等急救人员，具备为有需要的患者提供搬抬服务的能力"⟩
theorem rule_07bdbb0617bb_30 (e : Evidence) :
    review check_07bdbb0617bb_30 e = .supports ↔ e.scope check_07bdbb0617bb_30.lead = .yes ∧
      e.subject check_07bdbb0617bb_30.lead = .yes ∧ frameMatches check_07bdbb0617bb_30 e = .yes ∧ e.excepted = .no ∧
      found check_07bdbb0617bb_30 e true = true ∧ found check_07bdbb0617bb_30 e false = false :=
  support_iff check_07bdbb0617bb_30 e
example : tests check_07bdbb0617bb_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十二条（节选）　中医类别医师应当按照其执业范围从事院前医疗急救服务工作。
明确要求的主语或事项与履行记录
-/
def check_07bdbb0617bb_32 : Rule :=
  ⟨"中医类别医师", .subject, "应当按照其执业范围从事院前医疗急救服务工作"⟩
theorem rule_07bdbb0617bb_32 (e : Evidence) :
    review check_07bdbb0617bb_32 e = .supports ↔ e.scope check_07bdbb0617bb_32.lead = .yes ∧
      e.subject check_07bdbb0617bb_32.lead = .yes ∧ frameMatches check_07bdbb0617bb_32 e = .yes ∧ e.excepted = .no ∧
      found check_07bdbb0617bb_32 e true = true ∧ found check_07bdbb0617bb_32 e false = false :=
  support_iff check_07bdbb0617bb_32 e
example : tests check_07bdbb0617bb_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十八条（节选）　机动车驾驶人在行驶中遇有执行院前医疗急救任务的院前救护车，应当采取停车、减速等方式主动避让；
明确要求的主语或事项与履行记录
-/
def check_07bdbb0617bb_38 : Rule :=
  ⟨"机动车驾驶人在行驶中遇有执行院前医疗急救任务的院前救护车，", .subject, "应当采取停车、减速等方式主动避让"⟩
theorem rule_07bdbb0617bb_38 (e : Evidence) :
    review check_07bdbb0617bb_38 e = .supports ↔ e.scope check_07bdbb0617bb_38.lead = .yes ∧
      e.subject check_07bdbb0617bb_38.lead = .yes ∧ frameMatches check_07bdbb0617bb_38 e = .yes ∧ e.excepted = .no ∧
      found check_07bdbb0617bb_38 e true = true ∧ found check_07bdbb0617bb_38 e false = false :=
  support_iff check_07bdbb0617bb_38 e
example : tests check_07bdbb0617bb_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第五十条（节选）　大型群众性活动承办者应当将医疗急救服务保障内容纳入突发事件应急预案，为参加者提供必要的医疗急救服务保障。
明确要求的主语或事项与履行记录
-/
def check_07bdbb0617bb_50 : Rule :=
  ⟨"大型群众性活动承办者", .subject, "应当将医疗急救服务保障内容纳入突发事件应急预案，为参加者提供必要的医疗急救服务保障"⟩
theorem rule_07bdbb0617bb_50 (e : Evidence) :
    review check_07bdbb0617bb_50 e = .supports ↔ e.scope check_07bdbb0617bb_50.lead = .yes ∧
      e.subject check_07bdbb0617bb_50.lead = .yes ∧ frameMatches check_07bdbb0617bb_50 e = .yes ∧ e.excepted = .no ∧
      found check_07bdbb0617bb_50 e true = true ∧ found check_07bdbb0617bb_50 e false = false :=
  support_iff check_07bdbb0617bb_50 e
example : tests check_07bdbb0617bb_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
