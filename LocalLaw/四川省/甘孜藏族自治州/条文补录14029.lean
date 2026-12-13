import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第八条（节选）　任何单位、组织和个人有权对破坏传统村落的行为进行劝阻、投诉和举报。
适用语境与行使权利
-/
def check_1a9fd1a0ccfc_8 : Rule :=
  ⟨"任何单位、组织和个人", "任何单位、组织和个人", "", "对破坏传统村落的行为进行劝阻、投诉和举报", .right⟩
theorem rule_1a9fd1a0ccfc_8 (e : Evidence) :
    review check_1a9fd1a0ccfc_8 e = outcome check_1a9fd1a0ccfc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_8.context = .yes ∧ e.party check_1a9fd1a0ccfc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_8.action = .yes ∧ qualification check_1a9fd1a0ccfc_8 e = .yes :=
  review_iff check_1a9fd1a0ccfc_8 e
example : tests check_1a9fd1a0ccfc_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十条（节选）　自治州、县（市）人民政府应当组织开展传统村落资源的普查登记，全面掌握传统村落资源的类型、数量、分布、保护现状的基本情况，建立完善基础档案信息。
适用语境与履行义务
-/
def check_1a9fd1a0ccfc_10 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "组织开展传统村落资源的普查登记，全面掌握传统村落资源的类型、数量、分布、保护现状的基本情况，建立完善基础档案信息", .duty⟩
theorem rule_1a9fd1a0ccfc_10 (e : Evidence) :
    review check_1a9fd1a0ccfc_10 e = outcome check_1a9fd1a0ccfc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_10.context = .yes ∧ e.party check_1a9fd1a0ccfc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_10.action = .yes ∧ qualification check_1a9fd1a0ccfc_10 e = .yes :=
  review_iff check_1a9fd1a0ccfc_10 e
example : tests check_1a9fd1a0ccfc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十七条（节选）　自治州、县（市）人民政府文化主管部门和乡（镇）人民政府应当挖掘传统村落中留存的民俗文化和红色文化，收集、整理、研究传统技艺、传统表演艺术等文化遗产，鼓励村民开展传统民俗文化活动，并保护与之相关的空间场所和物质载体。
适用语境与履行义务
-/
def check_1a9fd1a0ccfc_27 : Rule :=
  ⟨"自治州、县（市）人民政府文化主管部门和乡（镇）人民政府", "自治州、县（市）人民政府文化主管部门和乡（镇）人民政府", "", "挖掘传统村落中留存的民俗文化和红色文化，收集、整理、研究传统技艺、传统表演艺术等文化遗产，鼓励村民开展传统民俗文化活动，并保护与之相关的空间场所和物质载体", .duty⟩
theorem rule_1a9fd1a0ccfc_27 (e : Evidence) :
    review check_1a9fd1a0ccfc_27 e = outcome check_1a9fd1a0ccfc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_27.context = .yes ∧ e.party check_1a9fd1a0ccfc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_27.action = .yes ∧ qualification check_1a9fd1a0ccfc_27 e = .yes :=
  review_iff check_1a9fd1a0ccfc_27 e
example : tests check_1a9fd1a0ccfc_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十一条（节选）　自治州、县（市）、乡（镇）人民政府应当优先安排传统村落道路、供水、供电、通信、广播电视、生活垃圾、污水处理等基础设施和公共服务设施建设，并与传统村落整体风貌相协调。
适用语境与履行义务
-/
def check_1a9fd1a0ccfc_31 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "优先安排传统村落道路、供水、供电、通信、广播电视、生活垃圾、污水处理等基础设施和公共服务设施建设，并与传统村落整体风貌相协调", .duty⟩
theorem rule_1a9fd1a0ccfc_31 (e : Evidence) :
    review check_1a9fd1a0ccfc_31 e = outcome check_1a9fd1a0ccfc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_31.context = .yes ∧ e.party check_1a9fd1a0ccfc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_31.action = .yes ∧ qualification check_1a9fd1a0ccfc_31 e = .yes :=
  review_iff check_1a9fd1a0ccfc_31 e
