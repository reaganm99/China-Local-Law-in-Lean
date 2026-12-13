import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十二条（节选）　私营企业发生职工停工、怠工事件，工会应当代表职工同企业或者有关方面，协商解决职工提出的可以解决的合理要求，协助企业尽快恢复正常生产秩序。
分句前提与独立义务核查
-/
def check_5fb2c26f7de6_12 : Rule :=
  ⟨"私营企业发生职工停工、怠工事件，工会", "本分句依上下文确定的适用主体", "", "代表职工同企业或者有关方面", .duty⟩
theorem rule_5fb2c26f7de6_12 (e : Evidence) :
    review check_5fb2c26f7de6_12 e = outcome check_5fb2c26f7de6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fb2c26f7de6_12.context = .yes ∧ e.party check_5fb2c26f7de6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fb2c26f7de6_12.action = .yes ∧ qualification check_5fb2c26f7de6_12 e = .yes :=
  review_iff check_5fb2c26f7de6_12 e
example : tests check_5fb2c26f7de6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十四条（节选）　其中，提供资金、设备的条件优惠或者转让的技术先进，经税务机关批准，可以减征、免征所得税。
分句前提与独立选择许可核查
-/
def check_de5e858c9b1f_14 : Rule :=
  ⟨"其中，提供资金、设备的条件优惠或者转让的技术先进，经税务机关批准，", "本分句依上下文确定的适用主体", "", "减征、免征所得税", .choice⟩
theorem rule_de5e858c9b1f_14 (e : Evidence) :
    review check_de5e858c9b1f_14 e = outcome check_de5e858c9b1f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5e858c9b1f_14.context = .yes ∧ e.party check_de5e858c9b1f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5e858c9b1f_14.action = .yes ∧ qualification check_de5e858c9b1f_14 e = .yes :=
  review_iff check_de5e858c9b1f_14 e
example : tests check_de5e858c9b1f_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十一条（节选）　禁止携带的物品目录由市公安机关会同市交通运输主管部门组织制定，并由轨道交通运营单位在车站显著位置公示。
分句前提与独立禁止事项核查
-/
def check_c1c8ed7b74ac_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带的物品目录由市公安机关会同市交通运输主管部门组织制定", .ban⟩
theorem rule_c1c8ed7b74ac_31 (e : Evidence) :
    review check_c1c8ed7b74ac_31 e = outcome check_c1c8ed7b74ac_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_31.context = .yes ∧ e.party check_c1c8ed7b74ac_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_31.action = .yes ∧ qualification check_c1c8ed7b74ac_31 e = .yes :=
  review_iff check_c1c8ed7b74ac_31 e
example : tests check_c1c8ed7b74ac_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十三条（节选）　渔业行政主管部门应当定期监测养殖水域的渔业环境，对不符合渔业养殖标准的水域应当禁止继续养殖。
分句前提与独立义务核查
-/
def check_f6bc89bb9f93_13 : Rule :=
  ⟨"本条适用范围与共同条件", "渔业行政主管部门", "定期", "监测养殖水域的渔业环境", .duty⟩
theorem rule_f6bc89bb9f93_13 (e : Evidence) :
    review check_f6bc89bb9f93_13 e = outcome check_f6bc89bb9f93_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6bc89bb9f93_13.context = .yes ∧ e.party check_f6bc89bb9f93_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6bc89bb9f93_13.action = .yes ∧ qualification check_f6bc89bb9f93_13 e = .yes :=
  review_iff check_f6bc89bb9f93_13 e
example : tests check_f6bc89bb9f93_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
