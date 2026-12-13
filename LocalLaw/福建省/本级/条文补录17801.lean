import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十四条（节选）　支持自贸试验区企业开展保税展示交易，符合条件的企业可以将保税展示交易业务扩展至全省。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8238a70eabf2_24 : Rule :=
  ⟨"支持自贸试验区企业开展保税展示交易", "符合条件的企业", "", "将保税展示交易业务扩展至全省", .choice⟩
theorem rule_8238a70eabf2_24 (e : Evidence) :
    review check_8238a70eabf2_24 e = outcome check_8238a70eabf2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8238a70eabf2_24.context = .yes ∧ e.party check_8238a70eabf2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8238a70eabf2_24.action = .yes ∧ qualification check_8238a70eabf2_24 e = .yes :=
  review_iff check_8238a70eabf2_24 e
example : tests check_8238a70eabf2_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十七条（节选）　行政机关及其工作人员对企业进行监督检查应当依法进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88be323fca16_17 : Rule :=
  ⟨"行政机关及其工作人员对企业进行监督检查", "本分句依上下文确定的适用主体", "", "依法进行", .duty⟩
theorem rule_88be323fca16_17 (e : Evidence) :
    review check_88be323fca16_17 e = outcome check_88be323fca16_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_88be323fca16_17.context = .yes ∧ e.party check_88be323fca16_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88be323fca16_17.action = .yes ∧ qualification check_88be323fca16_17 e = .yes :=
  review_iff check_88be323fca16_17 e
example : tests check_88be323fca16_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三十九条（节选）　供水、供电、供气、通信等公用企事业单位应当整合施工办理环节，精简报装流程，压减办理时限，优化业务办理模式，开展线上办理、移动支付等便利业务，向社会公开服务范围、标准、收费、流程、完成时限等信息，为市场主体提供安全、便捷、稳定和价格合理的服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4cd3ec951b68_39 : Rule :=
  ⟨"本条适用范围与共同条件", "供水、供电、供气、通信等公用企事业单位", "", "整合施工办理环节，精简报装流程，压减办理时限，优化业务办理模式，开展线上办理、移动支付等便利业务，向社会公开服务范围、标准、收费、流程、完成时限等信息，为市场主体提供安全、便捷、稳定和价格合理的服务", .duty⟩
theorem rule_4cd3ec951b68_39 (e : Evidence) :
    review check_4cd3ec951b68_39 e = outcome check_4cd3ec951b68_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd3ec951b68_39.context = .yes ∧ e.party check_4cd3ec951b68_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd3ec951b68_39.action = .yes ∧ qualification check_4cd3ec951b68_39 e = .yes :=
  review_iff check_4cd3ec951b68_39 e
example : tests check_4cd3ec951b68_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十一条（节选）　行政执法中应当推广运用说服教育、劝导示范、行政指导等非强制性手段，对不涉及安全生产和人民群众生命财产安全的市场主体轻微违法行为，依法慎用羁押性强制措施和查封、扣押、冻结等措施，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4cd3ec951b68_51 : Rule :=
  ⟨"行政执法中", "本分句依上下文确定的适用主体", "", "推广运用说服教育、劝导示范、行政指导等非强制性手段，对不涉及安全生产和人民群众生命财产安全的市场主体轻微违法行为，依法慎用羁押性强制措施和查封、扣押、冻结等措施", .duty⟩
theorem rule_4cd3ec951b68_51 (e : Evidence) :
    review check_4cd3ec951b68_51 e = outcome check_4cd3ec951b68_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd3ec951b68_51.context = .yes ∧ e.party check_4cd3ec951b68_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd3ec951b68_51.action = .yes ∧ qualification check_4cd3ec951b68_51 e = .yes :=
  review_iff check_4cd3ec951b68_51 e
example : tests check_4cd3ec951b68_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十八条（节选）　任何组织或者个人在全民健身活动中应当遵守法律法规，遵守社会公德，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5c63d7728e3c_18 : Rule :=
  ⟨"任何组织或者个人在全民健身活动中", "本分句依上下文确定的适用主体", "", "遵守法律法规，遵守社会公德", .duty⟩
