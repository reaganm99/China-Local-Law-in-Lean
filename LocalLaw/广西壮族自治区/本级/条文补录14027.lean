import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十三条（节选）　跨区域工程需要占用产业园区用地或者可能对产业园区发展造成影响的，应当事先征求园区管委会意见。
完整前件与应办分支
-/
def check_d28d182bb973_23 : Rule :=
  ⟨"跨区域工程需要占用产业园区用地或者可能对产业园区发展造成影响的", "应当事先征求园区管委会意见", .duty⟩
theorem rule_d28d182bb973_23 (e : Evidence) :
    applyRule check_d28d182bb973_23 e = result check_d28d182bb973_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d28d182bb973_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d28d182bb973_23.response = .yes :=
  triggered_iff check_d28d182bb973_23 e
example : tests check_d28d182bb973_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十条（节选）　因改革创新需要暂时调整或者停止适用本自治区、设区的市制定的地方性法规的，自治区、设区的市人民政府可以提请自治区、设区的市人民代表大会及其常务委员会作出决定。
完整前件与可选分支
-/
def check_2448ebc1a6ee_20 : Rule :=
  ⟨"因改革创新需要暂时调整或者停止适用本自治区、设区的市制定的地方性法规的", "自治区、设区的市人民政府可以提请自治区、设区的市人民代表大会及其常务委员会作出决定", .option⟩
theorem rule_2448ebc1a6ee_20 (e : Evidence) :
    applyRule check_2448ebc1a6ee_20 e = result check_2448ebc1a6ee_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2448ebc1a6ee_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2448ebc1a6ee_20.response = .yes :=
  triggered_iff check_2448ebc1a6ee_20 e
example : tests check_2448ebc1a6ee_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十一条（节选）　因建设需要拆迁的，应当按规定给予补偿。
完整前件与应办分支
-/
def check_7dfbe8463b86_11 : Rule :=
  ⟨"因建设需要拆迁的", "应当按规定给予补偿", .duty⟩
theorem rule_7dfbe8463b86_11 (e : Evidence) :
    applyRule check_7dfbe8463b86_11 e = result check_7dfbe8463b86_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7dfbe8463b86_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7dfbe8463b86_11.response = .yes :=
  triggered_iff check_7dfbe8463b86_11 e
example : tests check_7dfbe8463b86_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十四条（节选）　鼓励高等学校、科研院所等事业单位科研人员携带科研项目和成果离岗创业，在本自治区行政区域内创办中小企业的，经批准可以在规定期限内保留人事关系。
完整前件与可选分支
-/
def check_1d5c2d7c2c8b_24 : Rule :=
  ⟨"鼓励高等学校、科研院所等事业单位科研人员携带科研项目和成果离岗创业，在本自治区行政区域内创办中小企业的", "经批准可以在规定期限内保留人事关系", .option⟩
theorem rule_1d5c2d7c2c8b_24 (e : Evidence) :
    applyRule check_1d5c2d7c2c8b_24 e = result check_1d5c2d7c2c8b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d5c2d7c2c8b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d5c2d7c2c8b_24.response = .yes :=
  triggered_iff check_1d5c2d7c2c8b_24 e
example : tests check_1d5c2d7c2c8b_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十四条（节选）　县级以上人民政府未履行乡村振兴职责或者履行不到位、未及时完成乡村振兴战略实施目标的，上级人民政府应当对其主要负责人进行责任约谈。
完整前件与应办分支
-/
def check_0abd633ae6c7_84 : Rule :=
  ⟨"县级以上人民政府未履行乡村振兴职责或者履行不到位、未及时完成乡村振兴战略实施目标的", "上级人民政府应当对其主要负责人进行责任约谈", .duty⟩
theorem rule_0abd633ae6c7_84 (e : Evidence) :
    applyRule check_0abd633ae6c7_84 e = result check_0abd633ae6c7_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0abd633ae6c7_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0abd633ae6c7_84.response = .yes :=
  triggered_iff check_0abd633ae6c7_84 e
example : tests check_0abd633ae6c7_84 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十二条（节选）　村民委员会发现本村内违法建设行为的，应当予以劝阻，并及时向城乡规划、建设主管部门或者乡（镇）人民政府报告。
完整前件与应办分支
-/
def check_0506156c8070_42 : Rule :=
  ⟨"村民委员会发现本村内违法建设行为的", "应当予以劝阻，并及时向城乡规划、建设主管部门或者乡（镇）人民政府报告", .duty⟩
theorem rule_0506156c8070_42 (e : Evidence) :
    applyRule check_0506156c8070_42 e = result check_0506156c8070_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0506156c8070_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0506156c8070_42.response = .yes :=
  triggered_iff check_0506156c8070_42 e
example : tests check_0506156c8070_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十五条（节选）　经营性人力资源服务机构从事网络招聘服务涉及经营电信业务的，还应当依法取得电信业务经营许可。
完整前件与应办分支
-/
def check_9384ca51bc0b_25 : Rule :=
  ⟨"经营性人力资源服务机构从事网络招聘服务涉及经营电信业务的", "还应当依法取得电信业务经营许可", .duty⟩
theorem rule_9384ca51bc0b_25 (e : Evidence) :
    applyRule check_9384ca51bc0b_25 e = result check_9384ca51bc0b_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9384ca51bc0b_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9384ca51bc0b_25.response = .yes :=
  triggered_iff check_9384ca51bc0b_25 e
example : tests check_9384ca51bc0b_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十二条（节选）　个人求职的，应当如实提供与应聘岗位直接相关的知识、技能、工作经历等个人信息以及相关基本情况。
完整前件与应办分支
-/
def check_9384ca51bc0b_32 : Rule :=
  ⟨"个人求职的", "应当如实提供与应聘岗位直接相关的知识、技能、工作经历等个人信息以及相关基本情况", .duty⟩
theorem rule_9384ca51bc0b_32 (e : Evidence) :
    applyRule check_9384ca51bc0b_32 e = result check_9384ca51bc0b_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9384ca51bc0b_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9384ca51bc0b_32.response = .yes :=
  triggered_iff check_9384ca51bc0b_32 e
example : tests check_9384ca51bc0b_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十七条（节选）　从事职业中介活动的，还应当在服务场所明示人力资源服务许可证。
完整前件与应办分支
-/
def check_9384ca51bc0b_37 : Rule :=
  ⟨"从事职业中介活动的", "还应当在服务场所明示人力资源服务许可证", .duty⟩
theorem rule_9384ca51bc0b_37 (e : Evidence) :
    applyRule check_9384ca51bc0b_37 e = result check_9384ca51bc0b_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9384ca51bc0b_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9384ca51bc0b_37.response = .yes :=
  triggered_iff check_9384ca51bc0b_37 e
example : tests check_9384ca51bc0b_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十三条（节选）　联名提出建议、批评和意见的代表对承办单位的答复不满意并要求重新办理的，应当由领衔代表单独提出，或者与领衔代表共同提出。
完整前件与应办分支
-/
def check_0dc394c97bb9_33 : Rule :=
  ⟨"联名提出建议、批评和意见的代表对承办单位的答复不满意并要求重新办理的", "应当由领衔代表单独提出，或者与领衔代表共同提出", .duty⟩
theorem rule_0dc394c97bb9_33 (e : Evidence) :
    applyRule check_0dc394c97bb9_33 e = result check_0dc394c97bb9_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dc394c97bb9_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dc394c97bb9_33.response = .yes :=
  triggered_iff check_0dc394c97bb9_33 e
example : tests check_0dc394c97bb9_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十一条（节选）　专门委员会审议代表议案，需要先征求有关机关、组织意见的，应当在自治区人民代表大会闭会之日起一个月内，将代表议案交由有关机关、组织研究。
完整前件与应办分支
-/
def check_e269e9779c04_21 : Rule :=
  ⟨"专门委员会审议代表议案，需要先征求有关机关、组织意见的", "应当在自治区人民代表大会闭会之日起一个月内，将代表议案交由有关机关、组织研究", .duty⟩
theorem rule_e269e9779c04_21 (e : Evidence) :
    applyRule check_e269e9779c04_21 e = result check_e269e9779c04_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e269e9779c04_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e269e9779c04_21.response = .yes :=
  triggered_iff check_e269e9779c04_21 e
example : tests check_e269e9779c04_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十六条（节选）　常委会代表工作机构负责对提请报送的人事任免材料进行审核，认为对拟任免人员情况需作补充说明的，有关机关应当补充说明并按要求报送相关材料。
完整前件与应办分支
-/
def check_5b669e38535e_16 : Rule :=
  ⟨"常委会代表工作机构负责对提请报送的人事任免材料进行审核，认为对拟任免人员情况需作补充说明的", "有关机关应当补充说明并按要求报送相关材料", .duty⟩
