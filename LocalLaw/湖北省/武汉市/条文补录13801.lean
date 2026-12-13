import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会以及其他相关社会组织，应当依法组织开展公益性就业服务，协助政府及其有关部门做好人力资源市场相关工作。
适用语境与履行义务
-/
def check_c217686a9158_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会以及其他相关社会组织", "工会、共产主义青年团、妇女联合会、残疾人联合会以及其他相关社会组织", "", "依法组织开展公益性就业服务，协助政府及其有关部门做好人力资源市场相关工作", .duty⟩
theorem rule_c217686a9158_7 (e : Evidence) :
    review check_c217686a9158_7 e = outcome check_c217686a9158_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c217686a9158_7.context = .yes ∧ e.party check_c217686a9158_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c217686a9158_7.action = .yes ∧ qualification check_c217686a9158_7 e = .yes :=
  review_iff check_c217686a9158_7 e
example : tests check_c217686a9158_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第六条（节选）　代表提出的议案和建议应当事实清楚，要求明确具体。
适用语境与履行义务
-/
def check_17f5b6d06518_6 : Rule :=
  ⟨"代表提出的议案和建议", "代表提出的议案和建议", "", "事实清楚，要求明确具体", .duty⟩
theorem rule_17f5b6d06518_6 (e : Evidence) :
    review check_17f5b6d06518_6 e = outcome check_17f5b6d06518_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_17f5b6d06518_6.context = .yes ∧ e.party check_17f5b6d06518_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17f5b6d06518_6.action = .yes ∧ qualification check_17f5b6d06518_6 e = .yes :=
  review_iff check_17f5b6d06518_6 e
example : tests check_17f5b6d06518_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第三十二条（节选）　供水单位的巡查抢修专用车辆应当使用统一标志。
适用语境与履行义务
-/
def check_91bbf04d9f30_32 : Rule :=
  ⟨"供水单位的巡查抢修专用车辆", "供水单位的巡查抢修专用车辆", "", "使用统一标志", .duty⟩
theorem rule_91bbf04d9f30_32 (e : Evidence) :
    review check_91bbf04d9f30_32 e = outcome check_91bbf04d9f30_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_91bbf04d9f30_32.context = .yes ∧ e.party check_91bbf04d9f30_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91bbf04d9f30_32.action = .yes ∧ qualification check_91bbf04d9f30_32 e = .yes :=
  review_iff check_91bbf04d9f30_32 e
example : tests check_91bbf04d9f30_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第五十七条（节选）　对服务失能老年人的养老服务组织，补贴资金应当适当予以倾斜。
适用语境与履行义务
-/
def check_44df46b30abd_57 : Rule :=
  ⟨"对服务失能老年人的养老服务组织", "补贴资金", "", "适当予以倾斜", .duty⟩
theorem rule_44df46b30abd_57 (e : Evidence) :
    review check_44df46b30abd_57 e = outcome check_44df46b30abd_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_44df46b30abd_57.context = .yes ∧ e.party check_44df46b30abd_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44df46b30abd_57.action = .yes ∧ qualification check_44df46b30abd_57 e = .yes :=
  review_iff check_44df46b30abd_57 e
example : tests check_44df46b30abd_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十五条（节选）　优秀历史建筑的所有权人、使用人应当按照保护图则的要求合理使用建筑，保证建筑的使用安全，保持建筑整洁美观和原有风貌。
适用语境与履行义务
-/
def check_a8199ea501d2_35 : Rule :=
  ⟨"优秀历史建筑的所有权人、使用人", "优秀历史建筑的所有权人、使用人", "", "按照保护图则的要求合理使用建筑，保证建筑的使用安全，保持建筑整洁美观和原有风貌", .duty⟩
theorem rule_a8199ea501d2_35 (e : Evidence) :
    review check_a8199ea501d2_35 e = outcome check_a8199ea501d2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8199ea501d2_35.context = .yes ∧ e.party check_a8199ea501d2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8199ea501d2_35.action = .yes ∧ qualification check_a8199ea501d2_35 e = .yes :=
  review_iff check_a8199ea501d2_35 e
example : tests check_a8199ea501d2_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第十四条（节选）　编制国民经济和社会发展规划、国土空间总体规划和详细规划，以及交通、水利、能源、旅游、环境保护、地下空间、地下水等专项规划，开展工程建设、防灾减灾、城市体检等相关工作，应当运用地质灾害调查评价成果。
适用语境与履行义务
-/
def check_e1a445aef35f_14 : Rule :=
  ⟨"编制国民经济和社会发展规划、国土空间总体规划和详细规划，以及交通、水利、能源、旅游、环境保护、地下空间、地下水等专项规划，开展工程建设、防灾减灾、城市体检等相关工作", "编制国民经济和社会发展规划、国土空间总体规划和详细规划，以及交通、水利、能源、旅游、环境保护、地下空间、地下水等专项规划，开展工程建设、防灾减灾、城市体检等相关工作", "", "运用地质灾害调查评价成果", .duty⟩
