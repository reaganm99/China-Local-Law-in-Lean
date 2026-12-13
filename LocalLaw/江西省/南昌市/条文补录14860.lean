import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十五条（节选）　主席团常务主席可以召开代表团团长会议，就议程有关的重大事项听取代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告。
适用语境与选择办理
-/
def check_04048ecbfdd0_15 : Rule :=
  ⟨"主席团常务主席", "主席团常务主席", "", "召开代表团团长会议，就议程有关的重大事项听取代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", .choice⟩
theorem rule_04048ecbfdd0_15 (e : Evidence) :
    review check_04048ecbfdd0_15 e = outcome check_04048ecbfdd0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_15.context = .yes ∧ e.party check_04048ecbfdd0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_15.action = .yes ∧ qualification check_04048ecbfdd0_15 e = .yes :=
  review_iff check_04048ecbfdd0_15 e
example : tests check_04048ecbfdd0_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十六条（节选）　主席团可以召开市人民代表大会全体会议进行大会发言，就议案和有关报告听取代表意见。
适用语境与选择办理
-/
def check_04048ecbfdd0_16 : Rule :=
  ⟨"主席团", "主席团", "", "召开市人民代表大会全体会议进行大会发言，就议案和有关报告听取代表意见", .choice⟩
theorem rule_04048ecbfdd0_16 (e : Evidence) :
    review check_04048ecbfdd0_16 e = outcome check_04048ecbfdd0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_16.context = .yes ∧ e.party check_04048ecbfdd0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_16.action = .yes ∧ qualification check_04048ecbfdd0_16 e = .yes :=
  review_iff check_04048ecbfdd0_16 e
example : tests check_04048ecbfdd0_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十三条（节选）　议案应当一事一案，书面提出。
适用语境与履行义务
-/
def check_04048ecbfdd0_23 : Rule :=
  ⟨"议案", "议案", "", "一事一案，书面提出", .duty⟩
theorem rule_04048ecbfdd0_23 (e : Evidence) :
    review check_04048ecbfdd0_23 e = outcome check_04048ecbfdd0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_23.context = .yes ∧ e.party check_04048ecbfdd0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_23.action = .yes ∧ qualification check_04048ecbfdd0_23 e = .yes :=
  review_iff check_04048ecbfdd0_23 e
example : tests check_04048ecbfdd0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十四条（节选）　列入会议议程的议案，提案人和市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构应当提供有关资料。
适用语境与履行义务
-/
def check_04048ecbfdd0_24 : Rule :=
  ⟨"列入会议议程的议案", "提案人和市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构", "", "提供有关资料", .duty⟩
theorem rule_04048ecbfdd0_24 (e : Evidence) :
    review check_04048ecbfdd0_24 e = outcome check_04048ecbfdd0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_24.context = .yes ∧ e.party check_04048ecbfdd0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_24.action = .yes ∧ qualification check_04048ecbfdd0_24 e = .yes :=
  review_iff check_04048ecbfdd0_24 e
example : tests check_04048ecbfdd0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十五条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
适用语境与履行义务
-/
def check_04048ecbfdd0_25 : Rule :=
  ⟨"列入会议议程的议案", "提案人", "", "向会议提出关于议案的说明", .duty⟩
theorem rule_04048ecbfdd0_25 (e : Evidence) :
    review check_04048ecbfdd0_25 e = outcome check_04048ecbfdd0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_25.context = .yes ∧ e.party check_04048ecbfdd0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_25.action = .yes ∧ qualification check_04048ecbfdd0_25 e = .yes :=
  review_iff check_04048ecbfdd0_25 e
example : tests check_04048ecbfdd0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十四条（节选）　提名、酝酿代表候选人的时间不得少于2天。
适用语境与禁止行为
-/
def check_04048ecbfdd0_44 : Rule :=
  ⟨"提名、酝酿代表候选人的时间", "提名、酝酿代表候选人的时间", "", "少于2天", .ban⟩
theorem rule_04048ecbfdd0_44 (e : Evidence) :
    review check_04048ecbfdd0_44 e = outcome check_04048ecbfdd0_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_44.context = .yes ∧ e.party check_04048ecbfdd0_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_44.action = .yes ∧ qualification check_04048ecbfdd0_44 e = .yes :=
  review_iff check_04048ecbfdd0_44 e
example : tests check_04048ecbfdd0_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十四条（节选）　罢免本市选出的省人民代表大会代表，必须报送省人民代表大会常务委员会备案。
适用语境与履行义务
-/
def check_04048ecbfdd0_54 : Rule :=
  ⟨"罢免本市选出的省人民代表大会代表", "罢免本市选出的省人民代表大会代表", "", "报送省人民代表大会常务委员会备案", .duty⟩
theorem rule_04048ecbfdd0_54 (e : Evidence) :
    review check_04048ecbfdd0_54 e = outcome check_04048ecbfdd0_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_54.context = .yes ∧ e.party check_04048ecbfdd0_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_54.action = .yes ∧ qualification check_04048ecbfdd0_54 e = .yes :=
  review_iff check_04048ecbfdd0_54 e
example : tests check_04048ecbfdd0_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十六条（节选）　代表团审议议案和有关报告时，有关机关和部门应当派有关负责人到会，听取意见，回答代表提出的询问。
适用语境与履行义务
-/
def check_04048ecbfdd0_56 : Rule :=
  ⟨"代表团审议议案和有关报告时", "有关机关和部门", "", "派有关负责人到会，听取意见，回答代表提出的询问", .duty⟩
theorem rule_04048ecbfdd0_56 (e : Evidence) :
    review check_04048ecbfdd0_56 e = outcome check_04048ecbfdd0_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_56.context = .yes ∧ e.party check_04048ecbfdd0_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_56.action = .yes ∧ qualification check_04048ecbfdd0_56 e = .yes :=
  review_iff check_04048ecbfdd0_56 e
example : tests check_04048ecbfdd0_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十六条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每次会议每人可以就同一议题发言2次，第一次不超过15分钟，第二次不超过5分钟。
适用语境与选择办理
-/
def check_04048ecbfdd0_66 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的", "每次会议每人", "", "就同一议题发言2次，第一次不超过15分钟，第二次不超过5分钟", .choice⟩
theorem rule_04048ecbfdd0_66 (e : Evidence) :
    review check_04048ecbfdd0_66 e = outcome check_04048ecbfdd0_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_66.context = .yes ∧ e.party check_04048ecbfdd0_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_66.action = .yes ∧ qualification check_04048ecbfdd0_66 e = .yes :=
  review_iff check_04048ecbfdd0_66 e
example : tests check_04048ecbfdd0_66 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四条（节选）　行政机关、司法机关及其工作人员在履行职责时，应当遵循依法、公开、公平、公正、便民、诚信、廉洁、高效的原则。
适用语境与履行义务
-/
def check_f9422a839238_4 : Rule :=
  ⟨"行政机关、司法机关及其工作人员在履行职责时", "行政机关、司法机关及其工作人员在履行职责时", "", "遵循依法、公开、公平、公正、便民、诚信、廉洁、高效的原则", .duty⟩
theorem rule_f9422a839238_4 (e : Evidence) :
    review check_f9422a839238_4 e = outcome check_f9422a839238_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_4.context = .yes ∧ e.party check_f9422a839238_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_4.action = .yes ∧ qualification check_f9422a839238_4 e = .yes :=
  review_iff check_f9422a839238_4 e
example : tests check_f9422a839238_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第八条（节选）　政务信息公开应当遵循合法、准确、可靠、完整和及时的原则。
适用语境与履行义务
-/
def check_f9422a839238_8 : Rule :=
  ⟨"政务信息公开", "政务信息公开", "", "遵循合法、准确、可靠、完整和及时的原则", .duty⟩
