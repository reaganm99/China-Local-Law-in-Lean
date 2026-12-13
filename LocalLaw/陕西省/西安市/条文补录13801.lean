import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十二条（节选）　不可移动文物的利用应当确保文物安全，发挥文物的公共文化服务和社会教育功能，防止不当利用、过度开发。
适用语境与履行义务
-/
def check_01dfc3440344_42 : Rule :=
  ⟨"不可移动文物的利用", "不可移动文物的利用", "", "确保文物安全，发挥文物的公共文化服务和社会教育功能，防止不当利用、过度开发", .duty⟩
theorem rule_01dfc3440344_42 (e : Evidence) :
    review check_01dfc3440344_42 e = outcome check_01dfc3440344_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dfc3440344_42.context = .yes ∧ e.party check_01dfc3440344_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dfc3440344_42.action = .yes ∧ qualification check_01dfc3440344_42 e = .yes :=
  review_iff check_01dfc3440344_42 e
example : tests check_01dfc3440344_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十二条（节选）　设立中等职业教育机构，应当具备与所办专业和办学规模相适应的校舍、师资及教学、实验、实习等基本办学条件。
适用语境与履行义务
-/
def check_ab9b3469abc2_12 : Rule :=
  ⟨"设立中等职业教育机构", "设立中等职业教育机构", "", "具备与所办专业和办学规模相适应的校舍、师资及教学、实验、实习等基本办学条件", .duty⟩
theorem rule_ab9b3469abc2_12 (e : Evidence) :
    review check_ab9b3469abc2_12 e = outcome check_ab9b3469abc2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab9b3469abc2_12.context = .yes ∧ e.party check_ab9b3469abc2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab9b3469abc2_12.action = .yes ∧ qualification check_ab9b3469abc2_12 e = .yes :=
  review_iff check_ab9b3469abc2_12 e
example : tests check_ab9b3469abc2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十六条（节选）　各级人民政府对消费者协会履行职能应当予以支持。
适用语境与履行义务
-/
def check_7193f0a2cdcc_26 : Rule :=
  ⟨"各级人民政府对消费者协会履行职能", "各级人民政府对消费者协会履行职能", "", "予以支持", .duty⟩
theorem rule_7193f0a2cdcc_26 (e : Evidence) :
    review check_7193f0a2cdcc_26 e = outcome check_7193f0a2cdcc_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7193f0a2cdcc_26.context = .yes ∧ e.party check_7193f0a2cdcc_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7193f0a2cdcc_26.action = .yes ∧ qualification check_7193f0a2cdcc_26 e = .yes :=
  review_iff check_7193f0a2cdcc_26 e
example : tests check_7193f0a2cdcc_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第八条（节选）　对损害、破坏城市市容环境卫生的行为，有权劝阻和举报。
适用语境与行使权利
-/
def check_1ea097c8c981_8 : Rule :=
  ⟨"对损害、破坏城市市容环境卫生的行为", "对损害、破坏城市市容环境卫生的行为", "", "劝阻和举报", .right⟩
theorem rule_1ea097c8c981_8 (e : Evidence) :
    review check_1ea097c8c981_8 e = outcome check_1ea097c8c981_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea097c8c981_8.context = .yes ∧ e.party check_1ea097c8c981_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea097c8c981_8.action = .yes ∧ qualification check_1ea097c8c981_8 e = .yes :=
  review_iff check_1ea097c8c981_8 e
example : tests check_1ea097c8c981_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十六条（节选）　城管执法部门采取行政强制措施的，应当正确适用法律法规，选择适当的方式，最大限度的减少当事人的损失。
适用语境与履行义务
-/
def check_48651fa8bb4e_26 : Rule :=
  ⟨"城管执法部门采取行政强制措施的", "城管执法部门采取行政强制措施的", "", "正确适用法律法规，选择适当的方式，最大限度的减少当事人的损失", .duty⟩
theorem rule_48651fa8bb4e_26 (e : Evidence) :
    review check_48651fa8bb4e_26 e = outcome check_48651fa8bb4e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_48651fa8bb4e_26.context = .yes ∧ e.party check_48651fa8bb4e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48651fa8bb4e_26.action = .yes ∧ qualification check_48651fa8bb4e_26 e = .yes :=
  review_iff check_48651fa8bb4e_26 e
