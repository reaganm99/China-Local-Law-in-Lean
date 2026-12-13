import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第五十七条（节选）　有关的专门委员会、常务委员会有关工作机构经审查，认为存在第五十五条所列情形之一的，应当提出初步审查书面意见，提请法制委员会进行审查。
适用语境与履行义务
-/
def check_b81f696610d8_57 : Rule :=
  ⟨"有关的专门委员会、常务委员会有关工作机构经审查，认为存在第五十五条所列情形之一的", "有关的专门委员会、常务委员会有关工作机构经审查，认为存在第五十五条所列情形之一的", "", "提出初步审查书面意见，提请法制委员会进行审查", .duty⟩
theorem rule_b81f696610d8_57 (e : Evidence) :
    review check_b81f696610d8_57 e = outcome check_b81f696610d8_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_b81f696610d8_57.context = .yes ∧ e.party check_b81f696610d8_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b81f696610d8_57.action = .yes ∧ qualification check_b81f696610d8_57 e = .yes :=
  review_iff check_b81f696610d8_57 e
example : tests check_b81f696610d8_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第五十九条（节选）　法制委员会经审查认为规章存在第五十五条所列情形之一的，可以向市人民政府提出书面审查意见。
适用语境与选择办理
-/
def check_b81f696610d8_59 : Rule :=
  ⟨"法制委员会经审查认为规章存在第五十五条所列情形之一的", "法制委员会经审查认为规章存在第五十五条所列情形之一的", "", "向市人民政府提出书面审查意见", .choice⟩
theorem rule_b81f696610d8_59 (e : Evidence) :
    review check_b81f696610d8_59 e = outcome check_b81f696610d8_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_b81f696610d8_59.context = .yes ∧ e.party check_b81f696610d8_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b81f696610d8_59.action = .yes ∧ qualification check_b81f696610d8_59 e = .yes :=
  review_iff check_b81f696610d8_59 e
example : tests check_b81f696610d8_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第五条（节选）　乡镇人民政府（街道办事处）应当按照职责，做好传承弘扬、创新发展“晋江经验”的相关工作。
适用语境与履行义务
-/
def check_57af5347c9e1_5 : Rule :=
  ⟨"乡镇人民政府（街道办事处）", "乡镇人民政府（街道办事处）", "", "按照职责，做好传承弘扬、创新发展“晋江经验”的相关工作", .duty⟩
theorem rule_57af5347c9e1_5 (e : Evidence) :
    review check_57af5347c9e1_5 e = outcome check_57af5347c9e1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_5.context = .yes ∧ e.party check_57af5347c9e1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_5.action = .yes ∧ qualification check_57af5347c9e1_5 e = .yes :=
  review_iff check_57af5347c9e1_5 e
example : tests check_57af5347c9e1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第八条（节选）　市、县（市、区）人民政府应当通过多种形式，系统宣传“晋江经验”的历史渊源、核心内涵、时代价值和实践要求，推动成熟经验转化为可复制、可推广的制度成果。
适用语境与履行义务
-/
def check_57af5347c9e1_8 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "通过多种形式，系统宣传“晋江经验”的历史渊源、核心内涵、时代价值和实践要求，推动成熟经验转化为可复制、可推广的制度成果", .duty⟩
theorem rule_57af5347c9e1_8 (e : Evidence) :
    review check_57af5347c9e1_8 e = outcome check_57af5347c9e1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_57af5347c9e1_8.context = .yes ∧ e.party check_57af5347c9e1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57af5347c9e1_8.action = .yes ∧ qualification check_57af5347c9e1_8 e = .yes :=
  review_iff check_57af5347c9e1_8 e
example : tests check_57af5347c9e1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和个体工商户应当做好门前停车秩序维护工作。
适用语境与履行义务
-/
def check_e27151783690_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和个体工商户", "国家机关、社会团体、企业事业单位和个体工商户", "", "做好门前停车秩序维护工作", .duty⟩
theorem rule_e27151783690_8 (e : Evidence) :
    review check_e27151783690_8 e = outcome check_e27151783690_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27151783690_8.context = .yes ∧ e.party check_e27151783690_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27151783690_8.action = .yes ∧ qualification check_e27151783690_8 e = .yes :=
  review_iff check_e27151783690_8 e
example : tests check_e27151783690_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第二十三条（节选）　机动车停车场经营（管理）者应当按照要求无偿开放数据接口，通过政务数据汇聚与共享应用平台，向停车综合管理信息服务系统提供停车场及停车服务相关信息。
适用语境与履行义务
-/
def check_e27151783690_23 : Rule :=
  ⟨"机动车停车场经营（管理）者", "机动车停车场经营（管理）者", "", "按照要求无偿开放数据接口，通过政务数据汇聚与共享应用平台，向停车综合管理信息服务系统提供停车场及停车服务相关信息", .duty⟩
theorem rule_e27151783690_23 (e : Evidence) :
    review check_e27151783690_23 e = outcome check_e27151783690_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27151783690_23.context = .yes ∧ e.party check_e27151783690_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27151783690_23.action = .yes ∧ qualification check_e27151783690_23 e = .yes :=
  review_iff check_e27151783690_23 e
example : tests check_e27151783690_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
