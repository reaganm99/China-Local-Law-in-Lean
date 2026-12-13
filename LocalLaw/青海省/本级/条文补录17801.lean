import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第九条（节选）　不得利用代表权利为本人或亲属牟取不正当的利益；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a595edca2ff9_9 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用代表权利为本人或亲属牟取不正当的利益", .ban⟩
theorem rule_a595edca2ff9_9 (e : Evidence) :
    review check_a595edca2ff9_9 e = outcome check_a595edca2ff9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a595edca2ff9_9.context = .yes ∧ e.party check_a595edca2ff9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a595edca2ff9_9.action = .yes ∧ qualification check_a595edca2ff9_9 e = .yes :=
  review_iff check_a595edca2ff9_9 e
example : tests check_a595edca2ff9_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第二十八条（节选）　辅警有权参加所在公安机关的工会组织，依法享有相应权利，履行相应义务。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8259e09b21f0_28 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "参加所在公安机关的工会组织，依法享有相应权利，履行相应义务", .right⟩
theorem rule_8259e09b21f0_28 (e : Evidence) :
    review check_8259e09b21f0_28 e = outcome check_8259e09b21f0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8259e09b21f0_28.context = .yes ∧ e.party check_8259e09b21f0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8259e09b21f0_28.action = .yes ∧ qualification check_8259e09b21f0_28 e = .yes :=
  review_iff check_8259e09b21f0_28 e
example : tests check_8259e09b21f0_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十一条（节选）　交通运输综合行政执法人员履行职责时，有权向有关单位和个人了解情况，查阅、复制有关资料，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_15f3f914075c_41 : Rule :=
  ⟨"交通运输综合行政执法人员履行职责时，", "本分句依上下文确定的适用主体", "", "向有关单位和个人了解情况，查阅、复制有关资料", .right⟩
theorem rule_15f3f914075c_41 (e : Evidence) :
    review check_15f3f914075c_41 e = outcome check_15f3f914075c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_15f3f914075c_41.context = .yes ∧ e.party check_15f3f914075c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15f3f914075c_41.action = .yes ∧ qualification check_15f3f914075c_41 e = .yes :=
  review_iff check_15f3f914075c_41 e
example : tests check_15f3f914075c_41 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第三十条（节选）　从事动物饲养、屠宰加工的单位和个人不得接收未经指定通道进入本省的动物。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_00325e101a4f_30 : Rule :=
  ⟨"本条适用范围与共同条件", "从事动物饲养、屠宰加工的单位和个人", "", "接收未经指定通道进入本省的动物", .ban⟩
theorem rule_00325e101a4f_30 (e : Evidence) :
    review check_00325e101a4f_30 e = outcome check_00325e101a4f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_00325e101a4f_30.context = .yes ∧ e.party check_00325e101a4f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00325e101a4f_30.action = .yes ∧ qualification check_00325e101a4f_30 e = .yes :=
  review_iff check_00325e101a4f_30 e
example : tests check_00325e101a4f_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十四条（节选）　不动产登记部门应当对已完成征收的房屋依法办理注销登记，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4379b9a28128_44 : Rule :=
  ⟨"本条适用范围与共同条件", "不动产登记部门", "", "对已完成征收的房屋依法办理注销登记", .duty⟩
theorem rule_4379b9a28128_44 (e : Evidence) :
    review check_4379b9a28128_44 e = outcome check_4379b9a28128_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_4379b9a28128_44.context = .yes ∧ e.party check_4379b9a28128_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4379b9a28128_44.action = .yes ∧ qualification check_4379b9a28128_44 e = .yes :=
  review_iff check_4379b9a28128_44 e
example : tests check_4379b9a28128_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第二十八条（节选）　各级人民政府应当采取措施，加强民用散煤的使用管理，加大对城中村、城乡结合部等重点区域内民用散煤的使用管理力度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_938f4dc14bcd_28 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "采取措施，加强民用散煤的使用管理，加大对城中村、城乡结合部等重点区域内民用散煤的使用管理力度", .duty⟩
theorem rule_938f4dc14bcd_28 (e : Evidence) :
    review check_938f4dc14bcd_28 e = outcome check_938f4dc14bcd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_938f4dc14bcd_28.context = .yes ∧ e.party check_938f4dc14bcd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_938f4dc14bcd_28.action = .yes ∧ qualification check_938f4dc14bcd_28 e = .yes :=
  review_iff check_938f4dc14bcd_28 e