theorem rule_f9422a839238_8 (e : Evidence) :
    review check_f9422a839238_8 e = outcome check_f9422a839238_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_8.context = .yes ∧ e.party check_f9422a839238_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_8.action = .yes ∧ qualification check_f9422a839238_8 e = .yes :=
  review_iff check_f9422a839238_8 e
example : tests check_f9422a839238_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十一条（节选）　行政管理部门年度行政检查工作计划应当在上年11月底报同级人民政府法制机构。
适用语境与履行义务
-/
def check_f9422a839238_31 : Rule :=
  ⟨"行政管理部门年度行政检查工作计划", "行政管理部门年度行政检查工作计划", "", "在上年11月底报同级人民政府法制机构", .duty⟩
theorem rule_f9422a839238_31 (e : Evidence) :
    review check_f9422a839238_31 e = outcome check_f9422a839238_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_31.context = .yes ∧ e.party check_f9422a839238_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_31.action = .yes ∧ qualification check_f9422a839238_31 e = .yes :=
  review_iff check_f9422a839238_31 e
example : tests check_f9422a839238_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十五条（节选）　行政管理部门不得对所属执法机构或者执法人员下达罚款指标。
适用语境与禁止行为
-/
def check_f9422a839238_45 : Rule :=
  ⟨"行政管理部门", "行政管理部门", "", "对所属执法机构或者执法人员下达罚款指标", .ban⟩
theorem rule_f9422a839238_45 (e : Evidence) :
    review check_f9422a839238_45 e = outcome check_f9422a839238_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_45.context = .yes ∧ e.party check_f9422a839238_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_45.action = .yes ∧ qualification check_f9422a839238_45 e = .yes :=
  review_iff check_f9422a839238_45 e
example : tests check_f9422a839238_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十六条（节选）　行政管理部门依法对企业财物采取查封、扣押、冻结、没收等强制措施的，应当依照法定程序进行，并严格控制范围和时限。
适用语境与履行义务
-/
def check_f9422a839238_46 : Rule :=
  ⟨"行政管理部门依法对企业财物采取查封、扣押、冻结、没收等强制措施的", "行政管理部门依法对企业财物采取查封、扣押、冻结、没收等强制措施的", "", "依照法定程序进行，并严格控制范围和时限", .duty⟩
theorem rule_f9422a839238_46 (e : Evidence) :
    review check_f9422a839238_46 e = outcome check_f9422a839238_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_46.context = .yes ∧ e.party check_f9422a839238_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_46.action = .yes ∧ qualification check_f9422a839238_46 e = .yes :=
  review_iff check_f9422a839238_46 e
example : tests check_f9422a839238_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第七十条（节选）　被吊销行政执法证的人员不得再从事行政执法工作。
适用语境与禁止行为
-/
def check_f9422a839238_70 : Rule :=
  ⟨"被吊销行政执法证的人员", "被吊销行政执法证的人员", "", "再从事行政执法工作", .ban⟩
theorem rule_f9422a839238_70 (e : Evidence) :
    review check_f9422a839238_70 e = outcome check_f9422a839238_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_70.context = .yes ∧ e.party check_f9422a839238_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_70.action = .yes ∧ qualification check_f9422a839238_70 e = .yes :=
  review_iff check_f9422a839238_70 e
example : tests check_f9422a839238_70 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第七条（节选）　编制制定地方性法规规划和年度计划，应当深入调查研究，广泛听取意见，从本市实际需要和可能出发，与省人民代表大会常务委员会制定的地方性立法规划和年度审议法规草案计划相衔接。
适用语境与履行义务
-/
def check_3147a4f1ca12_7 : Rule :=
  ⟨"编制制定地方性法规规划和年度计划", "编制制定地方性法规规划和年度计划", "", "深入调查研究，广泛听取意见，从本市实际需要和可能出发，与省人民代表大会常务委员会制定的地方性立法规划和年度审议法规草案计划相衔接", .duty⟩
theorem rule_3147a4f1ca12_7 (e : Evidence) :
    review check_3147a4f1ca12_7 e = outcome check_3147a4f1ca12_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_7.context = .yes ∧ e.party check_3147a4f1ca12_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_7.action = .yes ∧ qualification check_3147a4f1ca12_7 e = .yes :=
  review_iff check_3147a4f1ca12_7 e
example : tests check_3147a4f1ca12_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十七条（节选）　提请审议的法规案，应当同时提出法规草案文本及其说明，并且提供依据材料以及其他必要的资料。
适用语境与履行义务
-/
def check_3147a4f1ca12_17 : Rule :=
  ⟨"提请审议的法规案", "提请审议的法规案", "", "同时提出法规草案文本及其说明，并且提供依据材料以及其他必要的资料", .duty⟩
theorem rule_3147a4f1ca12_17 (e : Evidence) :
    review check_3147a4f1ca12_17 e = outcome check_3147a4f1ca12_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_17.context = .yes ∧ e.party check_3147a4f1ca12_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_17.action = .yes ∧ qualification check_3147a4f1ca12_17 e = .yes :=
  review_iff check_3147a4f1ca12_17 e
example : tests check_3147a4f1ca12_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，就法规草案中的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告。
适用语境与选择办理
-/
def check_3147a4f1ca12_25 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，必要时", "主席团常务主席", "", "召开各代表团团长会议，就法规草案中的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", .choice⟩
theorem rule_3147a4f1ca12_25 (e : Evidence) :
    review check_3147a4f1ca12_25 e = outcome check_3147a4f1ca12_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_25.context = .yes ∧ e.party check_3147a4f1ca12_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_25.action = .yes ∧ qualification check_3147a4f1ca12_25 e = .yes :=
  review_iff check_3147a4f1ca12_25 e
example : tests check_3147a4f1ca12_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十六条（节选）　常务委员会会议审议法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。
适用语境与履行义务
-/
def check_3147a4f1ca12_36 : Rule :=
  ⟨"常务委员会会议审议法规案时", "常务委员会会议审议法规案时", "", "安排必要的时间，保证常务委员会组成人员充分发表意见", .duty⟩
theorem rule_3147a4f1ca12_36 (e : Evidence) :
    review check_3147a4f1ca12_36 e = outcome check_3147a4f1ca12_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_36.context = .yes ∧ e.party check_3147a4f1ca12_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_36.action = .yes ∧ qualification check_3147a4f1ca12_36 e = .yes :=
  review_iff check_3147a4f1ca12_36 e
example : tests check_3147a4f1ca12_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十七条（节选）　常务委员会会议审议法规案时，提案人应当派有关负责人听取意见，回答询问。
适用语境与履行义务
-/
def check_3147a4f1ca12_37 : Rule :=
  ⟨"常务委员会会议审议法规案时", "提案人", "", "派有关负责人听取意见，回答询问", .duty⟩
theorem rule_3147a4f1ca12_37 (e : Evidence) :
    review check_3147a4f1ca12_37 e = outcome check_3147a4f1ca12_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_37.context = .yes ∧ e.party check_3147a4f1ca12_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_37.action = .yes ∧ qualification check_3147a4f1ca12_37 e = .yes :=
  review_iff check_3147a4f1ca12_37 e
example : tests check_3147a4f1ca12_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十条（节选）　专门委员会之间对法规案的重要问题意见不一致时，有关专门委员会应当向主任会议报告。
适用语境与履行义务
-/
def check_3147a4f1ca12_40 : Rule :=
  ⟨"专门委员会之间对法规案的重要问题意见不一致时", "有关专门委员会", "", "向主任会议报告", .duty⟩
theorem rule_3147a4f1ca12_40 (e : Evidence) :
    review check_3147a4f1ca12_40 e = outcome check_3147a4f1ca12_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_40.context = .yes ∧ e.party check_3147a4f1ca12_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_40.action = .yes ∧ qualification check_3147a4f1ca12_40 e = .yes :=
  review_iff check_3147a4f1ca12_40 e
example : tests check_3147a4f1ca12_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
适用语境与履行义务
-/
def check_3147a4f1ca12_43 : Rule :=
  ⟨"列入常务委员会会议议程的法规案", "常务委员会工作机构", "", "收集整理审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议", .duty⟩