theorem rule_5c63d7728e3c_18 (e : Evidence) :
    review check_5c63d7728e3c_18 e = outcome check_5c63d7728e3c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c63d7728e3c_18.context = .yes ∧ e.party check_5c63d7728e3c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c63d7728e3c_18.action = .yes ∧ qualification check_5c63d7728e3c_18 e = .yes :=
  review_iff check_5c63d7728e3c_18 e
example : tests check_5c63d7728e3c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十六条（节选）　对违反国务院《农民承担费用和劳务管理条例》和本条例规定的单位负责人和直接责任人，农业行政主管部门应当建议其所在单位或者有权机关给予行政处分。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e82387f850e_26 : Rule :=
  ⟨"对违反国务院《农民承担费用和劳务管理条例》和本条例规定的单位负责人和直接责任人", "农业行政主管部门", "", "建议其所在单位或者有权机关给予行政处分", .duty⟩
theorem rule_0e82387f850e_26 (e : Evidence) :
    review check_0e82387f850e_26 e = outcome check_0e82387f850e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e82387f850e_26.context = .yes ∧ e.party check_0e82387f850e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e82387f850e_26.action = .yes ∧ qualification check_0e82387f850e_26 e = .yes :=
  review_iff check_0e82387f850e_26 e
example : tests check_0e82387f850e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十八条（节选）　华侨投资企业在政府部门采购领域享受与内资企业同等待遇，有权参加各级政府组织的招投标。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_adcfa1acd905_28 : Rule :=
  ⟨"华侨投资企业在政府部门采购领域享受与内资企业同等待遇，", "本分句依上下文确定的适用主体", "", "参加各级政府组织的招投标", .right⟩
theorem rule_adcfa1acd905_28 (e : Evidence) :
    review check_adcfa1acd905_28 e = outcome check_adcfa1acd905_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_adcfa1acd905_28.context = .yes ∧ e.party check_adcfa1acd905_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adcfa1acd905_28.action = .yes ∧ qualification check_adcfa1acd905_28 e = .yes :=
  review_iff check_adcfa1acd905_28 e
example : tests check_adcfa1acd905_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27c48bbf3fdd_20 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_27c48bbf3fdd_20 (e : Evidence) :
    review check_27c48bbf3fdd_20 e = outcome check_27c48bbf3fdd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c48bbf3fdd_20.context = .yes ∧ e.party check_27c48bbf3fdd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c48bbf3fdd_20.action = .yes ∧ qualification check_27c48bbf3fdd_20 e = .yes :=
  review_iff check_27c48bbf3fdd_20 e
example : tests check_27c48bbf3fdd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十一条（节选）　选民对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27c48bbf3fdd_41 : Rule :=
  ⟨"选民对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_27c48bbf3fdd_41 (e : Evidence) :
    review check_27c48bbf3fdd_41 e = outcome check_27c48bbf3fdd_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c48bbf3fdd_41.context = .yes ∧ e.party check_27c48bbf3fdd_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c48bbf3fdd_41.action = .yes ∧ qualification check_27c48bbf3fdd_41 e = .yes :=
  review_iff check_27c48bbf3fdd_41 e
example : tests check_27c48bbf3fdd_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十三条（节选）　省、设区的市人民政府生态环境主管部门及其派出机构、环境执法机构和其他负有固体废物污染环境防治监督管理职责的部门，在各自职责范围内有权依法对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等开展现场检查，加强固体废物管理信息共享与执法联动。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6ab292aad60d_13 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门及其派出机构、环境执法机构和其他负有固体废物污染环境防治监督管理职责的部门，在各自职责范围内", "本分句依上下文确定的适用主体", "依法", "对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等开展现场检查，加强固体废物管理信息共享与执法联动", .right⟩
theorem rule_6ab292aad60d_13 (e : Evidence) :
    review check_6ab292aad60d_13 e = outcome check_6ab292aad60d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ab292aad60d_13.context = .yes ∧ e.party check_6ab292aad60d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ab292aad60d_13.action = .yes ∧ qualification check_6ab292aad60d_13 e = .yes :=
  review_iff check_6ab292aad60d_13 e