example : tests check_1a9fd1a0ccfc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十九条（节选）　自治州、县（市）精神文明建设指导机构应当定期对文明行为促进工作现状进行评估，建立重点治理清单并适时调整，及时向社会公布。
适用语境与履行义务
-/
def check_dbdef0fec394_19 : Rule :=
  ⟨"自治州、县（市）精神文明建设指导机构", "自治州、县（市）精神文明建设指导机构", "", "定期对文明行为促进工作现状进行评估，建立重点治理清单并适时调整，及时向社会公布", .duty⟩
theorem rule_dbdef0fec394_19 (e : Evidence) :
    review check_dbdef0fec394_19 e = outcome check_dbdef0fec394_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbdef0fec394_19.context = .yes ∧ e.party check_dbdef0fec394_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbdef0fec394_19.action = .yes ∧ qualification check_dbdef0fec394_19 e = .yes :=
  review_iff check_dbdef0fec394_19 e
example : tests check_dbdef0fec394_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十九条（节选）　自治州、县（市）人民政府及有关部门应当鼓励、支持公民、法人和社会组织参与和自行依法开展志愿服务活动。
适用语境与履行义务
-/
def check_dbdef0fec394_29 : Rule :=
  ⟨"自治州、县（市）人民政府及有关部门", "自治州、县（市）人民政府及有关部门", "", "鼓励、支持公民、法人和社会组织参与和自行依法开展志愿服务活动", .duty⟩
theorem rule_dbdef0fec394_29 (e : Evidence) :
    review check_dbdef0fec394_29 e = outcome check_dbdef0fec394_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbdef0fec394_29.context = .yes ∧ e.party check_dbdef0fec394_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbdef0fec394_29.action = .yes ∧ qualification check_dbdef0fec394_29 e = .yes :=
  review_iff check_dbdef0fec394_29 e
example : tests check_dbdef0fec394_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处、国有林保护管理单位和自然保护地、风景名胜区等管理机构应当根据实际需要，建立相应地方森林草原专业灭火队伍。
适用语境与履行义务
-/
def check_e735523eaed2_14 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、国有林保护管理单位和自然保护地、风景名胜区等管理机构", "乡（镇）人民政府、街道办事处、国有林保护管理单位和自然保护地、风景名胜区等管理机构", "", "根据实际需要，建立相应地方森林草原专业灭火队伍", .duty⟩
theorem rule_e735523eaed2_14 (e : Evidence) :
    review check_e735523eaed2_14 e = outcome check_e735523eaed2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_14.context = .yes ∧ e.party check_e735523eaed2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_14.action = .yes ∧ qualification check_e735523eaed2_14 e = .yes :=
  review_iff check_e735523eaed2_14 e
example : tests check_e735523eaed2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十七条（节选）　县（市）人民政府可以结合本地实际，延长本行政区域内的森林草原防火期和森林草原高火险期，向社会公布，并报自治州人民政府和森林草原防灭火指挥机构备案。
适用语境与选择办理
-/
def check_e735523eaed2_17 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "结合本地实际，延长本行政区域内的森林草原防火期和森林草原高火险期，向社会公布，并报自治州人民政府和森林草原防灭火指挥机构备案", .choice⟩
theorem rule_e735523eaed2_17 (e : Evidence) :
    review check_e735523eaed2_17 e = outcome check_e735523eaed2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_17.context = .yes ∧ e.party check_e735523eaed2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_17.action = .yes ∧ qualification check_e735523eaed2_17 e = .yes :=
  review_iff check_e735523eaed2_17 e
example : tests check_e735523eaed2_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十八条（节选）　划定的森林防火区和森林高火险区以及草原防火管制区和管制期限应当及时向社会公布，并报自治州人民政府备案。
适用语境与履行义务
-/
def check_e735523eaed2_18 : Rule :=
  ⟨"划定的森林防火区和森林高火险区以及草原防火管制区和管制期限", "划定的森林防火区和森林高火险区以及草原防火管制区和管制期限", "", "及时向社会公布，并报自治州人民政府备案", .duty⟩
