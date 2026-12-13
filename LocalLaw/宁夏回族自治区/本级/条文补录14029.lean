import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第七十一条（节选）　街道办事处履行乡村振兴促进相关职责的，适用本条例关于乡（镇）人民政府的规定。
完整前件与适用依据分支
-/
def check_c19e42ea53c4_71 : Rule :=
  ⟨"街道办事处履行乡村振兴促进相关职责的", "适用本条例关于乡（镇）人民政府的规定", .referral⟩
theorem rule_c19e42ea53c4_71 (e : Evidence) :
    applyRule check_c19e42ea53c4_71 e = result check_c19e42ea53c4_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c19e42ea53c4_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c19e42ea53c4_71.response = .yes :=
  triggered_iff check_c19e42ea53c4_71 e
example : tests check_c19e42ea53c4_71 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十条（节选）　以代销或者联营等形式销售产品的，代销者或者联营销售者应当承担与销售者同样的产品质量责任和义务。
完整前件与应办分支
-/
def check_1b117e7da3da_30 : Rule :=
  ⟨"以代销或者联营等形式销售产品的", "代销者或者联营销售者应当承担与销售者同样的产品质量责任和义务", .duty⟩
theorem rule_1b117e7da3da_30 (e : Evidence) :
    applyRule check_1b117e7da3da_30 e = result check_1b117e7da3da_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b117e7da3da_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b117e7da3da_30.response = .yes :=
  triggered_iff check_1b117e7da3da_30 e
example : tests check_1b117e7da3da_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十二条（节选）　属于生产者、供货方责任的，销售者可以依法追偿。
完整前件与可选分支
-/
def check_1b117e7da3da_32 : Rule :=
  ⟨"属于生产者、供货方责任的", "销售者可以依法追偿", .option⟩
theorem rule_1b117e7da3da_32 (e : Evidence) :
    applyRule check_1b117e7da3da_32 e = result check_1b117e7da3da_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b117e7da3da_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b117e7da3da_32.response = .yes :=
  triggered_iff check_1b117e7da3da_32 e
example : tests check_1b117e7da3da_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十二条（节选）　获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，可以按照规定获得扶助。
完整前件与可选分支
-/
def check_d5e54530b5b8_42 : Rule :=
  ⟨"获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的", "可以按照规定获得扶助", .option⟩
theorem rule_d5e54530b5b8_42 (e : Evidence) :
    applyRule check_d5e54530b5b8_42 e = result check_d5e54530b5b8_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e54530b5b8_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e54530b5b8_42.response = .yes :=
  triggered_iff check_d5e54530b5b8_42 e
example : tests check_d5e54530b5b8_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十六条（节选）　在国家提倡一对夫妻生育一个子女期间，领取《独生子女父母光荣证》后再生育的，应当收回并注销其《独生子女父母光荣证》，停止享受独生子女父母奖励优惠待遇。
完整前件与应办分支
-/
def check_d5e54530b5b8_46 : Rule :=
  ⟨"在国家提倡一对夫妻生育一个子女期间，领取《独生子女父母光荣证》后再生育的", "应当收回并注销其《独生子女父母光荣证》，停止享受独生子女父母奖励优惠待遇", .duty⟩
theorem rule_d5e54530b5b8_46 (e : Evidence) :
    applyRule check_d5e54530b5b8_46 e = result check_d5e54530b5b8_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d5e54530b5b8_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d5e54530b5b8_46.response = .yes :=
  triggered_iff check_d5e54530b5b8_46 e
example : tests check_d5e54530b5b8_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第九条（节选）　（二）设区的市、县（市、区）设立人才中介服务机构的，由同级人力资源社会保障行政部门审批。
完整前件与指定办理分支
-/
def check_16809ba9a83b_9 : Rule :=
  ⟨"（二）设区的市、县（市、区）设立人才中介服务机构的", "由同级人力资源社会保障行政部门审批", .assignment⟩
theorem rule_16809ba9a83b_9 (e : Evidence) :
    applyRule check_16809ba9a83b_9 e = result check_16809ba9a83b_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16809ba9a83b_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16809ba9a83b_9.response = .yes :=
  triggered_iff check_16809ba9a83b_9 e
example : tests check_16809ba9a83b_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十条（节选）　互联网信息服务提供者专营或者兼营人才中介服务的，应当向自治区人力资源社会保障行政部门申请许可证。
完整前件与应办分支
-/
def check_16809ba9a83b_10 : Rule :=
  ⟨"互联网信息服务提供者专营或者兼营人才中介服务的", "应当向自治区人力资源社会保障行政部门申请许可证", .duty⟩
theorem rule_16809ba9a83b_10 (e : Evidence) :
    applyRule check_16809ba9a83b_10 e = result check_16809ba9a83b_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16809ba9a83b_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16809ba9a83b_10.response = .yes :=
  triggered_iff check_16809ba9a83b_10 e
example : tests check_16809ba9a83b_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十二条（节选）　用人单位跨行政区域招聘人才的，有关部门应当提供便利条件。
完整前件与应办分支
-/
def check_16809ba9a83b_22 : Rule :=
  ⟨"用人单位跨行政区域招聘人才的", "有关部门应当提供便利条件", .duty⟩
theorem rule_16809ba9a83b_22 (e : Evidence) :
    applyRule check_16809ba9a83b_22 e = result check_16809ba9a83b_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16809ba9a83b_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16809ba9a83b_22.response = .yes :=
  triggered_iff check_16809ba9a83b_22 e
example : tests check_16809ba9a83b_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第九条（节选）　由常务委员会任命的其他国家机关工作人员，在自治区人民代表大会换届后继续担任原职务的，不再提请重新任命。
完整前件与排除分支
-/
def check_68a99bfa92ab_9 : Rule :=
  ⟨"由常务委员会任命的其他国家机关工作人员，在自治区人民代表大会换届后继续担任原职务的", "不再提请重新任命", .exclusion⟩
theorem rule_68a99bfa92ab_9 (e : Evidence) :
    applyRule check_68a99bfa92ab_9 e = result check_68a99bfa92ab_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68a99bfa92ab_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68a99bfa92ab_9.response = .yes :=
  triggered_iff check_68a99bfa92ab_9 e
example : tests check_68a99bfa92ab_9 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十九条（节选）　常务委员会任命和批准任命的国家机关工作人员受到政务处分的，监察委员会应当向常务委员会备案。
完整前件与应办分支
-/
def check_68a99bfa92ab_39 : Rule :=
  ⟨"常务委员会任命和批准任命的国家机关工作人员受到政务处分的", "监察委员会应当向常务委员会备案", .duty⟩
theorem rule_68a99bfa92ab_39 (e : Evidence) :
    applyRule check_68a99bfa92ab_39 e = result check_68a99bfa92ab_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68a99bfa92ab_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68a99bfa92ab_39.response = .yes :=
  triggered_iff check_68a99bfa92ab_39 e
example : tests check_68a99bfa92ab_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二十条（节选）　常务委员会组成人员是专门委员会组成人员的，应当积极参加专门委员会的工作，遵守专门委员会的工作规则和制度。
完整前件与应办分支
-/
def check_f1655069e720_20 : Rule :=
  ⟨"常务委员会组成人员是专门委员会组成人员的", "应当积极参加专门委员会的工作，遵守专门委员会的工作规则和制度", .duty⟩
theorem rule_f1655069e720_20 (e : Evidence) :
    applyRule check_f1655069e720_20 e = result check_f1655069e720_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1655069e720_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1655069e720_20.response = .yes :=
  triggered_iff check_f1655069e720_20 e
example : tests check_f1655069e720_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十六条（节选）　公民、法人或者其他组织认为人民调解委员会、人民调解员在调解工作中损害其合法权益或者有其他违法行为的，可以向县级人民政府司法行政部门举报。
完整前件与可选分支
-/
def check_ccf5c4647fde_36 : Rule :=
  ⟨"公民、法人或者其他组织认为人民调解委员会、人民调解员在调解工作中损害其合法权益或者有其他违法行为的", "可以向县级人民政府司法行政部门举报", .option⟩
theorem rule_ccf5c4647fde_36 (e : Evidence) :
    applyRule check_ccf5c4647fde_36 e = result check_ccf5c4647fde_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ccf5c4647fde_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ccf5c4647fde_36.response = .yes :=
  triggered_iff check_ccf5c4647fde_36 e