theorem rule_5b669e38535e_16 (e : Evidence) :
    applyRule check_5b669e38535e_16 e = result check_5b669e38535e_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b669e38535e_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b669e38535e_16.response = .yes :=
  triggered_iff check_5b669e38535e_16 e
example : tests check_5b669e38535e_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第十九条（节选）　常委会表决人事任免案前，常委会组成人员认为拟任免人员不符合条件或者有重大问题、情况不清的，经主任会议决定可以暂不交付表决。
完整前件与可选分支
-/
def check_5b669e38535e_19 : Rule :=
  ⟨"常委会表决人事任免案前，常委会组成人员认为拟任免人员不符合条件或者有重大问题、情况不清的", "经主任会议决定可以暂不交付表决", .option⟩
theorem rule_5b669e38535e_19 (e : Evidence) :
    applyRule check_5b669e38535e_19 e = result check_5b669e38535e_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b669e38535e_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b669e38535e_19.response = .yes :=
  triggered_iff check_5b669e38535e_19 e
example : tests check_5b669e38535e_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二条（节选）　法律和自治区地方性法规对立法、监督、讨论决定重大事项、人事任免等另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_20a0ab9dc7a3_2 : Rule :=
  ⟨"法律和自治区地方性法规对立法、监督、讨论决定重大事项、人事任免等另有规定的", "从其规定", .referral⟩
theorem rule_20a0ab9dc7a3_2 (e : Evidence) :
    applyRule check_20a0ab9dc7a3_2 e = result check_20a0ab9dc7a3_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a0ab9dc7a3_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a0ab9dc7a3_2.response = .yes :=
  triggered_iff check_20a0ab9dc7a3_2 e
example : tests check_20a0ab9dc7a3_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十七条（节选）　列席常委会会议的其他人员，因病或者其他特殊原因不能列席会议的，应当通过常委会办事机构向常委会秘书长办理书面请假手续。
完整前件与应办分支
-/
def check_20a0ab9dc7a3_17 : Rule :=
  ⟨"列席常委会会议的其他人员，因病或者其他特殊原因不能列席会议的", "应当通过常委会办事机构向常委会秘书长办理书面请假手续", .duty⟩
theorem rule_20a0ab9dc7a3_17 (e : Evidence) :
    applyRule check_20a0ab9dc7a3_17 e = result check_20a0ab9dc7a3_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a0ab9dc7a3_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a0ab9dc7a3_17.response = .yes :=
  triggered_iff check_20a0ab9dc7a3_17 e
example : tests check_20a0ab9dc7a3_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十二条（节选）　不提请常委会会议审议的，应当向常委会会议报告或者向提案人说明。
完整前件与应办分支
-/
def check_20a0ab9dc7a3_22 : Rule :=
  ⟨"不提请常委会会议审议的", "应当向常委会会议报告或者向提案人说明", .duty⟩
theorem rule_20a0ab9dc7a3_22 (e : Evidence) :
    applyRule check_20a0ab9dc7a3_22 e = result check_20a0ab9dc7a3_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a0ab9dc7a3_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a0ab9dc7a3_22.response = .yes :=
  triggered_iff check_20a0ab9dc7a3_22 e
example : tests check_20a0ab9dc7a3_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十九条（节选）　测评结果不满意的，报告机关应当整改后再次报告。
完整前件与应办分支
-/
def check_20a0ab9dc7a3_39 : Rule :=
  ⟨"测评结果不满意的", "报告机关应当整改后再次报告", .duty⟩
theorem rule_20a0ab9dc7a3_39 (e : Evidence) :
    applyRule check_20a0ab9dc7a3_39 e = result check_20a0ab9dc7a3_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a0ab9dc7a3_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a0ab9dc7a3_39.response = .yes :=
  triggered_iff check_20a0ab9dc7a3_39 e
example : tests check_20a0ab9dc7a3_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五十条（节选）　发言内容与议题无关的，会议主持人应当制止。
完整前件与应办分支
-/
def check_20a0ab9dc7a3_50 : Rule :=
  ⟨"发言内容与议题无关的", "会议主持人应当制止", .duty⟩
theorem rule_20a0ab9dc7a3_50 (e : Evidence) :
    applyRule check_20a0ab9dc7a3_50 e = result check_20a0ab9dc7a3_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a0ab9dc7a3_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a0ab9dc7a3_50.response = .yes :=
  triggered_iff check_20a0ab9dc7a3_50 e
example : tests check_20a0ab9dc7a3_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第九条（节选）　首席代表因故不能参加协商的，可以书面委托本方其他协商代表代理。
完整前件与可选分支
-/
def check_666f3d3ea3ae_9 : Rule :=
  ⟨"首席代表因故不能参加协商的", "可以书面委托本方其他协商代表代理", .option⟩
theorem rule_666f3d3ea3ae_9 (e : Evidence) :
    applyRule check_666f3d3ea3ae_9 e = result check_666f3d3ea3ae_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_9.response = .yes :=
  triggered_iff check_666f3d3ea3ae_9 e
example : tests check_666f3d3ea3ae_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第十五条（节选）　协商代表因故不能履行职责确需更换的，应当遵守本条例规定的协商代表产生程序，并书面通知对方。
完整前件与应办分支
-/
def check_666f3d3ea3ae_15 : Rule :=
  ⟨"协商代表因故不能履行职责确需更换的", "应当遵守本条例规定的协商代表产生程序，并书面通知对方", .duty⟩
theorem rule_666f3d3ea3ae_15 (e : Evidence) :
    applyRule check_666f3d3ea3ae_15 e = result check_666f3d3ea3ae_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_15.response = .yes :=
  triggered_iff check_666f3d3ea3ae_15 e
example : tests check_666f3d3ea3ae_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十二条（节选）　企业利润增长或者劳动生产率提高的，职工方可以提出增加工资的协商要求。
完整前件与可选分支
-/
def check_666f3d3ea3ae_22 : Rule :=
  ⟨"企业利润增长或者劳动生产率提高的", "职工方可以提出增加工资的协商要求", .option⟩
theorem rule_666f3d3ea3ae_22 (e : Evidence) :
    applyRule check_666f3d3ea3ae_22 e = result check_666f3d3ea3ae_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_22.response = .yes :=
  triggered_iff check_666f3d3ea3ae_22 e
example : tests check_666f3d3ea3ae_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十三条（节选）　一方提出协商要求的，另一方应当自收到要求之日起十日内给予答复，并在答复后十日内进行协商。
完整前件与应办分支
-/
def check_666f3d3ea3ae_23 : Rule :=
  ⟨"一方提出协商要求的", "另一方应当自收到要求之日起十日内给予答复，并在答复后十日内进行协商", .duty⟩
theorem rule_666f3d3ea3ae_23 (e : Evidence) :
    applyRule check_666f3d3ea3ae_23 e = result check_666f3d3ea3ae_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_23.response = .yes :=
  triggered_iff check_666f3d3ea3ae_23 e
example : tests check_666f3d3ea3ae_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第二十四条（节选）　企业尚未建立工会的，职工方可以在上级工会的组织、指导下提出工资集体协商要求。
完整前件与可选分支
-/
def check_666f3d3ea3ae_24 : Rule :=
  ⟨"企业尚未建立工会的", "职工方可以在上级工会的组织、指导下提出工资集体协商要求", .option⟩
theorem rule_666f3d3ea3ae_24 (e : Evidence) :
    applyRule check_666f3d3ea3ae_24 e = result check_666f3d3ea3ae_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_24.response = .yes :=
  triggered_iff check_666f3d3ea3ae_24 e
example : tests check_666f3d3ea3ae_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十一条（节选）　协商双方就协商事项达成一致意见的，由企业方在七日内制作工资集体合同草案。
完整前件与指定办理分支
-/
def check_666f3d3ea3ae_31 : Rule :=
  ⟨"协商双方就协商事项达成一致意见的", "由企业方在七日内制作工资集体合同草案", .assignment⟩
theorem rule_666f3d3ea3ae_31 (e : Evidence) :
    applyRule check_666f3d3ea3ae_31 e = result check_666f3d3ea3ae_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_31.response = .yes :=
  triggered_iff check_666f3d3ea3ae_31 e
