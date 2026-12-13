import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第十六条（节选）　司法行政机关可以根据需要，从具备法律、医疗卫生、交通事故、劳动人事争议等方面专业知识的人员中聘任人民调解工作专家，组建人民调解工作专家库，为人民调解委员会开展工作提供咨询意见或者建议。
明示主体的整句选择办理
-/
def check_059b6c9e0ed7_16 : Rule :=
  ⟨"司法行政机关", "司法行政机关", "", "根据需要，从具备法律、医疗卫生、交通事故、劳动人事争议等方面专业知识的人员中聘任人民调解工作专家，组建人民调解工作专家库，为人民调解委员会开展工作提供咨询意见或者建议", .choice⟩
theorem rule_059b6c9e0ed7_16 (e : Evidence) :
    review check_059b6c9e0ed7_16 e = outcome check_059b6c9e0ed7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_059b6c9e0ed7_16.context = .yes ∧ e.party check_059b6c9e0ed7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059b6c9e0ed7_16.action = .yes ∧ qualification check_059b6c9e0ed7_16 e = .yes :=
  review_iff check_059b6c9e0ed7_16 e
example : tests check_059b6c9e0ed7_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第三十六条（节选）　市和区县（市）卫生健康、体育等主管部门应当推行体医结合的疾病管理与健康服务模式，推进运动处方库建设，鼓励慢性病人群通过健身活动实施疾病早期干预，发挥全民健身在体质增强、健康促进、慢性病预防和康复等方面的作用。
明示主体的整句履行义务
-/
def check_9278970dc434_36 : Rule :=
  ⟨"市和区县（市）卫生健康、体育等主管部门", "市和区县（市）卫生健康、体育等主管部门", "", "推行体医结合的疾病管理与健康服务模式，推进运动处方库建设，鼓励慢性病人群通过健身活动实施疾病早期干预，发挥全民健身在体质增强、健康促进、慢性病预防和康复等方面的作用", .duty⟩
theorem rule_9278970dc434_36 (e : Evidence) :
    review check_9278970dc434_36 e = outcome check_9278970dc434_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9278970dc434_36.context = .yes ∧ e.party check_9278970dc434_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9278970dc434_36.action = .yes ∧ qualification check_9278970dc434_36 e = .yes :=
  review_iff check_9278970dc434_36 e
example : tests check_9278970dc434_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第三十二条（节选）　公安、消防救援、住房和城乡建设、应急管理、市场监督管理、自然资源和规划、经济和信息化、综合行政执法等部门以及镇（乡）人民政府、街道办事处应当根据各自职责，通过开展日常检查和受理投诉、举报等途径，采集相关出租房消防、治安、租赁等安全管理信息，统一录入基层智治系统，并及时更新。
明示主体的整句履行义务
-/
def check_51ede8742c23_32 : Rule :=
  ⟨"公安、消防救援、住房和城乡建设、应急管理、市场监督管理、自然资源和规划、经济和信息化、综合行政执法等部门以及镇（乡）人民政府、街道办事处", "公安、消防救援、住房和城乡建设、应急管理、市场监督管理、自然资源和规划、经济和信息化、综合行政执法等部门以及镇（乡）人民政府、街道办事处", "", "根据各自职责，通过开展日常检查和受理投诉、举报等途径，采集相关出租房消防、治安、租赁等安全管理信息，统一录入基层智治系统，并及时更新", .duty⟩
theorem rule_51ede8742c23_32 (e : Evidence) :
    review check_51ede8742c23_32 e = outcome check_51ede8742c23_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_51ede8742c23_32.context = .yes ∧ e.party check_51ede8742c23_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51ede8742c23_32.action = .yes ∧ qualification check_51ede8742c23_32 e = .yes :=
  review_iff check_51ede8742c23_32 e
example : tests check_51ede8742c23_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第八条（节选）　承担医疗责任保险的保险机构可以按照保本微利的原则，合理厘定保险费率，并根据不同医疗机构历年医疗纠纷发生情况，实施差异费率浮动机制。
明示主体的整句选择办理
-/
def check_50d1ce11ad48_8 : Rule :=
  ⟨"承担医疗责任保险的保险机构", "承担医疗责任保险的保险机构", "", "按照保本微利的原则，合理厘定保险费率，并根据不同医疗机构历年医疗纠纷发生情况，实施差异费率浮动机制", .choice⟩