example : tests check_938f4dc14bcd_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_934efe060df5_20 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_934efe060df5_20 (e : Evidence) :
    review check_934efe060df5_20 e = outcome check_934efe060df5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_934efe060df5_20.context = .yes ∧ e.party check_934efe060df5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934efe060df5_20.action = .yes ∧ qualification check_934efe060df5_20 e = .yes :=
  review_iff check_934efe060df5_20 e
example : tests check_934efe060df5_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十条（节选）　驻在乡、民族乡、镇的不属于县级以下人民政府领导的机关、团体和企业事业组织的职工，可以只参加县级人民代表大会代表的选举，不参加乡、民族乡、镇的人民代表大会代表的选举。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3f133be2ef77_20 : Rule :=
  ⟨"驻在乡、民族乡、镇的不属于县级以下人民政府领导的机关、团体和企业事业组织的职工，", "本分句依上下文确定的适用主体", "", "只参加县级人民代表大会代表的选举，不参加乡、民族乡、镇的人民代表大会代表的选举", .choice⟩
theorem rule_3f133be2ef77_20 (e : Evidence) :
    review check_3f133be2ef77_20 e = outcome check_3f133be2ef77_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_20.context = .yes ∧ e.party check_3f133be2ef77_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_20.action = .yes ∧ qualification check_3f133be2ef77_20 e = .yes :=
  review_iff check_3f133be2ef77_20 e
example : tests check_3f133be2ef77_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十二条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3f133be2ef77_22 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_3f133be2ef77_22 (e : Evidence) :
    review check_3f133be2ef77_22 e = outcome check_3f133be2ef77_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_22.context = .yes ∧ e.party check_3f133be2ef77_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_22.action = .yes ∧ qualification check_3f133be2ef77_22 e = .yes :=
  review_iff check_3f133be2ef77_22 e
example : tests check_3f133be2ef77_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十六条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3f133be2ef77_46 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_3f133be2ef77_46 (e : Evidence) :
    review check_3f133be2ef77_46 e = outcome check_3f133be2ef77_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_46.context = .yes ∧ e.party check_3f133be2ef77_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_46.action = .yes ∧ qualification check_3f133be2ef77_46 e = .yes :=
  review_iff check_3f133be2ef77_46 e
example : tests check_3f133be2ef77_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十一条（节选）　居民委员会办理本居住地区公益事业所需的费用，经居民会议讨论决定，可以根据自愿原则向居民筹集，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2e3d8934cd13_21 : Rule :=
  ⟨"居民委员会办理本居住地区公益事业所需的费用，经居民会议讨论决定，", "本分句依上下文确定的适用主体", "", "根据自愿原则向居民筹集", .choice⟩
theorem rule_2e3d8934cd13_21 (e : Evidence) :
    review check_2e3d8934cd13_21 e = outcome check_2e3d8934cd13_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e3d8934cd13_21.context = .yes ∧ e.party check_2e3d8934cd13_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e3d8934cd13_21.action = .yes ∧ qualification check_2e3d8934cd13_21 e = .yes :=
  review_iff check_2e3d8934cd13_21 e
example : tests check_2e3d8934cd13_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第四十五条（节选）　使用永久性测量标志的测绘人员，必须持有测绘作业证件，到当地的测绘行政主管部门办理登记手续，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_21a7bf31c675_45 : Rule :=
  ⟨"使用永久性测量标志的测绘人员，", "本分句依上下文确定的适用主体", "", "持有测绘作业证件，到当地的测绘行政主管部门办理登记手续", .duty⟩
theorem rule_21a7bf31c675_45 (e : Evidence) :
    review check_21a7bf31c675_45 e = outcome check_21a7bf31c675_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_21a7bf31c675_45.context = .yes ∧ e.party check_21a7bf31c675_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21a7bf31c675_45.action = .yes ∧ qualification check_21a7bf31c675_45 e = .yes :=
  review_iff check_21a7bf31c675_45 e