theorem rule_3147a4f1ca12_43 (e : Evidence) :
    review check_3147a4f1ca12_43 e = outcome check_3147a4f1ca12_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_43.context = .yes ∧ e.party check_3147a4f1ca12_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_43.action = .yes ∧ qualification check_3147a4f1ca12_43 e = .yes :=
  review_iff check_3147a4f1ca12_43 e
example : tests check_3147a4f1ca12_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十八条（节选）　经主任会议决定，常务委员会全体会议可以对法规草案表决稿中有重大争议的条款单独进行表决。
适用语境与选择办理
-/
def check_3147a4f1ca12_48 : Rule :=
  ⟨"经主任会议决定", "常务委员会全体会议", "", "对法规草案表决稿中有重大争议的条款单独进行表决", .choice⟩
theorem rule_3147a4f1ca12_48 (e : Evidence) :
    review check_3147a4f1ca12_48 e = outcome check_3147a4f1ca12_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_48.context = .yes ∧ e.party check_3147a4f1ca12_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_48.action = .yes ∧ qualification check_3147a4f1ca12_48 e = .yes :=
  review_iff check_3147a4f1ca12_48 e
example : tests check_3147a4f1ca12_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十二条（节选）　地方性法规应当明确规定施行日期。
适用语境与履行义务
-/
def check_3147a4f1ca12_62 : Rule :=
  ⟨"地方性法规", "地方性法规", "", "明确规定施行日期", .duty⟩
theorem rule_3147a4f1ca12_62 (e : Evidence) :
    review check_3147a4f1ca12_62 e = outcome check_3147a4f1ca12_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_62.context = .yes ∧ e.party check_3147a4f1ca12_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_62.action = .yes ∧ qualification check_3147a4f1ca12_62 e = .yes :=
  review_iff check_3147a4f1ca12_62 e
example : tests check_3147a4f1ca12_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十三条（节选）　法规案在列入市人民代表大会会议议程或者常务委员会会议议程前，提案人有权将提出的法规案撤回。
适用语境与行使权利
-/
def check_3147a4f1ca12_63 : Rule :=
  ⟨"法规案在列入市人民代表大会会议议程或者常务委员会会议议程前", "提案人", "", "将提出的法规案撤回", .right⟩
theorem rule_3147a4f1ca12_63 (e : Evidence) :
    review check_3147a4f1ca12_63 e = outcome check_3147a4f1ca12_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_63.context = .yes ∧ e.party check_3147a4f1ca12_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_63.action = .yes ∧ qualification check_3147a4f1ca12_63 e = .yes :=
  review_iff check_3147a4f1ca12_63 e
example : tests check_3147a4f1ca12_63 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十八条（节选）　制定地方性法规所需经费，应当列入市财政预算，实行专款专用。
适用语境与履行义务
-/
def check_3147a4f1ca12_68 : Rule :=
  ⟨"制定地方性法规所需经费", "制定地方性法规所需经费", "", "列入市财政预算，实行专款专用", .duty⟩
theorem rule_3147a4f1ca12_68 (e : Evidence) :
    review check_3147a4f1ca12_68 e = outcome check_3147a4f1ca12_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_3147a4f1ca12_68.context = .yes ∧ e.party check_3147a4f1ca12_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3147a4f1ca12_68.action = .yes ∧ qualification check_3147a4f1ca12_68 e = .yes :=
  review_iff check_3147a4f1ca12_68 e
example : tests check_3147a4f1ca12_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三条（节选）　在本市城市规划区内从事公共汽车电车客运经营、管理、客运服务设施建设和维护的单位和个人以及乘客，应当遵守本条例。
适用语境与履行义务
-/
def check_abe2e8cb0423_3 : Rule :=
  ⟨"在本市城市规划区内从事公共汽车电车客运经营、管理、客运服务设施建设和维护的单位和个人以及乘客", "在本市城市规划区内从事公共汽车电车客运经营、管理、客运服务设施建设和维护的单位和个人以及乘客", "", "遵守本条例", .duty⟩
theorem rule_abe2e8cb0423_3 (e : Evidence) :
    review check_abe2e8cb0423_3 e = outcome check_abe2e8cb0423_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_3.context = .yes ∧ e.party check_abe2e8cb0423_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_3.action = .yes ∧ qualification check_abe2e8cb0423_3 e = .yes :=
  review_iff check_abe2e8cb0423_3 e
example : tests check_abe2e8cb0423_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第五条（节选）　公共汽车电车客运的管理应当遵循全面规划、统一管理、公平竞争、规范经营、方便群众的原则。
适用语境与履行义务
-/
def check_abe2e8cb0423_5 : Rule :=
  ⟨"公共汽车电车客运的管理", "公共汽车电车客运的管理", "", "遵循全面规划、统一管理、公平竞争、规范经营、方便群众的原则", .duty⟩
theorem rule_abe2e8cb0423_5 (e : Evidence) :
    review check_abe2e8cb0423_5 e = outcome check_abe2e8cb0423_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_5.context = .yes ∧ e.party check_abe2e8cb0423_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_5.action = .yes ∧ qualification check_abe2e8cb0423_5 e = .yes :=
  review_iff check_abe2e8cb0423_5 e
example : tests check_abe2e8cb0423_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十六条（节选）　乘客应当按规定支付车费。
适用语境与履行义务
-/
def check_abe2e8cb0423_26 : Rule :=
  ⟨"乘客", "乘客", "", "按规定支付车费", .duty⟩
theorem rule_abe2e8cb0423_26 (e : Evidence) :
    review check_abe2e8cb0423_26 e = outcome check_abe2e8cb0423_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_26.context = .yes ∧ e.party check_abe2e8cb0423_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_26.action = .yes ∧ qualification check_abe2e8cb0423_26 e = .yes :=
  review_iff check_abe2e8cb0423_26 e
example : tests check_abe2e8cb0423_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十七条（节选）　非公共汽车电车客运车辆不得在公共汽车电车站点以及距站点30米以内的路段停靠上下客。
适用语境与禁止行为
-/
def check_abe2e8cb0423_27 : Rule :=
  ⟨"非公共汽车电车客运车辆", "非公共汽车电车客运车辆", "", "在公共汽车电车站点以及距站点30米以内的路段停靠上下客", .ban⟩
theorem rule_abe2e8cb0423_27 (e : Evidence) :
    review check_abe2e8cb0423_27 e = outcome check_abe2e8cb0423_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_27.context = .yes ∧ e.party check_abe2e8cb0423_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_27.action = .yes ∧ qualification check_abe2e8cb0423_27 e = .yes :=
  review_iff check_abe2e8cb0423_27 e
example : tests check_abe2e8cb0423_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十八条（节选）　城区外围应当合理设置非本市城市公共汽车电车客运车辆（不含出租小汽车）专用停车站场，并与城市公共汽车电车相衔接。
适用语境与履行义务
-/
def check_abe2e8cb0423_28 : Rule :=
  ⟨"城区外围", "城区外围", "", "合理设置非本市城市公共汽车电车客运车辆（不含出租小汽车）专用停车站场，并与城市公共汽车电车相衔接", .duty⟩
theorem rule_abe2e8cb0423_28 (e : Evidence) :
    review check_abe2e8cb0423_28 e = outcome check_abe2e8cb0423_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_28.context = .yes ∧ e.party check_abe2e8cb0423_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_28.action = .yes ∧ qualification check_abe2e8cb0423_28 e = .yes :=
  review_iff check_abe2e8cb0423_28 e
example : tests check_abe2e8cb0423_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十七条（节选）　经营者和出租汽车驾驶员应当为乘客提供安全、文明的服务，对老弱病残、孕妇等特殊用车对象优先供车。
适用语境与履行义务
-/
def check_0f9b0e745a36_17 : Rule :=
  ⟨"经营者和出租汽车驾驶员", "经营者和出租汽车驾驶员", "", "为乘客提供安全、文明的服务，对老弱病残、孕妇等特殊用车对象优先供车", .duty⟩
