import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十六条（节选）　经营性人力资源服务机构应当公平竞争，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7dddee3249dd_36 : Rule :=
  ⟨"本条适用范围与共同条件", "经营性人力资源服务机构", "", "公平竞争", .duty⟩
theorem rule_7dddee3249dd_36 (e : Evidence) :
    review check_7dddee3249dd_36 e = outcome check_7dddee3249dd_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dddee3249dd_36.context = .yes ∧ e.party check_7dddee3249dd_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dddee3249dd_36.action = .yes ∧ qualification check_7dddee3249dd_36 e = .yes :=
  review_iff check_7dddee3249dd_36 e
example : tests check_7dddee3249dd_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十五条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，一般在会议举行的一个月前将法规草案及有关资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_98337048664b_15 : Rule :=
  ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，一般在会议举行的一个月前将法规草案及有关资料发给代表，并", "本分句依上下文确定的适用主体", "适时", "组织代表研读讨论，征求代表的意见", .choice⟩
theorem rule_98337048664b_15 (e : Evidence) :
    review check_98337048664b_15 e = outcome check_98337048664b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_98337048664b_15.context = .yes ∧ e.party check_98337048664b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98337048664b_15.action = .yes ∧ qualification check_98337048664b_15 e = .yes :=
  review_iff check_98337048664b_15 e
example : tests check_98337048664b_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十六条（节选）　农业集体经济组织成员对农业承包合同当事人违反本条例规定的行为，有权向农业承包合同主管机关举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_77494c24e603_36 : Rule :=
  ⟨"农业集体经济组织成员对农业承包合同当事人违反本条例规定的行为，", "本分句依上下文确定的适用主体", "", "向农业承包合同主管机关举报", .right⟩
theorem rule_77494c24e603_36 (e : Evidence) :
    review check_77494c24e603_36 e = outcome check_77494c24e603_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_77494c24e603_36.context = .yes ∧ e.party check_77494c24e603_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77494c24e603_36.action = .yes ∧ qualification check_77494c24e603_36 e = .yes :=
  review_iff check_77494c24e603_36 e
example : tests check_77494c24e603_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十五条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2e74a1f21c2_15 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_d2e74a1f21c2_15 (e : Evidence) :
    review check_d2e74a1f21c2_15 e = outcome check_d2e74a1f21c2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e74a1f21c2_15.context = .yes ∧ e.party check_d2e74a1f21c2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e74a1f21c2_15.action = .yes ∧ qualification check_d2e74a1f21c2_15 e = .yes :=
  review_iff check_d2e74a1f21c2_15 e
example : tests check_d2e74a1f21c2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十六条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2e74a1f21c2_36 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_d2e74a1f21c2_36 (e : Evidence) :
    review check_d2e74a1f21c2_36 e = outcome check_d2e74a1f21c2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e74a1f21c2_36.context = .yes ∧ e.party check_d2e74a1f21c2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e74a1f21c2_36.action = .yes ∧ qualification check_d2e74a1f21c2_36 e = .yes :=
  review_iff check_d2e74a1f21c2_36 e
example : tests check_d2e74a1f21c2_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十九条（节选）　受益人有保全证据、提供真实情况、救助见义勇为人员的责任，并应当对见义勇为人员及其家庭成员表达谢意、予以慰藉。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d780a4c143d3_29 : Rule :=
  ⟨"受益人有保全证据、提供真实情况、救助见义勇为人员的责任，并", "本分句依上下文确定的适用主体", "", "对见义勇为人员及其家庭成员表达谢意、予以慰藉", .duty⟩
theorem rule_d780a4c143d3_29 (e : Evidence) :
    review check_d780a4c143d3_29 e = outcome check_d780a4c143d3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d780a4c143d3_29.context = .yes ∧ e.party check_d780a4c143d3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d780a4c143d3_29.action = .yes ∧ qualification check_d780a4c143d3_29 e = .yes :=
  review_iff check_d780a4c143d3_29 e
example : tests check_d780a4c143d3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十条（节选）　消费人员不得进行嫖娼、接受色情陪侍、赌博、吸毒、殴斗、寻衅滋事等违法犯罪活动，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_444a3ba97230_10 : Rule :=
  ⟨"本条适用范围与共同条件", "消费人员", "", "进行嫖娼、接受色情陪侍、赌博、吸毒、殴斗、寻衅滋事等违法犯罪活动", .ban⟩
theorem rule_444a3ba97230_10 (e : Evidence) :
    review check_444a3ba97230_10 e = outcome check_444a3ba97230_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_444a3ba97230_10.context = .yes ∧ e.party check_444a3ba97230_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_444a3ba97230_10.action = .yes ∧ qualification check_444a3ba97230_10 e = .yes :=
  review_iff check_444a3ba97230_10 e