theorem rule_50d1ce11ad48_8 (e : Evidence) :
    review check_50d1ce11ad48_8 e = outcome check_50d1ce11ad48_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_50d1ce11ad48_8.context = .yes ∧ e.party check_50d1ce11ad48_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50d1ce11ad48_8.action = .yes ∧ qualification check_50d1ce11ad48_8 e = .yes :=
  review_iff check_50d1ce11ad48_8 e
example : tests check_50d1ce11ad48_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第二十九条（节选）　医疗纠纷人民调解委员会应当建立调解工作制度，规范调解工作流程，并将工作制度、工作流程和人民调解委员会组成人员予以公示，听取群众意见，接受群众监督。
明示主体的整句履行义务
-/
def check_50d1ce11ad48_29 : Rule :=
  ⟨"医疗纠纷人民调解委员会", "医疗纠纷人民调解委员会", "", "建立调解工作制度，规范调解工作流程，并将工作制度、工作流程和人民调解委员会组成人员予以公示，听取群众意见，接受群众监督", .duty⟩
theorem rule_50d1ce11ad48_29 (e : Evidence) :
    review check_50d1ce11ad48_29 e = outcome check_50d1ce11ad48_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_50d1ce11ad48_29.context = .yes ∧ e.party check_50d1ce11ad48_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50d1ce11ad48_29.action = .yes ∧ qualification check_50d1ce11ad48_29 e = .yes :=
  review_iff check_50d1ce11ad48_29 e
example : tests check_50d1ce11ad48_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三十八条（节选）　承担医疗责任保险的保险机构应当将协商协议书、人民调解协议书、人民法院生效调解书或者判决书作为医疗责任保险理赔的依据，在保险合同约定的责任范围内进行赔偿，并及时支付赔偿金。
明示主体的整句履行义务
-/
def check_50d1ce11ad48_38 : Rule :=
  ⟨"承担医疗责任保险的保险机构", "承担医疗责任保险的保险机构", "", "将协商协议书、人民调解协议书、人民法院生效调解书或者判决书作为医疗责任保险理赔的依据，在保险合同约定的责任范围内进行赔偿，并及时支付赔偿金", .duty⟩
theorem rule_50d1ce11ad48_38 (e : Evidence) :
    review check_50d1ce11ad48_38 e = outcome check_50d1ce11ad48_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_50d1ce11ad48_38.context = .yes ∧ e.party check_50d1ce11ad48_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50d1ce11ad48_38.action = .yes ∧ qualification check_50d1ce11ad48_38 e = .yes :=
  review_iff check_50d1ce11ad48_38 e
example : tests check_50d1ce11ad48_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六十二条（节选）　有关部门应当将实施违法用地、违法用海、违法占林、违法建设等违反国土空间规划行为的建设单位或者个人依法受到的行政处罚或者行政强制执行的信息，依法纳入本市公共信用信息平台。
明示主体的整句履行义务
-/
def check_b3a1bd18e58b_62 : Rule :=
  ⟨"有关部门", "有关部门", "", "将实施违法用地、违法用海、违法占林、违法建设等违反国土空间规划行为的建设单位或者个人依法受到的行政处罚或者行政强制执行的信息，依法纳入本市公共信用信息平台", .duty⟩
theorem rule_b3a1bd18e58b_62 (e : Evidence) :
    review check_b3a1bd18e58b_62 e = outcome check_b3a1bd18e58b_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3a1bd18e58b_62.context = .yes ∧ e.party check_b3a1bd18e58b_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3a1bd18e58b_62.action = .yes ∧ qualification check_b3a1bd18e58b_62 e = .yes :=
  review_iff check_b3a1bd18e58b_62 e
example : tests check_b3a1bd18e58b_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十七条（节选）　交通场站、文化体育场馆、医疗机构、旅游景区等公共场所以及直接面向社会、接待和服务群众的单位应当设立志愿服务站点，方便志愿者参与志愿服务活动和群众提出志愿服务需求，为开展志愿服务活动提供便利条件。
明示主体的整句履行义务
-/
def check_47fe2886eb36_37 : Rule :=
  ⟨"交通场站、文化体育场馆、医疗机构、旅游景区等公共场所以及直接面向社会、接待和服务群众的单位", "交通场站、文化体育场馆、医疗机构、旅游景区等公共场所以及直接面向社会、接待和服务群众的单位", "", "设立志愿服务站点，方便志愿者参与志愿服务活动和群众提出志愿服务需求，为开展志愿服务活动提供便利条件", .duty⟩
theorem rule_47fe2886eb36_37 (e : Evidence) :
    review check_47fe2886eb36_37 e = outcome check_47fe2886eb36_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_47fe2886eb36_37.context = .yes ∧ e.party check_47fe2886eb36_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47fe2886eb36_37.action = .yes ∧ qualification check_47fe2886eb36_37 e = .yes :=
  review_iff check_47fe2886eb36_37 e
