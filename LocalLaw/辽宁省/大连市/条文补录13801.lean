import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第七条（节选）　管委会应当深化“放管服”改革，以市场主体需求为导向，简化办事程序，创新服务方式，强化事前准入与事中事后监管的衔接配合，建立市场化、法治化、国际化的营商环境。
适用语境与履行义务
-/
def check_4b01f9299330_7 : Rule :=
  ⟨"管委会", "管委会", "", "深化“放管服”改革，以市场主体需求为导向，简化办事程序，创新服务方式，强化事前准入与事中事后监管的衔接配合，建立市场化、法治化、国际化的营商环境", .duty⟩
theorem rule_4b01f9299330_7 (e : Evidence) :
    review check_4b01f9299330_7 e = outcome check_4b01f9299330_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b01f9299330_7.context = .yes ∧ e.party check_4b01f9299330_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b01f9299330_7.action = .yes ∧ qualification check_4b01f9299330_7 e = .yes :=
  review_iff check_4b01f9299330_7 e
example : tests check_4b01f9299330_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第七条（节选）　本市应当加强与有关国家和地区的金融交流与合作，建立和完善金融合作机制，提高金融业的竞争力、辐射力和影响力。
适用语境与履行义务
-/
def check_69e62f032dd4_7 : Rule :=
  ⟨"本市", "本市", "", "加强与有关国家和地区的金融交流与合作，建立和完善金融合作机制，提高金融业的竞争力、辐射力和影响力", .duty⟩
theorem rule_69e62f032dd4_7 (e : Evidence) :
    review check_69e62f032dd4_7 e = outcome check_69e62f032dd4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_69e62f032dd4_7.context = .yes ∧ e.party check_69e62f032dd4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69e62f032dd4_7.action = .yes ∧ qualification check_69e62f032dd4_7 e = .yes :=
  review_iff check_69e62f032dd4_7 e
example : tests check_69e62f032dd4_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十六条（节选）　审查要求、审查建议应当写明要求或者建议审查的规章名称、审查的事项和理由。
适用语境与履行义务
-/
def check_36c6976a8d08_86 : Rule :=
  ⟨"审查要求、审查建议", "审查要求、审查建议", "", "写明要求或者建议审查的规章名称、审查的事项和理由", .duty⟩
theorem rule_36c6976a8d08_86 (e : Evidence) :
    review check_36c6976a8d08_86 e = outcome check_36c6976a8d08_86.mode true ↔ e.sameEvent = true ∧
    e.applies check_36c6976a8d08_86.context = .yes ∧ e.party check_36c6976a8d08_86.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36c6976a8d08_86.action = .yes ∧ qualification check_36c6976a8d08_86 e = .yes :=
  review_iff check_36c6976a8d08_86 e
example : tests check_36c6976a8d08_86 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五条（节选）　总体规划分为市、县（市）、乡（镇）三级，市级总体规划可以划分市辖区分区规划单元。
适用语境与选择办理
-/
def check_a10de80f26eb_5 : Rule :=
  ⟨"总体规划分为市、县（市）、乡（镇）三级", "市级总体规划", "", "划分市辖区分区规划单元", .choice⟩
theorem rule_a10de80f26eb_5 (e : Evidence) :
    review check_a10de80f26eb_5 e = outcome check_a10de80f26eb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a10de80f26eb_5.context = .yes ∧ e.party check_a10de80f26eb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a10de80f26eb_5.action = .yes ∧ qualification check_a10de80f26eb_5 e = .yes :=
  review_iff check_a10de80f26eb_5 e
example : tests check_a10de80f26eb_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十七条（节选）　公众应当爱护和正确使用环境卫生设施，维护环境卫生设施整洁、卫生。
适用语境与履行义务
-/
def check_48e1b85af5a7_37 : Rule :=
  ⟨"公众", "公众", "", "爱护和正确使用环境卫生设施，维护环境卫生设施整洁、卫生", .duty⟩
theorem rule_48e1b85af5a7_37 (e : Evidence) :
    review check_48e1b85af5a7_37 e = outcome check_48e1b85af5a7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e1b85af5a7_37.context = .yes ∧ e.party check_48e1b85af5a7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e1b85af5a7_37.action = .yes ∧ qualification check_48e1b85af5a7_37 e = .yes :=
  review_iff check_48e1b85af5a7_37 e
example : tests check_48e1b85af5a7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_a35407d43299_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_a35407d43299_3 (e : Evidence) :
    review check_a35407d43299_3 e = outcome check_a35407d43299_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a35407d43299_3.context = .yes ∧ e.party check_a35407d43299_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a35407d43299_3.action = .yes ∧ qualification check_a35407d43299_3 e = .yes :=
  review_iff check_a35407d43299_3 e
example : tests check_a35407d43299_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第二十三条（节选）　遗体火化后，殡仪馆应当出具火化证明。
适用语境与履行义务
-/
def check_e2dbbb55ca39_23 : Rule :=
  ⟨"遗体火化后", "殡仪馆", "", "出具火化证明", .duty⟩
theorem rule_e2dbbb55ca39_23 (e : Evidence) :
    review check_e2dbbb55ca39_23 e = outcome check_e2dbbb55ca39_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2dbbb55ca39_23.context = .yes ∧ e.party check_e2dbbb55ca39_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2dbbb55ca39_23.action = .yes ∧ qualification check_e2dbbb55ca39_23 e = .yes :=
  review_iff check_e2dbbb55ca39_23 e
example : tests check_e2dbbb55ca39_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六十六条（节选）　街道办事处、乡镇人民政府应当建立物业管理协调会议制度。
适用语境与履行义务
-/
def check_588eaf6617b7_66 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "", "建立物业管理协调会议制度", .duty⟩
theorem rule_588eaf6617b7_66 (e : Evidence) :
    review check_588eaf6617b7_66 e = outcome check_588eaf6617b7_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_588eaf6617b7_66.context = .yes ∧ e.party check_588eaf6617b7_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_588eaf6617b7_66.action = .yes ∧ qualification check_588eaf6617b7_66 e = .yes :=
  review_iff check_588eaf6617b7_66 e
example : tests check_588eaf6617b7_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
