import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十八条（节选）　各类人才不分城乡、区域、民族、性别等，均有权通过人才市场自主择业。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16809ba9a83b_28 : Rule :=
  ⟨"各类人才不分城乡、区域、民族、性别等，均", "本分句依上下文确定的适用主体", "", "通过人才市场自主择业", .right⟩
theorem rule_16809ba9a83b_28 (e : Evidence) :
    review check_16809ba9a83b_28 e = outcome check_16809ba9a83b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_28.context = .yes ∧ e.party check_16809ba9a83b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_28.action = .yes ∧ qualification check_16809ba9a83b_28 e = .yes :=
  review_iff check_16809ba9a83b_28 e
example : tests check_16809ba9a83b_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十二条（节选）　经上一级工会同意，职工代表大会可以提前或延期换届，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aa984d44aca1_12 : Rule :=
  ⟨"经上一级工会同意，职工代表大会", "本分句依上下文确定的适用主体", "", "提前或延期换届", .choice⟩
theorem rule_aa984d44aca1_12 (e : Evidence) :
    review check_aa984d44aca1_12 e = outcome check_aa984d44aca1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_12.context = .yes ∧ e.party check_aa984d44aca1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_12.action = .yes ∧ qualification check_aa984d44aca1_12 e = .yes :=
  review_iff check_aa984d44aca1_12 e
example : tests check_aa984d44aca1_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十九条（节选）　任何单位和个人不得以任何方式窃电，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_83a6481c4672_29 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "以任何方式窃电", .ban⟩
theorem rule_83a6481c4672_29 (e : Evidence) :
    review check_83a6481c4672_29 e = outcome check_83a6481c4672_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_29.context = .yes ∧ e.party check_83a6481c4672_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_29.action = .yes ∧ qualification check_83a6481c4672_29 e = .yes :=
  review_iff check_83a6481c4672_29 e
example : tests check_83a6481c4672_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十五条（节选）　在大中型公路桥梁和渡口周围二百米、公路隧道上方和洞口外一百米以及公路两侧十米范围内，不得挖沙、采石、取土、倾倒垃圾和其他废弃物，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1db3dfbe6d54_15 : Rule :=
  ⟨"在大中型公路桥梁和渡口周围二百米、公路隧道上方和洞口外一百米以及公路两侧十米范围内，", "本分句依上下文确定的适用主体", "", "挖沙、采石、取土、倾倒垃圾和其他废弃物", .ban⟩
theorem rule_1db3dfbe6d54_15 (e : Evidence) :
    review check_1db3dfbe6d54_15 e = outcome check_1db3dfbe6d54_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_15.context = .yes ∧ e.party check_1db3dfbe6d54_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_15.action = .yes ∧ qualification check_1db3dfbe6d54_15 e = .yes :=
  review_iff check_1db3dfbe6d54_15 e
example : tests check_1db3dfbe6d54_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十四条（节选）　任何单位和个人对生产安全重大风险、事故隐患、事故或者安全生产违法行为，均有权向负有安全生产监督管理职责的部门报告或者举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8f7023be3ad0_14 : Rule :=
  ⟨"任何单位和个人对生产安全重大风险、事故隐患、事故或者安全生产违法行为，均", "本分句依上下文确定的适用主体", "", "向负有安全生产监督管理职责的部门报告或者举报", .right⟩
theorem rule_8f7023be3ad0_14 (e : Evidence) :
    review check_8f7023be3ad0_14 e = outcome check_8f7023be3ad0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_14.context = .yes ∧ e.party check_8f7023be3ad0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_14.action = .yes ∧ qualification check_8f7023be3ad0_14 e = .yes :=
  review_iff check_8f7023be3ad0_14 e
example : tests check_8f7023be3ad0_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十四条（节选）　聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数可以适当少于当地人民代表大会每一代表所代表的人口数，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da67b11b6fa3_14 : Rule :=
  ⟨"聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "适当少于当地人民代表大会每一代表所代表的人口数", .choice⟩
theorem rule_da67b11b6fa3_14 (e : Evidence) :
    review check_da67b11b6fa3_14 e = outcome check_da67b11b6fa3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_14.context = .yes ∧ e.party check_da67b11b6fa3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_14.action = .yes ∧ qualification check_da67b11b6fa3_14 e = .yes :=
  review_iff check_da67b11b6fa3_14 e
example : tests check_da67b11b6fa3_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十一条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da67b11b6fa3_21 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_da67b11b6fa3_21 (e : Evidence) :
    review check_da67b11b6fa3_21 e = outcome check_da67b11b6fa3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_21.context = .yes ∧ e.party check_da67b11b6fa3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_21.action = .yes ∧ qualification check_da67b11b6fa3_21 e = .yes :=
  review_iff check_da67b11b6fa3_21 e