example : tests check_6ab292aad60d_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十七条（节选）　土地管理部门处理土地违法案件，坚持以事实为依据，以法律为准绳的原则，行政处罚应当事实清楚，定性准确，适用法律正确，案卷材料完备，符合程序规定。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_358088361cfc_17 : Rule :=
  ⟨"土地管理部门处理土地违法案件，坚持以事实为依据，以法律为准绳的原则，行政处罚", "本分句依上下文确定的适用主体", "", "事实清楚，定性准确，适用法律正确，案卷材料完备，符合程序规定", .duty⟩
theorem rule_358088361cfc_17 (e : Evidence) :
    review check_358088361cfc_17 e = outcome check_358088361cfc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_358088361cfc_17.context = .yes ∧ e.party check_358088361cfc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_358088361cfc_17.action = .yes ∧ qualification check_358088361cfc_17 e = .yes :=
  review_iff check_358088361cfc_17 e
example : tests check_358088361cfc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十八条（节选）　被监察单位和个人对土地管理部门或土地监察人员的违法、不当行为，有权检举、控告；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_358088361cfc_28 : Rule :=
  ⟨"被监察单位和个人对土地管理部门或土地监察人员的违法、不当行为，", "本分句依上下文确定的适用主体", "", "检举、控告", .right⟩
theorem rule_358088361cfc_28 (e : Evidence) :
    review check_358088361cfc_28 e = outcome check_358088361cfc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_358088361cfc_28.context = .yes ∧ e.party check_358088361cfc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_358088361cfc_28.action = .yes ∧ qualification check_358088361cfc_28 e = .yes :=
  review_iff check_358088361cfc_28 e
example : tests check_358088361cfc_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第九条（节选）　城建监察大队实施城市规划、市政工程设施、公用事业、市容环境卫生、园林绿化和房地产方面的监察，应完成各城建专业主管部门交办的监察任务，并可接受与城建相关密切部门的委托，承担有关方面的监察，但不得接受与城建不相关事项的监察任务。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f3cf5c86687a_9 : Rule :=
  ⟨"城建监察大队实施城市规划、市政工程设施、公用事业、市容环境卫生、园林绿化和房地产方面的监察，应完成各城建专业主管部门交办的监察任务，并可接受与城建相关密切部门的委托，承担有关方面的监察，但", "本分句依上下文确定的适用主体", "", "接受与城建不相关事项的监察任务", .ban⟩
theorem rule_f3cf5c86687a_9 (e : Evidence) :
    review check_f3cf5c86687a_9 e = outcome check_f3cf5c86687a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3cf5c86687a_9.context = .yes ∧ e.party check_f3cf5c86687a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3cf5c86687a_9.action = .yes ∧ qualification check_f3cf5c86687a_9 e = .yes :=
  review_iff check_f3cf5c86687a_9 e
example : tests check_f3cf5c86687a_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第六十一条（节选）　调解员有前款规定情形的，当事人可以要求其回避，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f21feb486e4_61 : Rule :=
  ⟨"调解员有前款规定情形的", "当事人", "", "要求其回避", .choice⟩
theorem rule_9f21feb486e4_61 (e : Evidence) :
    review check_9f21feb486e4_61 e = outcome check_9f21feb486e4_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f21feb486e4_61.context = .yes ∧ e.party check_9f21feb486e4_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f21feb486e4_61.action = .yes ∧ qualification check_9f21feb486e4_61 e = .yes :=
  review_iff check_9f21feb486e4_61 e