example : tests check_666f3d3ea3ae_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十六条（节选）　行业性、区域性工资集体协商程序，本章没有规定的，参照本条例第四章规定的协商程序。
完整前件与适用依据分支
-/
def check_666f3d3ea3ae_46 : Rule :=
  ⟨"行业性、区域性工资集体协商程序，本章没有规定的", "参照本条例第四章规定的协商程序", .referral⟩
theorem rule_666f3d3ea3ae_46 (e : Evidence) :
    applyRule check_666f3d3ea3ae_46 e = result check_666f3d3ea3ae_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666f3d3ea3ae_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666f3d3ea3ae_46.response = .yes :=
  triggered_iff check_666f3d3ea3ae_46 e
example : tests check_666f3d3ea3ae_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十五条（节选）　对领取营业执照后未开展经营活动、申请注销登记前未发生债权债务或者债权债务清算完结的，可以适用简易注销登记程序。
完整前件与可选分支
-/
def check_07de1756cc35_15 : Rule :=
  ⟨"对领取营业执照后未开展经营活动、申请注销登记前未发生债权债务或者债权债务清算完结的", "可以适用简易注销登记程序", .option⟩
theorem rule_07de1756cc35_15 (e : Evidence) :
    applyRule check_07de1756cc35_15 e = result check_07de1756cc35_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07de1756cc35_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07de1756cc35_15.response = .yes :=
  triggered_iff check_07de1756cc35_15 e
example : tests check_07de1756cc35_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十六条（节选）　设区的市、县（市、区）体育行政主管部门将公共体育场地移作他用的，必须经同级人民政府同意后，报自治区体育行政主管部门批准。
完整前件与应办分支
-/
def check_ad8573023733_16 : Rule :=
  ⟨"设区的市、县（市、区）体育行政主管部门将公共体育场地移作他用的", "必须经同级人民政府同意后，报自治区体育行政主管部门批准", .duty⟩
theorem rule_ad8573023733_16 (e : Evidence) :
    applyRule check_ad8573023733_16 e = result check_ad8573023733_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad8573023733_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad8573023733_16.response = .yes :=
  triggered_iff check_ad8573023733_16 e
example : tests check_ad8573023733_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十二条（节选）　从事农业机械维修经营的，应当依法办理市场主体登记，并具备国家规定的条件。
完整前件与应办分支
-/
def check_b059cde410f3_22 : Rule :=
  ⟨"从事农业机械维修经营的", "应当依法办理市场主体登记，并具备国家规定的条件", .duty⟩
theorem rule_b059cde410f3_22 (e : Evidence) :
    applyRule check_b059cde410f3_22 e = result check_b059cde410f3_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b059cde410f3_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b059cde410f3_22.response = .yes :=
  triggered_iff check_b059cde410f3_22 e
example : tests check_b059cde410f3_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十四条（节选）　农业机械化技术院校合并、撤销的，应当在合并、撤销后报上一级人民政府农业机械化主管部门备案。
完整前件与应办分支
-/
def check_b059cde410f3_24 : Rule :=
  ⟨"农业机械化技术院校合并、撤销的", "应当在合并、撤销后报上一级人民政府农业机械化主管部门备案", .duty⟩
theorem rule_b059cde410f3_24 (e : Evidence) :
    applyRule check_b059cde410f3_24 e = result check_b059cde410f3_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b059cde410f3_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b059cde410f3_24.response = .yes :=
  triggered_iff check_b059cde410f3_24 e
example : tests check_b059cde410f3_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十五条（节选）　农业机械登记证书、号牌、行驶证丢失或者损毁，农业机械所有人申请补发的，应当向原核发的农机监理机构提交本人身份证明和申请材料。
完整前件与应办分支
-/
def check_db16ac8789e5_15 : Rule :=
  ⟨"农业机械登记证书、号牌、行驶证丢失或者损毁，农业机械所有人申请补发的", "应当向原核发的农机监理机构提交本人身份证明和申请材料", .duty⟩
theorem rule_db16ac8789e5_15 (e : Evidence) :
    applyRule check_db16ac8789e5_15 e = result check_db16ac8789e5_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_15.response = .yes :=
  triggered_iff check_db16ac8789e5_15 e
example : tests check_db16ac8789e5_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十二条（节选）　已注册登记的拖拉机达到国家规定的强制报废标准的，原注册登记的农机监理机构应当在报废期满的前2个月，通知拖拉机所有人办理注销登记。
完整前件与应办分支
-/
def check_db16ac8789e5_22 : Rule :=
  ⟨"已注册登记的拖拉机达到国家规定的强制报废标准的", "原注册登记的农机监理机构应当在报废期满的前2个月，通知拖拉机所有人办理注销登记", .duty⟩
theorem rule_db16ac8789e5_22 (e : Evidence) :
    applyRule check_db16ac8789e5_22 e = result check_db16ac8789e5_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_22.response = .yes :=
  triggered_iff check_db16ac8789e5_22 e
example : tests check_db16ac8789e5_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十五条（节选）　考试合格的，农机安全监理机构应当在两个工作日内核发驾驶操作证件。
完整前件与应办分支
-/
def check_db16ac8789e5_25 : Rule :=
  ⟨"考试合格的", "农机安全监理机构应当在两个工作日内核发驾驶操作证件", .duty⟩
theorem rule_db16ac8789e5_25 (e : Evidence) :
    applyRule check_db16ac8789e5_25 e = result check_db16ac8789e5_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_25.response = .yes :=
  triggered_iff check_db16ac8789e5_25 e
example : tests check_db16ac8789e5_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十六条（节选）　农业机械驾驶证丢失或者损毁，农业机械驾驶人申请补发的，应当向原核发的农机监理机构提交本人身份证明和申请材料。
完整前件与应办分支
-/
def check_db16ac8789e5_26 : Rule :=
  ⟨"农业机械驾驶证丢失或者损毁，农业机械驾驶人申请补发的", "应当向原核发的农机监理机构提交本人身份证明和申请材料", .duty⟩
theorem rule_db16ac8789e5_26 (e : Evidence) :
    applyRule check_db16ac8789e5_26 e = result check_db16ac8789e5_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_26.response = .yes :=
  triggered_iff check_db16ac8789e5_26 e
example : tests check_db16ac8789e5_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十二条（节选）　当事人提供相应的合法证明或者相应手续的，应当及时退还农业机械。
完整前件与应办分支
-/
def check_db16ac8789e5_32 : Rule :=
  ⟨"当事人提供相应的合法证明或者相应手续的", "应当及时退还农业机械", .duty⟩
theorem rule_db16ac8789e5_32 (e : Evidence) :
    applyRule check_db16ac8789e5_32 e = result check_db16ac8789e5_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_32.response = .yes :=
  triggered_iff check_db16ac8789e5_32 e
example : tests check_db16ac8789e5_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十八条（节选）　直接向农田排放城市污水、工业废水的，应当确保所排放的城市污水或者工业废水符合国家和地方有关农田灌溉水质的标准。
完整前件与应办分支
-/
def check_38c2bb4ab0e1_18 : Rule :=
  ⟨"直接向农田排放城市污水、工业废水的", "应当确保所排放的城市污水或者工业废水符合国家和地方有关农田灌溉水质的标准", .duty⟩
theorem rule_38c2bb4ab0e1_18 (e : Evidence) :
    applyRule check_38c2bb4ab0e1_18 e = result check_38c2bb4ab0e1_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_38c2bb4ab0e1_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_38c2bb4ab0e1_18.response = .yes :=
  triggered_iff check_38c2bb4ab0e1_18 e
example : tests check_38c2bb4ab0e1_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十三条（节选）　通过社会化经营方式无法保障农村客运需求的，县级人民政府应当通过购买服务、财政补贴等方式提供农村客运服务。
完整前件与应办分支
-/
def check_b794883fe0ab_33 : Rule :=
  ⟨"通过社会化经营方式无法保障农村客运需求的", "县级人民政府应当通过购买服务、财政补贴等方式提供农村客运服务", .duty⟩
theorem rule_b794883fe0ab_33 (e : Evidence) :
    applyRule check_b794883fe0ab_33 e = result check_b794883fe0ab_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b794883fe0ab_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b794883fe0ab_33.response = .yes :=
  triggered_iff check_b794883fe0ab_33 e
example : tests check_b794883fe0ab_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处和村（居）民委员会发现损坏公路、公路用地、公路附属设施和影响公路安全行为的，应当及时制止，并报告县级人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构依法处理。
完整前件与应办分支
-/
def check_b794883fe0ab_39 : Rule :=
  ⟨"乡镇人民政府、街道办事处和村（居）民委员会发现损坏公路、公路用地、公路附属设施和影响公路安全行为的", "应当及时制止，并报告县级人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构依法处理", .duty⟩