theorem rule_0f9b0e745a36_17 (e : Evidence) :
    review check_0f9b0e745a36_17 e = outcome check_0f9b0e745a36_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_17.context = .yes ∧ e.party check_0f9b0e745a36_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_17.action = .yes ∧ qualification check_0f9b0e745a36_17 e = .yes :=
  review_iff check_0f9b0e745a36_17 e
example : tests check_0f9b0e745a36_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十八条（节选）　经营者和出租汽车驾驶员应当执行物价部门批准的收费标准。
适用语境与履行义务
-/
def check_0f9b0e745a36_18 : Rule :=
  ⟨"经营者和出租汽车驾驶员", "经营者和出租汽车驾驶员", "", "执行物价部门批准的收费标准", .duty⟩
theorem rule_0f9b0e745a36_18 (e : Evidence) :
    review check_0f9b0e745a36_18 e = outcome check_0f9b0e745a36_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_18.context = .yes ∧ e.party check_0f9b0e745a36_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_18.action = .yes ∧ qualification check_0f9b0e745a36_18 e = .yes :=
  review_iff check_0f9b0e745a36_18 e
example : tests check_0f9b0e745a36_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十九条（节选）　承租人承租车辆后，不得擅自转租或者利用承租的车辆从事客运服务。
适用语境与禁止行为
-/
def check_0f9b0e745a36_29 : Rule :=
  ⟨"承租人承租车辆后", "承租人承租车辆后", "", "擅自转租或者利用承租的车辆从事客运服务", .ban⟩
theorem rule_0f9b0e745a36_29 (e : Evidence) :
    review check_0f9b0e745a36_29 e = outcome check_0f9b0e745a36_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9b0e745a36_29.context = .yes ∧ e.party check_0f9b0e745a36_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9b0e745a36_29.action = .yes ∧ qualification check_0f9b0e745a36_29 e = .yes :=
  review_iff check_0f9b0e745a36_29 e
example : tests check_0f9b0e745a36_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十一条（节选）　水土保持方案应当在项目可行性研究阶段编制。
适用语境与履行义务
-/
def check_57e9a59c4355_11 : Rule :=
  ⟨"水土保持方案", "水土保持方案", "", "在项目可行性研究阶段编制", .duty⟩
theorem rule_57e9a59c4355_11 (e : Evidence) :
    review check_57e9a59c4355_11 e = outcome check_57e9a59c4355_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e9a59c4355_11.context = .yes ∧ e.party check_57e9a59c4355_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e9a59c4355_11.action = .yes ∧ qualification check_57e9a59c4355_11 e = .yes :=
  review_iff check_57e9a59c4355_11 e
example : tests check_57e9a59c4355_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十五条（节选）　城市开发建设项目的设计、施工应当尽量避免挖丘平坡，尽可能地维护和利用原有的地形地貌。
适用语境与履行义务
-/
def check_57e9a59c4355_15 : Rule :=
  ⟨"城市开发建设项目的设计、施工", "城市开发建设项目的设计、施工", "", "尽量避免挖丘平坡，尽可能地维护和利用原有的地形地貌", .duty⟩
theorem rule_57e9a59c4355_15 (e : Evidence) :
    review check_57e9a59c4355_15 e = outcome check_57e9a59c4355_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e9a59c4355_15.context = .yes ∧ e.party check_57e9a59c4355_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e9a59c4355_15.action = .yes ∧ qualification check_57e9a59c4355_15 e = .yes :=
  review_iff check_57e9a59c4355_15 e
example : tests check_57e9a59c4355_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十六条（节选）　建设项目中的水土保持设施，应当与主体工程同时设计、同时施工、同时投产使用。
适用语境与履行义务
-/
def check_57e9a59c4355_16 : Rule :=
  ⟨"建设项目中的水土保持设施", "建设项目中的水土保持设施", "", "与主体工程同时设计、同时施工、同时投产使用", .duty⟩
theorem rule_57e9a59c4355_16 (e : Evidence) :
    review check_57e9a59c4355_16 e = outcome check_57e9a59c4355_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e9a59c4355_16.context = .yes ∧ e.party check_57e9a59c4355_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e9a59c4355_16.action = .yes ∧ qualification check_57e9a59c4355_16 e = .yes :=
  review_iff check_57e9a59c4355_16 e
example : tests check_57e9a59c4355_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十七条（节选）　建设项目挖填土方或者剥离、丢弃表土和土石料场的采挖作业，建设单位或者个人应当按照批准的水土保持方案实施。
适用语境与履行义务
-/
def check_57e9a59c4355_17 : Rule :=
  ⟨"建设项目挖填土方或者剥离、丢弃表土和土石料场的采挖作业", "建设单位或者个人", "", "按照批准的水土保持方案实施", .duty⟩
theorem rule_57e9a59c4355_17 (e : Evidence) :
    review check_57e9a59c4355_17 e = outcome check_57e9a59c4355_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e9a59c4355_17.context = .yes ∧ e.party check_57e9a59c4355_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e9a59c4355_17.action = .yes ∧ qualification check_57e9a59c4355_17 e = .yes :=
  review_iff check_57e9a59c4355_17 e
example : tests check_57e9a59c4355_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十四条（节选）　业主、物业使用人不得违反法律、法规以及管理规约，将住宅改变为从事加工、餐饮、废旧物品收购或者车辆清洗、修理等的经营性用房。
适用语境与禁止行为
-/
def check_9618c25b6bd6_34 : Rule :=
  ⟨"业主、物业使用人", "业主、物业使用人", "", "违反法律、法规以及管理规约，将住宅改变为从事加工、餐饮、废旧物品收购或者车辆清洗、修理等的经营性用房", .ban⟩
theorem rule_9618c25b6bd6_34 (e : Evidence) :
    review check_9618c25b6bd6_34 e = outcome check_9618c25b6bd6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9618c25b6bd6_34.context = .yes ∧ e.party check_9618c25b6bd6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9618c25b6bd6_34.action = .yes ∧ qualification check_9618c25b6bd6_34 e = .yes :=
  review_iff check_9618c25b6bd6_34 e
example : tests check_9618c25b6bd6_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十六条（节选）　市人民政府每年至少应当将城市维护建设税和公用事业附加费中的15%、城市市政公用设施配套费中的20%用于城市绿化建设和维护。
适用语境与履行义务
-/
def check_a6ecceefda9d_16 : Rule :=
  ⟨"市人民政府每年至少", "市人民政府每年至少", "", "将城市维护建设税和公用事业附加费中的15%、城市市政公用设施配套费中的20%用于城市绿化建设和维护", .duty⟩
theorem rule_a6ecceefda9d_16 (e : Evidence) :
    review check_a6ecceefda9d_16 e = outcome check_a6ecceefda9d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6ecceefda9d_16.context = .yes ∧ e.party check_a6ecceefda9d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6ecceefda9d_16.action = .yes ∧ qualification check_a6ecceefda9d_16 e = .yes :=
  review_iff check_a6ecceefda9d_16 e
example : tests check_a6ecceefda9d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十九条（节选）　承担绿化工程设计、施工的单位，必须持有相应等级的资格证书，并严格执行技术规范，保证质量。
适用语境与履行义务
-/
def check_a6ecceefda9d_19 : Rule :=
  ⟨"承担绿化工程设计、施工的单位", "承担绿化工程设计、施工的单位", "", "持有相应等级的资格证书，并严格执行技术规范，保证质量", .duty⟩
theorem rule_a6ecceefda9d_19 (e : Evidence) :
    review check_a6ecceefda9d_19 e = outcome check_a6ecceefda9d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6ecceefda9d_19.context = .yes ∧ e.party check_a6ecceefda9d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6ecceefda9d_19.action = .yes ∧ qualification check_a6ecceefda9d_19 e = .yes :=
  review_iff check_a6ecceefda9d_19 e