example : tests check_da67b11b6fa3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四十三条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da67b11b6fa3_43 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_da67b11b6fa3_43 (e : Evidence) :
    review check_da67b11b6fa3_43 e = outcome check_da67b11b6fa3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_43.context = .yes ∧ e.party check_da67b11b6fa3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_43.action = .yes ∧ qualification check_da67b11b6fa3_43 e = .yes :=
  review_iff check_da67b11b6fa3_43 e
example : tests check_da67b11b6fa3_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十五条（节选）　农业技术推广机构的房屋、试验地、资金、仪器设备及其他设施，其他任何单位和个人不得平调、挪用、挤占、变卖。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_70da0b228b39_25 : Rule :=
  ⟨"农业技术推广机构的房屋、试验地、资金、仪器设备及其他设施", "其他任何单位和个人", "", "平调、挪用、挤占、变卖", .ban⟩
theorem rule_70da0b228b39_25 (e : Evidence) :
    review check_70da0b228b39_25 e = outcome check_70da0b228b39_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_70da0b228b39_25.context = .yes ∧ e.party check_70da0b228b39_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70da0b228b39_25.action = .yes ∧ qualification check_70da0b228b39_25 e = .yes :=
  review_iff check_70da0b228b39_25 e
example : tests check_70da0b228b39_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第五条（节选）　岗位安置计划应当明确接收安置单位名称、岗位性质和岗位数量等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0892df52fbc2_5 : Rule :=
  ⟨"岗位安置计划", "本分句依上下文确定的适用主体", "", "明确接收安置单位名称、岗位性质和岗位数量等", .duty⟩
theorem rule_0892df52fbc2_5 (e : Evidence) :
    review check_0892df52fbc2_5 e = outcome check_0892df52fbc2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_5.context = .yes ∧ e.party check_0892df52fbc2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_5.action = .yes ∧ qualification check_0892df52fbc2_5 e = .yes :=
  review_iff check_0892df52fbc2_5 e
example : tests check_0892df52fbc2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十六条（节选）　审计机关和审计人员办理审计事项，应当客观公正，实事求是，廉洁奉公，对在其执行职务中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4fb2fbdb2a09_16 : Rule :=
  ⟨"审计机关和审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "客观公正，实事求是，廉洁奉公，对在其执行职务中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息", .duty⟩
theorem rule_4fb2fbdb2a09_16 (e : Evidence) :
    review check_4fb2fbdb2a09_16 e = outcome check_4fb2fbdb2a09_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb2fbdb2a09_16.context = .yes ∧ e.party check_4fb2fbdb2a09_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb2fbdb2a09_16.action = .yes ∧ qualification check_4fb2fbdb2a09_16 e = .yes :=
  review_iff check_4fb2fbdb2a09_16 e
example : tests check_4fb2fbdb2a09_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十八条（节选）　建设工程造价咨询企业应当建立编审制度和档案管理制度，对所承接的建设工程造价咨询项目，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc8ed44634e3_28 : Rule :=
  ⟨"本条适用范围与共同条件", "建设工程造价咨询企业", "", "建立编审制度和档案管理制度，对所承接的建设工程造价咨询项目", .duty⟩
theorem rule_dc8ed44634e3_28 (e : Evidence) :
    review check_dc8ed44634e3_28 e = outcome check_dc8ed44634e3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_28.context = .yes ∧ e.party check_dc8ed44634e3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_28.action = .yes ∧ qualification check_dc8ed44634e3_28 e = .yes :=
  review_iff check_dc8ed44634e3_28 e
example : tests check_dc8ed44634e3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十七条（节选）　任何组织和个人不得以慈善捐赠的名义从事营利活动，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d1cdf90eea6_27 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "以慈善捐赠的名义从事营利活动", .ban⟩
theorem rule_7d1cdf90eea6_27 (e : Evidence) :
    review check_7d1cdf90eea6_27 e = outcome check_7d1cdf90eea6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_27.context = .yes ∧ e.party check_7d1cdf90eea6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_27.action = .yes ∧ qualification check_7d1cdf90eea6_27 e = .yes :=
  review_iff check_7d1cdf90eea6_27 e
example : tests check_7d1cdf90eea6_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十七条（节选）　电力企业发现在电力设施保护区内修建危及电力设施安全的建筑物、构筑物以及其他危及电力设施安全的行为，有权要求当事人停止作业、恢复原状、消除危险，并报告电力管理部门。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cde6c0e0527e_37 : Rule :=
  ⟨"电力企业发现在电力设施保护区内修建危及电力设施安全的建筑物、构筑物以及其他危及电力设施安全的行为，", "本分句依上下文确定的适用主体", "", "要求当事人停止作业、恢复原状、消除危险，并报告电力管理部门", .right⟩