example : tests check_ccf5c4647fde_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第九条（节选）　一项服务包含多个项目和标准的，经营者应当在显著位置明确标示每一个分解项目和收费标准。
完整前件与应办分支
-/
def check_3496d91579d0_9 : Rule :=
  ⟨"一项服务包含多个项目和标准的", "经营者应当在显著位置明确标示每一个分解项目和收费标准", .duty⟩
theorem rule_3496d91579d0_9 (e : Evidence) :
    applyRule check_3496d91579d0_9 e = result check_3496d91579d0_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3496d91579d0_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3496d91579d0_9.response = .yes :=
  triggered_iff check_3496d91579d0_9 e
example : tests check_3496d91579d0_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十七条（节选）　制定、调整实行政府指导价或者政府定价的商品和服务价格涉及社会公众利益的，应当进行社会稳定风险评估。
完整前件与应办分支
-/
def check_3496d91579d0_17 : Rule :=
  ⟨"制定、调整实行政府指导价或者政府定价的商品和服务价格涉及社会公众利益的", "应当进行社会稳定风险评估", .duty⟩
theorem rule_3496d91579d0_17 (e : Evidence) :
    applyRule check_3496d91579d0_17 e = result check_3496d91579d0_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3496d91579d0_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3496d91579d0_17.response = .yes :=
  triggered_iff check_3496d91579d0_17 e
example : tests check_3496d91579d0_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十九条（节选）　违反本条例规定，法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5c38f80eb4a8_69 : Rule :=
  ⟨"违反本条例规定，法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_5c38f80eb4a8_69 (e : Evidence) :
    applyRule check_5c38f80eb4a8_69 e = result check_5c38f80eb4a8_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c38f80eb4a8_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c38f80eb4a8_69.response = .yes :=
  triggered_iff check_5c38f80eb4a8_69 e
example : tests check_5c38f80eb4a8_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二条（节选）　在自治区行政区域内从事城镇供热规划、建设、经营、管理以及热用户用热的，适用本条例。
完整前件与适用依据分支
-/
def check_99fc5d1f9424_2 : Rule :=
  ⟨"在自治区行政区域内从事城镇供热规划、建设、经营、管理以及热用户用热的", "适用本条例", .referral⟩
theorem rule_99fc5d1f9424_2 (e : Evidence) :
    applyRule check_99fc5d1f9424_2 e = result check_99fc5d1f9424_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99fc5d1f9424_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99fc5d1f9424_2.response = .yes :=
  triggered_iff check_99fc5d1f9424_2 e
example : tests check_99fc5d1f9424_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第二十四条（节选）　热用户认为室内温度不达标的，可以向供热单位反映。
完整前件与可选分支
-/
def check_99fc5d1f9424_24 : Rule :=
  ⟨"热用户认为室内温度不达标的", "可以向供热单位反映", .option⟩
theorem rule_99fc5d1f9424_24 (e : Evidence) :
    applyRule check_99fc5d1f9424_24 e = result check_99fc5d1f9424_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99fc5d1f9424_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99fc5d1f9424_24.response = .yes :=
  triggered_iff check_99fc5d1f9424_24 e
example : tests check_99fc5d1f9424_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十二条（节选）　供电企业维护和抢修供用电设施利用相邻不动产的，不动产权利人应当提供必要的便利。
完整前件与应办分支
-/
def check_83a6481c4672_12 : Rule :=
  ⟨"供电企业维护和抢修供用电设施利用相邻不动产的", "不动产权利人应当提供必要的便利", .duty⟩
theorem rule_83a6481c4672_12 (e : Evidence) :
    applyRule check_83a6481c4672_12 e = result check_83a6481c4672_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_83a6481c4672_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_83a6481c4672_12.response = .yes :=
  triggered_iff check_83a6481c4672_12 e
example : tests check_83a6481c4672_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十三条（节选）　涉及生活用电的，应当重新办理用电手续。
完整前件与应办分支
-/
def check_83a6481c4672_23 : Rule :=
  ⟨"涉及生活用电的", "应当重新办理用电手续", .duty⟩
theorem rule_83a6481c4672_23 (e : Evidence) :
    applyRule check_83a6481c4672_23 e = result check_83a6481c4672_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_83a6481c4672_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_83a6481c4672_23.response = .yes :=
  triggered_iff check_83a6481c4672_23 e
example : tests check_83a6481c4672_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十八条（节选）　消费者索要购货凭证或者服务单据、凭证的，经营者必须出具。
完整前件与应办分支
-/
def check_3bcca7453f14_18 : Rule :=
  ⟨"消费者索要购货凭证或者服务单据、凭证的", "经营者必须出具", .duty⟩
theorem rule_3bcca7453f14_18 (e : Evidence) :
    applyRule check_3bcca7453f14_18 e = result check_3bcca7453f14_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3bcca7453f14_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3bcca7453f14_18.response = .yes :=
  triggered_iff check_3bcca7453f14_18 e
example : tests check_3bcca7453f14_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十六条（节选）　公证机构发现当事人提供虚假证明材料的，应当及时通报公证协会、司法行政部门以及相关主管部门。
完整前件与应办分支
-/
def check_84a55c1379d8_36 : Rule :=
  ⟨"公证机构发现当事人提供虚假证明材料的", "应当及时通报公证协会、司法行政部门以及相关主管部门", .duty⟩
theorem rule_84a55c1379d8_36 (e : Evidence) :
    applyRule check_84a55c1379d8_36 e = result check_84a55c1379d8_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84a55c1379d8_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84a55c1379d8_36.response = .yes :=
  triggered_iff check_84a55c1379d8_36 e
example : tests check_84a55c1379d8_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十二条（节选）　经批准在自然保护区内建设的工程项目，依法需要办理相关手续的，有关单位和个人应当依法办理。
完整前件与应办分支
-/
def check_e8e069265bd5_12 : Rule :=
  ⟨"经批准在自然保护区内建设的工程项目，依法需要办理相关手续的", "有关单位和个人应当依法办理", .duty⟩
theorem rule_e8e069265bd5_12 (e : Evidence) :
    applyRule check_e8e069265bd5_12 e = result check_e8e069265bd5_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8e069265bd5_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8e069265bd5_12.response = .yes :=
  triggered_iff check_e8e069265bd5_12 e
example : tests check_e8e069265bd5_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十一条（节选）　老城区和已建成居住（小）区无养老服务设施或者现有设施不能满足老年人需要的，应当增建或者通过购置、置换、租赁等方式建设养老服务设施。
完整前件与应办分支
-/
def check_89febef5e369_11 : Rule :=
  ⟨"老城区和已建成居住（小）区无养老服务设施或者现有设施不能满足老年人需要的", "应当增建或者通过购置、置换、租赁等方式建设养老服务设施", .duty⟩
theorem rule_89febef5e369_11 (e : Evidence) :
    applyRule check_89febef5e369_11 e = result check_89febef5e369_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89febef5e369_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89febef5e369_11.response = .yes :=
  triggered_iff check_89febef5e369_11 e
example : tests check_89febef5e369_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三条（节选）　在自治区行政区域内从事农业机械科研、推广、生产、销售、使用、维修、教育培训和管理活动的，适用本条例。
完整前件与适用依据分支
-/
def check_7e82613b92be_3 : Rule :=
  ⟨"在自治区行政区域内从事农业机械科研、推广、生产、销售、使用、维修、教育培训和管理活动的", "适用本条例", .referral⟩
theorem rule_7e82613b92be_3 (e : Evidence) :
    applyRule check_7e82613b92be_3 e = result check_7e82613b92be_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e82613b92be_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e82613b92be_3.response = .yes :=
  triggered_iff check_7e82613b92be_3 e
example : tests check_7e82613b92be_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第九条（节选）　提交的证明、凭证不全的，应当当场告知申请人需要补正的全部内容。
完整前件与应办分支
-/
def check_d56eaefacec4_9 : Rule :=
  ⟨"提交的证明、凭证不全的", "应当当场告知申请人需要补正的全部内容", .duty⟩
theorem rule_d56eaefacec4_9 (e : Evidence) :
    applyRule check_d56eaefacec4_9 e = result check_d56eaefacec4_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_9.response = .yes :=
  triggered_iff check_d56eaefacec4_9 e
example : tests check_d56eaefacec4_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十一条（节选）　拖拉机、联合收割机的证书、牌照丢失或者损毁的，所有人应当向原核发证书、牌照的机关提出补发申请，并提交本人身份证明和相关材料。
完整前件与应办分支
-/
def check_d56eaefacec4_11 : Rule :=
  ⟨"拖拉机、联合收割机的证书、牌照丢失或者损毁的", "所有人应当向原核发证书、牌照的机关提出补发申请，并提交本人身份证明和相关材料", .duty⟩