example : tests check_a6ecceefda9d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十一条（节选）　城市防洪工程设施建设应当符合城市防洪规划的要求。
适用语境与履行义务
-/
def check_0baf3510cd0c_11 : Rule :=
  ⟨"城市防洪工程设施建设", "城市防洪工程设施建设", "", "符合城市防洪规划的要求", .duty⟩
theorem rule_0baf3510cd0c_11 (e : Evidence) :
    review check_0baf3510cd0c_11 e = outcome check_0baf3510cd0c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_11.context = .yes ∧ e.party check_0baf3510cd0c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_11.action = .yes ∧ qualification check_0baf3510cd0c_11 e = .yes :=
  review_iff check_0baf3510cd0c_11 e
example : tests check_0baf3510cd0c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十六条（节选）　工程安排施工时，应当按照水主管部门审查批准的位置和界限进行。
适用语境与履行义务
-/
def check_0baf3510cd0c_16 : Rule :=
  ⟨"工程安排施工时", "工程安排施工时", "", "按照水主管部门审查批准的位置和界限进行", .duty⟩
theorem rule_0baf3510cd0c_16 (e : Evidence) :
    review check_0baf3510cd0c_16 e = outcome check_0baf3510cd0c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_16.context = .yes ∧ e.party check_0baf3510cd0c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_16.action = .yes ∧ qualification check_0baf3510cd0c_16 e = .yes :=
  review_iff check_0baf3510cd0c_16 e
example : tests check_0baf3510cd0c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第二十六条（节选）　与防洪有关的水利工程采取承包、租赁、股份制或者股份合作制等方式经营的，经营者必须服从水主管部门的管理，汛期要服从防汛指挥机构的统一管理和调度，保证工程的安全运行和防汛排水等原设计功能，并将防洪责任和违约责任纳入合同。
适用语境与履行义务
-/
def check_0baf3510cd0c_26 : Rule :=
  ⟨"与防洪有关的水利工程采取承包、租赁、股份制或者股份合作制等方式经营的", "经营者", "", "服从水主管部门的管理，汛期要服从防汛指挥机构的统一管理和调度，保证工程的安全运行和防汛排水等原设计功能，并将防洪责任和违约责任纳入合同", .duty⟩
theorem rule_0baf3510cd0c_26 (e : Evidence) :
    review check_0baf3510cd0c_26 e = outcome check_0baf3510cd0c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_26.context = .yes ∧ e.party check_0baf3510cd0c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_26.action = .yes ∧ qualification check_0baf3510cd0c_26 e = .yes :=
  review_iff check_0baf3510cd0c_26 e
example : tests check_0baf3510cd0c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第三十条（节选）　在汛期，街办、乡（镇）人民政府和企事业单位可以根据防汛抗洪工作的需要设立临时城市防汛组织。
适用语境与选择办理
-/
def check_0baf3510cd0c_30 : Rule :=
  ⟨"在汛期", "街办、乡（镇）人民政府和企事业单位", "", "根据防汛抗洪工作的需要设立临时城市防汛组织", .choice⟩
theorem rule_0baf3510cd0c_30 (e : Evidence) :
    review check_0baf3510cd0c_30 e = outcome check_0baf3510cd0c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_30.context = .yes ∧ e.party check_0baf3510cd0c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_30.action = .yes ∧ qualification check_0baf3510cd0c_30 e = .yes :=
  review_iff check_0baf3510cd0c_30 e
example : tests check_0baf3510cd0c_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第三十七条（节选）　在江河、湖泊的水情接近保证水位或者安全流量，或者城市防洪工程设施发生重大险情时，市城市防汛指挥机构可以宣布进入紧急防汛期。
适用语境与选择办理
-/
def check_0baf3510cd0c_37 : Rule :=
  ⟨"在江河、湖泊的水情接近保证水位或者安全流量，或者城市防洪工程设施发生重大险情时", "市城市防汛指挥机构", "", "宣布进入紧急防汛期", .choice⟩
theorem rule_0baf3510cd0c_37 (e : Evidence) :
    review check_0baf3510cd0c_37 e = outcome check_0baf3510cd0c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_37.context = .yes ∧ e.party check_0baf3510cd0c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_37.action = .yes ∧ qualification check_0baf3510cd0c_37 e = .yes :=
  review_iff check_0baf3510cd0c_37 e
example : tests check_0baf3510cd0c_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十二条（节选）　生产经营单位的安全生产责任制应当明确各岗位的责任人员、责任内容、考核标准，形成包括全体从业人员和生产经营全过程的责任体系。
适用语境与履行义务
-/
def check_4731334622b0_12 : Rule :=
  ⟨"生产经营单位的安全生产责任制", "生产经营单位的安全生产责任制", "", "明确各岗位的责任人员、责任内容、考核标准，形成包括全体从业人员和生产经营全过程的责任体系", .duty⟩
theorem rule_4731334622b0_12 (e : Evidence) :
    review check_4731334622b0_12 e = outcome check_4731334622b0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_12.context = .yes ∧ e.party check_4731334622b0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_12.action = .yes ∧ qualification check_4731334622b0_12 e = .yes :=
  review_iff check_4731334622b0_12 e
example : tests check_4731334622b0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第五条（节选）　市政工程设施的建设和管理应当遵循统一规划、配套建设、协调发展和建设、养护、管理并重的原则。
适用语境与履行义务
-/
def check_626236e74fa5_5 : Rule :=
  ⟨"市政工程设施的建设和管理", "市政工程设施的建设和管理", "", "遵循统一规划、配套建设、协调发展和建设、养护、管理并重的原则", .duty⟩
theorem rule_626236e74fa5_5 (e : Evidence) :
    review check_626236e74fa5_5 e = outcome check_626236e74fa5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_5.context = .yes ∧ e.party check_626236e74fa5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_5.action = .yes ∧ qualification check_626236e74fa5_5 e = .yes :=
  review_iff check_626236e74fa5_5 e
example : tests check_626236e74fa5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十条（节选）　在城市道路上设置机动车临时停放点，应当统一规划。
限定方式与履行义务
-/
def check_626236e74fa5_20 : Rule :=
  ⟨"在城市道路上设置机动车临时停放点", "在城市道路上设置机动车临时停放点", "统一", "规划", .duty⟩
theorem rule_626236e74fa5_20 (e : Evidence) :
    review check_626236e74fa5_20 e = outcome check_626236e74fa5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_20.context = .yes ∧ e.party check_626236e74fa5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_20.action = .yes ∧ qualification check_626236e74fa5_20 e = .yes :=
  review_iff check_626236e74fa5_20 e
example : tests check_626236e74fa5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十一条（节选）　城市排水设施发生故障或者遇到险情需要截水抢修时，有关单位和个人应当予以配合。
适用语境与履行义务
-/
def check_626236e74fa5_31 : Rule :=
  ⟨"城市排水设施发生故障或者遇到险情需要截水抢修时", "有关单位和个人", "", "予以配合", .duty⟩
theorem rule_626236e74fa5_31 (e : Evidence) :
    review check_626236e74fa5_31 e = outcome check_626236e74fa5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_31.context = .yes ∧ e.party check_626236e74fa5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_31.action = .yes ∧ qualification check_626236e74fa5_31 e = .yes :=
  review_iff check_626236e74fa5_31 e
example : tests check_626236e74fa5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十三条（节选）　新建、改建、扩建城市道路、桥涵、住宅小区，城市照明设施应当与主体工程同时设计、同时施工、同时交付使用。
适用语境与履行义务
-/
def check_626236e74fa5_33 : Rule :=
  ⟨"新建、改建、扩建城市道路、桥涵、住宅小区", "城市照明设施", "", "与主体工程同时设计、同时施工、同时交付使用", .duty⟩