example : tests check_48651fa8bb4e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十七条（节选）　城市绿化项目优先使用乡土植物，注重市树、市花种植，均衡配置乔木、灌木、地被植物和花卉，保持植物群落的多样性和合理性，种植行道树应当选用高大浓荫树种。
适用语境与履行义务
-/
def check_b6800c02fabb_17 : Rule :=
  ⟨"城市绿化项目优先使用乡土植物，注重市树、市花种植，均衡配置乔木、灌木、地被植物和花卉，保持植物群落的多样性和合理性", "种植行道树", "", "选用高大浓荫树种", .duty⟩
theorem rule_b6800c02fabb_17 (e : Evidence) :
    review check_b6800c02fabb_17 e = outcome check_b6800c02fabb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6800c02fabb_17.context = .yes ∧ e.party check_b6800c02fabb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6800c02fabb_17.action = .yes ∧ qualification check_b6800c02fabb_17 e = .yes :=
  review_iff check_b6800c02fabb_17 e
example : tests check_b6800c02fabb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第四十四条（节选）　因重大庆典、大型群众性活动等管理需要，可以规定临时限制排放建筑垃圾的时间和区域。
适用语境与选择办理
-/
def check_d115a318d2bd_44 : Rule :=
  ⟨"因重大庆典、大型群众性活动等管理需要", "因重大庆典、大型群众性活动等管理需要", "", "规定临时限制排放建筑垃圾的时间和区域", .choice⟩
theorem rule_d115a318d2bd_44 (e : Evidence) :
    review check_d115a318d2bd_44 e = outcome check_d115a318d2bd_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d115a318d2bd_44.context = .yes ∧ e.party check_d115a318d2bd_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d115a318d2bd_44.action = .yes ∧ qualification check_d115a318d2bd_44 e = .yes :=
  review_iff check_d115a318d2bd_44 e
example : tests check_d115a318d2bd_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十七条（节选）　户外广告设施达到设计使用年限，设置权人应当予以更新。
适用语境与履行义务
-/
def check_99a294d7202d_37 : Rule :=
  ⟨"户外广告设施达到设计使用年限", "设置权人", "", "予以更新", .duty⟩
theorem rule_99a294d7202d_37 (e : Evidence) :
    review check_99a294d7202d_37 e = outcome check_99a294d7202d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_99a294d7202d_37.context = .yes ∧ e.party check_99a294d7202d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99a294d7202d_37.action = .yes ∧ qualification check_99a294d7202d_37 e = .yes :=
  review_iff check_99a294d7202d_37 e
example : tests check_99a294d7202d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第二十二条（节选）　对表现突出的献血者和捐献者，有关部门应当给予表彰、奖励。
适用语境与履行义务
-/
def check_b941546247ee_22 : Rule :=
  ⟨"对表现突出的献血者和捐献者", "有关部门", "", "给予表彰、奖励", .duty⟩
theorem rule_b941546247ee_22 (e : Evidence) :
    review check_b941546247ee_22 e = outcome check_b941546247ee_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b941546247ee_22.context = .yes ∧ e.party check_b941546247ee_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b941546247ee_22.action = .yes ∧ qualification check_b941546247ee_22 e = .yes :=
  review_iff check_b941546247ee_22 e
example : tests check_b941546247ee_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十七条（节选）　被抽测车辆的所有人或者使用人应当配合检查。
适用语境与履行义务
-/
def check_ae33cec9d551_27 : Rule :=
  ⟨"被抽测车辆的所有人或者使用人", "被抽测车辆的所有人或者使用人", "", "配合检查", .duty⟩
theorem rule_ae33cec9d551_27 (e : Evidence) :
    review check_ae33cec9d551_27 e = outcome check_ae33cec9d551_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae33cec9d551_27.context = .yes ∧ e.party check_ae33cec9d551_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae33cec9d551_27.action = .yes ∧ qualification check_ae33cec9d551_27 e = .yes :=
  review_iff check_ae33cec9d551_27 e
