import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十条（节选）　国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当及时将调整方案提请常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_84590a6880d3_40 : Rule :=
  ⟨"国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当及时将调整方案提请常务委员会审查和批准", .duty⟩
theorem rule_84590a6880d3_40 (e : Evidence) :
    applyRule check_84590a6880d3_40 e = result check_84590a6880d3_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84590a6880d3_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84590a6880d3_40.response = .yes :=
  triggered_iff check_84590a6880d3_40 e
example : tests check_84590a6880d3_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十一条（节选）　华侨依法取得房屋等建筑物、构筑物所有权，耕地、林地、草地等土地承包经营权，以及建设用地使用权、宅基地使用权的，不动产登记机构应当依法为其办理不动产登记，颁发不动产权属证书或者登记证明。
按条内指引核对完整前件与应办分支
-/
def check_e4b29cf23f13_11 : Rule :=
  ⟨"华侨依法取得房屋等建筑物、构筑物所有权，耕地、林地、草地等土地承包经营权，以及建设用地使用权、宅基地使用权的", "不动产登记机构应当依法为其办理不动产登记，颁发不动产权属证书或者登记证明", .duty⟩
theorem rule_e4b29cf23f13_11 (e : Evidence) :
    applyRule check_e4b29cf23f13_11 e = result check_e4b29cf23f13_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4b29cf23f13_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4b29cf23f13_11.response = .yes :=
  triggered_iff check_e4b29cf23f13_11 e
example : tests check_e4b29cf23f13_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十五条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_1baae04b3e56_55 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_1baae04b3e56_55 (e : Evidence) :
    applyRule check_1baae04b3e56_55 e = result check_1baae04b3e56_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1baae04b3e56_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1baae04b3e56_55.response = .yes :=
  triggered_iff check_1baae04b3e56_55 e
example : tests check_1baae04b3e56_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第四十二条（节选）　司法鉴定人在人民法院指定日期出庭发生的交通费、住宿费、生活费和误工补贴，按照国家有关规定应当由当事人承担的，由人民法院代为收取并支付给司法鉴定机构。
按条内指引核对完整前件与指定办理分支
-/
def check_8d9affa2c75a_42 : Rule :=
  ⟨"司法鉴定人在人民法院指定日期出庭发生的交通费、住宿费、生活费和误工补贴，按照国家有关规定应当由当事人承担的", "由人民法院代为收取并支付给司法鉴定机构", .assignment⟩
theorem rule_8d9affa2c75a_42 (e : Evidence) :
    applyRule check_8d9affa2c75a_42 e = result check_8d9affa2c75a_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9affa2c75a_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9affa2c75a_42.response = .yes :=
  triggered_iff check_8d9affa2c75a_42 e
example : tests check_8d9affa2c75a_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十二条（节选）　拟任命人员在人大常委会会议上未获通过的，根据工作需要和任职条件，可以再提请人大常委会另一次会议任命，仍未获通过的，不得再提名为同一职务的人选。
按条内指引核对完整前件与禁止分支
-/
def check_6d0701d9bc1f_42 : Rule :=
  ⟨"拟任命人员在人大常委会会议上未获通过的，根据工作需要和任职条件，可以再提请人大常委会另一次会议任命，仍未获通过的", "不得再提名为同一职务的人选", .ban⟩
theorem rule_6d0701d9bc1f_42 (e : Evidence) :
    applyRule check_6d0701d9bc1f_42 e = result check_6d0701d9bc1f_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d0701d9bc1f_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d0701d9bc1f_42.response = .yes :=
  triggered_iff check_6d0701d9bc1f_42 e
example : tests check_6d0701d9bc1f_42 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第三十八条（节选）　有前款用水行为的，由供水单位按照取水管道口径常用流量和实际用水时间计算取水量。
按条内指引核对完整前件与指定办理分支
-/
def check_8d89cff50cae_38 : Rule :=
  ⟨"有前款用水行为的", "由供水单位按照取水管道口径常用流量和实际用水时间计算取水量", .assignment⟩
theorem rule_8d89cff50cae_38 (e : Evidence) :
    applyRule check_8d89cff50cae_38 e = result check_8d89cff50cae_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d89cff50cae_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d89cff50cae_38.response = .yes :=
  triggered_iff check_8d89cff50cae_38 e
example : tests check_8d89cff50cae_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三十四条（节选）　市场监督管理部门在产品质量监督检查中重复检查、违法索取样品或者收取检验费的，以及对举报投诉的问题不予处理的，由其主管机关或者监察机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_eb8144c73feb_34 : Rule :=
  ⟨"市场监督管理部门在产品质量监督检查中重复检查、违法索取样品或者收取检验费的，以及对举报投诉的问题不予处理的", "由其主管机关或者监察机关责令改正", .assignment⟩