example : tests check_9f21feb486e4_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十三条（节选）　医疗机构和有关单位对见义勇为负伤的人员，应当无条件及时组织救治，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0f8ef197873c_13 : Rule :=
  ⟨"医疗机构和有关单位对见义勇为负伤的人员，", "本分句依上下文确定的适用主体", "", "无条件及时组织救治", .duty⟩
theorem rule_0f8ef197873c_13 (e : Evidence) :
    review check_0f8ef197873c_13 e = outcome check_0f8ef197873c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f8ef197873c_13.context = .yes ∧ e.party check_0f8ef197873c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f8ef197873c_13.action = .yes ∧ qualification check_0f8ef197873c_13 e = .yes :=
  review_iff check_0f8ef197873c_13 e
example : tests check_0f8ef197873c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十八条（节选）　经营者必须在醒目处明示提供的商品或者服务的价格，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_daa5c4dc28a9_18 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "在醒目处明示提供的商品或者服务的价格", .duty⟩
theorem rule_daa5c4dc28a9_18 (e : Evidence) :
    review check_daa5c4dc28a9_18 e = outcome check_daa5c4dc28a9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_18.context = .yes ∧ e.party check_daa5c4dc28a9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_18.action = .yes ∧ qualification check_daa5c4dc28a9_18 e = .yes :=
  review_iff check_daa5c4dc28a9_18 e
example : tests check_daa5c4dc28a9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十三条（节选）　中介机构应当在经营场所明示行政许可证照、服务项目、收费标准，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_daa5c4dc28a9_33 : Rule :=
  ⟨"本条适用范围与共同条件", "中介机构", "", "在经营场所明示行政许可证照、服务项目、收费标准", .duty⟩
theorem rule_daa5c4dc28a9_33 (e : Evidence) :
    review check_daa5c4dc28a9_33 e = outcome check_daa5c4dc28a9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_33.context = .yes ∧ e.party check_daa5c4dc28a9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_33.action = .yes ∧ qualification check_daa5c4dc28a9_33 e = .yes :=
  review_iff check_daa5c4dc28a9_33 e
example : tests check_daa5c4dc28a9_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十二条（节选）　鼓励消费者与经营者采取协商和解的方式解决消费权益争议，但不得违反法律、法规的规定，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_daa5c4dc28a9_52 : Rule :=
  ⟨"鼓励消费者与经营者采取协商和解的方式解决消费权益争议，但", "本分句依上下文确定的适用主体", "", "违反法律、法规的规定", .ban⟩
theorem rule_daa5c4dc28a9_52 (e : Evidence) :
    review check_daa5c4dc28a9_52 e = outcome check_daa5c4dc28a9_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_52.context = .yes ∧ e.party check_daa5c4dc28a9_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_52.action = .yes ∧ qualification check_daa5c4dc28a9_52 e = .yes :=
  review_iff check_daa5c4dc28a9_52 e
example : tests check_daa5c4dc28a9_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十一条（节选）　开采有瓦斯的矿井必须严格执行瓦斯检测制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_536d3066d874_11 : Rule :=
  ⟨"开采有瓦斯的矿井", "本分句依上下文确定的适用主体", "严格", "执行瓦斯检测制度", .duty⟩
theorem rule_536d3066d874_11 (e : Evidence) :
    review check_536d3066d874_11 e = outcome check_536d3066d874_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_536d3066d874_11.context = .yes ∧ e.party check_536d3066d874_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_536d3066d874_11.action = .yes ∧ qualification check_536d3066d874_11 e = .yes :=
  review_iff check_536d3066d874_11 e
example : tests check_536d3066d874_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十四条（节选）　也可以先选举主任、副主任，后选举委员。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e1c11fbaba7_24 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "先选举主任、副主任，后选举委员", .choice⟩
theorem rule_0e1c11fbaba7_24 (e : Evidence) :
    review check_0e1c11fbaba7_24 e = outcome check_0e1c11fbaba7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e1c11fbaba7_24.context = .yes ∧ e.party check_0e1c11fbaba7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e1c11fbaba7_24.action = .yes ∧ qualification check_0e1c11fbaba7_24 e = .yes :=
  review_iff check_0e1c11fbaba7_24 e