theorem rule_cde6c0e0527e_37 (e : Evidence) :
    review check_cde6c0e0527e_37 e = outcome check_cde6c0e0527e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_cde6c0e0527e_37.context = .yes ∧ e.party check_cde6c0e0527e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cde6c0e0527e_37.action = .yes ∧ qualification check_cde6c0e0527e_37 e = .yes :=
  review_iff check_cde6c0e0527e_37 e
example : tests check_cde6c0e0527e_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四条（节选）　未经定点，任何单位和个人不得从事畜禽屠宰活动。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c587638c036_4 : Rule :=
  ⟨"未经定点", "任何单位和个人", "", "从事畜禽屠宰活动", .ban⟩
theorem rule_1c587638c036_4 (e : Evidence) :
    review check_1c587638c036_4 e = outcome check_1c587638c036_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_4.context = .yes ∧ e.party check_1c587638c036_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_4.action = .yes ∧ qualification check_1c587638c036_4 e = .yes :=
  review_iff check_1c587638c036_4 e
example : tests check_1c587638c036_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十一条（节选）　畜禽定点屠宰厂（场）以及其他任何单位和个人不得对畜禽或者畜禽产品注水或者注入其他物质。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c587638c036_21 : Rule :=
  ⟨"本条适用范围与共同条件", "畜禽定点屠宰厂（场）以及其他任何单位和个人", "", "对畜禽或者畜禽产品注水或者注入其他物质", .ban⟩
theorem rule_1c587638c036_21 (e : Evidence) :
    review check_1c587638c036_21 e = outcome check_1c587638c036_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_21.context = .yes ∧ e.party check_1c587638c036_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_21.action = .yes ∧ qualification check_1c587638c036_21 e = .yes :=
  review_iff check_1c587638c036_21 e
example : tests check_1c587638c036_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十八条（节选）　任何单位和个人不得为未经定点从事畜禽屠宰活动的单位或者个人提供畜禽屠宰场所或者畜禽产品储存设施；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c587638c036_28 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "为未经定点从事畜禽屠宰活动的单位或者个人提供畜禽屠宰场所或者畜禽产品储存设施", .ban⟩
theorem rule_1c587638c036_28 (e : Evidence) :
    review check_1c587638c036_28 e = outcome check_1c587638c036_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_28.context = .yes ∧ e.party check_1c587638c036_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_28.action = .yes ∧ qualification check_1c587638c036_28 e = .yes :=
  review_iff check_1c587638c036_28 e
example : tests check_1c587638c036_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十条（节选）　审计机关对被审计单位违反国家和自治区社会保障资金管理规定的行为，应当予以制止；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4cfc2a16b61d_20 : Rule :=
  ⟨"审计机关对被审计单位违反国家和自治区社会保障资金管理规定的行为，", "本分句依上下文确定的适用主体", "", "予以制止", .duty⟩
theorem rule_4cfc2a16b61d_20 (e : Evidence) :
    review check_4cfc2a16b61d_20 e = outcome check_4cfc2a16b61d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cfc2a16b61d_20.context = .yes ∧ e.party check_4cfc2a16b61d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cfc2a16b61d_20.action = .yes ∧ qualification check_4cfc2a16b61d_20 e = .yes :=
  review_iff check_4cfc2a16b61d_20 e
example : tests check_4cfc2a16b61d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十七条（节选）　县级人民政府根据戒毒工作的需要，可以在乡（镇）、街道办事处设置社区戒毒康复工作中心；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_031f7a523a6c_27 : Rule :=
  ⟨"县级人民政府根据戒毒工作的需要，", "本分句依上下文确定的适用主体", "", "在乡（镇）、街道办事处设置社区戒毒康复工作中心", .choice⟩
theorem rule_031f7a523a6c_27 (e : Evidence) :
    review check_031f7a523a6c_27 e = outcome check_031f7a523a6c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_27.context = .yes ∧ e.party check_031f7a523a6c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_27.action = .yes ∧ qualification check_031f7a523a6c_27 e = .yes :=
  review_iff check_031f7a523a6c_27 e
example : tests check_031f7a523a6c_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十四条（节选）　情节严重的，给予六个月以内的停止联网、停业整顿的处罚，并可以建议原许可机关吊销许可或者取消联网资格。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9eda0f7342eb_34 : Rule :=
  ⟨"情节严重的，给予六个月以内的停止联网、停业整顿的处罚，并", "本分句依上下文确定的适用主体", "", "建议原许可机关吊销许可或者取消联网资格", .choice⟩