theorem rule_e735523eaed2_18 (e : Evidence) :
    review check_e735523eaed2_18 e = outcome check_e735523eaed2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_18.context = .yes ∧ e.party check_e735523eaed2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_18.action = .yes ∧ qualification check_e735523eaed2_18 e = .yes :=
  review_iff check_e735523eaed2_18 e
example : tests check_e735523eaed2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十一条（节选）　在森林草原高火险气象等级时段，自治州、县（市）气象主管机构应当根据实际情况组织开展人工影响天气作业，降低森林草原火险等级。
适用语境与履行义务
-/
def check_e735523eaed2_21 : Rule :=
  ⟨"在森林草原高火险气象等级时段", "自治州、县（市）气象主管机构", "", "根据实际情况组织开展人工影响天气作业，降低森林草原火险等级", .duty⟩
theorem rule_e735523eaed2_21 (e : Evidence) :
    review check_e735523eaed2_21 e = outcome check_e735523eaed2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_21.context = .yes ∧ e.party check_e735523eaed2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_21.action = .yes ∧ qualification check_e735523eaed2_21 e = .yes :=
  review_iff check_e735523eaed2_21 e
example : tests check_e735523eaed2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十五条（节选）　任何单位和个人应当配合检查工作。
适用语境与履行义务
-/
def check_e735523eaed2_25 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "配合检查工作", .duty⟩
theorem rule_e735523eaed2_25 (e : Evidence) :
    review check_e735523eaed2_25 e = outcome check_e735523eaed2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_25.context = .yes ∧ e.party check_e735523eaed2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_25.action = .yes ∧ qualification check_e735523eaed2_25 e = .yes :=
  review_iff check_e735523eaed2_25 e
example : tests check_e735523eaed2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十八条（节选）　在森林草原高火险期内，发生七级以上大风，穿越森林高火险区和草原防火管制区配电线路的电力设备产权人可以按照规定采取停运避险等措施，险情消除及时恢复供电。
适用语境与选择办理
-/
def check_e735523eaed2_28 : Rule :=
  ⟨"在森林草原高火险期内，发生七级以上大风", "穿越森林高火险区和草原防火管制区配电线路的电力设备产权人", "", "按照规定采取停运避险等措施，险情消除及时恢复供电", .choice⟩
theorem rule_e735523eaed2_28 (e : Evidence) :
    review check_e735523eaed2_28 e = outcome check_e735523eaed2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_28.context = .yes ∧ e.party check_e735523eaed2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_28.action = .yes ∧ qualification check_e735523eaed2_28 e = .yes :=
  review_iff check_e735523eaed2_28 e
example : tests check_e735523eaed2_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十二条（节选）　前线指挥部应当明确清理任务、落实清理单位和责任单位。
适用语境与履行义务
-/
def check_e735523eaed2_42 : Rule :=
  ⟨"前线指挥部", "前线指挥部", "", "明确清理任务、落实清理单位和责任单位", .duty⟩
theorem rule_e735523eaed2_42 (e : Evidence) :
    review check_e735523eaed2_42 e = outcome check_e735523eaed2_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_42.context = .yes ∧ e.party check_e735523eaed2_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_42.action = .yes ∧ qualification check_e735523eaed2_42 e = .yes :=
  review_iff check_e735523eaed2_42 e
example : tests check_e735523eaed2_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第四条（节选）　饮用水水源保护应当遵循科学规划、保护优先、城乡统筹、分类施策、综合治理、确保安全的原则。
适用语境与履行义务
-/
def check_723ccc214c44_4 : Rule :=
  ⟨"饮用水水源保护", "饮用水水源保护", "", "遵循科学规划、保护优先、城乡统筹、分类施策、综合治理、确保安全的原则", .duty⟩