theorem rule_b794883fe0ab_39 (e : Evidence) :
    applyRule check_b794883fe0ab_39 e = result check_b794883fe0ab_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b794883fe0ab_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b794883fe0ab_39.response = .yes :=
  triggered_iff check_b794883fe0ab_39 e
example : tests check_b794883fe0ab_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十四条（节选）　在本自治区行政区域内，生产和经营的农村能源设备、器材纳入国家公布的强制性认证产品目录的，必须有依法成立的认证机构的强制性认证标志。
完整前件与应办分支
-/
def check_81c1f7a66fad_14 : Rule :=
  ⟨"在本自治区行政区域内，生产和经营的农村能源设备、器材纳入国家公布的强制性认证产品目录的", "必须有依法成立的认证机构的强制性认证标志", .duty⟩
theorem rule_81c1f7a66fad_14 (e : Evidence) :
    applyRule check_81c1f7a66fad_14 e = result check_81c1f7a66fad_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81c1f7a66fad_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81c1f7a66fad_14.response = .yes :=
  triggered_iff check_81c1f7a66fad_14 e
example : tests check_81c1f7a66fad_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十七条（节选）　当事人一方违反合同的，应当向对方支付合同规定的违约金。
完整前件与应办分支
-/
def check_3b4bc875ad85_27 : Rule :=
  ⟨"当事人一方违反合同的", "应当向对方支付合同规定的违约金", .duty⟩
theorem rule_3b4bc875ad85_27 (e : Evidence) :
    applyRule check_3b4bc875ad85_27 e = result check_3b4bc875ad85_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b4bc875ad85_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b4bc875ad85_27.response = .yes :=
  triggered_iff check_3b4bc875ad85_27 e
example : tests check_3b4bc875ad85_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第三十条（节选）　承包方对解除合同不服的，可以依法申诉或者提起诉讼。
完整前件与可选分支
-/
def check_3b4bc875ad85_30 : Rule :=
  ⟨"承包方对解除合同不服的", "可以依法申诉或者提起诉讼", .option⟩
theorem rule_3b4bc875ad85_30 (e : Evidence) :
    applyRule check_3b4bc875ad85_30 e = result check_3b4bc875ad85_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b4bc875ad85_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b4bc875ad85_30.response = .yes :=
  triggered_iff check_3b4bc875ad85_30 e
example : tests check_3b4bc875ad85_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十条（节选）　协商不成的，当事人可以申请当地农村经济经营管理机构调解。
完整前件与可选分支
-/
def check_7fdd8cbc6f7a_10 : Rule :=
  ⟨"协商不成的", "当事人可以申请当地农村经济经营管理机构调解", .option⟩
theorem rule_7fdd8cbc6f7a_10 (e : Evidence) :
    applyRule check_7fdd8cbc6f7a_10 e = result check_7fdd8cbc6f7a_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fdd8cbc6f7a_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fdd8cbc6f7a_10.response = .yes :=
  triggered_iff check_7fdd8cbc6f7a_10 e
example : tests check_7fdd8cbc6f7a_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十三条（节选）　集体资产实行承包或者租赁经营的，必须按照规定建立固定资产折旧制度。
完整前件与应办分支
-/
def check_7fdd8cbc6f7a_13 : Rule :=
  ⟨"集体资产实行承包或者租赁经营的", "必须按照规定建立固定资产折旧制度", .duty⟩
theorem rule_7fdd8cbc6f7a_13 (e : Evidence) :
    applyRule check_7fdd8cbc6f7a_13 e = result check_7fdd8cbc6f7a_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fdd8cbc6f7a_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fdd8cbc6f7a_13.response = .yes :=
  triggered_iff check_7fdd8cbc6f7a_13 e
example : tests check_7fdd8cbc6f7a_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十九条（节选）　承包经营或者租赁经营集体资产，不按规定提取折旧费，不按时交纳承包金、租金的，应当依照法律规定或者合同约定承担违约责任。
完整前件与应办分支
-/
def check_7fdd8cbc6f7a_29 : Rule :=
  ⟨"承包经营或者租赁经营集体资产，不按规定提取折旧费，不按时交纳承包金、租金的", "应当依照法律规定或者合同约定承担违约责任", .duty⟩
theorem rule_7fdd8cbc6f7a_29 (e : Evidence) :
    applyRule check_7fdd8cbc6f7a_29 e = result check_7fdd8cbc6f7a_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fdd8cbc6f7a_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fdd8cbc6f7a_29.response = .yes :=
  triggered_iff check_7fdd8cbc6f7a_29 e
example : tests check_7fdd8cbc6f7a_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十七条（节选）　当事人申请劳动人事争议仲裁的，应当符合法定条件。
完整前件与应办分支
-/
def check_ee0877faad2f_37 : Rule :=
  ⟨"当事人申请劳动人事争议仲裁的", "应当符合法定条件", .duty⟩
theorem rule_ee0877faad2f_37 (e : Evidence) :
    applyRule check_ee0877faad2f_37 e = result check_ee0877faad2f_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee0877faad2f_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee0877faad2f_37.response = .yes :=
  triggered_iff check_ee0877faad2f_37 e
example : tests check_ee0877faad2f_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十八条（节选）　当事人在该期限内提供证据确有困难的，可以向仲裁庭申请延长期限，仲裁庭根据当事人的申请适当延长。
完整前件与可选分支
-/
def check_ee0877faad2f_48 : Rule :=
  ⟨"当事人在该期限内提供证据确有困难的", "可以向仲裁庭申请延长期限，仲裁庭根据当事人的申请适当延长", .option⟩
theorem rule_ee0877faad2f_48 (e : Evidence) :
    applyRule check_ee0877faad2f_48 e = result check_ee0877faad2f_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee0877faad2f_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee0877faad2f_48.response = .yes :=
  triggered_iff check_ee0877faad2f_48 e
example : tests check_ee0877faad2f_48 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十六条（节选）　通过电子方式送达的仲裁调解书、仲裁裁决书，受送达人提出需要纸质文书的，仲裁委员会应当提供。
完整前件与应办分支
-/
def check_ee0877faad2f_56 : Rule :=
  ⟨"通过电子方式送达的仲裁调解书、仲裁裁决书，受送达人提出需要纸质文书的", "仲裁委员会应当提供", .duty⟩
theorem rule_ee0877faad2f_56 (e : Evidence) :
    applyRule check_ee0877faad2f_56 e = result check_ee0877faad2f_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee0877faad2f_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee0877faad2f_56.response = .yes :=
  triggered_iff check_ee0877faad2f_56 e
example : tests check_ee0877faad2f_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十八条（节选）　利害关系人因情况紧急，不立即申请保全将会使其合法权益受到难以弥补的损害的，可以依照《中华人民共和国民事诉讼法》有关规定在申请劳动人事争议仲裁前向被保全财产所在地、被申请人住所地或者对案件有管辖权的人民法院申请采取保全措施。
完整前件与可选分支
-/
def check_ee0877faad2f_58 : Rule :=
  ⟨"利害关系人因情况紧急，不立即申请保全将会使其合法权益受到难以弥补的损害的", "可以依照《中华人民共和国民事诉讼法》有关规定在申请劳动人事争议仲裁前向被保全财产所在地、被申请人住所地或者对案件有管辖权的人民法院申请采取保全措施", .option⟩
theorem rule_ee0877faad2f_58 (e : Evidence) :
    applyRule check_ee0877faad2f_58 e = result check_ee0877faad2f_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee0877faad2f_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee0877faad2f_58.response = .yes :=
  triggered_iff check_ee0877faad2f_58 e
example : tests check_ee0877faad2f_58 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十六条（节选）　没有达成仲裁协议的，可以向人民法院提起诉讼。
完整前件与可选分支
-/
def check_1249672d3bd7_26 : Rule :=
  ⟨"没有达成仲裁协议的", "可以向人民法院提起诉讼", .option⟩
theorem rule_1249672d3bd7_26 (e : Evidence) :
    applyRule check_1249672d3bd7_26 e = result check_1249672d3bd7_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1249672d3bd7_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1249672d3bd7_26.response = .yes :=
  triggered_iff check_1249672d3bd7_26 e
example : tests check_1249672d3bd7_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十四条（节选）　申请《司法鉴定人执业证》的，应当由拟执业的司法鉴定机构向所在地设区的市人民政府司法行政部门申请并提交相关材料。
完整前件与应办分支
-/
def check_31a6894971ec_14 : Rule :=
  ⟨"申请《司法鉴定人执业证》的", "应当由拟执业的司法鉴定机构向所在地设区的市人民政府司法行政部门申请并提交相关材料", .duty⟩
