import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十二条（节选）　中医医疗机构应当主要提供中医药服务，
首项明确行为的履行义务
-/
def check_43f39eac41b4_12 : Rule :=
  ⟨"本条适用范围与共同条件", "中医医疗机构", "", "主要提供中医药服务", .duty⟩
theorem rule_43f39eac41b4_12 (e : Evidence) :
    review check_43f39eac41b4_12 e = outcome check_43f39eac41b4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_43f39eac41b4_12.context = .yes ∧ e.party check_43f39eac41b4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43f39eac41b4_12.action = .yes ∧ qualification check_43f39eac41b4_12 e = .yes :=
  review_iff check_43f39eac41b4_12 e
example : tests check_43f39eac41b4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十三条（节选）　中原农谷应当围绕种业开展基础理论研究、关键核心技术攻关，
首项明确行为的履行义务
-/
def check_1fe9cc259ca2_13 : Rule :=
  ⟨"中原农谷", "本分句依上下文确定的适用主体", "", "围绕种业开展基础理论研究、关键核心技术攻关", .duty⟩
theorem rule_1fe9cc259ca2_13 (e : Evidence) :
    review check_1fe9cc259ca2_13 e = outcome check_1fe9cc259ca2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe9cc259ca2_13.context = .yes ∧ e.party check_1fe9cc259ca2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe9cc259ca2_13.action = .yes ∧ qualification check_1fe9cc259ca2_13 e = .yes :=
  review_iff check_1fe9cc259ca2_13 e
example : tests check_1fe9cc259ca2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十五条（节选）　生产者应当建立并执行产品质量检验制度，
首项明确行为的履行义务
-/
def check_b58a1ca4ad30_25 : Rule :=
  ⟨"生产者", "本分句依上下文确定的适用主体", "", "建立并执行产品质量检验制度", .duty⟩
theorem rule_b58a1ca4ad30_25 (e : Evidence) :
    review check_b58a1ca4ad30_25 e = outcome check_b58a1ca4ad30_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58a1ca4ad30_25.context = .yes ∧ e.party check_b58a1ca4ad30_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58a1ca4ad30_25.action = .yes ∧ qualification check_b58a1ca4ad30_25 e = .yes :=
  review_iff check_b58a1ca4ad30_25 e
example : tests check_b58a1ca4ad30_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全部门协作的人工影响天气联合监管机制，
首项明确行为的履行义务
-/
def check_8d38401746cb_21 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立健全部门协作的人工影响天气联合监管机制", .duty⟩
theorem rule_8d38401746cb_21 (e : Evidence) :
    review check_8d38401746cb_21 e = outcome check_8d38401746cb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d38401746cb_21.context = .yes ∧ e.party check_8d38401746cb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d38401746cb_21.action = .yes ∧ qualification check_8d38401746cb_21 e = .yes :=
  review_iff check_8d38401746cb_21 e
example : tests check_8d38401746cb_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第三条（节选）　省人大常委会讨论、决定重大事项，应当坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_3f32698cdd79_3 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导", .duty⟩
theorem rule_3f32698cdd79_3 (e : Evidence) :
    review check_3f32698cdd79_3 e = outcome check_3f32698cdd79_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f32698cdd79_3.context = .yes ∧ e.party check_3f32698cdd79_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f32698cdd79_3.action = .yes ∧ qualification check_3f32698cdd79_3 e = .yes :=
  review_iff check_3f32698cdd79_3 e
example : tests check_3f32698cdd79_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十八条（节选）　企业职工代表大会可以对集体合同的履行进行监督，
首项明确行为的选择办理
-/
def check_7badb2e6bccf_28 : Rule :=
  ⟨"企业职工代表大会", "本分句依上下文确定的适用主体", "", "对集体合同的履行进行监督", .choice⟩
theorem rule_7badb2e6bccf_28 (e : Evidence) :
    review check_7badb2e6bccf_28 e = outcome check_7badb2e6bccf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7badb2e6bccf_28.context = .yes ∧ e.party check_7badb2e6bccf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7badb2e6bccf_28.action = .yes ∧ qualification check_7badb2e6bccf_28 e = .yes :=
  review_iff check_7badb2e6bccf_28 e