theorem rule_9eda0f7342eb_34 (e : Evidence) :
    review check_9eda0f7342eb_34 e = outcome check_9eda0f7342eb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_34.context = .yes ∧ e.party check_9eda0f7342eb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_34.action = .yes ∧ qualification check_9eda0f7342eb_34 e = .yes :=
  review_iff check_9eda0f7342eb_34 e
example : tests check_9eda0f7342eb_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十条（节选）　机动车安全技术检验机构应当使用经检验合格的检测设备，按照国家机动车技术标准和规定的项目、方法对机动车进行检测，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_50e39f718b2e_10 : Rule :=
  ⟨"本条适用范围与共同条件", "机动车安全技术检验机构", "", "使用经检验合格的检测设备，按照国家机动车技术标准和规定的项目、方法对机动车进行检测", .duty⟩
theorem rule_50e39f718b2e_10 (e : Evidence) :
    review check_50e39f718b2e_10 e = outcome check_50e39f718b2e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_10.context = .yes ∧ e.party check_50e39f718b2e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_10.action = .yes ∧ qualification check_50e39f718b2e_10 e = .yes :=
  review_iff check_50e39f718b2e_10 e
example : tests check_50e39f718b2e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十六条（节选）　因调查案件的需要，公安机关交通管理部门可以查阅或者复制道路收费站、渡口以及其他单位记录的交通信息资料，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_50e39f718b2e_66 : Rule :=
  ⟨"因调查案件的需要", "公安机关交通管理部门", "", "查阅或者复制道路收费站、渡口以及其他单位记录的交通信息资料", .choice⟩
theorem rule_50e39f718b2e_66 (e : Evidence) :
    review check_50e39f718b2e_66 e = outcome check_50e39f718b2e_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_66.context = .yes ∧ e.party check_50e39f718b2e_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_66.action = .yes ∧ qualification check_50e39f718b2e_66 e = .yes :=
  review_iff check_50e39f718b2e_66 e
example : tests check_50e39f718b2e_66 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十一条（节选）　自然保护区、禁猎区和重点保护野生动物的主要栖息繁衍地区，应设置界桩、界牌、铁丝网等明显标志，任何单位和个人不得擅自移动，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0df778fd1941_11 : Rule :=
  ⟨"自然保护区、禁猎区和重点保护野生动物的主要栖息繁衍地区，应设置界桩、界牌、铁丝网等明显标志", "任何单位和个人", "", "擅自移动", .ban⟩
theorem rule_0df778fd1941_11 (e : Evidence) :
    review check_0df778fd1941_11 e = outcome check_0df778fd1941_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_11.context = .yes ∧ e.party check_0df778fd1941_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_11.action = .yes ∧ qualification check_0df778fd1941_11 e = .yes :=
  review_iff check_0df778fd1941_11 e
example : tests check_0df778fd1941_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十八条（节选）　前款规定建设工程的建设单位、勘查设计单位、施工单位、监理单位及其直接负责的主管人员和其他直接责任人，均应当依法承担抗震设防安全质量责任。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_32d46db29ecb_18 : Rule :=
  ⟨"前款规定建设工程的建设单位、勘查设计单位、施工单位、监理单位及其直接负责的主管人员和其他直接责任人，均", "本分句依上下文确定的适用主体", "依法", "承担抗震设防安全质量责任", .duty⟩
theorem rule_32d46db29ecb_18 (e : Evidence) :
    review check_32d46db29ecb_18 e = outcome check_32d46db29ecb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_18.context = .yes ∧ e.party check_32d46db29ecb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_18.action = .yes ∧ qualification check_32d46db29ecb_18 e = .yes :=
  review_iff check_32d46db29ecb_18 e
example : tests check_32d46db29ecb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第七条（节选）　未成年人的父母或者其他监护人，对进入青春期的未成年人，应当根据其生理、心理特点，进行青春期教育，给予生理、心理上的关心和指导，引导未成年人进行有益身心健康的活动，预防和制止未成年人吸烟、酗酒、沉迷网络以及赌博、吸毒等行为。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_73080d1649fa_7 : Rule :=
  ⟨"未成年人的父母或者其他监护人，对进入青春期的未成年人，", "本分句依上下文确定的适用主体", "", "根据其生理、心理特点，进行青春期教育，给予生理、心理上的关心和指导，引导未成年人进行有益身心健康的活动，预防和制止未成年人吸烟、酗酒、沉迷网络以及赌博、吸毒等行为", .duty⟩
theorem rule_73080d1649fa_7 (e : Evidence) :
    review check_73080d1649fa_7 e = outcome check_73080d1649fa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_7.context = .yes ∧ e.party check_73080d1649fa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_7.action = .yes ∧ qualification check_73080d1649fa_7 e = .yes :=
  review_iff check_73080d1649fa_7 e
example : tests check_73080d1649fa_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