example : tests check_ae33cec9d551_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十九条（节选）　其他新建和既有民用建筑所有权人应当逐步建立能耗监测信息系统。
适用语境与履行义务
-/
def check_954c46650cc6_49 : Rule :=
  ⟨"其他新建和既有民用建筑所有权人", "其他新建和既有民用建筑所有权人", "", "逐步建立能耗监测信息系统", .duty⟩
theorem rule_954c46650cc6_49 (e : Evidence) :
    review check_954c46650cc6_49 e = outcome check_954c46650cc6_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_954c46650cc6_49.context = .yes ∧ e.party check_954c46650cc6_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_954c46650cc6_49.action = .yes ∧ qualification check_954c46650cc6_49 e = .yes :=
  review_iff check_954c46650cc6_49 e
example : tests check_954c46650cc6_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十一条（节选）　企业事业单位和其他生产经营者违反法律法规规定排放污染物，造成或者可能造成严重污染的，生态环境主管部门和其他负有水环境保护监督管理职责的部门，可以查封、扣押造成污染物排放的设施、设备。
适用语境与选择办理
-/
def check_13c7196527c7_21 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反法律法规规定排放污染物，造成或者可能造成严重污染的，生态环境主管部门和其他负有水环境保护监督管理职责的部门", "企业事业单位和其他生产经营者违反法律法规规定排放污染物，造成或者可能造成严重污染的，生态环境主管部门和其他负有水环境保护监督管理职责的部门", "", "查封、扣押造成污染物排放的设施、设备", .choice⟩
theorem rule_13c7196527c7_21 (e : Evidence) :
    review check_13c7196527c7_21 e = outcome check_13c7196527c7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c7196527c7_21.context = .yes ∧ e.party check_13c7196527c7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c7196527c7_21.action = .yes ∧ qualification check_13c7196527c7_21 e = .yes :=
  review_iff check_13c7196527c7_21 e
example : tests check_13c7196527c7_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十二条（节选）　市、区县人民政府应当根据调查评估意见组织开展水环境污染防治、保护与修复。
适用语境与履行义务
-/
def check_13c7196527c7_22 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "根据调查评估意见组织开展水环境污染防治、保护与修复", .duty⟩
theorem rule_13c7196527c7_22 (e : Evidence) :
    review check_13c7196527c7_22 e = outcome check_13c7196527c7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c7196527c7_22.context = .yes ∧ e.party check_13c7196527c7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c7196527c7_22.action = .yes ∧ qualification check_13c7196527c7_22 e = .yes :=
  review_iff check_13c7196527c7_22 e
example : tests check_13c7196527c7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十条（节选）　湿地名录应当明确湿地的名称、类型、保护级别、保护范围、保护部门、责任单位等事项。
适用语境与履行义务
-/
def check_216763adea20_20 : Rule :=
  ⟨"湿地名录", "湿地名录", "", "明确湿地的名称、类型、保护级别、保护范围、保护部门、责任单位等事项", .duty⟩
theorem rule_216763adea20_20 (e : Evidence) :
    review check_216763adea20_20 e = outcome check_216763adea20_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_216763adea20_20.context = .yes ∧ e.party check_216763adea20_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_216763adea20_20.action = .yes ∧ qualification check_216763adea20_20 e = .yes :=
  review_iff check_216763adea20_20 e
example : tests check_216763adea20_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十五条（节选）　景观慢行系统应当安全、连续、开放，与区域环境和自然景观相融合。
适用语境与履行义务
-/
def check_fb8aa0af7602_15 : Rule :=
  ⟨"景观慢行系统", "景观慢行系统", "", "安全、连续、开放，与区域环境和自然景观相融合", .duty⟩
theorem rule_fb8aa0af7602_15 (e : Evidence) :
    review check_fb8aa0af7602_15 e = outcome check_fb8aa0af7602_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb8aa0af7602_15.context = .yes ∧ e.party check_fb8aa0af7602_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb8aa0af7602_15.action = .yes ∧ qualification check_fb8aa0af7602_15 e = .yes :=
  review_iff check_fb8aa0af7602_15 e