example : tests check_7badb2e6bccf_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第十八条（节选）　公安机关或者其他依法可以使用、调取技防信息的单位，
首项明确行为的选择办理
-/
def check_c5560bdb8e23_18 : Rule :=
  ⟨"公安机关或者其他依法", "本分句依上下文确定的适用主体", "", "使用、调取技防信息的单位", .choice⟩
theorem rule_c5560bdb8e23_18 (e : Evidence) :
    review check_c5560bdb8e23_18 e = outcome check_c5560bdb8e23_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5560bdb8e23_18.context = .yes ∧ e.party check_c5560bdb8e23_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5560bdb8e23_18.action = .yes ∧ qualification check_c5560bdb8e23_18 e = .yes :=
  review_iff check_c5560bdb8e23_18 e
example : tests check_c5560bdb8e23_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第三十九条（节选）　各级人民政府及有关部门应当围绕文化强省建设目标，
首项明确行为的履行义务
-/
def check_b66457cdcfc8_39 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及有关部门", "", "围绕文化强省建设目标", .duty⟩
theorem rule_b66457cdcfc8_39 (e : Evidence) :
    review check_b66457cdcfc8_39 e = outcome check_b66457cdcfc8_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b66457cdcfc8_39.context = .yes ∧ e.party check_b66457cdcfc8_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b66457cdcfc8_39.action = .yes ∧ qualification check_b66457cdcfc8_39 e = .yes :=
  review_iff check_b66457cdcfc8_39 e
example : tests check_b66457cdcfc8_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十五条（节选）　省医学科学院应当加强医学科技创新平台建设，
首项明确行为的履行义务
-/
def check_724feb0f9d73_15 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "加强医学科技创新平台建设", .duty⟩
theorem rule_724feb0f9d73_15 (e : Evidence) :
    review check_724feb0f9d73_15 e = outcome check_724feb0f9d73_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_15.context = .yes ∧ e.party check_724feb0f9d73_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_15.action = .yes ∧ qualification check_724feb0f9d73_15 e = .yes :=
  review_iff check_724feb0f9d73_15 e
example : tests check_724feb0f9d73_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十七条（节选）　省医学科学院应当创新科研管理制度，
首项明确行为的履行义务
-/
def check_724feb0f9d73_17 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "创新科研管理制度", .duty⟩
theorem rule_724feb0f9d73_17 (e : Evidence) :
    review check_724feb0f9d73_17 e = outcome check_724feb0f9d73_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_17.context = .yes ∧ e.party check_724feb0f9d73_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_17.action = .yes ∧ qualification check_724feb0f9d73_17 e = .yes :=
  review_iff check_724feb0f9d73_17 e
example : tests check_724feb0f9d73_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第二十三条（节选）　省医学科学院可以建立固定与流动相结合的聘用制度，
首项明确行为的选择办理
-/
def check_724feb0f9d73_23 : Rule :=
  ⟨"省医学科学院", "本分句依上下文确定的适用主体", "", "建立固定与流动相结合的聘用制度", .choice⟩
theorem rule_724feb0f9d73_23 (e : Evidence) :
    review check_724feb0f9d73_23 e = outcome check_724feb0f9d73_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_724feb0f9d73_23.context = .yes ∧ e.party check_724feb0f9d73_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724feb0f9d73_23.action = .yes ∧ qualification check_724feb0f9d73_23 e = .yes :=
  review_iff check_724feb0f9d73_23 e
example : tests check_724feb0f9d73_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十条（节选）　制定机关不同意或者逾期未完成修改、废止的，备案审查工作机构应当依法向人大常委会主任会议提出修改、废止、清理、撤销该规范性文件的议案、建议，
首项明确行为的履行义务
-/
def check_d76a9909748f_30 : Rule :=
  ⟨"制定机关不同意或者逾期未完成修改、废止的", "备案审查工作机构", "依法", "向人大常委会主任会议提出修改、废止、清理、撤销该规范性文件的议案、建议", .duty⟩