theorem rule_31a6894971ec_14 (e : Evidence) :
    applyRule check_31a6894971ec_14 e = result check_31a6894971ec_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31a6894971ec_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31a6894971ec_14.response = .yes :=
  triggered_iff check_31a6894971ec_14 e
example : tests check_31a6894971ec_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十九条（节选）　县级以上人民代表大会常务委员会收到对本级人民政府的工作部门制定的规范性文件提出的审查要求、审查建议的，可以开展审查，或者移送本级人民政府审查。
完整前件与可选分支
-/
def check_e2d3e0481cbb_19 : Rule :=
  ⟨"县级以上人民代表大会常务委员会收到对本级人民政府的工作部门制定的规范性文件提出的审查要求、审查建议的", "可以开展审查，或者移送本级人民政府审查", .option⟩
theorem rule_e2d3e0481cbb_19 (e : Evidence) :
    applyRule check_e2d3e0481cbb_19 e = result check_e2d3e0481cbb_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_19.response = .yes :=
  triggered_iff check_e2d3e0481cbb_19 e
example : tests check_e2d3e0481cbb_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十四条（节选）　制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。
完整前件与应办分支
-/
def check_e2d3e0481cbb_34 : Rule :=
  ⟨"制定机关同意对规范性文件予以修改或者废止的", "应当提出书面处理计划", .duty⟩
theorem rule_e2d3e0481cbb_34 (e : Evidence) :
    applyRule check_e2d3e0481cbb_34 e = result check_e2d3e0481cbb_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_34.response = .yes :=
  triggered_iff check_e2d3e0481cbb_34 e
example : tests check_e2d3e0481cbb_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十五条（节选）　经审查并沟通，不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，发函督促制定机关在两个月内提出书面处理意见。
完整前件与可选分支
-/
def check_e2d3e0481cbb_35 : Rule :=
  ⟨"经审查并沟通，不能取得一致意见的", "备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，发函督促制定机关在两个月内提出书面处理意见", .option⟩
theorem rule_e2d3e0481cbb_35 (e : Evidence) :
    applyRule check_e2d3e0481cbb_35 e = result check_e2d3e0481cbb_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_35.response = .yes :=
  triggered_iff check_e2d3e0481cbb_35 e
example : tests check_e2d3e0481cbb_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十九条（节选）　规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
完整前件与应办分支
-/
def check_e2d3e0481cbb_39 : Rule :=
  ⟨"规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的", "制定机关应当及时修改或者废止", .duty⟩
theorem rule_e2d3e0481cbb_39 (e : Evidence) :
    applyRule check_e2d3e0481cbb_39 e = result check_e2d3e0481cbb_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_39.response = .yes :=
  triggered_iff check_e2d3e0481cbb_39 e
example : tests check_e2d3e0481cbb_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十二条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
完整前件与应办分支
-/
def check_e2d3e0481cbb_42 : Rule :=
  ⟨"对移送的规范性文件开展审查的", "备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关", .duty⟩
theorem rule_e2d3e0481cbb_42 (e : Evidence) :
    applyRule check_e2d3e0481cbb_42 e = result check_e2d3e0481cbb_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_42.response = .yes :=
  triggered_iff check_e2d3e0481cbb_42 e
example : tests check_e2d3e0481cbb_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第五十一条（节选）　各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出改进工作意见、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
完整前件与可选分支
-/
def check_e2d3e0481cbb_51 : Rule :=
  ⟨"各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", "可以向制定机关提出改进工作意见、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会", .option⟩
theorem rule_e2d3e0481cbb_51 (e : Evidence) :
    applyRule check_e2d3e0481cbb_51 e = result check_e2d3e0481cbb_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_51.response = .yes :=
  triggered_iff check_e2d3e0481cbb_51 e
example : tests check_e2d3e0481cbb_51 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十二条（节选）　没有设立有关专门委员会的，常务委员会主任会议可以交由常务委员会的有关工作机构审查。
完整前件与可选分支
-/
def check_d16c39584e59_12 : Rule :=
  ⟨"没有设立有关专门委员会的", "常务委员会主任会议可以交由常务委员会的有关工作机构审查", .option⟩
theorem rule_d16c39584e59_12 (e : Evidence) :
    applyRule check_d16c39584e59_12 e = result check_d16c39584e59_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d16c39584e59_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d16c39584e59_12.response = .yes :=
  triggered_iff check_d16c39584e59_12 e
example : tests check_d16c39584e59_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十七条（节选）　人民代表大会常务委员会会议审议以报告形式提出的重大事项，不作出决议、决定的，常务委员会办事机构应当在闭会后七日内，将常务委员会会议的审议意见转送报告机关。
完整前件与应办分支
-/
def check_d16c39584e59_17 : Rule :=
  ⟨"人民代表大会常务委员会会议审议以报告形式提出的重大事项，不作出决议、决定的", "常务委员会办事机构应当在闭会后七日内，将常务委员会会议的审议意见转送报告机关", .duty⟩
theorem rule_d16c39584e59_17 (e : Evidence) :
    applyRule check_d16c39584e59_17 e = result check_d16c39584e59_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d16c39584e59_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d16c39584e59_17.response = .yes :=
  triggered_iff check_d16c39584e59_17 e
example : tests check_d16c39584e59_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十九条（节选）　依照本规定人民代表大会常务委员会认为需要报告的重大事项，本级人民政府、监察委员会、人民法院、人民检察院不予报告的，常务委员会应当责成其限期报告。
完整前件与应办分支
-/
def check_d16c39584e59_19 : Rule :=
  ⟨"依照本规定人民代表大会常务委员会认为需要报告的重大事项，本级人民政府、监察委员会、人民法院、人民检察院不予报告的", "常务委员会应当责成其限期报告", .duty⟩
theorem rule_d16c39584e59_19 (e : Evidence) :
    applyRule check_d16c39584e59_19 e = result check_d16c39584e59_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d16c39584e59_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d16c39584e59_19.response = .yes :=
  triggered_iff check_d16c39584e59_19 e
example : tests check_d16c39584e59_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十九条（节选）　在多民族聚居的县、自治县、乡、民族乡，难以按照各少数民族单独划分选区的，可以通过民主协商的办法，将少数民族代表的名额分配到选区。
完整前件与可选分支
-/
def check_d618a471594d_19 : Rule :=
  ⟨"在多民族聚居的县、自治县、乡、民族乡，难以按照各少数民族单独划分选区的", "可以通过民主协商的办法，将少数民族代表的名额分配到选区", .option⟩
theorem rule_d618a471594d_19 (e : Evidence) :
    applyRule check_d618a471594d_19 e = result check_d618a471594d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d618a471594d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d618a471594d_19.response = .yes :=
  triggered_iff check_d618a471594d_19 e
example : tests check_d618a471594d_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十四条（节选）　以农历计算出生日期的，应当按公历换算准确日期。
完整前件与应办分支
-/
def check_d618a471594d_24 : Rule :=
  ⟨"以农历计算出生日期的", "应当按公历换算准确日期", .duty⟩
theorem rule_d618a471594d_24 (e : Evidence) :
    applyRule check_d618a471594d_24 e = result check_d618a471594d_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d618a471594d_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d618a471594d_24.response = .yes :=
  triggered_iff check_d618a471594d_24 e
example : tests check_d618a471594d_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十六条（节选）　旅居国外的中华人民共和国公民在县级以下人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
完整前件与可选分支
-/
def check_d618a471594d_26 : Rule :=
  ⟨"旅居国外的中华人民共和国公民在县级以下人民代表大会代表选举期间在国内的", "可以参加原籍地或者出国前居住地的选举", .option⟩
theorem rule_d618a471594d_26 (e : Evidence) :
    applyRule check_d618a471594d_26 e = result check_d618a471594d_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d618a471594d_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d618a471594d_26.response = .yes :=
  triggered_iff check_d618a471594d_26 e
example : tests check_d618a471594d_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十一条（节选）　提供的基本情况不实的，选举委员会或者大会主席团应当向选民或者代表通报。
完整前件与应办分支
-/
def check_d618a471594d_31 : Rule :=
  ⟨"提供的基本情况不实的", "选举委员会或者大会主席团应当向选民或者代表通报", .duty⟩
theorem rule_d618a471594d_31 (e : Evidence) :
    applyRule check_d618a471594d_31 e = result check_d618a471594d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d618a471594d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d618a471594d_31.response = .yes :=
  triggered_iff check_d618a471594d_31 e