example : tests check_444a3ba97230_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十九条（节选）　体育经营活动应当面向社会，服务群众，有益于人民群众的身心健康，有利于社会主义精神文明建设，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b8f86fdb8d7_19 : Rule :=
  ⟨"本条适用范围与共同条件", "体育经营活动", "", "面向社会，服务群众，有益于人民群众的身心健康，有利于社会主义精神文明建设", .duty⟩
theorem rule_2b8f86fdb8d7_19 (e : Evidence) :
    review check_2b8f86fdb8d7_19 e = outcome check_2b8f86fdb8d7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b8f86fdb8d7_19.context = .yes ∧ e.party check_2b8f86fdb8d7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b8f86fdb8d7_19.action = .yes ∧ qualification check_2b8f86fdb8d7_19 e = .yes :=
  review_iff check_2b8f86fdb8d7_19 e
example : tests check_2b8f86fdb8d7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十二条（节选）　村民选举委员会成员退出村民选举委员会或者因其他原因出缺的，按照原推选结果依次递补，也可以另行推选。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_444f7ceef8f3_12 : Rule :=
  ⟨"村民选举委员会成员退出村民选举委员会或者因其他原因出缺的，按照原推选结果依次递补，也", "本分句依上下文确定的适用主体", "", "另行推选", .choice⟩
theorem rule_444f7ceef8f3_12 (e : Evidence) :
    review check_444f7ceef8f3_12 e = outcome check_444f7ceef8f3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_444f7ceef8f3_12.context = .yes ∧ e.party check_444f7ceef8f3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_444f7ceef8f3_12.action = .yes ∧ qualification check_444f7ceef8f3_12 e = .yes :=
  review_iff check_444f7ceef8f3_12 e
example : tests check_444f7ceef8f3_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十二条（节选）　农民个人自繁、自用的常规林木种子有剩余的，可以在当地集贸市场上出售、串换，不需办理林木种子经营许可证;
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad0f5e45c51b_22 : Rule :=
  ⟨"农民个人自繁、自用的常规林木种子有剩余的，", "本分句依上下文确定的适用主体", "", "在当地集贸市场上出售、串换，不需办理林木种子经营许可证", .choice⟩
theorem rule_ad0f5e45c51b_22 (e : Evidence) :
    review check_ad0f5e45c51b_22 e = outcome check_ad0f5e45c51b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad0f5e45c51b_22.context = .yes ∧ e.party check_ad0f5e45c51b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad0f5e45c51b_22.action = .yes ∧ qualification check_ad0f5e45c51b_22 e = .yes :=
  review_iff check_ad0f5e45c51b_22 e
example : tests check_ad0f5e45c51b_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第九条（节选）　消费者有权对经营者提供的商品和服务的质量、计量、经营行为、服务态度等提出意见、建议，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7a9adcfda7c8_9 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "对经营者提供的商品和服务的质量、计量、经营行为、服务态度等提出意见、建议", .right⟩
theorem rule_7a9adcfda7c8_9 (e : Evidence) :
    review check_7a9adcfda7c8_9 e = outcome check_7a9adcfda7c8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9adcfda7c8_9.context = .yes ∧ e.party check_7a9adcfda7c8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9adcfda7c8_9.action = .yes ∧ qualification check_7a9adcfda7c8_9 e = .yes :=
  review_iff check_7a9adcfda7c8_9 e
example : tests check_7a9adcfda7c8_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第三条（节选）　未经定点，任何单位和个人不得从事畜禽屠宰活动。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7178334f4ab_3 : Rule :=
  ⟨"未经定点", "任何单位和个人", "", "从事畜禽屠宰活动", .ban⟩
theorem rule_c7178334f4ab_3 (e : Evidence) :
    review check_c7178334f4ab_3 e = outcome check_c7178334f4ab_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7178334f4ab_3.context = .yes ∧ e.party check_c7178334f4ab_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7178334f4ab_3.action = .yes ∧ qualification check_c7178334f4ab_3 e = .yes :=
  review_iff check_c7178334f4ab_3 e
example : tests check_c7178334f4ab_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第十七条（节选）　公路管理机构和公安机关交通管理部门可以在超限超载检测站点对货运车辆实施检测，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d06e046d1dc_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公路管理机构和公安机关交通管理部门", "", "在超限超载检测站点对货运车辆实施检测", .choice⟩
theorem rule_1d06e046d1dc_17 (e : Evidence) :
    review check_1d06e046d1dc_17 e = outcome check_1d06e046d1dc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d06e046d1dc_17.context = .yes ∧ e.party check_1d06e046d1dc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d06e046d1dc_17.action = .yes ∧ qualification check_1d06e046d1dc_17 e = .yes :=
  review_iff check_1d06e046d1dc_17 e
example : tests check_1d06e046d1dc_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