theorem rule_d76a9909748f_30 (e : Evidence) :
    review check_d76a9909748f_30 e = outcome check_d76a9909748f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d76a9909748f_30.context = .yes ∧ e.party check_d76a9909748f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d76a9909748f_30.action = .yes ∧ qualification check_d76a9909748f_30 e = .yes :=
  review_iff check_d76a9909748f_30 e
example : tests check_d76a9909748f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第四十条（节选）　水政监督检查人员进行监督检查时，有关单位或者个人应当给予配合，
首项明确行为的履行义务
-/
def check_3241d34b8d9a_40 : Rule :=
  ⟨"水政监督检查人员进行监督检查时", "有关单位或者个人", "", "给予配合", .duty⟩
theorem rule_3241d34b8d9a_40 (e : Evidence) :
    review check_3241d34b8d9a_40 e = outcome check_3241d34b8d9a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3241d34b8d9a_40.context = .yes ∧ e.party check_3241d34b8d9a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3241d34b8d9a_40.action = .yes ∧ qualification check_3241d34b8d9a_40 e = .yes :=
  review_iff check_3241d34b8d9a_40 e
example : tests check_3241d34b8d9a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十条（节选）　用人单位应当自开办或者设立之日起一年内依法建立工会，
首项明确行为的履行义务
-/
def check_7ed7c9915be5_10 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "自开办或者设立之日起一年内依法建立工会", .duty⟩
theorem rule_7ed7c9915be5_10 (e : Evidence) :
    review check_7ed7c9915be5_10 e = outcome check_7ed7c9915be5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ed7c9915be5_10.context = .yes ∧ e.party check_7ed7c9915be5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ed7c9915be5_10.action = .yes ∧ qualification check_7ed7c9915be5_10 e = .yes :=
  review_iff check_7ed7c9915be5_10 e
example : tests check_7ed7c9915be5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十二条（节选）　县级以上人民政府兵役机关和教育、人力资源社会保障等部门以及共青团应当建立健全兵员预征预储工作机制，
首项明确行为的履行义务
-/
def check_84b20201eed3_12 : Rule :=
  ⟨"县级以上人民政府兵役机关和教育、人力资源社会保障等部门以及共青团", "本分句依上下文确定的适用主体", "", "建立健全兵员预征预储工作机制", .duty⟩
theorem rule_84b20201eed3_12 (e : Evidence) :
    review check_84b20201eed3_12 e = outcome check_84b20201eed3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_12.context = .yes ∧ e.party check_84b20201eed3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_12.action = .yes ∧ qualification check_84b20201eed3_12 e = .yes :=
  review_iff check_84b20201eed3_12 e
example : tests check_84b20201eed3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十九条（节选）　县（市、区）人民政府征兵办公室应当组织教育、公安、人力资源社会保障、卫生健康等部门，
首项明确行为的履行义务
-/
def check_84b20201eed3_29 : Rule :=
  ⟨"县（市、区）人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "组织教育、公安、人力资源社会保障、卫生健康等部门", .duty⟩
theorem rule_84b20201eed3_29 (e : Evidence) :
    review check_84b20201eed3_29 e = outcome check_84b20201eed3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_29.context = .yes ∧ e.party check_84b20201eed3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_29.action = .yes ∧ qualification check_84b20201eed3_29 e = .yes :=
  review_iff check_84b20201eed3_29 e
example : tests check_84b20201eed3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第三十一条（节选）　审计机关应当对政府投资建设项目主管部门或者建设单位、社会中介机构出具的审计结果进行核查，
首项明确行为的履行义务
-/
def check_53c7c4463d2e_31 : Rule :=
  ⟨"本条适用范围与共同条件", "审计机关", "", "对政府投资建设项目主管部门或者建设单位、社会中介机构出具的审计结果进行核查", .duty⟩