theorem rule_d56eaefacec4_11 (e : Evidence) :
    applyRule check_d56eaefacec4_11 e = result check_d56eaefacec4_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_11.response = .yes :=
  triggered_iff check_d56eaefacec4_11 e
example : tests check_d56eaefacec4_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十四条（节选）　申请注销登记的，其所有人应当向原登记机关提交本人身份证明和拖拉机、联合收割机的来源证明，并交回原登记证书和牌照。
完整前件与应办分支
-/
def check_d56eaefacec4_14 : Rule :=
  ⟨"申请注销登记的", "其所有人应当向原登记机关提交本人身份证明和拖拉机、联合收割机的来源证明，并交回原登记证书和牌照", .duty⟩
theorem rule_d56eaefacec4_14 (e : Evidence) :
    applyRule check_d56eaefacec4_14 e = result check_d56eaefacec4_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_14.response = .yes :=
  triggered_iff check_d56eaefacec4_14 e
example : tests check_d56eaefacec4_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十五条（节选）　新购置的拖拉机、联合收割机尚未登记，需要临时使用的，其所有人应当向县级以上人民政府农业机械化主管部门申请领取临时号牌。
完整前件与应办分支
-/
def check_d56eaefacec4_15 : Rule :=
  ⟨"新购置的拖拉机、联合收割机尚未登记，需要临时使用的", "其所有人应当向县级以上人民政府农业机械化主管部门申请领取临时号牌", .duty⟩
theorem rule_d56eaefacec4_15 (e : Evidence) :
    applyRule check_d56eaefacec4_15 e = result check_d56eaefacec4_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_15.response = .yes :=
  triggered_iff check_d56eaefacec4_15 e
example : tests check_d56eaefacec4_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十八条（节选）　驾驶操作人员年满七十周岁的，县级以上人民政府农业机械化主管部门应当注销其驾驶操作证件。
完整前件与应办分支
-/
def check_d56eaefacec4_18 : Rule :=
  ⟨"驾驶操作人员年满七十周岁的", "县级以上人民政府农业机械化主管部门应当注销其驾驶操作证件", .duty⟩
theorem rule_d56eaefacec4_18 (e : Evidence) :
    applyRule check_d56eaefacec4_18 e = result check_d56eaefacec4_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_18.response = .yes :=
  triggered_iff check_d56eaefacec4_18 e
example : tests check_d56eaefacec4_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十九条（节选）　未经审验或者审验不合格的，不得继续驾驶操作拖拉机、联合收割机。
完整前件与禁止分支
-/
def check_d56eaefacec4_19 : Rule :=
  ⟨"未经审验或者审验不合格的", "不得继续驾驶操作拖拉机、联合收割机", .ban⟩
theorem rule_d56eaefacec4_19 (e : Evidence) :
    applyRule check_d56eaefacec4_19 e = result check_d56eaefacec4_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_19.response = .yes :=
  triggered_iff check_d56eaefacec4_19 e
example : tests check_d56eaefacec4_19 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十五条（节选）　当事人改正违法行为的，应当及时退还扣押的拖拉机、联合收割机的证书、牌照。
完整前件与应办分支
-/
def check_d56eaefacec4_35 : Rule :=
  ⟨"当事人改正违法行为的", "应当及时退还扣押的拖拉机、联合收割机的证书、牌照", .duty⟩
theorem rule_d56eaefacec4_35 (e : Evidence) :
    applyRule check_d56eaefacec4_35 e = result check_d56eaefacec4_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_35.response = .yes :=
  triggered_iff check_d56eaefacec4_35 e
example : tests check_d56eaefacec4_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十七条（节选）　当事人对县级以上人民政府农业机械化主管部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_d56eaefacec4_37 : Rule :=
  ⟨"当事人对县级以上人民政府农业机械化主管部门作出的具体行政行为不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_d56eaefacec4_37 (e : Evidence) :
    applyRule check_d56eaefacec4_37 e = result check_d56eaefacec4_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_37.response = .yes :=
  triggered_iff check_d56eaefacec4_37 e
example : tests check_d56eaefacec4_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十二条（节选）　农村公路建设项目符合法定招标条件的，应当依法进行公开招标。
完整前件与应办分支
-/
def check_3fc55f51e8dd_12 : Rule :=
  ⟨"农村公路建设项目符合法定招标条件的", "应当依法进行公开招标", .duty⟩
theorem rule_3fc55f51e8dd_12 (e : Evidence) :
    applyRule check_3fc55f51e8dd_12 e = result check_3fc55f51e8dd_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3fc55f51e8dd_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3fc55f51e8dd_12.response = .yes :=
  triggered_iff check_3fc55f51e8dd_12 e
example : tests check_3fc55f51e8dd_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十六条（节选）　承包合同转包、转让需要补偿的，应当予以补偿。
完整前件与应办分支
-/
def check_5a3e4f3f5065_16 : Rule :=
  ⟨"承包合同转包、转让需要补偿的", "应当予以补偿", .duty⟩
theorem rule_5a3e4f3f5065_16 (e : Evidence) :
    applyRule check_5a3e4f3f5065_16 e = result check_5a3e4f3f5065_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a3e4f3f5065_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a3e4f3f5065_16.response = .yes :=
  triggered_iff check_5a3e4f3f5065_16 e
example : tests check_5a3e4f3f5065_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十三条（节选）　当事人不愿意通过协商、调解解决或者协商、调解不成的，可以依据承包合同中的仲裁条款或者事后达成的书面协议，向仲裁机构申请仲裁。
完整前件与可选分支
-/
def check_5a3e4f3f5065_23 : Rule :=
  ⟨"当事人不愿意通过协商、调解解决或者协商、调解不成的", "可以依据承包合同中的仲裁条款或者事后达成的书面协议，向仲裁机构申请仲裁", .option⟩
theorem rule_5a3e4f3f5065_23 (e : Evidence) :
    applyRule check_5a3e4f3f5065_23 e = result check_5a3e4f3f5065_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a3e4f3f5065_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a3e4f3f5065_23.response = .yes :=
  triggered_iff check_5a3e4f3f5065_23 e
example : tests check_5a3e4f3f5065_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第十二条（节选）　对决定给予救助的，应当对被救助人、救助资金等在救助申请人户籍所在地或者现居住地村（居）民委员会予以公示，接受社会监督。
完整前件与应办分支
-/
def check_9a9de5683408_12 : Rule :=
  ⟨"对决定给予救助的", "应当对被救助人、救助资金等在救助申请人户籍所在地或者现居住地村（居）民委员会予以公示，接受社会监督", .duty⟩
theorem rule_9a9de5683408_12 (e : Evidence) :
    applyRule check_9a9de5683408_12 e = result check_9a9de5683408_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a9de5683408_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a9de5683408_12.response = .yes :=
  triggered_iff check_9a9de5683408_12 e
example : tests check_9a9de5683408_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十二条（节选）　劳动者通过依法成立的劳务中介组织为用人单位、家庭提供非全日制劳动的，由劳务中介组织与非全日制劳动者订立劳动合同。
完整前件与指定办理分支
-/
def check_99e644f36e45_42 : Rule :=
  ⟨"劳动者通过依法成立的劳务中介组织为用人单位、家庭提供非全日制劳动的", "由劳务中介组织与非全日制劳动者订立劳动合同", .assignment⟩
theorem rule_99e644f36e45_42 (e : Evidence) :
    applyRule check_99e644f36e45_42 e = result check_99e644f36e45_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_42.response = .yes :=
  triggered_iff check_99e644f36e45_42 e
example : tests check_99e644f36e45_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十一条（节选）　个人、法人或者非法人组织从事法医类、物证类、声像资料、环境损害以及根据诉讼需要经国家有关机关确定的司法鉴定业务的，应当经自治区人民政府司法行政部门登记。
完整前件与应办分支
-/
def check_9325cd749710_11 : Rule :=
  ⟨"个人、法人或者非法人组织从事法医类、物证类、声像资料、环境损害以及根据诉讼需要经国家有关机关确定的司法鉴定业务的", "应当经自治区人民政府司法行政部门登记", .duty⟩
theorem rule_9325cd749710_11 (e : Evidence) :
    applyRule check_9325cd749710_11 e = result check_9325cd749710_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9325cd749710_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9325cd749710_11.response = .yes :=
  triggered_iff check_9325cd749710_11 e
