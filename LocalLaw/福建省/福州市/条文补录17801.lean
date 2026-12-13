import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第二十八条（节选）　投资者依法受让的土地使用权及其建筑物可以依法转让、出租、抵押、继承和赠予，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de36b2fe3259_28 : Rule :=
  ⟨"本条适用范围与共同条件", "投资者依法受让的土地使用权及其建筑物", "依法", "转让、出租、抵押、继承和赠予", .choice⟩
theorem rule_de36b2fe3259_28 (e : Evidence) :
    review check_de36b2fe3259_28 e = outcome check_de36b2fe3259_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_de36b2fe3259_28.context = .yes ∧ e.party check_de36b2fe3259_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de36b2fe3259_28.action = .yes ∧ qualification check_de36b2fe3259_28 e = .yes :=
  review_iff check_de36b2fe3259_28 e
example : tests check_de36b2fe3259_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第十六条（节选）　对于危害广播电视设施安全的行为，任何单位和个人均有权劝阻并向广播电视主管部门或者公安机关举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30e244866e2f_16 : Rule :=
  ⟨"对于危害广播电视设施安全的行为，任何单位和个人均", "本分句依上下文确定的适用主体", "", "劝阻并向广播电视主管部门或者公安机关举报", .right⟩
theorem rule_30e244866e2f_16 (e : Evidence) :
    review check_30e244866e2f_16 e = outcome check_30e244866e2f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_30e244866e2f_16.context = .yes ∧ e.party check_30e244866e2f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30e244866e2f_16.action = .yes ∧ qualification check_30e244866e2f_16 e = .yes :=
  review_iff check_30e244866e2f_16 e
example : tests check_30e244866e2f_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十七条（节选）　紧急情况下，对阻碍通行的车辆（船舶）可以强制让道，对妨碍消防车（艇）和抢险救援车辆及时到达事故现场的隔离墩、栏杆等障碍物，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_31bbeea1599a_37 : Rule :=
  ⟨"紧急情况下，对阻碍通行的车辆（船舶）", "本分句依上下文确定的适用主体", "", "强制让道，对妨碍消防车（艇）和抢险救援车辆及时到达事故现场的隔离墩、栏杆等障碍物", .choice⟩
theorem rule_31bbeea1599a_37 (e : Evidence) :
    review check_31bbeea1599a_37 e = outcome check_31bbeea1599a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_37.context = .yes ∧ e.party check_31bbeea1599a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_37.action = .yes ∧ qualification check_31bbeea1599a_37 e = .yes :=
  review_iff check_31bbeea1599a_37 e
example : tests check_31bbeea1599a_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十五条（节选）　私营企业违反国家有关劳动保护、安全生产、女职工特殊权益保护等法律、法规的规定，工会有权要求企业依法纠正。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5fb2c26f7de6_15 : Rule :=
  ⟨"私营企业违反国家有关劳动保护、安全生产、女职工特殊权益保护等法律、法规的规定，工会", "本分句依上下文确定的适用主体", "", "要求企业依法纠正", .right⟩
theorem rule_5fb2c26f7de6_15 (e : Evidence) :
    review check_5fb2c26f7de6_15 e = outcome check_5fb2c26f7de6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fb2c26f7de6_15.context = .yes ∧ e.party check_5fb2c26f7de6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fb2c26f7de6_15.action = .yes ∧ qualification check_5fb2c26f7de6_15 e = .yes :=
  review_iff check_5fb2c26f7de6_15 e
example : tests check_5fb2c26f7de6_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三十一条（节选）　开发区内企业所需职工，可自行招收、聘用，也可以委托开发区劳动人事部门代为招收、聘用。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de5e858c9b1f_31 : Rule :=
  ⟨"开发区内企业所需职工，可自行招收、聘用，也", "本分句依上下文确定的适用主体", "", "委托开发区劳动人事部门代为招收、聘用", .choice⟩
theorem rule_de5e858c9b1f_31 (e : Evidence) :
    review check_de5e858c9b1f_31 e = outcome check_de5e858c9b1f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5e858c9b1f_31.context = .yes ∧ e.party check_de5e858c9b1f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5e858c9b1f_31.action = .yes ∧ qualification check_de5e858c9b1f_31 e = .yes :=
  review_iff check_de5e858c9b1f_31 e
example : tests check_de5e858c9b1f_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第五条（节选）　任何单位和个人不得以任何方式窃电，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3bb53ac0bd19_5 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "以任何方式窃电", .ban⟩
theorem rule_3bb53ac0bd19_5 (e : Evidence) :
    review check_3bb53ac0bd19_5 e = outcome check_3bb53ac0bd19_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bb53ac0bd19_5.context = .yes ∧ e.party check_3bb53ac0bd19_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bb53ac0bd19_5.action = .yes ∧ qualification check_3bb53ac0bd19_5 e = .yes :=
  review_iff check_3bb53ac0bd19_5 e
example : tests check_3bb53ac0bd19_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