theorem rule_eb8144c73feb_34 (e : Evidence) :
    applyRule check_eb8144c73feb_34 e = result check_eb8144c73feb_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb8144c73feb_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb8144c73feb_34.response = .yes :=
  triggered_iff check_eb8144c73feb_34 e
example : tests check_eb8144c73feb_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十六条（节选）　在河道、水库等水工程管理范围内确需进行下列活动的，应当经有管辖权的水行政主管部门审批或者审核同意；
按条内指引核对完整前件与应办分支
-/
def check_516d8b90dda1_26 : Rule :=
  ⟨"在河道、水库等水工程管理范围内确需进行下列活动的", "应当经有管辖权的水行政主管部门审批或者审核同意", .duty⟩
theorem rule_516d8b90dda1_26 (e : Evidence) :
    applyRule check_516d8b90dda1_26 e = result check_516d8b90dda1_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_516d8b90dda1_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_516d8b90dda1_26.response = .yes :=
  triggered_iff check_516d8b90dda1_26 e
example : tests check_516d8b90dda1_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第十条（节选）　矿山企业应当对矿山作业场所空气中有毒有害物质浓度和含氧量、通风量进行定期检测，不符合国家标准或行业标准的，必须及时采取改进措施。
按条内指引核对完整前件与应办分支
-/
def check_1b9e4bea41df_10 : Rule :=
  ⟨"矿山企业应当对矿山作业场所空气中有毒有害物质浓度和含氧量、通风量进行定期检测，不符合国家标准或行业标准的", "必须及时采取改进措施", .duty⟩
theorem rule_1b9e4bea41df_10 (e : Evidence) :
    applyRule check_1b9e4bea41df_10 e = result check_1b9e4bea41df_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b9e4bea41df_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b9e4bea41df_10.response = .yes :=
  triggered_iff check_1b9e4bea41df_10 e
example : tests check_1b9e4bea41df_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十三条（节选）　对受伤人员是否应当出院存在争议的，可以由卫生主管部门及医院、公安机关交通管理部门派员联合认定，必要时，可以委托法医鉴定。
按条内指引核对完整前件与可选分支
-/
def check_c95c89e21102_43 : Rule :=
  ⟨"对受伤人员是否应当出院存在争议的，可以由卫生主管部门及医院、公安机关交通管理部门派员联合认定，必要时", "可以委托法医鉴定", .option⟩
theorem rule_c95c89e21102_43 (e : Evidence) :
    applyRule check_c95c89e21102_43 e = result check_c95c89e21102_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c95c89e21102_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c95c89e21102_43.response = .yes :=
  triggered_iff check_c95c89e21102_43 e
example : tests check_c95c89e21102_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第八十条（节选）　应当设置或者应当及时变更交通信号灯、交通标志、标线而没有设置或者没有及时变更，或者交通信号灯、交通标志、标线设置错误，致使通行的人员、车辆及其他财产遭受损失的，负有相关职责的单位应当依法承担赔偿责任。
按条内指引核对完整前件与应办分支
-/
def check_c95c89e21102_80 : Rule :=
  ⟨"应当设置或者应当及时变更交通信号灯、交通标志、标线而没有设置或者没有及时变更，或者交通信号灯、交通标志、标线设置错误，致使通行的人员、车辆及其他财产遭受损失的", "负有相关职责的单位应当依法承担赔偿责任", .duty⟩
theorem rule_c95c89e21102_80 (e : Evidence) :
    applyRule check_c95c89e21102_80 e = result check_c95c89e21102_80.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c95c89e21102_80.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c95c89e21102_80.response = .yes :=
  triggered_iff check_c95c89e21102_80 e
example : tests check_c95c89e21102_80 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第八十一条（节选）　或者以罚款数额作为考核交通警察绩效标准的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评，并对负有责任的主管人员和其他直接责任人员，依法给予行政处分。
按条内指引核对完整前件与指定办理分支
-/
def check_c95c89e21102_81 : Rule :=
  ⟨"或者以罚款数额作为考核交通警察绩效标准的", "由本级人民政府或者上级人民政府有关部门责令改正，通报批评，并对负有责任的主管人员和其他直接责任人员，依法给予行政处分", .assignment⟩
theorem rule_c95c89e21102_81 (e : Evidence) :
    applyRule check_c95c89e21102_81 e = result check_c95c89e21102_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c95c89e21102_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c95c89e21102_81.response = .yes :=
  triggered_iff check_c95c89e21102_81 e