example : tests check_9325cd749710_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十四条（节选）　司法鉴定人申请变更执业机构的，应当提交与原执业机构解除聘用关系或者合伙关系以及办结业务、档案、财务等交接手续的证明、拟变更的执业机构同意接收申请人的证明等材料。
完整前件与应办分支
-/
def check_9325cd749710_14 : Rule :=
  ⟨"司法鉴定人申请变更执业机构的", "应当提交与原执业机构解除聘用关系或者合伙关系以及办结业务、档案、财务等交接手续的证明、拟变更的执业机构同意接收申请人的证明等材料", .duty⟩
theorem rule_9325cd749710_14 (e : Evidence) :
    applyRule check_9325cd749710_14 e = result check_9325cd749710_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9325cd749710_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9325cd749710_14.response = .yes :=
  triggered_iff check_9325cd749710_14 e
example : tests check_9325cd749710_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十一条（节选）　诉讼活动中需要进行司法鉴定的，司法鉴定机构应当统一接受办案机关的司法鉴定委托。
完整前件与应办分支
-/
def check_9325cd749710_21 : Rule :=
  ⟨"诉讼活动中需要进行司法鉴定的", "司法鉴定机构应当统一接受办案机关的司法鉴定委托", .duty⟩
theorem rule_9325cd749710_21 (e : Evidence) :
    applyRule check_9325cd749710_21 e = result check_9325cd749710_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9325cd749710_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9325cd749710_21.response = .yes :=
  triggered_iff check_9325cd749710_21 e
example : tests check_9325cd749710_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十二条（节选）　多人参加的鉴定，对鉴定意见有不同意见的，应当注明。
完整前件与应办分支
-/
def check_9325cd749710_32 : Rule :=
  ⟨"多人参加的鉴定，对鉴定意见有不同意见的", "应当注明", .duty⟩
theorem rule_9325cd749710_32 (e : Evidence) :
    applyRule check_9325cd749710_32 e = result check_9325cd749710_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9325cd749710_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9325cd749710_32.response = .yes :=
  triggered_iff check_9325cd749710_32 e
example : tests check_9325cd749710_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十条（节选）　审查要求、审查建议内容不完整的，备案审查工作机构应当自收到审查要求、审查建议之日起五日内告知审查要求、审查建议提起人予以补充完整。
完整前件与应办分支
-/
def check_3643bcdc3a72_20 : Rule :=
  ⟨"审查要求、审查建议内容不完整的", "备案审查工作机构应当自收到审查要求、审查建议之日起五日内告知审查要求、审查建议提起人予以补充完整", .duty⟩
theorem rule_3643bcdc3a72_20 (e : Evidence) :
    applyRule check_3643bcdc3a72_20 e = result check_3643bcdc3a72_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3643bcdc3a72_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3643bcdc3a72_20.response = .yes :=
  triggered_iff check_3643bcdc3a72_20 e
example : tests check_3643bcdc3a72_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十五条（节选）　对规范性文件进行审查，发现规范性文件存在与党中央重大决策部署不相符或者与国家的重大改革方向不一致问题的，应当提出意见。
完整前件与应办分支
-/
def check_3643bcdc3a72_25 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在与党中央重大决策部署不相符或者与国家的重大改革方向不一致问题的", "应当提出意见", .duty⟩
theorem rule_3643bcdc3a72_25 (e : Evidence) :
    applyRule check_3643bcdc3a72_25 e = result check_3643bcdc3a72_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3643bcdc3a72_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3643bcdc3a72_25.response = .yes :=
  triggered_iff check_3643bcdc3a72_25 e
example : tests check_3643bcdc3a72_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十八条（节选）　对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，由自治区人大常委会及时向全国人大常委会提出审查请求。
完整前件与指定办理分支
-/
def check_3643bcdc3a72_28 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的", "由自治区人大常委会及时向全国人大常委会提出审查请求", .assignment⟩
theorem rule_3643bcdc3a72_28 (e : Evidence) :
    applyRule check_3643bcdc3a72_28 e = result check_3643bcdc3a72_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3643bcdc3a72_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3643bcdc3a72_28.response = .yes :=
  triggered_iff check_3643bcdc3a72_28 e
example : tests check_3643bcdc3a72_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十七条（节选）　制定机关自行修改或者废止规范性文件、按照书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人大常委会书面报告有关情况，审查终止。
完整前件与应办分支
-/
def check_3643bcdc3a72_37 : Rule :=
  ⟨"制定机关自行修改或者废止规范性文件、按照书面审查意见修改或者废止规范性文件的", "应当自规范性文件修改或者废止之日起三十日内向人大常委会书面报告有关情况，审查终止", .duty⟩
theorem rule_3643bcdc3a72_37 (e : Evidence) :
    applyRule check_3643bcdc3a72_37 e = result check_3643bcdc3a72_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3643bcdc3a72_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3643bcdc3a72_37.response = .yes :=
  triggered_iff check_3643bcdc3a72_37 e
example : tests check_3643bcdc3a72_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十九条（节选）　人大常委会会议经过审议认为规范性文件应予撤销的，应当作出撤销决定并向社会公布。
完整前件与应办分支
-/
def check_3643bcdc3a72_39 : Rule :=
  ⟨"人大常委会会议经过审议认为规范性文件应予撤销的", "应当作出撤销决定并向社会公布", .duty⟩
theorem rule_3643bcdc3a72_39 (e : Evidence) :
    applyRule check_3643bcdc3a72_39 e = result check_3643bcdc3a72_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3643bcdc3a72_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3643bcdc3a72_39.response = .yes :=
  triggered_iff check_3643bcdc3a72_39 e
example : tests check_3643bcdc3a72_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十三条（节选）　转移固体废物出自治区行政区域贮存、处置的，应当向自治区人民政府生态环境主管部门提出申请。
完整前件与应办分支
-/
def check_81eb94a0b204_13 : Rule :=
  ⟨"转移固体废物出自治区行政区域贮存、处置的", "应当向自治区人民政府生态环境主管部门提出申请", .duty⟩
theorem rule_81eb94a0b204_13 (e : Evidence) :
    applyRule check_81eb94a0b204_13 e = result check_81eb94a0b204_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81eb94a0b204_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81eb94a0b204_13.response = .yes :=
  triggered_iff check_81eb94a0b204_13 e
example : tests check_81eb94a0b204_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十六条（节选）　已建成并投入运行的生活垃圾分类收集设施不符合国家有关环境卫生规定的，应当按照规定逐步改造。
完整前件与应办分支
-/
def check_81eb94a0b204_36 : Rule :=
  ⟨"已建成并投入运行的生活垃圾分类收集设施不符合国家有关环境卫生规定的", "应当按照规定逐步改造", .duty⟩
theorem rule_81eb94a0b204_36 (e : Evidence) :
    applyRule check_81eb94a0b204_36 e = result check_81eb94a0b204_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81eb94a0b204_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81eb94a0b204_36.response = .yes :=
  triggered_iff check_81eb94a0b204_36 e
example : tests check_81eb94a0b204_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十七条（节选）　法律、法规对国土空间相关专项规划编制、审批、实施以及监督管理另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_2621b1950e60_27 : Rule :=
  ⟨"法律、法规对国土空间相关专项规划编制、审批、实施以及监督管理另有规定的", "从其规定", .referral⟩
theorem rule_2621b1950e60_27 (e : Evidence) :
    applyRule check_2621b1950e60_27 e = result check_2621b1950e60_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2621b1950e60_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2621b1950e60_27.response = .yes :=
  triggered_iff check_2621b1950e60_27 e
example : tests check_2621b1950e60_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十一条（节选）　实施国土空间规划涉及跨行政区域的，设区的市、县（市、区）人民政府应当对生态保护、基础设施、公共服务设施以及其他重大项目进行协商，必要时由上级人民政府组织协调。
完整前件与应办分支
-/
def check_2621b1950e60_31 : Rule :=
  ⟨"实施国土空间规划涉及跨行政区域的", "设区的市、县（市、区）人民政府应当对生态保护、基础设施、公共服务设施以及其他重大项目进行协商，必要时由上级人民政府组织协调", .duty⟩
theorem rule_2621b1950e60_31 (e : Evidence) :
    applyRule check_2621b1950e60_31 e = result check_2621b1950e60_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2621b1950e60_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2621b1950e60_31.response = .yes :=
  triggered_iff check_2621b1950e60_31 e