theorem rule_626236e74fa5_33 (e : Evidence) :
    review check_626236e74fa5_33 e = outcome check_626236e74fa5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_33.context = .yes ∧ e.party check_626236e74fa5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_33.action = .yes ∧ qualification check_626236e74fa5_33 e = .yes :=
  review_iff check_626236e74fa5_33 e
example : tests check_626236e74fa5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第八条（节选）　报纸、广播、电视、网络等媒体应当宣传文明行为和文明行为促进工作，倡导文明理念，刊播公益广告，传播文明行为先进事例，监督不文明行为，营造全社会鼓励和促进文明行为的氛围。
适用语境与履行义务
-/
def check_ba6bf778f9ca_8 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体", "报纸、广播、电视、网络等媒体", "", "宣传文明行为和文明行为促进工作，倡导文明理念，刊播公益广告，传播文明行为先进事例，监督不文明行为，营造全社会鼓励和促进文明行为的氛围", .duty⟩
theorem rule_ba6bf778f9ca_8 (e : Evidence) :
    review check_ba6bf778f9ca_8 e = outcome check_ba6bf778f9ca_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba6bf778f9ca_8.context = .yes ∧ e.party check_ba6bf778f9ca_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba6bf778f9ca_8.action = .yes ∧ qualification check_ba6bf778f9ca_8 e = .yes :=
  review_iff check_ba6bf778f9ca_8 e
example : tests check_ba6bf778f9ca_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十七条（节选）　丧事活动不得妨害公共秩序和交通秩序、危害公共安全、污染环境、侵害他人合法权益。
适用语境与禁止行为
-/
def check_0929beb286f5_17 : Rule :=
  ⟨"丧事活动", "丧事活动", "", "妨害公共秩序和交通秩序、危害公共安全、污染环境、侵害他人合法权益", .ban⟩
theorem rule_0929beb286f5_17 (e : Evidence) :
    review check_0929beb286f5_17 e = outcome check_0929beb286f5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_17.context = .yes ∧ e.party check_0929beb286f5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_17.action = .yes ∧ qualification check_0929beb286f5_17 e = .yes :=
  review_iff check_0929beb286f5_17 e
example : tests check_0929beb286f5_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十八条（节选）　办丧事不得进行看风水、攀阴亲、招魂打幡、请巫婆神汉和在宗教场所以外的地方做道场、法事，以及焚化各类迷信丧葬用品等封建迷信活动。
适用语境与禁止行为
-/
def check_0929beb286f5_18 : Rule :=
  ⟨"办丧事", "办丧事", "", "进行看风水、攀阴亲、招魂打幡、请巫婆神汉和在宗教场所以外的地方做道场、法事，以及焚化各类迷信丧葬用品等封建迷信活动", .ban⟩
theorem rule_0929beb286f5_18 (e : Evidence) :
    review check_0929beb286f5_18 e = outcome check_0929beb286f5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_18.context = .yes ∧ e.party check_0929beb286f5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_18.action = .yes ∧ qualification check_0929beb286f5_18 e = .yes :=
  review_iff check_0929beb286f5_18 e
example : tests check_0929beb286f5_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十二条（节选）　设置墓地应当利用荒山瘠地。
适用语境与履行义务
-/
def check_0929beb286f5_22 : Rule :=
  ⟨"设置墓地", "设置墓地", "", "利用荒山瘠地", .duty⟩
theorem rule_0929beb286f5_22 (e : Evidence) :
    review check_0929beb286f5_22 e = outcome check_0929beb286f5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_22.context = .yes ∧ e.party check_0929beb286f5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_22.action = .yes ∧ qualification check_0929beb286f5_22 e = .yes :=
  review_iff check_0929beb286f5_22 e
example : tests check_0929beb286f5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第三条（节选）　在滕王阁名胜区保护范围内从事建设、生产、经营及生活、旅游等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_93f65d7999e0_3 : Rule :=
  ⟨"在滕王阁名胜区保护范围内从事建设、生产、经营及生活、旅游等活动", "在滕王阁名胜区保护范围内从事建设、生产、经营及生活、旅游等活动", "", "遵守本条例", .duty⟩
theorem rule_93f65d7999e0_3 (e : Evidence) :
    review check_93f65d7999e0_3 e = outcome check_93f65d7999e0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_93f65d7999e0_3.context = .yes ∧ e.party check_93f65d7999e0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93f65d7999e0_3.action = .yes ∧ qualification check_93f65d7999e0_3 e = .yes :=
  review_iff check_93f65d7999e0_3 e
example : tests check_93f65d7999e0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第六条（节选）　景区建设项目应当严格执行详细规划。
限定方式与履行义务
-/
def check_93f65d7999e0_6 : Rule :=
  ⟨"景区建设项目", "景区建设项目", "严格", "执行详细规划", .duty⟩
theorem rule_93f65d7999e0_6 (e : Evidence) :
    review check_93f65d7999e0_6 e = outcome check_93f65d7999e0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_93f65d7999e0_6.context = .yes ∧ e.party check_93f65d7999e0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93f65d7999e0_6.action = .yes ∧ qualification check_93f65d7999e0_6 e = .yes :=
  review_iff check_93f65d7999e0_6 e
example : tests check_93f65d7999e0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十三条（节选）　控制发展区建设项目应当严格执行详细规划。
限定方式与履行义务
-/
def check_93f65d7999e0_13 : Rule :=
  ⟨"控制发展区建设项目", "控制发展区建设项目", "严格", "执行详细规划", .duty⟩
theorem rule_93f65d7999e0_13 (e : Evidence) :
    review check_93f65d7999e0_13 e = outcome check_93f65d7999e0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_93f65d7999e0_13.context = .yes ∧ e.party check_93f65d7999e0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93f65d7999e0_13.action = .yes ∧ qualification check_93f65d7999e0_13 e = .yes :=
  review_iff check_93f65d7999e0_13 e
example : tests check_93f65d7999e0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第六条（节选）　机关、团体、企业事业单位以及其他组织，对本单位见义勇为人员应当给予奖励和保护。
适用语境与履行义务
-/
def check_9d688e19a9fb_6 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织", "对本单位见义勇为人员", "", "给予奖励和保护", .duty⟩
theorem rule_9d688e19a9fb_6 (e : Evidence) :
    review check_9d688e19a9fb_6 e = outcome check_9d688e19a9fb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_6.context = .yes ∧ e.party check_9d688e19a9fb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_6.action = .yes ∧ qualification check_9d688e19a9fb_6 e = .yes :=
  review_iff check_9d688e19a9fb_6 e
example : tests check_9d688e19a9fb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十九条（节选）　见义勇为人员的人身、财产安全应当依法受到保护。
限定方式与履行义务
-/
def check_9d688e19a9fb_29 : Rule :=
  ⟨"见义勇为人员的人身、财产安全", "见义勇为人员的人身、财产安全", "依法", "受到保护", .duty⟩
theorem rule_9d688e19a9fb_29 (e : Evidence) :
    review check_9d688e19a9fb_29 e = outcome check_9d688e19a9fb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_29.context = .yes ∧ e.party check_9d688e19a9fb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_29.action = .yes ∧ qualification check_9d688e19a9fb_29 e = .yes :=
  review_iff check_9d688e19a9fb_29 e
example : tests check_9d688e19a9fb_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三十一条（节选）　轨道交通票价实行政府定价，票价的确定和调整应当遵循公益性和公平性的原则，并充分考虑社会各方承受能力。
适用语境与履行义务
-/
def check_28c96519ed73_31 : Rule :=
  ⟨"轨道交通票价实行政府定价", "票价的确定和调整", "", "遵循公益性和公平性的原则，并充分考虑社会各方承受能力", .duty⟩
theorem rule_28c96519ed73_31 (e : Evidence) :
    review check_28c96519ed73_31 e = outcome check_28c96519ed73_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c96519ed73_31.context = .yes ∧ e.party check_28c96519ed73_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c96519ed73_31.action = .yes ∧ qualification check_28c96519ed73_31 e = .yes :=
  review_iff check_28c96519ed73_31 e