theorem rule_53c7c4463d2e_31 (e : Evidence) :
    review check_53c7c4463d2e_31 e = outcome check_53c7c4463d2e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_53c7c4463d2e_31.context = .yes ∧ e.party check_53c7c4463d2e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53c7c4463d2e_31.action = .yes ∧ qualification check_53c7c4463d2e_31 e = .yes :=
  review_iff check_53c7c4463d2e_31 e
example : tests check_53c7c4463d2e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第六十七条（节选）　任何单位和个人收集、存储、使用、加工、传输、提供、公开数据资源，应当坚持合法、正当、必要、精准和诚信原则，
首项明确行为的履行义务
-/
def check_377cd21f679c_67 : Rule :=
  ⟨"任何单位和个人收集、存储、使用、加工、传输、提供、公开数据资源，", "本分句依上下文确定的适用主体", "", "坚持合法、正当、必要、精准和诚信原则", .duty⟩
theorem rule_377cd21f679c_67 (e : Evidence) :
    review check_377cd21f679c_67 e = outcome check_377cd21f679c_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_377cd21f679c_67.context = .yes ∧ e.party check_377cd21f679c_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_377cd21f679c_67.action = .yes ∧ qualification check_377cd21f679c_67 e = .yes :=
  review_iff check_377cd21f679c_67 e
example : tests check_377cd21f679c_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十九条（节选）　公民应当文明使用网络，
首项明确行为的履行义务
-/
def check_ac54bbdeaf28_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "文明使用网络", .duty⟩
theorem rule_ac54bbdeaf28_19 (e : Evidence) :
    review check_ac54bbdeaf28_19 e = outcome check_ac54bbdeaf28_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac54bbdeaf28_19.context = .yes ∧ e.party check_ac54bbdeaf28_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac54bbdeaf28_19.action = .yes ∧ qualification check_ac54bbdeaf28_19 e = .yes :=
  review_iff check_ac54bbdeaf28_19 e
example : tests check_ac54bbdeaf28_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十一条（节选）　学校、幼儿园应当严格执行入职报告和准入查询制度，
首项明确行为的履行义务
-/
def check_fdb00678f43a_21 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "严格", "执行入职报告和准入查询制度", .duty⟩
theorem rule_fdb00678f43a_21 (e : Evidence) :
    review check_fdb00678f43a_21 e = outcome check_fdb00678f43a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_21.context = .yes ∧ e.party check_fdb00678f43a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_21.action = .yes ∧ qualification check_fdb00678f43a_21 e = .yes :=
  review_iff check_fdb00678f43a_21 e
example : tests check_fdb00678f43a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十三条（节选）　森林防火紧要期内，县级以上林业主管部门和森林、林木、林地的经营单位应当对进入林区的人员进行防火安全宣传，
首项明确行为的履行义务
-/
def check_af5eaa2da33e_23 : Rule :=
  ⟨"森林防火紧要期内", "县级以上林业主管部门和森林、林木、林地的经营单位", "", "对进入林区的人员进行防火安全宣传", .duty⟩
theorem rule_af5eaa2da33e_23 (e : Evidence) :
    review check_af5eaa2da33e_23 e = outcome check_af5eaa2da33e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5eaa2da33e_23.context = .yes ∧ e.party check_af5eaa2da33e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5eaa2da33e_23.action = .yes ∧ qualification check_af5eaa2da33e_23 e = .yes :=
  review_iff check_af5eaa2da33e_23 e
example : tests check_af5eaa2da33e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十八条（节选）　森林火灾扑灭后，火灾扑救队伍应当对火灾现场全面检查，
首项明确行为的履行义务
-/
def check_af5eaa2da33e_38 : Rule :=
  ⟨"森林火灾扑灭后，火灾扑救队伍", "本分句依上下文确定的适用主体", "", "对火灾现场全面检查", .duty⟩