example : tests check_0e1c11fbaba7_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第二十三条（节选）　监察机关、审判机关、检察机关、公安机关、国家安全机关在依法履行职责中发现平安建设突出问题的，应当依法向有关单位提出监察建议、司法建议、检察建议、公安提示函、国家安全风险提示函，并及时向平安建设主管机构报告，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_55dd285e32aa_23 : Rule :=
  ⟨"监察机关、审判机关、检察机关、公安机关、国家安全机关在依法履行职责中发现平安建设突出问题的，", "本分句依上下文确定的适用主体", "依法", "向有关单位提出监察建议、司法建议、检察建议、公安提示函、国家安全风险提示函，并及时向平安建设主管机构报告", .duty⟩
theorem rule_55dd285e32aa_23 (e : Evidence) :
    review check_55dd285e32aa_23 e = outcome check_55dd285e32aa_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_55dd285e32aa_23.context = .yes ∧ e.party check_55dd285e32aa_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55dd285e32aa_23.action = .yes ∧ qualification check_55dd285e32aa_23 e = .yes :=
  review_iff check_55dd285e32aa_23 e
example : tests check_55dd285e32aa_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十八条（节选）　建设行政主管部门或者交通、水利等有关行政主管部门，对单位或者个人违反本条例规定受到的处罚，可以在有关媒体上公布。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e9cdd2da3691_58 : Rule :=
  ⟨"建设行政主管部门或者交通、水利等有关行政主管部门，对单位或者个人违反本条例规定受到的处罚，", "本分句依上下文确定的适用主体", "", "在有关媒体上公布", .choice⟩
theorem rule_e9cdd2da3691_58 (e : Evidence) :
    review check_e9cdd2da3691_58 e = outcome check_e9cdd2da3691_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9cdd2da3691_58.context = .yes ∧ e.party check_e9cdd2da3691_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9cdd2da3691_58.action = .yes ∧ qualification check_e9cdd2da3691_58 e = .yes :=
  review_iff check_e9cdd2da3691_58 e
example : tests check_e9cdd2da3691_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第六条（节选）　无线电频谱资源属国家所有，任何单位和个人都有依法保护国家频谱资源、维护空中电波秩序的义务，有权对侵占国家频谱资源、扰乱空中电波秩序的单位和个人进行检举揭发。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e46d7b36361b_6 : Rule :=
  ⟨"无线电频谱资源属国家所有，任何单位和个人都有依法保护国家频谱资源、维护空中电波秩序的义务，", "本分句依上下文确定的适用主体", "", "对侵占国家频谱资源、扰乱空中电波秩序的单位和个人进行检举揭发", .right⟩
theorem rule_e46d7b36361b_6 (e : Evidence) :
    review check_e46d7b36361b_6 e = outcome check_e46d7b36361b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e46d7b36361b_6.context = .yes ∧ e.party check_e46d7b36361b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e46d7b36361b_6.action = .yes ∧ qualification check_e46d7b36361b_6 e = .yes :=
  review_iff check_e46d7b36361b_6 e
example : tests check_e46d7b36361b_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十三条（节选）　也可以先选举主任、副主任，后选举委员。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef70b5ebcc81_23 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "先选举主任、副主任，后选举委员", .choice⟩
theorem rule_ef70b5ebcc81_23 (e : Evidence) :
    review check_ef70b5ebcc81_23 e = outcome check_ef70b5ebcc81_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef70b5ebcc81_23.context = .yes ∧ e.party check_ef70b5ebcc81_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef70b5ebcc81_23.action = .yes ∧ qualification check_ef70b5ebcc81_23 e = .yes :=
  review_iff check_ef70b5ebcc81_23 e