example : tests check_21a7bf31c675_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六十一条（节选）　公安机关交通管理部门依法对违反机动车停放、临时停车规定的车辆实施拖移时，不得向当事人收费，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_066e86fbdc3a_61 : Rule :=
  ⟨"公安机关交通管理部门依法对违反机动车停放、临时停车规定的车辆实施拖移时，", "本分句依上下文确定的适用主体", "", "向当事人收费", .ban⟩
theorem rule_066e86fbdc3a_61 (e : Evidence) :
    review check_066e86fbdc3a_61 e = outcome check_066e86fbdc3a_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_61.context = .yes ∧ e.party check_066e86fbdc3a_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_61.action = .yes ∧ qualification check_066e86fbdc3a_61 e = .yes :=
  review_iff check_066e86fbdc3a_61 e
example : tests check_066e86fbdc3a_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十七条（节选）　未成年人的父母或者其他监护人不得因性别、身体状况、智力等歧视未成年人，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_640598eb8fb8_17 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "因性别、身体状况、智力等歧视未成年人", .ban⟩
theorem rule_640598eb8fb8_17 (e : Evidence) :
    review check_640598eb8fb8_17 e = outcome check_640598eb8fb8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_640598eb8fb8_17.context = .yes ∧ e.party check_640598eb8fb8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640598eb8fb8_17.action = .yes ∧ qualification check_640598eb8fb8_17 e = .yes :=
  review_iff check_640598eb8fb8_17 e
example : tests check_640598eb8fb8_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十七条（节选）　不得违反国家有关规定超范围、超剂量使用农业投入品危及枸杞质量安全。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc22e5c01edd_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反国家有关规定超范围、超剂量使用农业投入品危及枸杞质量安全", .ban⟩
theorem rule_bc22e5c01edd_17 (e : Evidence) :
    review check_bc22e5c01edd_17 e = outcome check_bc22e5c01edd_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc22e5c01edd_17.context = .yes ∧ e.party check_bc22e5c01edd_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc22e5c01edd_17.action = .yes ∧ qualification check_bc22e5c01edd_17 e = .yes :=
  review_iff check_bc22e5c01edd_17 e
example : tests check_bc22e5c01edd_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第三十四条（节选）　县级人民政府交通运输主管部门或者乡（镇）人民政府可以根据保护乡道、村道的需要，在乡道、村道的出入口设置必要的限高、限宽设施，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_673cae17021f_34 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府交通运输主管部门或者乡（镇）人民政府", "", "根据保护乡道、村道的需要，在乡道、村道的出入口设置必要的限高、限宽设施", .choice⟩
theorem rule_673cae17021f_34 (e : Evidence) :
    review check_673cae17021f_34 e = outcome check_673cae17021f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_673cae17021f_34.context = .yes ∧ e.party check_673cae17021f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_673cae17021f_34.action = .yes ∧ qualification check_673cae17021f_34 e = .yes :=
  review_iff check_673cae17021f_34 e
example : tests check_673cae17021f_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十六条（节选）　各级人民政府应当在农业收获季节,森林、草原防火期间，重大节假日期间以及火灾多发季节，组织开展有针对性的消防宣传教育，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_355d2b53d59e_36 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "在农业收获季节,森林、草原防火期间，重大节假日期间以及火灾多发季节，组织开展有针对性的消防宣传教育", .duty⟩
theorem rule_355d2b53d59e_36 (e : Evidence) :
    review check_355d2b53d59e_36 e = outcome check_355d2b53d59e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_355d2b53d59e_36.context = .yes ∧ e.party check_355d2b53d59e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_355d2b53d59e_36.action = .yes ∧ qualification check_355d2b53d59e_36 e = .yes :=
  review_iff check_355d2b53d59e_36 e
example : tests check_355d2b53d59e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第六条（节选）　县级以上人民政府编制本行政区域国民经济和社会发展规划、国土空间规划等有关规划，应当考虑国家安全因素和划定的安全控制区域，征求国家安全机关的意见，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74002ef5e9ea_6 : Rule :=
  ⟨"县级以上人民政府编制本行政区域国民经济和社会发展规划、国土空间规划等有关规划，", "本分句依上下文确定的适用主体", "", "考虑国家安全因素和划定的安全控制区域，征求国家安全机关的意见", .duty⟩