theorem rule_af5eaa2da33e_38 (e : Evidence) :
    review check_af5eaa2da33e_38 e = outcome check_af5eaa2da33e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5eaa2da33e_38.context = .yes ∧ e.party check_af5eaa2da33e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5eaa2da33e_38.action = .yes ∧ qualification check_af5eaa2da33e_38 e = .yes :=
  review_iff check_af5eaa2da33e_38 e
example : tests check_af5eaa2da33e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第二十九条（节选）　母婴保健医学技术鉴定委员会进行医学技术鉴定时，必须有五名以上相关专业鉴定委员会成员参加，
首项明确行为的履行义务
-/
def check_e2026acef7d8_29 : Rule :=
  ⟨"母婴保健医学技术鉴定委员会进行医学技术鉴定时，", "本分句依上下文确定的适用主体", "", "有五名以上相关专业鉴定委员会成员参加", .duty⟩
theorem rule_e2026acef7d8_29 (e : Evidence) :
    review check_e2026acef7d8_29 e = outcome check_e2026acef7d8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2026acef7d8_29.context = .yes ∧ e.party check_e2026acef7d8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2026acef7d8_29.action = .yes ∧ qualification check_e2026acef7d8_29 e = .yes :=
  review_iff check_e2026acef7d8_29 e
example : tests check_e2026acef7d8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十八条（节选）　县级以上人民政府应当组织有关部门，
首项明确行为的履行义务
-/
def check_59572cad7cb7_68 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织有关部门", .duty⟩
theorem rule_59572cad7cb7_68 (e : Evidence) :
    review check_59572cad7cb7_68 e = outcome check_59572cad7cb7_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_68.context = .yes ∧ e.party check_59572cad7cb7_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_68.action = .yes ∧ qualification check_59572cad7cb7_68 e = .yes :=
  review_iff check_59572cad7cb7_68 e
example : tests check_59572cad7cb7_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十五条（节选）　经营者以促销方式提供的奖品、赠品或者免费服务，应当保证质量，
首项明确行为的履行义务
-/
def check_c45a9b0f604d_15 : Rule :=
  ⟨"经营者以促销方式提供的奖品、赠品或者免费服务，", "本分句依上下文确定的适用主体", "", "保证质量", .duty⟩
theorem rule_c45a9b0f604d_15 (e : Evidence) :
    review check_c45a9b0f604d_15 e = outcome check_c45a9b0f604d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c45a9b0f604d_15.context = .yes ∧ e.party check_c45a9b0f604d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c45a9b0f604d_15.action = .yes ∧ qualification check_c45a9b0f604d_15 e = .yes :=
  review_iff check_c45a9b0f604d_15 e
example : tests check_c45a9b0f604d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十条（节选）　邮政、快递、物流企业应当建立健全禁毒管理制度，
首项明确行为的履行义务
-/
def check_cfdbd5f9f651_20 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、快递、物流企业", "", "建立健全禁毒管理制度", .duty⟩
theorem rule_cfdbd5f9f651_20 (e : Evidence) :
    review check_cfdbd5f9f651_20 e = outcome check_cfdbd5f9f651_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdbd5f9f651_20.context = .yes ∧ e.party check_cfdbd5f9f651_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdbd5f9f651_20.action = .yes ∧ qualification check_cfdbd5f9f651_20 e = .yes :=
  review_iff check_cfdbd5f9f651_20 e
example : tests check_cfdbd5f9f651_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十七条（节选）　统计机构、统计人员应当依法履行职责，
首项明确行为的履行义务
-/
def check_13b32714f667_17 : Rule :=
  ⟨"本条适用范围与共同条件", "统计机构、统计人员", "依法", "履行职责", .duty⟩
theorem rule_13b32714f667_17 (e : Evidence) :
    review check_13b32714f667_17 e = outcome check_13b32714f667_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b32714f667_17.context = .yes ∧ e.party check_13b32714f667_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b32714f667_17.action = .yes ∧ qualification check_13b32714f667_17 e = .yes :=
  review_iff check_13b32714f667_17 e
