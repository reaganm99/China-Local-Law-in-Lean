import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十八条（节选）　医疗机构对中药饮片进行再加工的具体规范由市中医药主管部门制定。
事项与原文指定办理方
-/
def check_45fd5cbb52ca_28 : Rule :=
  ⟨"医疗机构对中药饮片进行再加工的具体规范", "由市中医药主管部门制定", .assignment⟩
theorem rule_45fd5cbb52ca_28 (e : Evidence) :
    applyRule check_45fd5cbb52ca_28 e = result check_45fd5cbb52ca_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45fd5cbb52ca_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45fd5cbb52ca_28.response = .yes :=
  triggered_iff check_45fd5cbb52ca_28 e
example : tests check_45fd5cbb52ca_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十六条（节选）　农村居民由农村集体经济组织给予照顾。
事项与原文指定办理方
-/
def check_5640cfd8d364_36 : Rule :=
  ⟨"农村居民", "由农村集体经济组织给予照顾", .assignment⟩
theorem rule_5640cfd8d364_36 (e : Evidence) :
    applyRule check_5640cfd8d364_36 e = result check_5640cfd8d364_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5640cfd8d364_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5640cfd8d364_36.response = .yes :=
  triggered_iff check_5640cfd8d364_36 e
example : tests check_5640cfd8d364_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十条（节选）　本市对在保密工作中做出显著成绩的单位或者个人给予表彰、奖励，具体办法由市人力资源和社会保障部门会同市保密行政管理部门制定。
事项与原文指定办理方
-/
def check_b82d056c48b1_10 : Rule :=
  ⟨"本市对在保密工作中做出显著成绩的单位或者个人给予表彰、奖励，具体办法", "由市人力资源和社会保障部门会同市保密行政管理部门制定", .assignment⟩
theorem rule_b82d056c48b1_10 (e : Evidence) :
    applyRule check_b82d056c48b1_10 e = result check_b82d056c48b1_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b82d056c48b1_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b82d056c48b1_10.response = .yes :=
  triggered_iff check_b82d056c48b1_10 e
example : tests check_b82d056c48b1_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第五十八条（节选）　本条例规定的行政处罚，由城市管理综合执法部门按照市人民政府授权的范围依法实施。
事项与原文指定办理方
-/
def check_ddf273c16e37_58 : Rule :=
  ⟨"本条例规定的行政处罚，", "由城市管理综合执法部门按照市人民政府授权的范围依法实施", .assignment⟩
theorem rule_ddf273c16e37_58 (e : Evidence) :
    applyRule check_ddf273c16e37_58 e = result check_ddf273c16e37_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ddf273c16e37_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ddf273c16e37_58.response = .yes :=
  triggered_iff check_ddf273c16e37_58 e
example : tests check_ddf273c16e37_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十五条（节选）　出租汽车经营者因管理不善，本单位出租汽车驾驶员、乘务员、调度员违法行为严重、服务质量低劣，由交通行政主管部门对出租汽车经营者处以3000元至3万元罚款，并可责令停业整顿5天至15天。
事项与原文指定办理方
-/
def check_c78ade3f8e20_35 : Rule :=
  ⟨"出租汽车经营者因管理不善，本单位出租汽车驾驶员、乘务员、调度员违法行为严重、服务质量低劣，", "由交通行政主管部门对出租汽车经营者处以3000元至3万元罚款，并可责令停业整顿5天至15天", .assignment⟩
theorem rule_c78ade3f8e20_35 (e : Evidence) :
    applyRule check_c78ade3f8e20_35 e = result check_c78ade3f8e20_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c78ade3f8e20_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c78ade3f8e20_35.response = .yes :=
  triggered_iff check_c78ade3f8e20_35 e
example : tests check_c78ade3f8e20_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三条（节选）　区、乡、民族乡、镇人民代表大会代表，由选民直接选举产生，每届任期五年。
事项与原文指定办理方
-/
def check_ca5e1d356da0_3 : Rule :=
  ⟨"区、乡、民族乡、镇人民代表大会代表，", "由选民直接选举产生，每届任期五年", .assignment⟩
theorem rule_ca5e1d356da0_3 (e : Evidence) :
    applyRule check_ca5e1d356da0_3 e = result check_ca5e1d356da0_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5e1d356da0_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5e1d356da0_3.response = .yes :=
  triggered_iff check_ca5e1d356da0_3 e
example : tests check_ca5e1d356da0_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十七条（节选）　本条例规定的行政处罚，分别由民政、人力资源和社会保障、交通、水务、农业农村、文化和旅游、卫生健康、市场监督管理等部门及城市管理综合执法机构，按照市人民政府确定的执法分工实施。
事项与原文指定办理方
-/
def check_490acade2619_27 : Rule :=
  ⟨"本条例规定的行政处罚，分别", "由民政、人力资源和社会保障、交通、水务、农业农村、文化和旅游、卫生健康、市场监督管理等部门及城市管理综合执法机构，按照市人民政府确定的执法分工实施", .assignment⟩
