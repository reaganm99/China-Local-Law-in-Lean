import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四十一条（节选）　历史文化名镇、名村以及历史文化街区、传统风貌区、传统村落所在地乡镇人民政府、街道办事处应当加强消防宣传，指导群众组织制定防火公约，根据需要建立专职消防队、志愿消防队，开展群众性的消防安全工作。
明示主体的整句履行义务
-/
def check_3fcc33cad437_41 : Rule :=
  ⟨"历史文化名镇、名村以及历史文化街区、传统风貌区、传统村落所在地乡镇人民政府、街道办事处", "历史文化名镇、名村以及历史文化街区、传统风貌区、传统村落所在地乡镇人民政府、街道办事处", "", "加强消防宣传，指导群众组织制定防火公约，根据需要建立专职消防队、志愿消防队，开展群众性的消防安全工作", .duty⟩
theorem rule_3fcc33cad437_41 (e : Evidence) :
    review check_3fcc33cad437_41 e = outcome check_3fcc33cad437_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fcc33cad437_41.context = .yes ∧ e.party check_3fcc33cad437_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fcc33cad437_41.action = .yes ∧ qualification check_3fcc33cad437_41 e = .yes :=
  review_iff check_3fcc33cad437_41 e
example : tests check_3fcc33cad437_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十六条（节选）　火灾高危单位应当建立消防安全评估制度，定期开展评估，对评估中发现的消防安全问题隐患及时进行整改。
明示主体的整句履行义务
-/
def check_3c46f8904565_16 : Rule :=
  ⟨"火灾高危单位", "火灾高危单位", "", "建立消防安全评估制度，定期开展评估，对评估中发现的消防安全问题隐患及时进行整改", .duty⟩
theorem rule_3c46f8904565_16 (e : Evidence) :
    review check_3c46f8904565_16 e = outcome check_3c46f8904565_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_16.context = .yes ∧ e.party check_3c46f8904565_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_16.action = .yes ∧ qualification check_3c46f8904565_16 e = .yes :=
  review_iff check_3c46f8904565_16 e
example : tests check_3c46f8904565_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十八条（节选）　供水单位应当每年对公共消防供水设施进行检查、维护，保证达到灭火救援使用要求。
明示主体的整句履行义务
-/
def check_3c46f8904565_28 : Rule :=
  ⟨"供水单位", "供水单位", "", "每年对公共消防供水设施进行检查、维护，保证达到灭火救援使用要求", .duty⟩
theorem rule_3c46f8904565_28 (e : Evidence) :
    review check_3c46f8904565_28 e = outcome check_3c46f8904565_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_28.context = .yes ∧ e.party check_3c46f8904565_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_28.action = .yes ∧ qualification check_3c46f8904565_28 e = .yes :=
  review_iff check_3c46f8904565_28 e
example : tests check_3c46f8904565_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十六条（节选）　交通运输、城市管理（综合行政执法）、公安等部门应当按照职责分工加强对互联网租赁自行车的投放总量调控、市场准入、停放秩序等监督管理。
明示主体的整句履行义务
-/
def check_c558358b5288_26 : Rule :=
  ⟨"交通运输、城市管理（综合行政执法）、公安等部门", "交通运输、城市管理（综合行政执法）、公安等部门", "", "按照职责分工加强对互联网租赁自行车的投放总量调控、市场准入、停放秩序等监督管理", .duty⟩
theorem rule_c558358b5288_26 (e : Evidence) :
    review check_c558358b5288_26 e = outcome check_c558358b5288_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_26.context = .yes ∧ e.party check_c558358b5288_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_26.action = .yes ∧ qualification check_c558358b5288_26 e = .yes :=
  review_iff check_c558358b5288_26 e
example : tests check_c558358b5288_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十三条（节选）　新闻、出版、广播、电视等单位应当按照规定开展道路交通安全公益宣传，普及道路交通安全知识，无偿发布公安机关交通管理等部门提供的道路交通安全管理措施、气象预警等公益宣传信息。
明示主体的整句履行义务
-/
def check_c558358b5288_53 : Rule :=
  ⟨"新闻、出版、广播、电视等单位", "新闻、出版、广播、电视等单位", "", "按照规定开展道路交通安全公益宣传，普及道路交通安全知识，无偿发布公安机关交通管理等部门提供的道路交通安全管理措施、气象预警等公益宣传信息", .duty⟩
theorem rule_c558358b5288_53 (e : Evidence) :
    review check_c558358b5288_53 e = outcome check_c558358b5288_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_53.context = .yes ∧ e.party check_c558358b5288_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_53.action = .yes ∧ qualification check_c558358b5288_53 e = .yes :=
  review_iff check_c558358b5288_53 e
example : tests check_c558358b5288_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