example : tests check_2621b1950e60_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十五条（节选）　在国土空间规划确定的城镇建设用地范围内，以划拨方式提供国有土地使用权的，设区的市、县（市）人民政府自然资源主管部门应当将规划条件纳入国有建设用地划拨决定书。
完整前件与应办分支
-/
def check_2621b1950e60_45 : Rule :=
  ⟨"在国土空间规划确定的城镇建设用地范围内，以划拨方式提供国有土地使用权的", "设区的市、县（市）人民政府自然资源主管部门应当将规划条件纳入国有建设用地划拨决定书", .duty⟩
theorem rule_2621b1950e60_45 (e : Evidence) :
    applyRule check_2621b1950e60_45 e = result check_2621b1950e60_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2621b1950e60_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2621b1950e60_45.response = .yes :=
  triggered_iff check_2621b1950e60_45 e
example : tests check_2621b1950e60_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十九条（节选）　在国土空间规划确定的村庄建设用地范围内利用宅基地建设住宅的，农村村民应当持村民委员会书面意见、户籍证明和建造住宅相关图件，向乡镇人民政府提出乡村建设规划许可的书面申请。
完整前件与应办分支
-/
def check_2621b1950e60_49 : Rule :=
  ⟨"在国土空间规划确定的村庄建设用地范围内利用宅基地建设住宅的", "农村村民应当持村民委员会书面意见、户籍证明和建造住宅相关图件，向乡镇人民政府提出乡村建设规划许可的书面申请", .duty⟩
theorem rule_2621b1950e60_49 (e : Evidence) :
    applyRule check_2621b1950e60_49 e = result check_2621b1950e60_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2621b1950e60_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2621b1950e60_49.response = .yes :=
  triggered_iff check_2621b1950e60_49 e
example : tests check_2621b1950e60_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十四条（节选）　在建设项目用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证发放后，因依法修改国土空间规划给被许可人合法权益造成损失的，应当依法给予补偿。
完整前件与应办分支
-/
def check_2621b1950e60_54 : Rule :=
  ⟨"在建设项目用地预审与选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证发放后，因依法修改国土空间规划给被许可人合法权益造成损失的", "应当依法给予补偿", .duty⟩
theorem rule_2621b1950e60_54 (e : Evidence) :
    applyRule check_2621b1950e60_54 e = result check_2621b1950e60_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2621b1950e60_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2621b1950e60_54.response = .yes :=
  triggered_iff check_2621b1950e60_54 e
example : tests check_2621b1950e60_54 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十六条（节选）　因人为因素损毁耕地种植条件，需要对破坏程度进行鉴定的，由县级以上人民政府自然资源、农业农村、生态环境主管部门按照职责，委托具有相应资质的鉴定机构进行鉴定。
完整前件与指定办理分支
-/
def check_ff1f1d0a0ad6_26 : Rule :=
  ⟨"因人为因素损毁耕地种植条件，需要对破坏程度进行鉴定的", "由县级以上人民政府自然资源、农业农村、生态环境主管部门按照职责，委托具有相应资质的鉴定机构进行鉴定", .assignment⟩
theorem rule_ff1f1d0a0ad6_26 (e : Evidence) :
    applyRule check_ff1f1d0a0ad6_26 e = result check_ff1f1d0a0ad6_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff1f1d0a0ad6_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff1f1d0a0ad6_26.response = .yes :=
  triggered_iff check_ff1f1d0a0ad6_26 e
example : tests check_ff1f1d0a0ad6_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十四条（节选）　国有农场、林场、牧场、自然保护地和水利管理等单位，利用本单位使用的土地进行非农业建设的，应当按照规定办理农用地转用和建设用地批准手续。
完整前件与应办分支
-/
def check_ff1f1d0a0ad6_34 : Rule :=
  ⟨"国有农场、林场、牧场、自然保护地和水利管理等单位，利用本单位使用的土地进行非农业建设的", "应当按照规定办理农用地转用和建设用地批准手续", .duty⟩
theorem rule_ff1f1d0a0ad6_34 (e : Evidence) :
    applyRule check_ff1f1d0a0ad6_34 e = result check_ff1f1d0a0ad6_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff1f1d0a0ad6_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff1f1d0a0ad6_34.response = .yes :=
  triggered_iff check_ff1f1d0a0ad6_34 e
example : tests check_ff1f1d0a0ad6_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十八条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地或者同一宗土地有两个以上意向用地者的，应当采取招标、拍卖或者挂牌的方式出让。
完整前件与应办分支
-/
def check_ff1f1d0a0ad6_48 : Rule :=
  ⟨"工业、商业、旅游、娱乐和商品住宅等经营性用地或者同一宗土地有两个以上意向用地者的", "应当采取招标、拍卖或者挂牌的方式出让", .duty⟩
theorem rule_ff1f1d0a0ad6_48 (e : Evidence) :
    applyRule check_ff1f1d0a0ad6_48 e = result check_ff1f1d0a0ad6_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff1f1d0a0ad6_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff1f1d0a0ad6_48.response = .yes :=
  triggered_iff check_ff1f1d0a0ad6_48 e
example : tests check_ff1f1d0a0ad6_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第十八条（节选）　土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当制定土壤污染防治工作方案，并在拆除活动实施十五个工作日前报所在地生态环境、工业和信息化主管部门备案。
完整前件与应办分支
-/
def check_92d345c53998_18 : Rule :=
  ⟨"土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的", "应当制定土壤污染防治工作方案，并在拆除活动实施十五个工作日前报所在地生态环境、工业和信息化主管部门备案", .duty⟩
theorem rule_92d345c53998_18 (e : Evidence) :
    applyRule check_92d345c53998_18 e = result check_92d345c53998_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92d345c53998_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92d345c53998_18.response = .yes :=
  triggered_iff check_92d345c53998_18 e
example : tests check_92d345c53998_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十一条（节选）　土壤污染修复需要转运污染土壤的，修复施工单位应当制定转运计划，并在转运前将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等报所在地和接收地生态环境主管部门。
完整前件与应办分支
-/
def check_92d345c53998_41 : Rule :=
  ⟨"土壤污染修复需要转运污染土壤的", "修复施工单位应当制定转运计划，并在转运前将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等报所在地和接收地生态环境主管部门", .duty⟩
theorem rule_92d345c53998_41 (e : Evidence) :
    applyRule check_92d345c53998_41 e = result check_92d345c53998_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92d345c53998_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92d345c53998_41.response = .yes :=
  triggered_iff check_92d345c53998_41 e
example : tests check_92d345c53998_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十三条（节选）　违反本条例规定，法律、行政法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_1fdda9137c3d_43 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有规定的", "从其规定", .referral⟩
theorem rule_1fdda9137c3d_43 (e : Evidence) :
    applyRule check_1fdda9137c3d_43 e = result check_1fdda9137c3d_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1fdda9137c3d_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1fdda9137c3d_43.response = .yes :=
  triggered_iff check_1fdda9137c3d_43 e
example : tests check_1fdda9137c3d_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第八条（节选）　未取得资质证书的，不得从事房地产开发经营活动。
完整前件与禁止分支
-/
def check_e556c6cd0450_8 : Rule :=
  ⟨"未取得资质证书的", "不得从事房地产开发经营活动", .ban⟩
theorem rule_e556c6cd0450_8 (e : Evidence) :
    applyRule check_e556c6cd0450_8 e = result check_e556c6cd0450_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e556c6cd0450_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e556c6cd0450_8.response = .yes :=
  triggered_iff check_e556c6cd0450_8 e
example : tests check_e556c6cd0450_8 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十二条（节选）　房地产开发企业终止业务活动的，应当向原资质审批部门办理注销资质证书。
完整前件与应办分支
-/
def check_e556c6cd0450_12 : Rule :=
  ⟨"房地产开发企业终止业务活动的", "应当向原资质审批部门办理注销资质证书", .duty⟩
theorem rule_e556c6cd0450_12 (e : Evidence) :
    applyRule check_e556c6cd0450_12 e = result check_e556c6cd0450_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e556c6cd0450_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e556c6cd0450_12.response = .yes :=
  triggered_iff check_e556c6cd0450_12 e
example : tests check_e556c6cd0450_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十一条（节选）　城市中的现有单位或者居住区绿地面积低于本条例第八条有关规定并有空地的，应当留足绿化用地面积。
完整前件与应办分支
-/
def check_b31bf001f97b_11 : Rule :=
  ⟨"城市中的现有单位或者居住区绿地面积低于本条例第八条有关规定并有空地的", "应当留足绿化用地面积", .duty⟩