example : tests check_13b32714f667_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三十二条（节选）　统计调查中获得的能够识别或者推断单个统计调查对象身份的资料应当严格管理，
首项明确行为的履行义务
-/
def check_13b32714f667_32 : Rule :=
  ⟨"本条适用范围与共同条件", "统计调查中获得的能够识别或者推断单个统计调查对象身份的资料", "", "严格管理", .duty⟩
theorem rule_13b32714f667_32 (e : Evidence) :
    review check_13b32714f667_32 e = outcome check_13b32714f667_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_13b32714f667_32.context = .yes ∧ e.party check_13b32714f667_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13b32714f667_32.action = .yes ∧ qualification check_13b32714f667_32 e = .yes :=
  review_iff check_13b32714f667_32 e
example : tests check_13b32714f667_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第八条（节选）　劳动者在劳动过程中应当遵守职业卫生制度，
首项明确行为的履行义务
-/
def check_4b98b7353f48_8 : Rule :=
  ⟨"劳动者在劳动过程中", "本分句依上下文确定的适用主体", "", "遵守职业卫生制度", .duty⟩
theorem rule_4b98b7353f48_8 (e : Evidence) :
    review check_4b98b7353f48_8 e = outcome check_4b98b7353f48_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b98b7353f48_8.context = .yes ∧ e.party check_4b98b7353f48_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b98b7353f48_8.action = .yes ∧ qualification check_4b98b7353f48_8 e = .yes :=
  review_iff check_4b98b7353f48_8 e
example : tests check_4b98b7353f48_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十一条（节选）　企业、事业单位应当配备与生产、科研、经营管理相适应的计量检测设施，
首项明确行为的履行义务
-/
def check_12406aee531a_31 : Rule :=
  ⟨"本条适用范围与共同条件", "企业、事业单位", "", "配备与生产、科研、经营管理相适应的计量检测设施", .duty⟩
theorem rule_12406aee531a_31 (e : Evidence) :
    review check_12406aee531a_31 e = outcome check_12406aee531a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_12406aee531a_31.context = .yes ∧ e.party check_12406aee531a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12406aee531a_31.action = .yes ∧ qualification check_12406aee531a_31 e = .yes :=
  review_iff check_12406aee531a_31 e
example : tests check_12406aee531a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第四十八条（节选）　出租车、重型载货汽车、半挂牵引车应当安装符合标准的具有行驶记录功能的卫星定位装置，
首项明确行为的履行义务
-/
def check_aaf8dcfed04b_48 : Rule :=
  ⟨"出租车、重型载货汽车、半挂牵引车", "本分句依上下文确定的适用主体", "", "安装符合标准的具有行驶记录功能的卫星定位装置", .duty⟩
theorem rule_aaf8dcfed04b_48 (e : Evidence) :
    review check_aaf8dcfed04b_48 e = outcome check_aaf8dcfed04b_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaf8dcfed04b_48.context = .yes ∧ e.party check_aaf8dcfed04b_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaf8dcfed04b_48.action = .yes ∧ qualification check_aaf8dcfed04b_48 e = .yes :=
  review_iff check_aaf8dcfed04b_48 e
example : tests check_aaf8dcfed04b_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十五条（节选）　县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构，应当在每年第四季度组织召开预算编制情况通报会，
首项明确行为的履行义务
-/
def check_cf2a0aa1c7dd_15 : Rule :=
  ⟨"县级以上人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构，", "本分句依上下文确定的适用主体", "", "在每年第四季度组织召开预算编制情况通报会", .duty⟩
theorem rule_cf2a0aa1c7dd_15 (e : Evidence) :
    review check_cf2a0aa1c7dd_15 e = outcome check_cf2a0aa1c7dd_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf2a0aa1c7dd_15.context = .yes ∧ e.party check_cf2a0aa1c7dd_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf2a0aa1c7dd_15.action = .yes ∧ qualification check_cf2a0aa1c7dd_15 e = .yes :=
  review_iff check_cf2a0aa1c7dd_15 e