example : tests check_d618a471594d_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十三条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
完整前件与可选分支
-/
def check_d618a471594d_43 : Rule :=
  ⟨"选民如果是文盲或者因残疾不能写选票的", "可以委托他信任的人代写", .option⟩
theorem rule_d618a471594d_43 (e : Evidence) :
    applyRule check_d618a471594d_43 e = result check_d618a471594d_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d618a471594d_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d618a471594d_43.response = .yes :=
  triggered_iff check_d618a471594d_43 e
example : tests check_d618a471594d_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十三条（节选）　合同提供方对市场监督管理部门提出的修改意见函无异议的，应当自收到修改意见函之日起十个工作日内对合同格式条款进行修改。
完整前件与应办分支
-/
def check_27510068e21b_13 : Rule :=
  ⟨"合同提供方对市场监督管理部门提出的修改意见函无异议的", "应当自收到修改意见函之日起十个工作日内对合同格式条款进行修改", .duty⟩
theorem rule_27510068e21b_13 (e : Evidence) :
    applyRule check_27510068e21b_13 e = result check_27510068e21b_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27510068e21b_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27510068e21b_13.response = .yes :=
  triggered_iff check_27510068e21b_13 e
example : tests check_27510068e21b_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十六条（节选）　市场监督管理部门对合同提供方在书面异议中提出的听证要求，认为确有必要的，应当在二十个工作日内组织听证，并根据听证结果作出书面答复。
完整前件与应办分支
-/
def check_27510068e21b_16 : Rule :=
  ⟨"市场监督管理部门对合同提供方在书面异议中提出的听证要求，认为确有必要的", "应当在二十个工作日内组织听证，并根据听证结果作出书面答复", .duty⟩
theorem rule_27510068e21b_16 (e : Evidence) :
    applyRule check_27510068e21b_16 e = result check_27510068e21b_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27510068e21b_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27510068e21b_16.response = .yes :=
  triggered_iff check_27510068e21b_16 e
example : tests check_27510068e21b_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十七条（节选）　合同提供方对市场监督管理部门书面答复无异议的，应当自收到书面答复之日起十个工作日内对合同格式条款进行修改。
完整前件与应办分支
-/
def check_27510068e21b_17 : Rule :=
  ⟨"合同提供方对市场监督管理部门书面答复无异议的", "应当自收到书面答复之日起十个工作日内对合同格式条款进行修改", .duty⟩
theorem rule_27510068e21b_17 (e : Evidence) :
    applyRule check_27510068e21b_17 e = result check_27510068e21b_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27510068e21b_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27510068e21b_17.response = .yes :=
  triggered_iff check_27510068e21b_17 e
example : tests check_27510068e21b_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十三条（节选）　有关行业组织对本行业内普遍存在合同格式条款违反法律、法规规定的，应当进行规范和引导，并督促合同提供方修改或者按照市场监督管理部门对本行业合同格式条款提出的修改意见进行修改。
完整前件与应办分支
-/
def check_27510068e21b_23 : Rule :=
  ⟨"有关行业组织对本行业内普遍存在合同格式条款违反法律、法规规定的", "应当进行规范和引导，并督促合同提供方修改或者按照市场监督管理部门对本行业合同格式条款提出的修改意见进行修改", .duty⟩
theorem rule_27510068e21b_23 (e : Evidence) :
    applyRule check_27510068e21b_23 e = result check_27510068e21b_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27510068e21b_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27510068e21b_23.response = .yes :=
  triggered_iff check_27510068e21b_23 e
example : tests check_27510068e21b_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第六条（节选）　权属纠纷当事人对争议土地、山林、水利的利用现状有异议的，由负责调解、处理的行政主管部门或者调处机构根据实际情况进行确定。
完整前件与指定办理分支
-/
def check_edea94233596_6 : Rule :=
  ⟨"权属纠纷当事人对争议土地、山林、水利的利用现状有异议的", "由负责调解、处理的行政主管部门或者调处机构根据实际情况进行确定", .assignment⟩
theorem rule_edea94233596_6 (e : Evidence) :
    applyRule check_edea94233596_6 e = result check_edea94233596_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_6.response = .yes :=
  triggered_iff check_edea94233596_6 e
example : tests check_edea94233596_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十二条（节选）　土地、山林和水利工程权属纠纷的确权处理申请，经审查符合本条例第十九条、第二十条规定的，应当在七日内立案并书面告知当事人。
完整前件与应办分支
-/
def check_edea94233596_22 : Rule :=
  ⟨"土地、山林和水利工程权属纠纷的确权处理申请，经审查符合本条例第十九条、第二十条规定的", "应当在七日内立案并书面告知当事人", .duty⟩
theorem rule_edea94233596_22 (e : Evidence) :
    applyRule check_edea94233596_22 e = result check_edea94233596_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_22.response = .yes :=
  triggered_iff check_edea94233596_22 e
example : tests check_edea94233596_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十三条（节选）　申请人的确权申请被裁定驳回后，有新的证据主张其权属的，可以重新提出确权申请。
完整前件与可选分支
-/
def check_edea94233596_23 : Rule :=
  ⟨"申请人的确权申请被裁定驳回后，有新的证据主张其权属的", "可以重新提出确权申请", .option⟩
theorem rule_edea94233596_23 (e : Evidence) :
    applyRule check_edea94233596_23 e = result check_edea94233596_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_23.response = .yes :=
  triggered_iff check_edea94233596_23 e
example : tests check_edea94233596_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十条（节选）　权属纠纷当事人对处理决定不服的，可以依法申请行政复议。
完整前件与可选分支
-/
def check_edea94233596_30 : Rule :=
  ⟨"权属纠纷当事人对处理决定不服的", "可以依法申请行政复议", .option⟩
theorem rule_edea94233596_30 (e : Evidence) :
    applyRule check_edea94233596_30 e = result check_edea94233596_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_30.response = .yes :=
  triggered_iff check_edea94233596_30 e
example : tests check_edea94233596_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十一条（节选）　案情复杂的，经本机关主要负责人批准可以延长六个月。
完整前件与可选分支
-/
def check_edea94233596_31 : Rule :=
  ⟨"案情复杂的", "经本机关主要负责人批准可以延长六个月", .option⟩
theorem rule_edea94233596_31 (e : Evidence) :
    applyRule check_edea94233596_31 e = result check_edea94233596_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_31.response = .yes :=
  triggered_iff check_edea94233596_31 e
example : tests check_edea94233596_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十八条（节选）　权属纠纷当事人一方对权属纠纷证据有异议的，可以向法定鉴定机构申请鉴定。
完整前件与可选分支
-/
def check_edea94233596_38 : Rule :=
  ⟨"权属纠纷当事人一方对权属纠纷证据有异议的", "可以向法定鉴定机构申请鉴定", .option⟩
theorem rule_edea94233596_38 (e : Evidence) :
    applyRule check_edea94233596_38 e = result check_edea94233596_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_38.response = .yes :=
  triggered_iff check_edea94233596_38 e
example : tests check_edea94233596_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十四条（节选）　自然资源行政主管部门发现下级人民政府制定的规章、规范性文件与土地法律、法规相抵触的，可以提请本级人民政府予以撤销或者变更。
完整前件与可选分支
-/
def check_0955e979829f_14 : Rule :=
  ⟨"自然资源行政主管部门发现下级人民政府制定的规章、规范性文件与土地法律、法规相抵触的", "可以提请本级人民政府予以撤销或者变更", .option⟩
theorem rule_0955e979829f_14 (e : Evidence) :
    applyRule check_0955e979829f_14 e = result check_0955e979829f_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0955e979829f_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0955e979829f_14.response = .yes :=
  triggered_iff check_0955e979829f_14 e
example : tests check_0955e979829f_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十九条（节选）　在国务院批准的国土空间规划确定的城市和村庄、集镇建设用地范围内，为实施该规划而将永久基本农田以外的农用地转为建设用地的，由原批准机关或者其授权的机关批准。
完整前件与指定办理分支
-/
def check_0cca74435909_29 : Rule :=
  ⟨"在国务院批准的国土空间规划确定的城市和村庄、集镇建设用地范围内，为实施该规划而将永久基本农田以外的农用地转为建设用地的", "由原批准机关或者其授权的机关批准", .assignment⟩
theorem rule_0cca74435909_29 (e : Evidence) :
    applyRule check_0cca74435909_29 e = result check_0cca74435909_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0cca74435909_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0cca74435909_29.response = .yes :=
  triggered_iff check_0cca74435909_29 e