theorem rule_490acade2619_27 (e : Evidence) :
    applyRule check_490acade2619_27 e = result check_490acade2619_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_490acade2619_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_490acade2619_27.response = .yes :=
  triggered_iff check_490acade2619_27 e
example : tests check_490acade2619_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第六十三条（节选）　本条例规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
事项与原文指定办理方
-/
def check_714a6aeecc12_63 : Rule :=
  ⟨"本条例规定的行政处罚，", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定", .assignment⟩
theorem rule_714a6aeecc12_63 (e : Evidence) :
    applyRule check_714a6aeecc12_63 e = result check_714a6aeecc12_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_714a6aeecc12_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_714a6aeecc12_63.response = .yes :=
  triggered_iff check_714a6aeecc12_63 e
example : tests check_714a6aeecc12_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第十九条（节选）　指定通道的确定和调整，由市农业农村部门报市人民政府批准后向社会公布。
事项与原文指定办理方
-/
def check_d211d8a36e15_19 : Rule :=
  ⟨"指定通道的确定和调整，", "由市农业农村部门报市人民政府批准后向社会公布", .assignment⟩
theorem rule_d211d8a36e15_19 (e : Evidence) :
    applyRule check_d211d8a36e15_19 e = result check_d211d8a36e15_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d211d8a36e15_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d211d8a36e15_19.response = .yes :=
  triggered_iff check_d211d8a36e15_19 e
example : tests check_d211d8a36e15_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十一条（节选）　本市实施免费婚前医学检查，检查费用由区人民政府给予保障。
事项与原文指定办理方
-/
def check_2d953da17fac_31 : Rule :=
  ⟨"本市实施免费婚前医学检查，检查费用", "由区人民政府给予保障", .assignment⟩
theorem rule_2d953da17fac_31 (e : Evidence) :
    applyRule check_2d953da17fac_31 e = result check_2d953da17fac_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d953da17fac_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d953da17fac_31.response = .yes :=
  triggered_iff check_2d953da17fac_31 e
example : tests check_2d953da17fac_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十八条（节选）　快递、外卖等行业使用车辆的管理办法由市商务、邮政、交通、公安机关交通管理等行政部门根据行业发展特点和发展需求制定，并报市人民政府批准。
事项与原文指定办理方
-/
def check_b63be49b9f98_78 : Rule :=
  ⟨"快递、外卖等行业使用车辆的管理办法", "由市商务、邮政、交通、公安机关交通管理等行政部门根据行业发展特点和发展需求制定，并报市人民政府批准", .assignment⟩
theorem rule_b63be49b9f98_78 (e : Evidence) :
    applyRule check_b63be49b9f98_78 e = result check_b63be49b9f98_78.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b63be49b9f98_78.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b63be49b9f98_78.response = .yes :=
  triggered_iff check_b63be49b9f98_78 e
example : tests check_b63be49b9f98_78 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十条（节选）　兵役登记工作在市人民政府征兵办公室的指导下，由区、县兵役机关组织实施。
事项与原文指定办理方
-/
def check_c8e0383d6045_10 : Rule :=
  ⟨"兵役登记工作在市人民政府征兵办公室的指导下，", "由区、县兵役机关组织实施", .assignment⟩
theorem rule_c8e0383d6045_10 (e : Evidence) :
    applyRule check_c8e0383d6045_10 e = result check_c8e0383d6045_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8e0383d6045_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8e0383d6045_10.response = .yes :=
  triggered_iff check_c8e0383d6045_10 e
example : tests check_c8e0383d6045_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第四十二条（节选）　对没有完成征兵任务的区、县人民政府，由市人民政府给予通报批评，并对区、县人民政府的行政负责人给予行政处分；
事项与原文指定办理方
-/
def check_c8e0383d6045_42 : Rule :=
  ⟨"对没有完成征兵任务的区、县人民政府，", "由市人民政府给予通报批评，并对区、县人民政府的行政负责人给予行政处分", .assignment⟩
theorem rule_c8e0383d6045_42 (e : Evidence) :
    applyRule check_c8e0383d6045_42 e = result check_c8e0383d6045_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8e0383d6045_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8e0383d6045_42.response = .yes :=
  triggered_iff check_c8e0383d6045_42 e
example : tests check_c8e0383d6045_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十八条（节选）　任何组织和个人以志愿服务名义从事非法、营利、违背社会公德及与志愿服务无关的活动，由民政、市场监督管理、公安等部门依法查处。
事项与原文指定办理方
-/
def check_1c2eccfbe339_48 : Rule :=
  ⟨"任何组织和个人以志愿服务名义从事非法、营利、违背社会公德及与志愿服务无关的活动，", "由民政、市场监督管理、公安等部门依法查处", .assignment⟩
theorem rule_1c2eccfbe339_48 (e : Evidence) :
    applyRule check_1c2eccfbe339_48 e = result check_1c2eccfbe339_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c2eccfbe339_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c2eccfbe339_48.response = .yes :=
  triggered_iff check_1c2eccfbe339_48 e
example : tests check_1c2eccfbe339_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十七条（节选）　本章规定的行政处罚，由市人民政府规定的有关行政监督部门决定。
事项与原文指定办理方
-/
def check_2acedd4bc502_47 : Rule :=
  ⟨"本章规定的行政处罚，", "由市人民政府规定的有关行政监督部门决定", .assignment⟩