example : tests check_c95c89e21102_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第七十九条（节选）　违反《中华人民共和国生态环境法典》以及本条例规定排放水污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
按条内指引核对完整前件与可选分支
-/
def check_11584eabb1f8_79 : Rule :=
  ⟨"违反《中华人民共和国生态环境法典》以及本条例规定排放水污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的", "可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .option⟩
theorem rule_11584eabb1f8_79 (e : Evidence) :
    applyRule check_11584eabb1f8_79 e = result check_11584eabb1f8_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11584eabb1f8_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11584eabb1f8_79.response = .yes :=
  triggered_iff check_11584eabb1f8_79 e
example : tests check_11584eabb1f8_79 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第三十七条（节选）　违反本条例规定，未按照规定参加测绘资质证书年度检验或者年度检验不合格的，未经测绘行政主管部门审核同意，采用基础地理信息数据建立与地理信息有关的其他系统的，由发证机关给予警告，责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_ee0d4604dfa3_37 : Rule :=
  ⟨"违反本条例规定，未按照规定参加测绘资质证书年度检验或者年度检验不合格的，未经测绘行政主管部门审核同意，采用基础地理信息数据建立与地理信息有关的其他系统的", "由发证机关给予警告，责令改正", .assignment⟩
theorem rule_ee0d4604dfa3_37 (e : Evidence) :
    applyRule check_ee0d4604dfa3_37 e = result check_ee0d4604dfa3_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee0d4604dfa3_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee0d4604dfa3_37.response = .yes :=
  triggered_iff check_ee0d4604dfa3_37 e
example : tests check_ee0d4604dfa3_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十六条（节选）　应当审定的农作物品种未经审定的，不得发布广告、推广、销售。
按条内指引核对完整前件与禁止分支
-/
def check_359a14a5b043_26 : Rule :=
  ⟨"应当审定的农作物品种未经审定的", "不得发布广告、推广、销售", .ban⟩
theorem rule_359a14a5b043_26 (e : Evidence) :
    applyRule check_359a14a5b043_26 e = result check_359a14a5b043_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_359a14a5b043_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_359a14a5b043_26.response = .yes :=
  triggered_iff check_359a14a5b043_26 e
example : tests check_359a14a5b043_26 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十二条（节选）　由于不可抗力原因，为生产需要必须使用低于国家或者地方规定标准的农作物种子的，应当向用种地县级以上人民政府农业农村主管部门提出申请，并经同级人民政府批准。
按条内指引核对完整前件与应办分支
-/
def check_359a14a5b043_42 : Rule :=
  ⟨"由于不可抗力原因，为生产需要必须使用低于国家或者地方规定标准的农作物种子的", "应当向用种地县级以上人民政府农业农村主管部门提出申请，并经同级人民政府批准", .duty⟩
theorem rule_359a14a5b043_42 (e : Evidence) :
    applyRule check_359a14a5b043_42 e = result check_359a14a5b043_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_359a14a5b043_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_359a14a5b043_42.response = .yes :=
  triggered_iff check_359a14a5b043_42 e
example : tests check_359a14a5b043_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十二条（节选）　法律、行政法规对从事前款活动另有规定的，按照有关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_de1fa597a792_22 : Rule :=
  ⟨"法律、行政法规对从事前款活动另有规定的", "按照有关规定执行", .referral⟩
theorem rule_de1fa597a792_22 (e : Evidence) :
    applyRule check_de1fa597a792_22 e = result check_de1fa597a792_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1fa597a792_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1fa597a792_22.response = .yes :=
  triggered_iff check_de1fa597a792_22 e
example : tests check_de1fa597a792_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十八条（节选）　在高速公路行车道、桥梁、匝道上和隧道内不得检修车辆，因突发故障临时检修的，应当将车辆移入紧急停车带，并对高速公路及其附属设施采取保护措施。
按条内指引核对完整前件与应办分支
-/
def check_b3ba3e7c2f82_38 : Rule :=
  ⟨"在高速公路行车道、桥梁、匝道上和隧道内不得检修车辆，因突发故障临时检修的", "应当将车辆移入紧急停车带，并对高速公路及其附属设施采取保护措施", .duty⟩
theorem rule_b3ba3e7c2f82_38 (e : Evidence) :
    applyRule check_b3ba3e7c2f82_38 e = result check_b3ba3e7c2f82_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b3ba3e7c2f82_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b3ba3e7c2f82_38.response = .yes :=
  triggered_iff check_b3ba3e7c2f82_38 e
example : tests check_b3ba3e7c2f82_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