theorem rule_74002ef5e9ea_6 (e : Evidence) :
    review check_74002ef5e9ea_6 e = outcome check_74002ef5e9ea_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_74002ef5e9ea_6.context = .yes ∧ e.party check_74002ef5e9ea_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74002ef5e9ea_6.action = .yes ∧ qualification check_74002ef5e9ea_6 e = .yes :=
  review_iff check_74002ef5e9ea_6 e
example : tests check_74002ef5e9ea_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五十七条（节选）　物业服务企业应当按照物业服务合同的约定提供物业管理服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5747f0801cf_57 : Rule :=
  ⟨"本条适用范围与共同条件", "物业服务企业", "", "按照物业服务合同的约定提供物业管理服务", .duty⟩
theorem rule_e5747f0801cf_57 (e : Evidence) :
    review check_e5747f0801cf_57 e = outcome check_e5747f0801cf_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5747f0801cf_57.context = .yes ∧ e.party check_e5747f0801cf_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5747f0801cf_57.action = .yes ∧ qualification check_e5747f0801cf_57 e = .yes :=
  review_iff check_e5747f0801cf_57 e
example : tests check_e5747f0801cf_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十七条（节选）　从第四个勘查年度起，每平方公里每年增加一百元，但是最高不得超过每平方公里每年五百元。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_06a1ef19c08b_17 : Rule :=
  ⟨"从第四个勘查年度起，每平方公里每年增加一百元，但是最高", "本分句依上下文确定的适用主体", "", "超过每平方公里每年五百元", .ban⟩
theorem rule_06a1ef19c08b_17 (e : Evidence) :
    review check_06a1ef19c08b_17 e = outcome check_06a1ef19c08b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a1ef19c08b_17.context = .yes ∧ e.party check_06a1ef19c08b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a1ef19c08b_17.action = .yes ∧ qualification check_06a1ef19c08b_17 e = .yes :=
  review_iff check_06a1ef19c08b_17 e
example : tests check_06a1ef19c08b_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第三十七条（节选）　吸毒人员自愿接受强制隔离戒毒的，经强制隔离戒毒场所所在地县级、市（州）级人民政府公安机关同意，可以到强制隔离戒毒场所戒毒。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc3f6704bba5_37 : Rule :=
  ⟨"吸毒人员自愿接受强制隔离戒毒的，经强制隔离戒毒场所所在地县级、市（州）级人民政府公安机关同意，", "本分句依上下文确定的适用主体", "", "到强制隔离戒毒场所戒毒", .choice⟩
theorem rule_dc3f6704bba5_37 (e : Evidence) :
    review check_dc3f6704bba5_37 e = outcome check_dc3f6704bba5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc3f6704bba5_37.context = .yes ∧ e.party check_dc3f6704bba5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc3f6704bba5_37.action = .yes ∧ qualification check_dc3f6704bba5_37 e = .yes :=
  review_iff check_dc3f6704bba5_37 e
example : tests check_dc3f6704bba5_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十八条（节选）　旅客应当持有效客票乘车，遵守乘车秩序，保护车内设施和环境卫生，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b44766a6920_18 : Rule :=
  ⟨"旅客", "本分句依上下文确定的适用主体", "", "持有效客票乘车，遵守乘车秩序，保护车内设施和环境卫生", .duty⟩
theorem rule_2b44766a6920_18 (e : Evidence) :
    review check_2b44766a6920_18 e = outcome check_2b44766a6920_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_18.context = .yes ∧ e.party check_2b44766a6920_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_18.action = .yes ∧ qualification check_2b44766a6920_18 e = .yes :=
  review_iff check_2b44766a6920_18 e
example : tests check_2b44766a6920_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第三十九条（节选）　地震临震预报意见发布后，省人民政府可以宣布有关区域进入临震应急期，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53400582515a_39 : Rule :=
  ⟨"地震临震预报意见发布后", "省人民政府", "", "宣布有关区域进入临震应急期", .choice⟩
theorem rule_53400582515a_39 (e : Evidence) :
    review check_53400582515a_39 e = outcome check_53400582515a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_53400582515a_39.context = .yes ∧ e.party check_53400582515a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53400582515a_39.action = .yes ∧ qualification check_53400582515a_39 e = .yes :=
  review_iff check_53400582515a_39 e
example : tests check_53400582515a_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