theorem rule_b31bf001f97b_11 (e : Evidence) :
    applyRule check_b31bf001f97b_11 e = result check_b31bf001f97b_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b31bf001f97b_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b31bf001f97b_11.response = .yes :=
  triggered_iff check_b31bf001f97b_11 e
example : tests check_b31bf001f97b_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十五条（节选）　城市道路与地下管线同步建设的，道路工程建设单位应当合理安排地下管线工程建设工期，为其提供进场施工条件。
完整前件与应办分支
-/
def check_fbf0b50c0bdb_15 : Rule :=
  ⟨"城市道路与地下管线同步建设的", "道路工程建设单位应当合理安排地下管线工程建设工期，为其提供进场施工条件", .duty⟩
theorem rule_fbf0b50c0bdb_15 (e : Evidence) :
    applyRule check_fbf0b50c0bdb_15 e = result check_fbf0b50c0bdb_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbf0b50c0bdb_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbf0b50c0bdb_15.response = .yes :=
  triggered_iff check_fbf0b50c0bdb_15 e
example : tests check_fbf0b50c0bdb_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十七条（节选）　公民、法人和其他组织查阅地下管线信息的，应当遵守有关规定，并办理查阅手续。
完整前件与应办分支
-/
def check_fbf0b50c0bdb_37 : Rule :=
  ⟨"公民、法人和其他组织查阅地下管线信息的", "应当遵守有关规定，并办理查阅手续", .duty⟩
theorem rule_fbf0b50c0bdb_37 (e : Evidence) :
    applyRule check_fbf0b50c0bdb_37 e = result check_fbf0b50c0bdb_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbf0b50c0bdb_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbf0b50c0bdb_37.response = .yes :=
  triggered_iff check_fbf0b50c0bdb_37 e
example : tests check_fbf0b50c0bdb_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十八条（节选）　发现不符合生鲜乳质量安全标准的，应当立即停止收购或者使用，并向所在地县级以上人民政府农业农村主管部门报告。
完整前件与应办分支
-/
def check_ebafe9aca48f_28 : Rule :=
  ⟨"发现不符合生鲜乳质量安全标准的", "应当立即停止收购或者使用，并向所在地县级以上人民政府农业农村主管部门报告", .duty⟩
theorem rule_ebafe9aca48f_28 (e : Evidence) :
    applyRule check_ebafe9aca48f_28 e = result check_ebafe9aca48f_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebafe9aca48f_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebafe9aca48f_28.response = .yes :=
  triggered_iff check_ebafe9aca48f_28 e
example : tests check_ebafe9aca48f_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十五条（节选）　妇女为行使合法财产权利需要查询相关财产信息的，登记机构以及有关部门应当依法提供相关信息。
完整前件与应办分支
-/
def check_16696bd43dac_35 : Rule :=
  ⟨"妇女为行使合法财产权利需要查询相关财产信息的", "登记机构以及有关部门应当依法提供相关信息", .duty⟩
theorem rule_16696bd43dac_35 (e : Evidence) :
    applyRule check_16696bd43dac_35 e = result check_16696bd43dac_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16696bd43dac_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16696bd43dac_35.response = .yes :=
  triggered_iff check_16696bd43dac_35 e
example : tests check_16696bd43dac_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十九条（节选）　从事特种作业的，还应当进行专门的安全作业培训，取得特种作业相应资格。
完整前件与应办分支
-/
def check_8f7023be3ad0_19 : Rule :=
  ⟨"从事特种作业的", "还应当进行专门的安全作业培训，取得特种作业相应资格", .duty⟩
theorem rule_8f7023be3ad0_19 (e : Evidence) :
    applyRule check_8f7023be3ad0_19 e = result check_8f7023be3ad0_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f7023be3ad0_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f7023be3ad0_19.response = .yes :=
  triggered_iff check_8f7023be3ad0_19 e
example : tests check_8f7023be3ad0_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十三条（节选）　宗教活动场所暂时无主要教职且信教公民确有需求的，可以由所在地宗教团体指定宗教教职人员临时负责宗教教务。
完整前件与可选分支
-/
def check_cb084507879e_33 : Rule :=
  ⟨"宗教活动场所暂时无主要教职且信教公民确有需求的", "可以由所在地宗教团体指定宗教教职人员临时负责宗教教务", .option⟩
theorem rule_cb084507879e_33 (e : Evidence) :
    applyRule check_cb084507879e_33 e = result check_cb084507879e_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb084507879e_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb084507879e_33.response = .yes :=
  triggered_iff check_cb084507879e_33 e
example : tests check_cb084507879e_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十一条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，应当进行财产清算。
完整前件与应办分支
-/
def check_cb084507879e_61 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所注销或者终止的", "应当进行财产清算", .duty⟩
theorem rule_cb084507879e_61 (e : Evidence) :
    applyRule check_cb084507879e_61 e = result check_cb084507879e_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb084507879e_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb084507879e_61.response = .yes :=
  triggered_iff check_cb084507879e_61 e
example : tests check_cb084507879e_61 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十六条（节选）　本自治区旅居国外的选民，在县级以下人民代表大会代表选举期间在自治区内的，可以在原籍地或者出国前居住地的选区登记。
完整前件与可选分支
-/
def check_da67b11b6fa3_26 : Rule :=
  ⟨"本自治区旅居国外的选民，在县级以下人民代表大会代表选举期间在自治区内的", "可以在原籍地或者出国前居住地的选区登记", .option⟩
theorem rule_da67b11b6fa3_26 (e : Evidence) :
    applyRule check_da67b11b6fa3_26 e = result check_da67b11b6fa3_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da67b11b6fa3_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da67b11b6fa3_26.response = .yes :=
  triggered_iff check_da67b11b6fa3_26 e
example : tests check_da67b11b6fa3_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十二条（节选）　选民或者代表如果是文盲或其他原因不能自写选票的，可以委托他信任的人代写。
完整前件与可选分支
-/
def check_da67b11b6fa3_42 : Rule :=
  ⟨"选民或者代表如果是文盲或其他原因不能自写选票的", "可以委托他信任的人代写", .option⟩
theorem rule_da67b11b6fa3_42 (e : Evidence) :
    applyRule check_da67b11b6fa3_42 e = result check_da67b11b6fa3_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da67b11b6fa3_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da67b11b6fa3_42.response = .yes :=
  triggered_iff check_da67b11b6fa3_42 e
example : tests check_da67b11b6fa3_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十七条（节选）　接受辞职的，应当予以公告。
完整前件与应办分支
-/
def check_da67b11b6fa3_57 : Rule :=
  ⟨"接受辞职的", "应当予以公告", .duty⟩
theorem rule_da67b11b6fa3_57 (e : Evidence) :
    applyRule check_da67b11b6fa3_57 e = result check_da67b11b6fa3_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da67b11b6fa3_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da67b11b6fa3_57.response = .yes :=
  triggered_iff check_da67b11b6fa3_57 e
example : tests check_da67b11b6fa3_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十五条（节选）　法律、行政法规规定对农业投入品的生产、经营和销售实行许可制度的，其生产、经营和销售者应当依法取得许可证后，方可从事生产、经营和销售活动。
完整前件与应办分支
-/
def check_06422e514f3a_15 : Rule :=
  ⟨"法律、行政法规规定对农业投入品的生产、经营和销售实行许可制度的", "其生产、经营和销售者应当依法取得许可证后，方可从事生产、经营和销售活动", .duty⟩
theorem rule_06422e514f3a_15 (e : Evidence) :
    applyRule check_06422e514f3a_15 e = result check_06422e514f3a_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_06422e514f3a_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_06422e514f3a_15.response = .yes :=
  triggered_iff check_06422e514f3a_15 e
example : tests check_06422e514f3a_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十七条（节选）　拒不办理的，工会有权要求予以纠正，保障职工依法行使民主管理的权利。
完整前件与行权分支
-/
def check_14a8966173ab_17 : Rule :=
  ⟨"拒不办理的", "工会有权要求予以纠正，保障职工依法行使民主管理的权利", .right⟩
theorem rule_14a8966173ab_17 (e : Evidence) :
    applyRule check_14a8966173ab_17 e = result check_14a8966173ab_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14a8966173ab_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14a8966173ab_17.response = .yes :=
  triggered_iff check_14a8966173ab_17 e
example : tests check_14a8966173ab_17 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十条（节选）　用人单位侵犯职工劳动权益，职工申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
完整前件与应办分支
-/
def check_14a8966173ab_20 : Rule :=
  ⟨"用人单位侵犯职工劳动权益，职工申请劳动争议仲裁或者向人民法院提起诉讼的", "工会应当给予支持和帮助", .duty⟩