example : tests check_cf2a0aa1c7dd_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第十七条（节选）　小作坊、小经营店和小摊点应当加强对生产经营的管理，
首项明确行为的履行义务
-/
def check_a3d89c95c867_17 : Rule :=
  ⟨"小作坊、小经营店和小摊点", "本分句依上下文确定的适用主体", "", "加强对生产经营的管理", .duty⟩
theorem rule_a3d89c95c867_17 (e : Evidence) :
    review check_a3d89c95c867_17 e = outcome check_a3d89c95c867_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d89c95c867_17.context = .yes ∧ e.party check_a3d89c95c867_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d89c95c867_17.action = .yes ∧ qualification check_a3d89c95c867_17 e = .yes :=
  review_iff check_a3d89c95c867_17 e
example : tests check_a3d89c95c867_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第十八条（节选）　食品集中交易市场开办者、商场（店）和超市柜台出租者应当对入场小作坊、小经营店和小摊点的经营条件和经营环境进行检查，
首项明确行为的履行义务
-/
def check_a3d89c95c867_18 : Rule :=
  ⟨"食品集中交易市场开办者、商场（店）和超市柜台出租者", "本分句依上下文确定的适用主体", "", "对入场小作坊、小经营店和小摊点的经营条件和经营环境进行检查", .duty⟩
theorem rule_a3d89c95c867_18 (e : Evidence) :
    review check_a3d89c95c867_18 e = outcome check_a3d89c95c867_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d89c95c867_18.context = .yes ∧ e.party check_a3d89c95c867_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d89c95c867_18.action = .yes ∧ qualification check_a3d89c95c867_18 e = .yes :=
  review_iff check_a3d89c95c867_18 e
example : tests check_a3d89c95c867_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十七条（节选）　在黄河滩区内，不得新规划城镇建设用地、设立新的村镇，
首项明确行为的禁止行为
-/
def check_af5bc69ebd3e_27 : Rule :=
  ⟨"在黄河滩区内，", "本分句依上下文确定的适用主体", "", "新规划城镇建设用地、设立新的村镇", .ban⟩
theorem rule_af5bc69ebd3e_27 (e : Evidence) :
    review check_af5bc69ebd3e_27 e = outcome check_af5bc69ebd3e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5bc69ebd3e_27.context = .yes ∧ e.party check_af5bc69ebd3e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5bc69ebd3e_27.action = .yes ∧ qualification check_af5bc69ebd3e_27 e = .yes :=
  review_iff check_af5bc69ebd3e_27 e
example : tests check_af5bc69ebd3e_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十一条（节选）　灾害发生后，灾区各级人民政府应当组织有关部门和单位，
首项明确行为的履行义务
-/
def check_ae42efeacc0d_41 : Rule :=
  ⟨"灾害发生后", "灾区各级人民政府", "", "组织有关部门和单位", .duty⟩
theorem rule_ae42efeacc0d_41 (e : Evidence) :
    review check_ae42efeacc0d_41 e = outcome check_ae42efeacc0d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae42efeacc0d_41.context = .yes ∧ e.party check_ae42efeacc0d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae42efeacc0d_41.action = .yes ∧ qualification check_ae42efeacc0d_41 e = .yes :=
  review_iff check_ae42efeacc0d_41 e
example : tests check_ae42efeacc0d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十二条（节选）　自主创新示范区应当加快推进贸易投资自由化、便利化，
首项明确行为的履行义务
-/
def check_031ee4911312_32 : Rule :=
  ⟨"自主创新示范区", "本分句依上下文确定的适用主体", "", "加快推进贸易投资自由化、便利化", .duty⟩
theorem rule_031ee4911312_32 (e : Evidence) :
    review check_031ee4911312_32 e = outcome check_031ee4911312_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_031ee4911312_32.context = .yes ∧ e.party check_031ee4911312_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031ee4911312_32.action = .yes ∧ qualification check_031ee4911312_32 e = .yes :=
  review_iff check_031ee4911312_32 e
example : tests check_031ee4911312_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