theorem rule_723ccc214c44_4 (e : Evidence) :
    review check_723ccc214c44_4 e = outcome check_723ccc214c44_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_4.context = .yes ∧ e.party check_723ccc214c44_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_4.action = .yes ∧ qualification check_723ccc214c44_4 e = .yes :=
  review_iff check_723ccc214c44_4 e
example : tests check_723ccc214c44_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十一条（节选）　自治州、县（市）人民政府自然资源等主管部门应当按照职责分工，做好本行政区域内地下水水质监测等工作，对地下水超采区、生态脆弱区、集中式地下水饮用水水源地、重点泉域、地下水储备区、水位变化易导致水质异常的区域等实施重点监测。
适用语境与履行义务
-/
def check_723ccc214c44_11 : Rule :=
  ⟨"自治州、县（市）人民政府自然资源等主管部门", "自治州、县（市）人民政府自然资源等主管部门", "", "按照职责分工，做好本行政区域内地下水水质监测等工作，对地下水超采区、生态脆弱区、集中式地下水饮用水水源地、重点泉域、地下水储备区、水位变化易导致水质异常的区域等实施重点监测", .duty⟩
theorem rule_723ccc214c44_11 (e : Evidence) :
    review check_723ccc214c44_11 e = outcome check_723ccc214c44_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_11.context = .yes ∧ e.party check_723ccc214c44_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_11.action = .yes ∧ qualification check_723ccc214c44_11 e = .yes :=
  review_iff check_723ccc214c44_11 e
example : tests check_723ccc214c44_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十二条（节选）　自治州、县（市）人民政府生态环境、水行政等主管部门应当定期对饮用水水源保护区开展安全巡查，发现问题及时处理。
适用语境与履行义务
-/
def check_723ccc214c44_12 : Rule :=
  ⟨"自治州、县（市）人民政府生态环境、水行政等主管部门", "自治州、县（市）人民政府生态环境、水行政等主管部门", "", "定期对饮用水水源保护区开展安全巡查，发现问题及时处理", .duty⟩
theorem rule_723ccc214c44_12 (e : Evidence) :
    review check_723ccc214c44_12 e = outcome check_723ccc214c44_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_12.context = .yes ∧ e.party check_723ccc214c44_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_12.action = .yes ∧ qualification check_723ccc214c44_12 e = .yes :=
  review_iff check_723ccc214c44_12 e
example : tests check_723ccc214c44_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十六条（节选）　标识标牌应当符合国家有关标准。
适用语境与履行义务
-/
def check_723ccc214c44_16 : Rule :=
  ⟨"标识标牌", "标识标牌", "", "符合国家有关标准", .duty⟩
theorem rule_723ccc214c44_16 (e : Evidence) :
    review check_723ccc214c44_16 e = outcome check_723ccc214c44_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_16.context = .yes ∧ e.party check_723ccc214c44_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_16.action = .yes ∧ qualification check_723ccc214c44_16 e = .yes :=
  review_iff check_723ccc214c44_16 e
example : tests check_723ccc214c44_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十二条（节选）　自治州、县（市）人民政府在有条件的地区可以采取城镇供水管网延伸或者建设跨村、跨乡（镇）联片集中供水工程等方式，发展规模集中供水，根据实际情况对农村饮水工程的运行维护给予适当补贴，确保正常运行。
适用语境与选择办理
-/
def check_723ccc214c44_22 : Rule :=
  ⟨"自治州、县（市）人民政府在有条件的地区", "自治州、县（市）人民政府在有条件的地区", "", "采取城镇供水管网延伸或者建设跨村、跨乡（镇）联片集中供水工程等方式，发展规模集中供水，根据实际情况对农村饮水工程的运行维护给予适当补贴，确保正常运行", .choice⟩
theorem rule_723ccc214c44_22 (e : Evidence) :
    review check_723ccc214c44_22 e = outcome check_723ccc214c44_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_22.context = .yes ∧ e.party check_723ccc214c44_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_22.action = .yes ∧ qualification check_723ccc214c44_22 e = .yes :=
  review_iff check_723ccc214c44_22 e
example : tests check_723ccc214c44_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