example : tests check_fb8aa0af7602_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十五条（节选）　市、相关区县人民政府应当在国土空间规划中确定秦岭范围内的生态、农业、城镇空间布局，划定和落实生态保护红线、永久基本农田、城镇开发边界，分区分类实施用途管制。
适用语境与履行义务
-/
def check_d3c2dd0ec7f5_25 : Rule :=
  ⟨"市、相关区县人民政府", "市、相关区县人民政府", "", "在国土空间规划中确定秦岭范围内的生态、农业、城镇空间布局，划定和落实生态保护红线、永久基本农田、城镇开发边界，分区分类实施用途管制", .duty⟩
theorem rule_d3c2dd0ec7f5_25 (e : Evidence) :
    review check_d3c2dd0ec7f5_25 e = outcome check_d3c2dd0ec7f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3c2dd0ec7f5_25.context = .yes ∧ e.party check_d3c2dd0ec7f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3c2dd0ec7f5_25.action = .yes ∧ qualification check_d3c2dd0ec7f5_25 e = .yes :=
  review_iff check_d3c2dd0ec7f5_25 e
example : tests check_d3c2dd0ec7f5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十九条（节选）　未经统计机构依法审批、不符合制表规范及超过执行期限的统计调查表，统计调查对象有权拒绝填报。
适用语境与行使权利
-/
def check_96b0e35bfeda_19 : Rule :=
  ⟨"未经统计机构依法审批、不符合制表规范及超过执行期限的统计调查表", "统计调查对象", "", "拒绝填报", .right⟩
theorem rule_96b0e35bfeda_19 (e : Evidence) :
    review check_96b0e35bfeda_19 e = outcome check_96b0e35bfeda_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_96b0e35bfeda_19.context = .yes ∧ e.party check_96b0e35bfeda_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96b0e35bfeda_19.action = .yes ∧ qualification check_96b0e35bfeda_19 e = .yes :=
  review_iff check_96b0e35bfeda_19 e
example : tests check_96b0e35bfeda_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第三十一条（节选）　遇有障碍时，公交车可以临时借用相邻车道行驶。
适用语境与选择办理
-/
def check_7a974c3dd5b4_31 : Rule :=
  ⟨"遇有障碍时", "公交车", "", "临时借用相邻车道行驶", .choice⟩
theorem rule_7a974c3dd5b4_31 (e : Evidence) :
    review check_7a974c3dd5b4_31 e = outcome check_7a974c3dd5b4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a974c3dd5b4_31.context = .yes ∧ e.party check_7a974c3dd5b4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a974c3dd5b4_31.action = .yes ∧ qualification check_7a974c3dd5b4_31 e = .yes :=
  review_iff check_7a974c3dd5b4_31 e
example : tests check_7a974c3dd5b4_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文节选
第十三条（节选）　父母或者其他监护人应当教育、约束未成年人遵守本条例。
适用语境与履行义务
-/
def check_f28e34783284_13 : Rule :=
  ⟨"父母或者其他监护人", "父母或者其他监护人", "", "教育、约束未成年人遵守本条例", .duty⟩
theorem rule_f28e34783284_13 (e : Evidence) :
    review check_f28e34783284_13 e = outcome check_f28e34783284_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f28e34783284_13.context = .yes ∧ e.party check_f28e34783284_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f28e34783284_13.action = .yes ∧ qualification check_f28e34783284_13 e = .yes :=
  review_iff check_f28e34783284_13 e
example : tests check_f28e34783284_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第十二条（节选）　未经登记，不得养犬。
适用语境与禁止行为
-/
def check_763c0c26e42b_12 : Rule :=
  ⟨"未经登记", "未经登记", "", "养犬", .ban⟩
theorem rule_763c0c26e42b_12 (e : Evidence) :
    review check_763c0c26e42b_12 e = outcome check_763c0c26e42b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_763c0c26e42b_12.context = .yes ∧ e.party check_763c0c26e42b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_763c0c26e42b_12.action = .yes ∧ qualification check_763c0c26e42b_12 e = .yes :=
  review_iff check_763c0c26e42b_12 e
example : tests check_763c0c26e42b_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