example : tests check_0cca74435909_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十七条（节选）　已签订征地补偿安置协议的被征收土地所有权人、使用权人未按照协议约定退出土地或者迁出房屋，经催告后仍不退出或者迁出的，设区的市、县（市、区）人民政府可以作出要求退出土地或者迁出房屋的书面决定。
完整前件与可选分支
-/
def check_0cca74435909_37 : Rule :=
  ⟨"已签订征地补偿安置协议的被征收土地所有权人、使用权人未按照协议约定退出土地或者迁出房屋，经催告后仍不退出或者迁出的", "设区的市、县（市、区）人民政府可以作出要求退出土地或者迁出房屋的书面决定", .option⟩
theorem rule_0cca74435909_37 (e : Evidence) :
    applyRule check_0cca74435909_37 e = result check_0cca74435909_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0cca74435909_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0cca74435909_37.response = .yes :=
  triggered_iff check_0cca74435909_37 e
example : tests check_0cca74435909_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十五条（节选）　因建设项目施工、地质勘查等需要临时使用土地的，由县级以上人民政府自然资源主管部门批准。
完整前件与指定办理分支
-/
def check_0cca74435909_55 : Rule :=
  ⟨"因建设项目施工、地质勘查等需要临时使用土地的", "由县级以上人民政府自然资源主管部门批准", .assignment⟩
theorem rule_0cca74435909_55 (e : Evidence) :
    applyRule check_0cca74435909_55 e = result check_0cca74435909_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0cca74435909_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0cca74435909_55.response = .yes :=
  triggered_iff check_0cca74435909_55 e
example : tests check_0cca74435909_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十五条（节选）　土壤污染责任人无法认定的，土地使用权人应当实施土壤污染风险管控和修复。
完整前件与应办分支
-/
def check_47c7ed41ecfb_35 : Rule :=
  ⟨"土壤污染责任人无法认定的", "土地使用权人应当实施土壤污染风险管控和修复", .duty⟩
theorem rule_47c7ed41ecfb_35 (e : Evidence) :
    applyRule check_47c7ed41ecfb_35 e = result check_47c7ed41ecfb_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_47c7ed41ecfb_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_47c7ed41ecfb_35.response = .yes :=
  triggered_iff check_47c7ed41ecfb_35 e
example : tests check_47c7ed41ecfb_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十七条（节选）　对重大土壤环境违法案件、突出土壤环境问题查处不力和社会反映强烈的，自治区、设区的市人民政府可以实施挂牌督办，责成所在地人民政府或者有关部门限期查处、整改。
完整前件与可选分支
-/
def check_47c7ed41ecfb_57 : Rule :=
  ⟨"对重大土壤环境违法案件、突出土壤环境问题查处不力和社会反映强烈的", "自治区、设区的市人民政府可以实施挂牌督办，责成所在地人民政府或者有关部门限期查处、整改", .option⟩
theorem rule_47c7ed41ecfb_57 (e : Evidence) :
    applyRule check_47c7ed41ecfb_57 e = result check_47c7ed41ecfb_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_47c7ed41ecfb_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_47c7ed41ecfb_57.response = .yes :=
  triggered_iff check_47c7ed41ecfb_57 e
example : tests check_47c7ed41ecfb_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二条（节选）　国家对地方金融组织的经营行为及其监督管理另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5d3eb1b531dd_2 : Rule :=
  ⟨"国家对地方金融组织的经营行为及其监督管理另有规定的", "从其规定", .referral⟩
theorem rule_5d3eb1b531dd_2 (e : Evidence) :
    applyRule check_5d3eb1b531dd_2 e = result check_5d3eb1b531dd_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d3eb1b531dd_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d3eb1b531dd_2.response = .yes :=
  triggered_iff check_5d3eb1b531dd_2 e
example : tests check_5d3eb1b531dd_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第二十条（节选）　工程建设采石、施工开挖破坏地质地貌的，建设单位应当在工程竣工验收前对破坏的坡面进行绿化或者治理。
完整前件与应办分支
-/
def check_092116ffa523_20 : Rule :=
  ⟨"工程建设采石、施工开挖破坏地质地貌的", "建设单位应当在工程竣工验收前对破坏的坡面进行绿化或者治理", .duty⟩
theorem rule_092116ffa523_20 (e : Evidence) :
    applyRule check_092116ffa523_20 e = result check_092116ffa523_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_092116ffa523_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_092116ffa523_20.response = .yes :=
  triggered_iff check_092116ffa523_20 e
example : tests check_092116ffa523_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十四条（节选）　未取得《商品房预售许可证》的，不得预售商品房。
完整前件与禁止分支
-/
def check_9dd09d1d19e5_24 : Rule :=
  ⟨"未取得《商品房预售许可证》的", "不得预售商品房", .ban⟩
theorem rule_9dd09d1d19e5_24 (e : Evidence) :
    applyRule check_9dd09d1d19e5_24 e = result check_9dd09d1d19e5_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd09d1d19e5_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd09d1d19e5_24.response = .yes :=
  triggered_iff check_9dd09d1d19e5_24 e
example : tests check_9dd09d1d19e5_24 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十五条（节选）　违反本条例第十七条规定，开发企业未经批准擅自变更项目性质和规划设计的，由自然资源行政主管部门按照城市规划管理法律、法规的有关规定处理。
完整前件与指定办理分支
-/
def check_9dd09d1d19e5_35 : Rule :=
  ⟨"违反本条例第十七条规定，开发企业未经批准擅自变更项目性质和规划设计的", "由自然资源行政主管部门按照城市规划管理法律、法规的有关规定处理", .assignment⟩
theorem rule_9dd09d1d19e5_35 (e : Evidence) :
    applyRule check_9dd09d1d19e5_35 e = result check_9dd09d1d19e5_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd09d1d19e5_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd09d1d19e5_35.response = .yes :=
  triggered_iff check_9dd09d1d19e5_35 e
example : tests check_9dd09d1d19e5_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十八条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_168518b7c9d2_18 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_168518b7c9d2_18 (e : Evidence) :
    applyRule check_168518b7c9d2_18 e = result check_168518b7c9d2_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_168518b7c9d2_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_168518b7c9d2_18.response = .yes :=
  triggered_iff check_168518b7c9d2_18 e
example : tests check_168518b7c9d2_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十九条（节选）　外商投资企业解除劳动合同，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_56290dbb403d_19 : Rule :=
  ⟨"外商投资企业解除劳动合同，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_56290dbb403d_19 (e : Evidence) :
    applyRule check_56290dbb403d_19 e = result check_56290dbb403d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56290dbb403d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56290dbb403d_19.response = .yes :=
  triggered_iff check_56290dbb403d_19 e
example : tests check_56290dbb403d_19 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十一条（节选）　各化解矛盾纠纷责任主体在处理行业性、专业性纠纷或者重大疑难复杂的纠纷时需要其他有关单位和人员参与配合的，可以申请同级负责统筹协调多元化解矛盾纠纷的机构协调处理。
完整前件与可选分支
-/
def check_e482dc81a3c5_31 : Rule :=
  ⟨"各化解矛盾纠纷责任主体在处理行业性、专业性纠纷或者重大疑难复杂的纠纷时需要其他有关单位和人员参与配合的", "可以申请同级负责统筹协调多元化解矛盾纠纷的机构协调处理", .option⟩
theorem rule_e482dc81a3c5_31 (e : Evidence) :
    applyRule check_e482dc81a3c5_31 e = result check_e482dc81a3c5_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e482dc81a3c5_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e482dc81a3c5_31.response = .yes :=
  triggered_iff check_e482dc81a3c5_31 e
example : tests check_e482dc81a3c5_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十三条（节选）　经回访发现化解矛盾纠纷不成功并可能影响社会稳定的，应当及时向同级负责统筹协调多元化解矛盾纠纷的机构和主管单位反馈报告。
完整前件与应办分支
-/
def check_e482dc81a3c5_33 : Rule :=
  ⟨"经回访发现化解矛盾纠纷不成功并可能影响社会稳定的", "应当及时向同级负责统筹协调多元化解矛盾纠纷的机构和主管单位反馈报告", .duty⟩
theorem rule_e482dc81a3c5_33 (e : Evidence) :
    applyRule check_e482dc81a3c5_33 e = result check_e482dc81a3c5_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e482dc81a3c5_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e482dc81a3c5_33.response = .yes :=
  triggered_iff check_e482dc81a3c5_33 e