example : tests check_28c96519ed73_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第三条（节选）　在青山湖保护范围内进行调蓄、排水、开发、建设、经营、生活、游览、娱乐等活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_69694ad9599f_3 : Rule :=
  ⟨"在青山湖保护范围内进行调蓄、排水、开发、建设、经营、生活、游览、娱乐等活动的单位和个人", "在青山湖保护范围内进行调蓄、排水、开发、建设、经营、生活、游览、娱乐等活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_69694ad9599f_3 (e : Evidence) :
    review check_69694ad9599f_3 e = outcome check_69694ad9599f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_3.context = .yes ∧ e.party check_69694ad9599f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_3.action = .yes ∧ qualification check_69694ad9599f_3 e = .yes :=
  review_iff check_69694ad9599f_3 e
example : tests check_69694ad9599f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第七条（节选）　在青山湖保护范围区内进行建设，应当严格执行详细规划。
限定方式与履行义务
-/
def check_69694ad9599f_7 : Rule :=
  ⟨"在青山湖保护范围区内进行建设", "在青山湖保护范围区内进行建设", "严格", "执行详细规划", .duty⟩
theorem rule_69694ad9599f_7 (e : Evidence) :
    review check_69694ad9599f_7 e = outcome check_69694ad9599f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_7.context = .yes ∧ e.party check_69694ad9599f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_7.action = .yes ∧ qualification check_69694ad9599f_7 e = .yes :=
  review_iff check_69694ad9599f_7 e
example : tests check_69694ad9599f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十一条（节选）　在青山湖保护范围内进行工程施工，施工单位应当采取有效措施保护施工场地周围的水体、植被、地貌。
适用语境与履行义务
-/
def check_69694ad9599f_11 : Rule :=
  ⟨"在青山湖保护范围内进行工程施工", "施工单位", "", "采取有效措施保护施工场地周围的水体、植被、地貌", .duty⟩
theorem rule_69694ad9599f_11 (e : Evidence) :
    review check_69694ad9599f_11 e = outcome check_69694ad9599f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_11.context = .yes ∧ e.party check_69694ad9599f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_11.action = .yes ∧ qualification check_69694ad9599f_11 e = .yes :=
  review_iff check_69694ad9599f_11 e
example : tests check_69694ad9599f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十二条（节选）　保护区内管理机构拥有使用权的水面、土地不得转让。
适用语境与禁止行为
-/
def check_69694ad9599f_12 : Rule :=
  ⟨"保护区内管理机构拥有使用权的水面、土地", "保护区内管理机构拥有使用权的水面、土地", "", "转让", .ban⟩
theorem rule_69694ad9599f_12 (e : Evidence) :
    review check_69694ad9599f_12 e = outcome check_69694ad9599f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_12.context = .yes ∧ e.party check_69694ad9599f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_12.action = .yes ∧ qualification check_69694ad9599f_12 e = .yes :=
  review_iff check_69694ad9599f_12 e
example : tests check_69694ad9599f_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十六条（节选）　收取有偿使用费应当依法报经省人民政府批准。
限定方式与履行义务
-/
def check_69694ad9599f_16 : Rule :=
  ⟨"收取有偿使用费", "收取有偿使用费", "依法", "报经省人民政府批准", .duty⟩
theorem rule_69694ad9599f_16 (e : Evidence) :
    review check_69694ad9599f_16 e = outcome check_69694ad9599f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_16.context = .yes ∧ e.party check_69694ad9599f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_16.action = .yes ∧ qualification check_69694ad9599f_16 e = .yes :=
  review_iff check_69694ad9599f_16 e
example : tests check_69694ad9599f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第三条（节选）　开发区应当建设成为设施完善、功能齐全、技术先进、环境优越、产业结构合理、生产力高度发达、经济和社会全面进步的现代化工业新区。
适用语境与履行义务
-/
def check_7a9ee90f8115_3 : Rule :=
  ⟨"开发区", "开发区", "", "建设成为设施完善、功能齐全、技术先进、环境优越、产业结构合理、生产力高度发达、经济和社会全面进步的现代化工业新区", .duty⟩
theorem rule_7a9ee90f8115_3 (e : Evidence) :
    review check_7a9ee90f8115_3 e = outcome check_7a9ee90f8115_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9ee90f8115_3.context = .yes ∧ e.party check_7a9ee90f8115_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9ee90f8115_3.action = .yes ∧ qualification check_7a9ee90f8115_3 e = .yes :=
  review_iff check_7a9ee90f8115_3 e
example : tests check_7a9ee90f8115_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第五条（节选）　开发区内机关、企业、事业单位和个人必须遵守国家法律、法规和本条例。
适用语境与履行义务
-/
def check_7a9ee90f8115_5 : Rule :=
  ⟨"开发区内机关、企业、事业单位和个人", "开发区内机关、企业、事业单位和个人", "", "遵守国家法律、法规和本条例", .duty⟩
theorem rule_7a9ee90f8115_5 (e : Evidence) :
    review check_7a9ee90f8115_5 e = outcome check_7a9ee90f8115_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9ee90f8115_5.context = .yes ∧ e.party check_7a9ee90f8115_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9ee90f8115_5.action = .yes ∧ qualification check_7a9ee90f8115_5 e = .yes :=
  review_iff check_7a9ee90f8115_5 e
example : tests check_7a9ee90f8115_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第六条（节选）　开发区内机关、企业、事业单位的职工有权依法组织和参加工会。
适用语境与行使权利
-/
def check_7a9ee90f8115_6 : Rule :=
  ⟨"开发区内机关、企业、事业单位的职工", "开发区内机关、企业、事业单位的职工", "", "依法组织和参加工会", .right⟩
theorem rule_7a9ee90f8115_6 (e : Evidence) :
    review check_7a9ee90f8115_6 e = outcome check_7a9ee90f8115_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9ee90f8115_6.context = .yes ∧ e.party check_7a9ee90f8115_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9ee90f8115_6.action = .yes ∧ qualification check_7a9ee90f8115_6 e = .yes :=
  review_iff check_7a9ee90f8115_6 e
example : tests check_7a9ee90f8115_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十九条（节选）　开发区的企业职工实行劳动合同制，企业应当与职工签订劳动合同，建立平等协商机制和集体合同制度。
适用语境与履行义务
-/
def check_7a9ee90f8115_19 : Rule :=
  ⟨"开发区的企业职工实行劳动合同制", "企业", "", "与职工签订劳动合同，建立平等协商机制和集体合同制度", .duty⟩
theorem rule_7a9ee90f8115_19 (e : Evidence) :
    review check_7a9ee90f8115_19 e = outcome check_7a9ee90f8115_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9ee90f8115_19.context = .yes ∧ e.party check_7a9ee90f8115_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9ee90f8115_19.action = .yes ∧ qualification check_7a9ee90f8115_19 e = .yes :=
  review_iff check_7a9ee90f8115_19 e
example : tests check_7a9ee90f8115_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十二条（节选）　开发区管委会应当引导社会资金建立风险投资基金，鼓励单位和个人设立风险投资机构以及专业投资服务管理机构，投资高新技术企业和高新技术成果转化项目。
适用语境与履行义务
-/
def check_7a9ee90f8115_22 : Rule :=
  ⟨"开发区管委会", "开发区管委会", "", "引导社会资金建立风险投资基金，鼓励单位和个人设立风险投资机构以及专业投资服务管理机构，投资高新技术企业和高新技术成果转化项目", .duty⟩
theorem rule_7a9ee90f8115_22 (e : Evidence) :
    review check_7a9ee90f8115_22 e = outcome check_7a9ee90f8115_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9ee90f8115_22.context = .yes ∧ e.party check_7a9ee90f8115_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9ee90f8115_22.action = .yes ∧ qualification check_7a9ee90f8115_22 e = .yes :=
  review_iff check_7a9ee90f8115_22 e