theorem rule_2acedd4bc502_47 (e : Evidence) :
    applyRule check_2acedd4bc502_47 e = result check_2acedd4bc502_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2acedd4bc502_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2acedd4bc502_47.response = .yes :=
  triggered_iff check_2acedd4bc502_47 e
example : tests check_2acedd4bc502_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第九条（节选）　因从事非法客运经营被没收的车辆和物品，由没收车辆或者物品的执法部门依据国家和本市对罚没物品的处理规定依法处置。
事项与原文指定办理方
-/
def check_55e51e2ce587_9 : Rule :=
  ⟨"因从事非法客运经营被没收的车辆和物品，", "由没收车辆或者物品的执法部门依据国家和本市对罚没物品的处理规定依法处置", .assignment⟩
theorem rule_55e51e2ce587_9 (e : Evidence) :
    applyRule check_55e51e2ce587_9 e = result check_55e51e2ce587_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55e51e2ce587_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55e51e2ce587_9.response = .yes :=
  triggered_iff check_55e51e2ce587_9 e
example : tests check_55e51e2ce587_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第五十四条（节选）　尚不够刑事处罚的，对负有直接责任的主管人员和其他直接责任人员，由上级部门依法给予行政处分。
事项与原文指定办理方
-/
def check_c48ba73bd3a9_54 : Rule :=
  ⟨"尚不够刑事处罚的，对负有直接责任的主管人员和其他直接责任人员，", "由上级部门依法给予行政处分", .assignment⟩
theorem rule_c48ba73bd3a9_54 (e : Evidence) :
    applyRule check_c48ba73bd3a9_54 e = result check_c48ba73bd3a9_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c48ba73bd3a9_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c48ba73bd3a9_54.response = .yes :=
  triggered_iff check_c48ba73bd3a9_54 e
example : tests check_c48ba73bd3a9_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十七条（节选）　单位专职消防队、志愿消防队参加扑救本单位以外的火灾所损耗的燃料、灭火剂和器材、装备等，由火灾发生地的区人民政府给予补偿。
事项与原文指定办理方
-/
def check_e9ae54ac125c_77 : Rule :=
  ⟨"单位专职消防队、志愿消防队参加扑救本单位以外的火灾所损耗的燃料、灭火剂和器材、装备等，", "由火灾发生地的区人民政府给予补偿", .assignment⟩
theorem rule_e9ae54ac125c_77 (e : Evidence) :
    applyRule check_e9ae54ac125c_77 e = result check_e9ae54ac125c_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9ae54ac125c_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9ae54ac125c_77.response = .yes :=
  triggered_iff check_e9ae54ac125c_77 e
example : tests check_e9ae54ac125c_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第三十五条（节选）　具体标准和规范由市卫生健康部门根据国家标准和本市实际情况制定。
事项与原文指定办理方
-/
def check_04091771d681_35 : Rule :=
  ⟨"具体标准和规范", "由市卫生健康部门根据国家标准和本市实际情况制定", .assignment⟩
theorem rule_04091771d681_35 (e : Evidence) :
    applyRule check_04091771d681_35 e = result check_04091771d681_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_04091771d681_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_04091771d681_35.response = .yes :=
  triggered_iff check_04091771d681_35 e
example : tests check_04091771d681_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第五条（节选）　日常工作由市、区禁毒委员会办公室承担。
事项与原文指定办理方
-/
def check_ea0d759128f0_5 : Rule :=
  ⟨"日常工作", "由市、区禁毒委员会办公室承担", .assignment⟩
theorem rule_ea0d759128f0_5 (e : Evidence) :
    applyRule check_ea0d759128f0_5 e = result check_ea0d759128f0_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea0d759128f0_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea0d759128f0_5.response = .yes :=
  triggered_iff check_ea0d759128f0_5 e
example : tests check_ea0d759128f0_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第十二条（节选）　协商代表履行职责的期限由被代表方确定。
事项与原文指定办理方
-/
def check_6c4a53bd9021_12 : Rule :=
  ⟨"协商代表履行职责的期限", "由被代表方确定", .assignment⟩
theorem rule_6c4a53bd9021_12 (e : Evidence) :
    applyRule check_6c4a53bd9021_12 e = result check_6c4a53bd9021_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c4a53bd9021_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c4a53bd9021_12.response = .yes :=
  triggered_iff check_6c4a53bd9021_12 e
example : tests check_6c4a53bd9021_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第三十四条（节选）　集体协商会议由双方首席代表轮流主持。
事项与原文指定办理方
-/
def check_6c4a53bd9021_34 : Rule :=
  ⟨"集体协商会议", "由双方首席代表轮流主持", .assignment⟩
theorem rule_6c4a53bd9021_34 (e : Evidence) :
    applyRule check_6c4a53bd9021_34 e = result check_6c4a53bd9021_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c4a53bd9021_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c4a53bd9021_34.response = .yes :=
  triggered_iff check_6c4a53bd9021_34 e
example : tests check_6c4a53bd9021_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