example : tests check_ef70b5ebcc81_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十四条（节选）　禁止携带动植物的疫原体进入保护区。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c2a5e439b99_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带动植物的疫原体进入保护区", .ban⟩
theorem rule_8c2a5e439b99_24 (e : Evidence) :
    review check_8c2a5e439b99_24 e = outcome check_8c2a5e439b99_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2a5e439b99_24.context = .yes ∧ e.party check_8c2a5e439b99_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2a5e439b99_24.action = .yes ∧ qualification check_8c2a5e439b99_24 e = .yes :=
  review_iff check_8c2a5e439b99_24 e
example : tests check_8c2a5e439b99_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十六条（节选）　林权单位或者个人按照林木采伐许可证采伐的木材，以及农民在自留地或者房前屋后采伐的自有零星木材，有权自行销售。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16e65e9f344c_26 : Rule :=
  ⟨"林权单位或者个人按照林木采伐许可证采伐的木材，以及农民在自留地或者房前屋后采伐的自有零星木材，", "本分句依上下文确定的适用主体", "", "自行销售", .right⟩
theorem rule_16e65e9f344c_26 (e : Evidence) :
    review check_16e65e9f344c_26 e = outcome check_16e65e9f344c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_26.context = .yes ∧ e.party check_16e65e9f344c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_26.action = .yes ∧ qualification check_16e65e9f344c_26 e = .yes :=
  review_iff check_16e65e9f344c_26 e
example : tests check_16e65e9f344c_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十九条（节选）　常年禁火区域应当设立禁火标志，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7241dc953955_19 : Rule :=
  ⟨"常年禁火区域", "本分句依上下文确定的适用主体", "", "设立禁火标志", .duty⟩
theorem rule_7241dc953955_19 (e : Evidence) :
    review check_7241dc953955_19 e = outcome check_7241dc953955_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7241dc953955_19.context = .yes ∧ e.party check_7241dc953955_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7241dc953955_19.action = .yes ∧ qualification check_7241dc953955_19 e = .yes :=
  review_iff check_7241dc953955_19 e
example : tests check_7241dc953955_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第三十三条（节选）　在武夷山世界遗产保护范围内，应当划定防火区域，并设立明显的禁火标志，公布禁火规定，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bc4ca759e9e_33 : Rule :=
  ⟨"在武夷山世界遗产保护范围内，", "本分句依上下文确定的适用主体", "", "划定防火区域，并设立明显的禁火标志，公布禁火规定", .duty⟩
theorem rule_0bc4ca759e9e_33 (e : Evidence) :
    review check_0bc4ca759e9e_33 e = outcome check_0bc4ca759e9e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bc4ca759e9e_33.context = .yes ∧ e.party check_0bc4ca759e9e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bc4ca759e9e_33.action = .yes ∧ qualification check_0bc4ca759e9e_33 e = .yes :=
  review_iff check_0bc4ca759e9e_33 e
example : tests check_0bc4ca759e9e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十七条（节选）　也可以由县级以上地方人民政府海洋行政主管部门委托其所属的海洋监察机构行使。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5d90097a694d_37 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "由县级以上地方人民政府海洋行政主管部门委托其所属的海洋监察机构行使", .choice⟩
theorem rule_5d90097a694d_37 (e : Evidence) :
    review check_5d90097a694d_37 e = outcome check_5d90097a694d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d90097a694d_37.context = .yes ∧ e.party check_5d90097a694d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d90097a694d_37.action = .yes ∧ qualification check_5d90097a694d_37 e = .yes :=
  review_iff check_5d90097a694d_37 e
example : tests check_5d90097a694d_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第七十二条（节选）　对依法不需要取得施工许可但应当办理消防备案的建设工程，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef8e53219b83_72 : Rule :=
  ⟨"对依法不需要取得施工许可但", "本分句依上下文确定的适用主体", "", "办理消防备案的建设工程", .duty⟩
theorem rule_ef8e53219b83_72 (e : Evidence) :
    review check_ef8e53219b83_72 e = outcome check_ef8e53219b83_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_72.context = .yes ∧ e.party check_ef8e53219b83_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_72.action = .yes ∧ qualification check_ef8e53219b83_72 e = .yes :=
  review_iff check_ef8e53219b83_72 e