example : tests check_47fe2886eb36_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十八条（节选）　公安机关交通管理部门可以根据道路和交通流量的具体情况，对慈城古县城内的车辆通行与停放实行控制，并及时向社会公布。
明示主体的整句选择办理
-/
def check_8d7238f19493_28 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据道路和交通流量的具体情况，对慈城古县城内的车辆通行与停放实行控制，并及时向社会公布", .choice⟩
theorem rule_8d7238f19493_28 (e : Evidence) :
    review check_8d7238f19493_28 e = outcome check_8d7238f19493_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d7238f19493_28.context = .yes ∧ e.party check_8d7238f19493_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d7238f19493_28.action = .yes ∧ qualification check_8d7238f19493_28 e = .yes :=
  review_iff check_8d7238f19493_28 e
example : tests check_8d7238f19493_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十九条（节选）　市和区（县、市）人民政府应当加强社会急救能力建设，组织开展社会公众急救知识和技能的宣传普及、培训等工作。
明示主体的整句履行义务
-/
def check_459dbc8a5f25_29 : Rule :=
  ⟨"市和区（县、市）人民政府", "市和区（县、市）人民政府", "", "加强社会急救能力建设，组织开展社会公众急救知识和技能的宣传普及、培训等工作", .duty⟩
theorem rule_459dbc8a5f25_29 (e : Evidence) :
    review check_459dbc8a5f25_29 e = outcome check_459dbc8a5f25_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_459dbc8a5f25_29.context = .yes ∧ e.party check_459dbc8a5f25_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_459dbc8a5f25_29.action = .yes ∧ qualification check_459dbc8a5f25_29 e = .yes :=
  review_iff check_459dbc8a5f25_29 e
example : tests check_459dbc8a5f25_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十六条（节选）　区（县、市）人民政府应当对其他院前医疗急救服务机构所设急救点的相关急救人员工作经费予以补助。
明示主体的整句履行义务
-/
def check_459dbc8a5f25_36 : Rule :=
  ⟨"区（县、市）人民政府", "区（县、市）人民政府", "", "对其他院前医疗急救服务机构所设急救点的相关急救人员工作经费予以补助", .duty⟩
theorem rule_459dbc8a5f25_36 (e : Evidence) :
    review check_459dbc8a5f25_36 e = outcome check_459dbc8a5f25_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_459dbc8a5f25_36.context = .yes ∧ e.party check_459dbc8a5f25_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_459dbc8a5f25_36.action = .yes ∧ qualification check_459dbc8a5f25_36 e = .yes :=
  review_iff check_459dbc8a5f25_36 e
example : tests check_459dbc8a5f25_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十七条（节选）　市和区（县、市）人民政府应当根据院前医疗急救服务事业发展和服务需要，合理配置急救人员。
明示主体的整句履行义务
-/
def check_459dbc8a5f25_37 : Rule :=
  ⟨"市和区（县、市）人民政府", "市和区（县、市）人民政府", "", "根据院前医疗急救服务事业发展和服务需要，合理配置急救人员", .duty⟩
theorem rule_459dbc8a5f25_37 (e : Evidence) :
    review check_459dbc8a5f25_37 e = outcome check_459dbc8a5f25_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_459dbc8a5f25_37.context = .yes ∧ e.party check_459dbc8a5f25_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_459dbc8a5f25_37.action = .yes ∧ qualification check_459dbc8a5f25_37 e = .yes :=
  review_iff check_459dbc8a5f25_37 e
example : tests check_459dbc8a5f25_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十四条（节选）　公安机关应当协助督促加害人遵守人身安全保护令,及时出警处置加害人违反人身安全保护令的行为,并向人民法院通报。
明示主体的整句履行义务
-/
def check_12ca3594e2e8_24 : Rule :=
  ⟨"公安机关", "公安机关", "", "协助督促加害人遵守人身安全保护令,及时出警处置加害人违反人身安全保护令的行为,并向人民法院通报", .duty⟩
theorem rule_12ca3594e2e8_24 (e : Evidence) :
    review check_12ca3594e2e8_24 e = outcome check_12ca3594e2e8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ca3594e2e8_24.context = .yes ∧ e.party check_12ca3594e2e8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ca3594e2e8_24.action = .yes ∧ qualification check_12ca3594e2e8_24 e = .yes :=
  review_iff check_12ca3594e2e8_24 e
example : tests check_12ca3594e2e8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