theorem rule_e1a445aef35f_14 (e : Evidence) :
    review check_e1a445aef35f_14 e = outcome check_e1a445aef35f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a445aef35f_14.context = .yes ∧ e.party check_e1a445aef35f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a445aef35f_14.action = .yes ∧ qualification check_e1a445aef35f_14 e = .yes :=
  review_iff check_e1a445aef35f_14 e
example : tests check_e1a445aef35f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十二条（节选）　配套的地质灾害防治工程未经验收或者经验收不合格的，主体工程不得投入生产或者使用。
适用语境与禁止行为
-/
def check_e1a445aef35f_22 : Rule :=
  ⟨"配套的地质灾害防治工程未经验收或者经验收不合格的", "主体工程", "", "投入生产或者使用", .ban⟩
theorem rule_e1a445aef35f_22 (e : Evidence) :
    review check_e1a445aef35f_22 e = outcome check_e1a445aef35f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a445aef35f_22.context = .yes ∧ e.party check_e1a445aef35f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a445aef35f_22.action = .yes ∧ qualification check_e1a445aef35f_22 e = .yes :=
  review_iff check_e1a445aef35f_22 e
example : tests check_e1a445aef35f_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十一条（节选）　城市桥梁、隧道设计应当充分考虑行人、非机动车通行需求。
适用语境与履行义务
-/
def check_3bfa5491c2b0_11 : Rule :=
  ⟨"城市桥梁、隧道设计", "城市桥梁、隧道设计", "", "充分考虑行人、非机动车通行需求", .duty⟩
theorem rule_3bfa5491c2b0_11 (e : Evidence) :
    review check_3bfa5491c2b0_11 e = outcome check_3bfa5491c2b0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bfa5491c2b0_11.context = .yes ∧ e.party check_3bfa5491c2b0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bfa5491c2b0_11.action = .yes ∧ qualification check_3bfa5491c2b0_11 e = .yes :=
  review_iff check_3bfa5491c2b0_11 e
example : tests check_3bfa5491c2b0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七条（节选）　区级城市综合管理相关部门应当在各自范围内履行城市综合管理职责，做好城市综合管理具体工作。
适用语境与履行义务
-/
def check_3af3303b7a9b_7 : Rule :=
  ⟨"区级城市综合管理相关部门", "区级城市综合管理相关部门", "", "在各自范围内履行城市综合管理职责，做好城市综合管理具体工作", .duty⟩
theorem rule_3af3303b7a9b_7 (e : Evidence) :
    review check_3af3303b7a9b_7 e = outcome check_3af3303b7a9b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3af3303b7a9b_7.context = .yes ∧ e.party check_3af3303b7a9b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3af3303b7a9b_7.action = .yes ∧ qualification check_3af3303b7a9b_7 e = .yes :=
  review_iff check_3af3303b7a9b_7 e
example : tests check_3af3303b7a9b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十五条（节选）　凡法律、法规没有规定的企业年检、年度复核、年度审验事项，中小企业有权拒绝。
适用语境与行使权利
-/
def check_c73a0e131120_25 : Rule :=
  ⟨"凡法律、法规没有规定的企业年检、年度复核、年度审验事项", "中小企业", "", "拒绝", .right⟩
theorem rule_c73a0e131120_25 (e : Evidence) :
    review check_c73a0e131120_25 e = outcome check_c73a0e131120_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c73a0e131120_25.context = .yes ∧ e.party check_c73a0e131120_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c73a0e131120_25.action = .yes ∧ qualification check_c73a0e131120_25 e = .yes :=
  review_iff check_c73a0e131120_25 e
example : tests check_c73a0e131120_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十四条（节选）　房地产开发企业应当按照国家规定的技术规范设计、施工，为利用新型能源提供条件。
适用语境与履行义务
-/
def check_f13be06f7fe1_24 : Rule :=
  ⟨"房地产开发企业", "房地产开发企业", "", "按照国家规定的技术规范设计、施工，为利用新型能源提供条件", .duty⟩