theorem rule_14a8966173ab_20 (e : Evidence) :
    applyRule check_14a8966173ab_20 e = result check_14a8966173ab_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14a8966173ab_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14a8966173ab_20.response = .yes :=
  triggered_iff check_14a8966173ab_20 e
example : tests check_14a8966173ab_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十四条（节选）　破产企业欠拨工会经费的，应当依法列入破产清偿序列。
完整前件与应办分支
-/
def check_14a8966173ab_44 : Rule :=
  ⟨"破产企业欠拨工会经费的", "应当依法列入破产清偿序列", .duty⟩
theorem rule_14a8966173ab_44 (e : Evidence) :
    applyRule check_14a8966173ab_44 e = result check_14a8966173ab_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14a8966173ab_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14a8966173ab_44.response = .yes :=
  triggered_iff check_14a8966173ab_44 e
example : tests check_14a8966173ab_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十六条（节选）　违反本办法规定，侵犯工会合法权益的，工会有权提请人民政府或者有关部门采取措施予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_14a8966173ab_46 : Rule :=
  ⟨"违反本办法规定，侵犯工会合法权益的", "工会有权提请人民政府或者有关部门采取措施予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_14a8966173ab_46 (e : Evidence) :
    applyRule check_14a8966173ab_46 e = result check_14a8966173ab_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14a8966173ab_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14a8966173ab_46.response = .yes :=
  triggered_iff check_14a8966173ab_46 e
example : tests check_14a8966173ab_46 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第九条（节选）　归侨、侨眷依法投资兴办各类产业和公益事业，以及为帮助贫困归侨、侨眷脱贫兴办企业的，各级人民政府及其有关部门应当给予鼓励、支持和保护，并在资金、技术等方面给予扶持。
完整前件与应办分支
-/
def check_a65552261a7d_9 : Rule :=
  ⟨"归侨、侨眷依法投资兴办各类产业和公益事业，以及为帮助贫困归侨、侨眷脱贫兴办企业的", "各级人民政府及其有关部门应当给予鼓励、支持和保护，并在资金、技术等方面给予扶持", .duty⟩
theorem rule_a65552261a7d_9 (e : Evidence) :
    applyRule check_a65552261a7d_9 e = result check_a65552261a7d_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a65552261a7d_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a65552261a7d_9.response = .yes :=
  triggered_iff check_a65552261a7d_9 e
example : tests check_a65552261a7d_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十二条（节选）　归侨、侨眷出国留学回国到自治区工作的，教育主管部门或者人事、劳动和社会保障部门应当为其就业提供必要的帮助和照顾。
完整前件与应办分支
-/
def check_a65552261a7d_22 : Rule :=
  ⟨"归侨、侨眷出国留学回国到自治区工作的", "教育主管部门或者人事、劳动和社会保障部门应当为其就业提供必要的帮助和照顾", .duty⟩
theorem rule_a65552261a7d_22 (e : Evidence) :
    applyRule check_a65552261a7d_22 e = result check_a65552261a7d_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a65552261a7d_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a65552261a7d_22.response = .yes :=
  triggered_iff check_a65552261a7d_22 e
example : tests check_a65552261a7d_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十七条（节选）　宗教活动场所经依法批准为文物保护单位的，应当遵守文物保护法律法规的规定，接受文物行政主管部门和宗教事务管理部门的指导和监督。
完整前件与应办分支
-/
def check_c16c85cf3155_17 : Rule :=
  ⟨"宗教活动场所经依法批准为文物保护单位的", "应当遵守文物保护法律法规的规定，接受文物行政主管部门和宗教事务管理部门的指导和监督", .duty⟩
theorem rule_c16c85cf3155_17 (e : Evidence) :
    applyRule check_c16c85cf3155_17 e = result check_c16c85cf3155_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16c85cf3155_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16c85cf3155_17.response = .yes :=
  triggered_iff check_c16c85cf3155_17 e
example : tests check_c16c85cf3155_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十七条（节选）　设置的场景不适宜未成年人的，不得允许未成年人进入。
完整前件与禁止分支
-/
def check_8c3e7e9b926d_17 : Rule :=
  ⟨"设置的场景不适宜未成年人的", "不得允许未成年人进入", .ban⟩
theorem rule_8c3e7e9b926d_17 (e : Evidence) :
    applyRule check_8c3e7e9b926d_17 e = result check_8c3e7e9b926d_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c3e7e9b926d_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c3e7e9b926d_17.response = .yes :=
  triggered_iff check_8c3e7e9b926d_17 e
example : tests check_8c3e7e9b926d_17 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十六条（节选）　不出示执法证件的，被检查者有权拒绝检查。
完整前件与行权分支
-/
def check_f50ca03f939c_26 : Rule :=
  ⟨"不出示执法证件的", "被检查者有权拒绝检查", .right⟩
theorem rule_f50ca03f939c_26 (e : Evidence) :
    applyRule check_f50ca03f939c_26 e = result check_f50ca03f939c_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f50ca03f939c_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f50ca03f939c_26.response = .yes :=
  triggered_iff check_f50ca03f939c_26 e
example : tests check_f50ca03f939c_26 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十条（节选）　新建、扩建、改建建设项目取用水，建设单位无用水权指标的，应当通过用水权市场化交易方式解决用水。
完整前件与应办分支
-/
def check_0422c44dafe8_20 : Rule :=
  ⟨"新建、扩建、改建建设项目取用水，建设单位无用水权指标的", "应当通过用水权市场化交易方式解决用水", .duty⟩
theorem rule_0422c44dafe8_20 (e : Evidence) :
    applyRule check_0422c44dafe8_20 e = result check_0422c44dafe8_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0422c44dafe8_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0422c44dafe8_20.response = .yes :=
  triggered_iff check_0422c44dafe8_20 e
example : tests check_0422c44dafe8_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十八条（节选）　地下水抽出量大于灌入量的，井权人应当采取措施，达到采灌平衡。
完整前件与应办分支
-/
def check_0422c44dafe8_28 : Rule :=
  ⟨"地下水抽出量大于灌入量的", "井权人应当采取措施，达到采灌平衡", .duty⟩
theorem rule_0422c44dafe8_28 (e : Evidence) :
    applyRule check_0422c44dafe8_28 e = result check_0422c44dafe8_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0422c44dafe8_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0422c44dafe8_28.response = .yes :=
  triggered_iff check_0422c44dafe8_28 e
example : tests check_0422c44dafe8_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十五条（节选）　新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口的，审批时应当征求县级以上人民政府水行政主管部门或者黄河流域管理机构的意见。
完整前件与应办分支
-/
def check_0422c44dafe8_35 : Rule :=
  ⟨"新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口的", "审批时应当征求县级以上人民政府水行政主管部门或者黄河流域管理机构的意见", .duty⟩
theorem rule_0422c44dafe8_35 (e : Evidence) :
    applyRule check_0422c44dafe8_35 e = result check_0422c44dafe8_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0422c44dafe8_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0422c44dafe8_35.response = .yes :=
  triggered_iff check_0422c44dafe8_35 e
example : tests check_0422c44dafe8_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第七条（节选）　未经审查或者审查不合格的，管理矿山企业的主管部门不得批准。
完整前件与禁止分支
-/
def check_0e915245e41b_7 : Rule :=
  ⟨"未经审查或者审查不合格的", "管理矿山企业的主管部门不得批准", .ban⟩
theorem rule_0e915245e41b_7 (e : Evidence) :
    applyRule check_0e915245e41b_7 e = result check_0e915245e41b_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e915245e41b_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e915245e41b_7.response = .yes :=
  triggered_iff check_0e915245e41b_7 e
example : tests check_0e915245e41b_7 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十六条（节选）　没有取得《矿长安全资格证书》的，不得担任矿长。
完整前件与禁止分支
-/
def check_0e915245e41b_26 : Rule :=
  ⟨"没有取得《矿长安全资格证书》的", "不得担任矿长", .ban⟩
theorem rule_0e915245e41b_26 (e : Evidence) :
    applyRule check_0e915245e41b_26 e = result check_0e915245e41b_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e915245e41b_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e915245e41b_26.response = .yes :=
  triggered_iff check_0e915245e41b_26 e