example : tests check_7a9ee90f8115_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第七条（节选）　组织和个人在高新区投资的资产、收益等财产权利以及其他合法权益受法律保护，任何组织或者个人不得非法占有或者实施其他侵害行为。
适用语境与禁止行为
-/
def check_047e107cf487_7 : Rule :=
  ⟨"组织和个人在高新区投资的资产、收益等财产权利以及其他合法权益受法律保护", "任何组织或者个人", "", "非法占有或者实施其他侵害行为", .ban⟩
theorem rule_047e107cf487_7 (e : Evidence) :
    review check_047e107cf487_7 e = outcome check_047e107cf487_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_7.context = .yes ∧ e.party check_047e107cf487_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_7.action = .yes ∧ qualification check_047e107cf487_7 e = .yes :=
  review_iff check_047e107cf487_7 e
example : tests check_047e107cf487_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十四条（节选）　境外组织或者个人可以与境内组织或者个人在高新区兴办合资、合作的高新技术企业。
适用语境与选择办理
-/
def check_047e107cf487_14 : Rule :=
  ⟨"境外组织或者个人", "境外组织或者个人", "", "与境内组织或者个人在高新区兴办合资、合作的高新技术企业", .choice⟩
theorem rule_047e107cf487_14 (e : Evidence) :
    review check_047e107cf487_14 e = outcome check_047e107cf487_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_14.context = .yes ∧ e.party check_047e107cf487_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_14.action = .yes ∧ qualification check_047e107cf487_14 e = .yes :=
  review_iff check_047e107cf487_14 e
example : tests check_047e107cf487_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十二条（节选）　鼓励国内外专家在高新区从事技术创新、讲学、学术交流活动以及各类合作活动，相关单位应当为其提供工作、生活的便利条件。
适用语境与履行义务
-/
def check_047e107cf487_22 : Rule :=
  ⟨"鼓励国内外专家在高新区从事技术创新、讲学、学术交流活动以及各类合作活动", "相关单位", "", "为其提供工作、生活的便利条件", .duty⟩
theorem rule_047e107cf487_22 (e : Evidence) :
    review check_047e107cf487_22 e = outcome check_047e107cf487_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_22.context = .yes ∧ e.party check_047e107cf487_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_22.action = .yes ∧ qualification check_047e107cf487_22 e = .yes :=
  review_iff check_047e107cf487_22 e
example : tests check_047e107cf487_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十三条（节选）　高新技术企业人员出国，或赴香港特别行政区、澳门特别行政区、台湾地区进行技术考察、技术交流和商务活动，有关部门应当简化出入境审批手续。
适用语境与履行义务
-/
def check_047e107cf487_23 : Rule :=
  ⟨"高新技术企业人员出国，或赴香港特别行政区、澳门特别行政区、台湾地区进行技术考察、技术交流和商务活动", "有关部门", "", "简化出入境审批手续", .duty⟩
theorem rule_047e107cf487_23 (e : Evidence) :
    review check_047e107cf487_23 e = outcome check_047e107cf487_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_23.context = .yes ∧ e.party check_047e107cf487_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_23.action = .yes ∧ qualification check_047e107cf487_23 e = .yes :=
  review_iff check_047e107cf487_23 e
example : tests check_047e107cf487_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十七条（节选）　在高新区工作，为经济建设和社会发展做出突出贡献的人才，可以参加享受政府特殊津贴和国家有突出贡献的中青年专家的评选，并列入市后备专家人才库管理。
适用语境与选择办理
-/
def check_047e107cf487_27 : Rule :=
  ⟨"在高新区工作，为经济建设和社会发展做出突出贡献的人才", "在高新区工作，为经济建设和社会发展做出突出贡献的人才", "", "参加享受政府特殊津贴和国家有突出贡献的中青年专家的评选，并列入市后备专家人才库管理", .choice⟩
theorem rule_047e107cf487_27 (e : Evidence) :
    review check_047e107cf487_27 e = outcome check_047e107cf487_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_27.context = .yes ∧ e.party check_047e107cf487_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_27.action = .yes ∧ qualification check_047e107cf487_27 e = .yes :=
  review_iff check_047e107cf487_27 e
example : tests check_047e107cf487_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十三条（节选）　有关行政管理部门对高新技术企业和其他市场主体实施行政执法检查时，执法人员应当出具盖有本部门公章的检查批准文件。
适用语境与履行义务
-/
def check_047e107cf487_43 : Rule :=
  ⟨"有关行政管理部门对高新技术企业和其他市场主体实施行政执法检查时", "执法人员", "", "出具盖有本部门公章的检查批准文件", .duty⟩
theorem rule_047e107cf487_43 (e : Evidence) :
    review check_047e107cf487_43 e = outcome check_047e107cf487_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_43.context = .yes ∧ e.party check_047e107cf487_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_43.action = .yes ∧ qualification check_047e107cf487_43 e = .yes :=
  review_iff check_047e107cf487_43 e
example : tests check_047e107cf487_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十四条（节选）　企业认为其合法权益受到侵害时，可以向高新区管理机构投诉。
适用语境与选择办理
-/
def check_047e107cf487_44 : Rule :=
  ⟨"企业认为其合法权益受到侵害时", "企业认为其合法权益受到侵害时", "", "向高新区管理机构投诉", .choice⟩
theorem rule_047e107cf487_44 (e : Evidence) :
    review check_047e107cf487_44 e = outcome check_047e107cf487_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_44.context = .yes ∧ e.party check_047e107cf487_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_44.action = .yes ∧ qualification check_047e107cf487_44 e = .yes :=
  review_iff check_047e107cf487_44 e
example : tests check_047e107cf487_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十八条（节选）　高新区的开发建设应当依法实施环境影响评价。
限定方式与履行义务
-/
def check_047e107cf487_48 : Rule :=
  ⟨"高新区的开发建设", "高新区的开发建设", "依法", "实施环境影响评价", .duty⟩
theorem rule_047e107cf487_48 (e : Evidence) :
    review check_047e107cf487_48 e = outcome check_047e107cf487_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_48.context = .yes ∧ e.party check_047e107cf487_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_48.action = .yes ∧ qualification check_047e107cf487_48 e = .yes :=
  review_iff check_047e107cf487_48 e
example : tests check_047e107cf487_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十条（节选）　高新区规划范围内尚未征用的土地，由市人民政府委托高新区管理机构实行一次性规划，分期征用，有关单位和个人应当予以支持。
适用语境与履行义务
-/
def check_047e107cf487_50 : Rule :=
  ⟨"高新区规划范围内尚未征用的土地，由市人民政府委托高新区管理机构实行一次性规划，分期征用", "有关单位和个人", "", "予以支持", .duty⟩
theorem rule_047e107cf487_50 (e : Evidence) :
    review check_047e107cf487_50 e = outcome check_047e107cf487_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_50.context = .yes ∧ e.party check_047e107cf487_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_50.action = .yes ∧ qualification check_047e107cf487_50 e = .yes :=
  review_iff check_047e107cf487_50 e
example : tests check_047e107cf487_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十二条（节选）　高新区的信息化建设应当符合南昌市信息化建设的总体规划，适应科技创新和网络经济发展的需要，合理开发、利用信息资源。
适用语境与履行义务
-/
def check_047e107cf487_52 : Rule :=
  ⟨"高新区的信息化建设", "高新区的信息化建设", "", "符合南昌市信息化建设的总体规划，适应科技创新和网络经济发展的需要，合理开发、利用信息资源", .duty⟩
theorem rule_047e107cf487_52 (e : Evidence) :
    review check_047e107cf487_52 e = outcome check_047e107cf487_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_52.context = .yes ∧ e.party check_047e107cf487_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_52.action = .yes ∧ qualification check_047e107cf487_52 e = .yes :=
  review_iff check_047e107cf487_52 e
example : tests check_047e107cf487_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