theorem rule_f13be06f7fe1_24 (e : Evidence) :
    review check_f13be06f7fe1_24 e = outcome check_f13be06f7fe1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13be06f7fe1_24.context = .yes ∧ e.party check_f13be06f7fe1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13be06f7fe1_24.action = .yes ∧ qualification check_f13be06f7fe1_24 e = .yes :=
  review_iff check_f13be06f7fe1_24 e
example : tests check_f13be06f7fe1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十九条（节选）　其他营运客车不得挤占城市公共汽车站点。
适用语境与禁止行为
-/
def check_d0d85bf6baa2_39 : Rule :=
  ⟨"其他营运客车", "其他营运客车", "", "挤占城市公共汽车站点", .ban⟩
theorem rule_d0d85bf6baa2_39 (e : Evidence) :
    review check_d0d85bf6baa2_39 e = outcome check_d0d85bf6baa2_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d85bf6baa2_39.context = .yes ∧ e.party check_d0d85bf6baa2_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d85bf6baa2_39.action = .yes ∧ qualification check_d0d85bf6baa2_39 e = .yes :=
  review_iff check_d0d85bf6baa2_39 e
example : tests check_d0d85bf6baa2_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第四十七条（节选）　道路桥梁主管部门应当根据限制措施在相关桥梁、隧道入口处设置相应的设施和标志。
适用语境与履行义务
-/
def check_d0d85bf6baa2_47 : Rule :=
  ⟨"道路桥梁主管部门", "道路桥梁主管部门", "", "根据限制措施在相关桥梁、隧道入口处设置相应的设施和标志", .duty⟩
theorem rule_d0d85bf6baa2_47 (e : Evidence) :
    review check_d0d85bf6baa2_47 e = outcome check_d0d85bf6baa2_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d85bf6baa2_47.context = .yes ∧ e.party check_d0d85bf6baa2_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d85bf6baa2_47.action = .yes ∧ qualification check_d0d85bf6baa2_47 e = .yes :=
  review_iff check_d0d85bf6baa2_47 e
example : tests check_d0d85bf6baa2_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第七条（节选）　气象主管机构或者气象灾害综合防御机构及教育、科技、文化等部门应当宣传、普及气象灾害防御知识，增强公众气象灾害防御意识，提高避险、避灾、自救、互救的能力。
适用语境与履行义务
-/
def check_319b0441d5e1_7 : Rule :=
  ⟨"气象主管机构或者气象灾害综合防御机构及教育、科技、文化等部门", "气象主管机构或者气象灾害综合防御机构及教育、科技、文化等部门", "", "宣传、普及气象灾害防御知识，增强公众气象灾害防御意识，提高避险、避灾、自救、互救的能力", .duty⟩
theorem rule_319b0441d5e1_7 (e : Evidence) :
    review check_319b0441d5e1_7 e = outcome check_319b0441d5e1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_319b0441d5e1_7.context = .yes ∧ e.party check_319b0441d5e1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319b0441d5e1_7.action = .yes ∧ qualification check_319b0441d5e1_7 e = .yes :=
  review_iff check_319b0441d5e1_7 e
example : tests check_319b0441d5e1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十六条（节选）　园林和林业等相关部门、供电企业及相关单位应当对各自管理区域内的林木、供电线路等采取避险处理措施。
适用语境与履行义务
-/
def check_319b0441d5e1_16 : Rule :=
  ⟨"园林和林业等相关部门、供电企业及相关单位", "园林和林业等相关部门、供电企业及相关单位", "", "对各自管理区域内的林木、供电线路等采取避险处理措施", .duty⟩
theorem rule_319b0441d5e1_16 (e : Evidence) :
    review check_319b0441d5e1_16 e = outcome check_319b0441d5e1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_319b0441d5e1_16.context = .yes ∧ e.party check_319b0441d5e1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319b0441d5e1_16.action = .yes ∧ qualification check_319b0441d5e1_16 e = .yes :=
  review_iff check_319b0441d5e1_16 e
example : tests check_319b0441d5e1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十八条（节选）　根据气象主管机构提供的冰冻天气预测信息，城市管理执法、交通运输等部门应当对道路、桥梁融雪防冻工作进行科学调度，做好道路结冰防范，采取相应除冰融雪措施。
适用语境与履行义务
-/
def check_319b0441d5e1_18 : Rule :=
  ⟨"根据气象主管机构提供的冰冻天气预测信息", "城市管理执法、交通运输等部门", "", "对道路、桥梁融雪防冻工作进行科学调度，做好道路结冰防范，采取相应除冰融雪措施", .duty⟩