example : tests check_0e915245e41b_26 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第二条（节选）　公民和组织承认《中国红十字会章程》并缴纳会费的，可以申请加入红十字会，成为红十字会会员。
完整前件与可选分支
-/
def check_e27477af83f1_2 : Rule :=
  ⟨"公民和组织承认《中国红十字会章程》并缴纳会费的", "可以申请加入红十字会，成为红十字会会员", .option⟩
theorem rule_e27477af83f1_2 (e : Evidence) :
    applyRule check_e27477af83f1_2 e = result check_e27477af83f1_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e27477af83f1_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e27477af83f1_2.response = .yes :=
  triggered_iff check_e27477af83f1_2 e
example : tests check_e27477af83f1_2 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十七条（节选）　国家尚未制定建筑节能标准的，自治区住房和城乡建设行政主管部门应当根据全区建筑节能发展水平，组织制定地方建筑节能标准及其配套的技术规范。
完整前件与应办分支
-/
def check_cc38368cd389_17 : Rule :=
  ⟨"国家尚未制定建筑节能标准的", "自治区住房和城乡建设行政主管部门应当根据全区建筑节能发展水平，组织制定地方建筑节能标准及其配套的技术规范", .duty⟩
theorem rule_cc38368cd389_17 (e : Evidence) :
    applyRule check_cc38368cd389_17 e = result check_cc38368cd389_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc38368cd389_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc38368cd389_17.response = .yes :=
  triggered_iff check_cc38368cd389_17 e
example : tests check_cc38368cd389_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第九条（节选）　不许可的，应当说明理由。
完整前件与应办分支
-/
def check_a9b58b671801_9 : Rule :=
  ⟨"不许可的", "应当说明理由", .duty⟩
theorem rule_a9b58b671801_9 (e : Evidence) :
    applyRule check_a9b58b671801_9 e = result check_a9b58b671801_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9b58b671801_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9b58b671801_9.response = .yes :=
  triggered_iff check_a9b58b671801_9 e
example : tests check_a9b58b671801_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第二十一条（节选）　外国人在本自治区行政区域内举行集会、游行、示威的，适用《集会游行示威法》和本办法。
完整前件与适用依据分支
-/
def check_a9b58b671801_21 : Rule :=
  ⟨"外国人在本自治区行政区域内举行集会、游行、示威的", "适用《集会游行示威法》和本办法", .referral⟩
theorem rule_a9b58b671801_21 (e : Evidence) :
    applyRule check_a9b58b671801_21 e = result check_a9b58b671801_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9b58b671801_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9b58b671801_21.response = .yes :=
  triggered_iff check_a9b58b671801_21 e
example : tests check_a9b58b671801_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十一条（节选）　审计机关负责人没有违法失职或者其他不符合任职条件的，不得随意撤换。
完整前件与禁止分支
-/
def check_4fb2fbdb2a09_11 : Rule :=
  ⟨"审计机关负责人没有违法失职或者其他不符合任职条件的", "不得随意撤换", .ban⟩
theorem rule_4fb2fbdb2a09_11 (e : Evidence) :
    applyRule check_4fb2fbdb2a09_11 e = result check_4fb2fbdb2a09_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fb2fbdb2a09_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fb2fbdb2a09_11.response = .yes :=
  triggered_iff check_4fb2fbdb2a09_11 e
example : tests check_4fb2fbdb2a09_11 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十四条（节选）　审计人员办理审计事项，与被审计单位或者审计事项有利害关系的，应当回避。
完整前件与应办分支
-/
def check_4fb2fbdb2a09_14 : Rule :=
  ⟨"审计人员办理审计事项，与被审计单位或者审计事项有利害关系的", "应当回避", .duty⟩
theorem rule_4fb2fbdb2a09_14 (e : Evidence) :
    applyRule check_4fb2fbdb2a09_14 e = result check_4fb2fbdb2a09_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fb2fbdb2a09_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fb2fbdb2a09_14.response = .yes :=
  triggered_iff check_4fb2fbdb2a09_14 e
example : tests check_4fb2fbdb2a09_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十六条（节选）　被审计单位对审计机关作出的有关财务收支的审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_4fb2fbdb2a09_46 : Rule :=
  ⟨"被审计单位对审计机关作出的有关财务收支的审计决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_4fb2fbdb2a09_46 (e : Evidence) :
    applyRule check_4fb2fbdb2a09_46 e = result check_4fb2fbdb2a09_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fb2fbdb2a09_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fb2fbdb2a09_46.response = .yes :=
  triggered_iff check_4fb2fbdb2a09_46 e
example : tests check_4fb2fbdb2a09_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十六条（节选）　家庭服务经营者与家庭服务消费者变更家庭服务合同内容的，应当告知家庭服务人员。
完整前件与应办分支
-/
def check_0a83b2fe9373_26 : Rule :=
  ⟨"家庭服务经营者与家庭服务消费者变更家庭服务合同内容的", "应当告知家庭服务人员", .duty⟩
theorem rule_0a83b2fe9373_26 (e : Evidence) :
    applyRule check_0a83b2fe9373_26 e = result check_0a83b2fe9373_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a83b2fe9373_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a83b2fe9373_26.response = .yes :=
  triggered_iff check_0a83b2fe9373_26 e
example : tests check_0a83b2fe9373_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十三条（节选）　家庭服务人员在提供家庭服务时发生人身损害的，家庭服务消费者应当及时通知家庭服务经营者和有关部门。
完整前件与应办分支
-/
def check_0a83b2fe9373_33 : Rule :=
  ⟨"家庭服务人员在提供家庭服务时发生人身损害的", "家庭服务消费者应当及时通知家庭服务经营者和有关部门", .duty⟩
theorem rule_0a83b2fe9373_33 (e : Evidence) :
    applyRule check_0a83b2fe9373_33 e = result check_0a83b2fe9373_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a83b2fe9373_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a83b2fe9373_33.response = .yes :=
  triggered_iff check_0a83b2fe9373_33 e
example : tests check_0a83b2fe9373_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十四条（节选）　家庭服务消费者通过中介组织雇用非员工制家庭服务人员的，应当签订协议，明确各方的权利和义务。
完整前件与应办分支
-/
def check_0a83b2fe9373_34 : Rule :=
  ⟨"家庭服务消费者通过中介组织雇用非员工制家庭服务人员的", "应当签订协议，明确各方的权利和义务", .duty⟩
theorem rule_0a83b2fe9373_34 (e : Evidence) :
    applyRule check_0a83b2fe9373_34 e = result check_0a83b2fe9373_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a83b2fe9373_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a83b2fe9373_34.response = .yes :=
  triggered_iff check_0a83b2fe9373_34 e
example : tests check_0a83b2fe9373_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十七条（节选）　对无法实施原址保护的，应当依法迁移至岩画博物馆或者文物主管部门指定的国有收藏单位收藏。
完整前件与应办分支
-/
def check_67b64eb1b442_17 : Rule :=
  ⟨"对无法实施原址保护的", "应当依法迁移至岩画博物馆或者文物主管部门指定的国有收藏单位收藏", .duty⟩
theorem rule_67b64eb1b442_17 (e : Evidence) :
    applyRule check_67b64eb1b442_17 e = result check_67b64eb1b442_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67b64eb1b442_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67b64eb1b442_17.response = .yes :=
  triggered_iff check_67b64eb1b442_17 e
example : tests check_67b64eb1b442_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十二条（节选）　在工程建设或者农牧业生产中，发现岩画或者疑似岩画的，应当保护现场，并立即报告当地文物主管部门进行处理。
完整前件与应办分支
-/
def check_67b64eb1b442_22 : Rule :=
  ⟨"在工程建设或者农牧业生产中，发现岩画或者疑似岩画的", "应当保护现场，并立即报告当地文物主管部门进行处理", .duty⟩
theorem rule_67b64eb1b442_22 (e : Evidence) :
    applyRule check_67b64eb1b442_22 e = result check_67b64eb1b442_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67b64eb1b442_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67b64eb1b442_22.response = .yes :=
  triggered_iff check_67b64eb1b442_22 e
example : tests check_67b64eb1b442_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二条（节选）　法律、行政法规对专业建筑工程活动另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_270a545e5fe5_2 : Rule :=
  ⟨"法律、行政法规对专业建筑工程活动另有规定的", "从其规定", .referral⟩
theorem rule_270a545e5fe5_2 (e : Evidence) :
    applyRule check_270a545e5fe5_2 e = result check_270a545e5fe5_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270a545e5fe5_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270a545e5fe5_2.response = .yes :=
  triggered_iff check_270a545e5fe5_2 e
example : tests check_270a545e5fe5_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