example : tests check_ef8e53219b83_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第三十一条（节选）　县级以上地方人民政府应当根据各类规划和资源环境承载能力确定经济发展方式，积极发展生态农业、生态林业、生态工业、生态海洋经济、生态旅游业等产业，将低碳、节能、节水、节地、节材、新能源、环保基础设施建设、资源循环利用、固体废物处置和危险废物安全处置等项目列为重点投资领域，并根据产业指导目录及市场准入负面清单，严格控制高耗能、高耗水、重污染的项目建设，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a6d04900bfbf_31 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府", "", "根据各类规划和资源环境承载能力确定经济发展方式，积极发展生态农业、生态林业、生态工业、生态海洋经济、生态旅游业等产业，将低碳、节能、节水、节地、节材、新能源、环保基础设施建设、资源循环利用、固体废物处置和危险废物安全处置等项目列为重点投资领域，并根据产业指导目录及市场准入负面清单，严格控制高耗能、高耗水、重污染的项目建设", .duty⟩
theorem rule_a6d04900bfbf_31 (e : Evidence) :
    review check_a6d04900bfbf_31 e = outcome check_a6d04900bfbf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6d04900bfbf_31.context = .yes ∧ e.party check_a6d04900bfbf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6d04900bfbf_31.action = .yes ∧ qualification check_a6d04900bfbf_31 e = .yes :=
  review_iff check_a6d04900bfbf_31 e
example : tests check_a6d04900bfbf_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第四十条（节选）　采矿权人也可以委托县级以上人民政府有关主管部门组织完成上述工作，所需费用由采矿权人承担。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db10386e0afb_40 : Rule :=
  ⟨"采矿权人也", "本分句依上下文确定的适用主体", "", "委托县级以上人民政府有关主管部门组织完成上述工作，所需费用由采矿权人承担", .choice⟩
theorem rule_db10386e0afb_40 (e : Evidence) :
    review check_db10386e0afb_40 e = outcome check_db10386e0afb_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_db10386e0afb_40.context = .yes ∧ e.party check_db10386e0afb_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db10386e0afb_40.action = .yes ∧ qualification check_db10386e0afb_40 e = .yes :=
  review_iff check_db10386e0afb_40 e
example : tests check_db10386e0afb_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十六条（节选）　互联网信息服务提供者应当建立信息巡查制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_573f0acfc483_26 : Rule :=
  ⟨"互联网信息服务提供者", "本分句依上下文确定的适用主体", "", "建立信息巡查制度", .duty⟩
theorem rule_573f0acfc483_26 (e : Evidence) :
    review check_573f0acfc483_26 e = outcome check_573f0acfc483_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_26.context = .yes ∧ e.party check_573f0acfc483_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_26.action = .yes ∧ qualification check_573f0acfc483_26 e = .yes :=
  review_iff check_573f0acfc483_26 e
example : tests check_573f0acfc483_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第二十三条（节选）　公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并可以联合符合观护条件的企业事业单位、社会组织等共同开展社会观护工作，在适当场所对未成年人进行教育、监督和管束。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9e5c80193a1b_23 : Rule :=
  ⟨"公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并", "本分句依上下文确定的适用主体", "", "联合符合观护条件的企业事业单位、社会组织等共同开展社会观护工作，在适当场所对未成年人进行教育、监督和管束", .choice⟩
theorem rule_9e5c80193a1b_23 (e : Evidence) :
    review check_9e5c80193a1b_23 e = outcome check_9e5c80193a1b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e5c80193a1b_23.context = .yes ∧ e.party check_9e5c80193a1b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e5c80193a1b_23.action = .yes ∧ qualification check_9e5c80193a1b_23 e = .yes :=
  review_iff check_9e5c80193a1b_23 e
example : tests check_9e5c80193a1b_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