theorem rule_319b0441d5e1_18 (e : Evidence) :
    review check_319b0441d5e1_18 e = outcome check_319b0441d5e1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_319b0441d5e1_18.context = .yes ∧ e.party check_319b0441d5e1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319b0441d5e1_18.action = .yes ∧ qualification check_319b0441d5e1_18 e = .yes :=
  review_iff check_319b0441d5e1_18 e
example : tests check_319b0441d5e1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第十三条（节选）　经批准在本市水上从事拆船、船舶交易、打捞业的单位和个人，应当对所拆（交易）船舶和所打捞物品进行登记。
适用语境与履行义务
-/
def check_8cc97f50a3f3_13 : Rule :=
  ⟨"经批准在本市水上从事拆船、船舶交易、打捞业的单位和个人", "经批准在本市水上从事拆船、船舶交易、打捞业的单位和个人", "", "对所拆（交易）船舶和所打捞物品进行登记", .duty⟩
theorem rule_8cc97f50a3f3_13 (e : Evidence) :
    review check_8cc97f50a3f3_13 e = outcome check_8cc97f50a3f3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc97f50a3f3_13.context = .yes ∧ e.party check_8cc97f50a3f3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc97f50a3f3_13.action = .yes ∧ qualification check_8cc97f50a3f3_13 e = .yes :=
  review_iff check_8cc97f50a3f3_13 e
example : tests check_8cc97f50a3f3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十条（节选）　利用本市财政性资金设立的科学技术计划项目，应当按照国家有关规定择优确定项目承担者。
适用语境与履行义务
-/
def check_7255433f243b_40 : Rule :=
  ⟨"利用本市财政性资金设立的科学技术计划项目", "利用本市财政性资金设立的科学技术计划项目", "", "按照国家有关规定择优确定项目承担者", .duty⟩
theorem rule_7255433f243b_40 (e : Evidence) :
    review check_7255433f243b_40 e = outcome check_7255433f243b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7255433f243b_40.context = .yes ∧ e.party check_7255433f243b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7255433f243b_40.action = .yes ∧ qualification check_7255433f243b_40 e = .yes :=
  review_iff check_7255433f243b_40 e
example : tests check_7255433f243b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第九条（节选）　编制轨道交通规划，应当按照规定征求公众、市人民政府相关部门、有关区人民政府等方面的意见，并按照规定的程序报批。
适用语境与履行义务
-/
def check_172e9ad8f38b_9 : Rule :=
  ⟨"编制轨道交通规划", "编制轨道交通规划", "", "按照规定征求公众、市人民政府相关部门、有关区人民政府等方面的意见，并按照规定的程序报批", .duty⟩
theorem rule_172e9ad8f38b_9 (e : Evidence) :
    review check_172e9ad8f38b_9 e = outcome check_172e9ad8f38b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_172e9ad8f38b_9.context = .yes ∧ e.party check_172e9ad8f38b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_172e9ad8f38b_9.action = .yes ∧ qualification check_172e9ad8f38b_9 e = .yes :=
  review_iff check_172e9ad8f38b_9 e
example : tests check_172e9ad8f38b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十条（节选）　轨道交通规划应当合理安排轨道交通不同线路之间，轨道交通与铁路、航空、公路和城市其他公共交通之间的换乘衔接。
适用语境与履行义务
-/
def check_172e9ad8f38b_10 : Rule :=
  ⟨"轨道交通规划", "轨道交通规划", "", "合理安排轨道交通不同线路之间，轨道交通与铁路、航空、公路和城市其他公共交通之间的换乘衔接", .duty⟩
theorem rule_172e9ad8f38b_10 (e : Evidence) :
    review check_172e9ad8f38b_10 e = outcome check_172e9ad8f38b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_172e9ad8f38b_10.context = .yes ∧ e.party check_172e9ad8f38b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_172e9ad8f38b_10.action = .yes ∧ qualification check_172e9ad8f38b_10 e = .yes :=
  review_iff check_172e9ad8f38b_10 e
example : tests check_172e9ad8f38b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十条（节选）　人民法院应当依法实行审务公开制度。
限定方式与履行义务
-/
def check_2017ff9a155f_10 : Rule :=
  ⟨"人民法院", "人民法院", "依法", "实行审务公开制度", .duty⟩
theorem rule_2017ff9a155f_10 (e : Evidence) :
    review check_2017ff9a155f_10 e = outcome check_2017ff9a155f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2017ff9a155f_10.context = .yes ∧ e.party check_2017ff9a155f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2017ff9a155f_10.action = .yes ∧ qualification check_2017ff9a155f_10 e = .yes :=
  review_iff check_2017ff9a155f_10 e
example : tests check_2017ff9a155f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