example : tests check_e482dc81a3c5_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十条（节选）　自然人、法人和非法人组织需要获取无条件开放公共数据的，可以通过公共数据资源平台直接获取。
完整前件与可选分支
-/
def check_78b8edc354ce_40 : Rule :=
  ⟨"自然人、法人和非法人组织需要获取无条件开放公共数据的", "可以通过公共数据资源平台直接获取", .option⟩
theorem rule_78b8edc354ce_40 (e : Evidence) :
    applyRule check_78b8edc354ce_40 e = result check_78b8edc354ce_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78b8edc354ce_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78b8edc354ce_40.response = .yes :=
  triggered_iff check_78b8edc354ce_40 e
example : tests check_78b8edc354ce_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十六条（节选）　同一数据同时存在多个处理者的，各自应当承担相应的安全责任。
完整前件与应办分支
-/
def check_78b8edc354ce_66 : Rule :=
  ⟨"同一数据同时存在多个处理者的", "各自应当承担相应的安全责任", .duty⟩
theorem rule_78b8edc354ce_66 (e : Evidence) :
    applyRule check_78b8edc354ce_66 e = result check_78b8edc354ce_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78b8edc354ce_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78b8edc354ce_66.response = .yes :=
  triggered_iff check_78b8edc354ce_66 e
example : tests check_78b8edc354ce_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十一条（节选）　经评估不适宜由乡镇人民政府、街道办事处行使的，由自治区人民政府决定收回。
完整前件与指定办理分支
-/
def check_5a84430c13b4_41 : Rule :=
  ⟨"经评估不适宜由乡镇人民政府、街道办事处行使的", "由自治区人民政府决定收回", .assignment⟩
theorem rule_5a84430c13b4_41 (e : Evidence) :
    applyRule check_5a84430c13b4_41 e = result check_5a84430c13b4_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a84430c13b4_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a84430c13b4_41.response = .yes :=
  triggered_iff check_5a84430c13b4_41 e
example : tests check_5a84430c13b4_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十五条（节选）　因城市建设确需拆迁义务教育阶段学校的，规划、建设行政主管部门必须征求当地教育行政部门的意见，并报同级人民政府批准执行。
完整前件与应办分支
-/
def check_ef1d1c65a24d_15 : Rule :=
  ⟨"因城市建设确需拆迁义务教育阶段学校的", "规划、建设行政主管部门必须征求当地教育行政部门的意见，并报同级人民政府批准执行", .duty⟩
theorem rule_ef1d1c65a24d_15 (e : Evidence) :
    applyRule check_ef1d1c65a24d_15 e = result check_ef1d1c65a24d_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef1d1c65a24d_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef1d1c65a24d_15.response = .yes :=
  triggered_iff check_ef1d1c65a24d_15 e
example : tests check_ef1d1c65a24d_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十六条（节选）　如遇特殊原因不能与代表见面的，应当委托其他负责人参加，并说明情况。
完整前件与应办分支
-/
def check_ffa403c61c12_16 : Rule :=
  ⟨"如遇特殊原因不能与代表见面的", "应当委托其他负责人参加，并说明情况", .duty⟩
theorem rule_ffa403c61c12_16 (e : Evidence) :
    applyRule check_ffa403c61c12_16 e = result check_ffa403c61c12_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffa403c61c12_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffa403c61c12_16.response = .yes :=
  triggered_iff check_ffa403c61c12_16 e
example : tests check_ffa403c61c12_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第九条（节选）　施工路段不能通行的，施工单位应当事先在绕行路口予以公告。
完整前件与应办分支
-/
def check_88f858509487_9 : Rule :=
  ⟨"施工路段不能通行的", "施工单位应当事先在绕行路口予以公告", .duty⟩
theorem rule_88f858509487_9 (e : Evidence) :
    applyRule check_88f858509487_9 e = result check_88f858509487_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88f858509487_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88f858509487_9.response = .yes :=
  triggered_iff check_88f858509487_9 e
example : tests check_88f858509487_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十五条（节选）　经依法复核确有差错的，收费单位应当予以清退。
完整前件与应办分支
-/
def check_88f858509487_25 : Rule :=
  ⟨"经依法复核确有差错的", "收费单位应当予以清退", .duty⟩
theorem rule_88f858509487_25 (e : Evidence) :
    applyRule check_88f858509487_25 e = result check_88f858509487_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88f858509487_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88f858509487_25.response = .yes :=
  triggered_iff check_88f858509487_25 e
example : tests check_88f858509487_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十六条（节选）　既有政府还贷公路又有经营性公路的，应当统一使用自治区人民政府财政主管部门印制或者监制的车辆通行费专用票据。
完整前件与应办分支
-/
def check_88f858509487_26 : Rule :=
  ⟨"既有政府还贷公路又有经营性公路的", "应当统一使用自治区人民政府财政主管部门印制或者监制的车辆通行费专用票据", .duty⟩
theorem rule_88f858509487_26 (e : Evidence) :
    applyRule check_88f858509487_26 e = result check_88f858509487_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88f858509487_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88f858509487_26.response = .yes :=
  triggered_iff check_88f858509487_26 e
example : tests check_88f858509487_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十条（节选）　台湾同胞投资者开设具有先进技术的种植、养殖、保鲜、储运等农业项目，其用地通过出让或者租赁形式取得土地使用权的，出让金和租金可以给予优惠。
完整前件与可选分支
-/
def check_60290c8d1d1c_20 : Rule :=
  ⟨"台湾同胞投资者开设具有先进技术的种植、养殖、保鲜、储运等农业项目，其用地通过出让或者租赁形式取得土地使用权的", "出让金和租金可以给予优惠", .option⟩
theorem rule_60290c8d1d1c_20 (e : Evidence) :
    applyRule check_60290c8d1d1c_20 e = result check_60290c8d1d1c_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60290c8d1d1c_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60290c8d1d1c_20.response = .yes :=
  triggered_iff check_60290c8d1d1c_20 e
example : tests check_60290c8d1d1c_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十二条（节选）　对符合国家产业政策和贷款原则的，银行应当优先贷款。
完整前件与应办分支
-/
def check_60290c8d1d1c_22 : Rule :=
  ⟨"对符合国家产业政策和贷款原则的", "银行应当优先贷款", .duty⟩
theorem rule_60290c8d1d1c_22 (e : Evidence) :
    applyRule check_60290c8d1d1c_22 e = result check_60290c8d1d1c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60290c8d1d1c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60290c8d1d1c_22.response = .yes :=
  triggered_iff check_60290c8d1d1c_22 e
example : tests check_60290c8d1d1c_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十四条（节选）　汉语文出版物需要使用外国语言文字和少数民族语言文字的，应当用国家通用语言文字作必要的注释。
完整前件与应办分支
-/
def check_598f5d1b749b_14 : Rule :=
  ⟨"汉语文出版物需要使用外国语言文字和少数民族语言文字的", "应当用国家通用语言文字作必要的注释", .duty⟩
theorem rule_598f5d1b749b_14 (e : Evidence) :
    applyRule check_598f5d1b749b_14 e = result check_598f5d1b749b_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_598f5d1b749b_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_598f5d1b749b_14.response = .yes :=
  triggered_iff check_598f5d1b749b_14 e
example : tests check_598f5d1b749b_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第七条（节选）　确有必要和条件具备的，有关行政区域的共同上一级人民政府城乡规划主管部门应当组织当地编制跨行政区域的城镇体系规划，报共同上一级人民政府批准后实施。
完整前件与应办分支
-/
def check_eb01f3285929_7 : Rule :=
  ⟨"确有必要和条件具备的", "有关行政区域的共同上一级人民政府城乡规划主管部门应当组织当地编制跨行政区域的城镇体系规划，报共同上一级人民政府批准后实施", .duty⟩
theorem rule_eb01f3285929_7 (e : Evidence) :
    applyRule check_eb01f3285929_7 e = result check_eb01f3285929_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb01f3285929_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb01f3285929_7.response = .yes :=
  triggered_iff check_eb01f3285929_7 e
example : tests check_eb01f3285929_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十八条（节选）　因修改修建性详细规划或者建设工程设计方案的总平面图给利害关系人合法权益造成损失的，应当依法给予补偿。
完整前件与应办分支
-/
def check_eb01f3285929_18 : Rule :=
  ⟨"因修改修建性详细规划或者建设工程设计方案的总平面图给利害关系人合法权益造成损失的", "应当依法给予补偿", .duty⟩
theorem rule_eb01f3285929_18 (e : Evidence) :
    applyRule check_eb01f3285929_18 e = result check_eb01f3285929_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb01f3285929_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb01f3285929_18.response = .yes :=
  triggered_iff check_eb01f3285929_18 e
example : tests check_eb01f3285929_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
