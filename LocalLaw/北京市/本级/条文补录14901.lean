import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十条（节选）　保护对象的所有人、管理人、使用人以及其他保护责任人应当制定应急预案，对危及北京中轴线安全的突发事件或者安全隐患，采取相应措施，并按照规定及时向市人民政府、保护对象所在地的区人民政府或者有关部门报告。
明示主体的整句履行义务
-/
def check_b7cac74d8305_20 : Rule :=
  ⟨"保护对象的所有人、管理人、使用人以及其他保护责任人", "保护对象的所有人、管理人、使用人以及其他保护责任人", "", "制定应急预案，对危及北京中轴线安全的突发事件或者安全隐患，采取相应措施，并按照规定及时向市人民政府、保护对象所在地的区人民政府或者有关部门报告", .duty⟩
theorem rule_b7cac74d8305_20 (e : Evidence) :
    review check_b7cac74d8305_20 e = outcome check_b7cac74d8305_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7cac74d8305_20.context = .yes ∧ e.party check_b7cac74d8305_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7cac74d8305_20.action = .yes ∧ qualification check_b7cac74d8305_20 e = .yes :=
  review_iff check_b7cac74d8305_20 e
example : tests check_b7cac74d8305_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十七条（节选）　市、区人才工作、人力资源和社会保障、住房和城乡建设、住房公积金、卫生健康、医疗保障、教育、公安等部门应当为创新人才提供住房、医疗、子女就学、社保、公积金、工作居住证等方面的便利服务，完善创新人才引进落户政策。
明示主体的整句履行义务
-/
def check_a06ed38236a5_47 : Rule :=
  ⟨"市、区人才工作、人力资源和社会保障、住房和城乡建设、住房公积金、卫生健康、医疗保障、教育、公安等部门", "市、区人才工作、人力资源和社会保障、住房和城乡建设、住房公积金、卫生健康、医疗保障、教育、公安等部门", "", "为创新人才提供住房、医疗、子女就学、社保、公积金、工作居住证等方面的便利服务，完善创新人才引进落户政策", .duty⟩
theorem rule_a06ed38236a5_47 (e : Evidence) :
    review check_a06ed38236a5_47 e = outcome check_a06ed38236a5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a06ed38236a5_47.context = .yes ∧ e.party check_a06ed38236a5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a06ed38236a5_47.action = .yes ∧ qualification check_a06ed38236a5_47 e = .yes :=
  review_iff check_a06ed38236a5_47 e
example : tests check_a06ed38236a5_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十六条（节选）　市、涉农区人民政府及其有关部门可以采取补贴等措施，支持保险机构开发粮食、蔬菜等完全成本保险和收入保险等险种，扩大农业保险覆盖面，降低农业生产经营主体风险，引导金融机构加大对乡村振兴重点领域的信贷支持力度，拓展农机具和农业设施、活体畜禽、植物新品种权等抵押质押贷款业务。
明示主体的整句选择办理
-/
def check_9233738b5baf_56 : Rule :=
  ⟨"市、涉农区人民政府及其有关部门", "市、涉农区人民政府及其有关部门", "", "采取补贴等措施，支持保险机构开发粮食、蔬菜等完全成本保险和收入保险等险种，扩大农业保险覆盖面，降低农业生产经营主体风险，引导金融机构加大对乡村振兴重点领域的信贷支持力度，拓展农机具和农业设施、活体畜禽、植物新品种权等抵押质押贷款业务", .choice⟩
theorem rule_9233738b5baf_56 (e : Evidence) :
    review check_9233738b5baf_56 e = outcome check_9233738b5baf_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_9233738b5baf_56.context = .yes ∧ e.party check_9233738b5baf_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9233738b5baf_56.action = .yes ∧ qualification check_9233738b5baf_56 e = .yes :=
  review_iff check_9233738b5baf_56 e
example : tests check_9233738b5baf_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十五条（节选）　市高级人民法院应当与市规划和自然资源、公安机关交通管理等有关政府部门建立破产案件财产处置联动机制，统一破产企业土地、房产、车辆等处置规则，提高破产财产处置效率。
明示主体的整句履行义务
-/
def check_00d0640f5c72_85 : Rule :=
  ⟨"市高级人民法院", "市高级人民法院", "", "与市规划和自然资源、公安机关交通管理等有关政府部门建立破产案件财产处置联动机制，统一破产企业土地、房产、车辆等处置规则，提高破产财产处置效率", .duty⟩
theorem rule_00d0640f5c72_85 (e : Evidence) :
    review check_00d0640f5c72_85 e = outcome check_00d0640f5c72_85.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_85.context = .yes ∧ e.party check_00d0640f5c72_85.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_85.action = .yes ∧ qualification check_00d0640f5c72_85 e = .yes :=
  review_iff check_00d0640f5c72_85 e
example : tests check_00d0640f5c72_85 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十四条（节选）　市、区医疗保障部门应当按照国家和本市有关规定，将符合条件的养老机构及其内设医疗机构和康复、护理、安宁疗护机构纳入基本医疗保险、长期护理保险等支持范围。
明示主体的整句履行义务
-/
def check_a5d1e412c3da_44 : Rule :=
  ⟨"市、区医疗保障部门", "市、区医疗保障部门", "", "按照国家和本市有关规定，将符合条件的养老机构及其内设医疗机构和康复、护理、安宁疗护机构纳入基本医疗保险、长期护理保险等支持范围", .duty⟩
theorem rule_a5d1e412c3da_44 (e : Evidence) :
    review check_a5d1e412c3da_44 e = outcome check_a5d1e412c3da_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d1e412c3da_44.context = .yes ∧ e.party check_a5d1e412c3da_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d1e412c3da_44.action = .yes ∧ qualification check_a5d1e412c3da_44 e = .yes :=
  review_iff check_a5d1e412c3da_44 e
example : tests check_a5d1e412c3da_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第二十条（节选）　市、区交通主管部门应当公开本市具有危险废物运输许可的单位和车辆的信息。
明示主体的整句履行义务
-/
def check_e7a45bffd17e_20 : Rule :=
  ⟨"市、区交通主管部门", "市、区交通主管部门", "", "公开本市具有危险废物运输许可的单位和车辆的信息", .duty⟩
theorem rule_e7a45bffd17e_20 (e : Evidence) :
    review check_e7a45bffd17e_20 e = outcome check_e7a45bffd17e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_20.context = .yes ∧ e.party check_e7a45bffd17e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_20.action = .yes ∧ qualification check_e7a45bffd17e_20 e = .yes :=
  review_iff check_e7a45bffd17e_20 e
example : tests check_e7a45bffd17e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第二十条（节选）　市、区人民政府应当将重污染天气应对纳入突发事件应急管理体系，制定空气重污染应急预案，向上一级人民政府环境保护行政主管部门备案，并向社会公布。
明示主体的整句履行义务
-/
def check_070b03337fb1_20 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "将重污染天气应对纳入突发事件应急管理体系，制定空气重污染应急预案，向上一级人民政府环境保护行政主管部门备案，并向社会公布", .duty⟩
theorem rule_070b03337fb1_20 (e : Evidence) :
    review check_070b03337fb1_20 e = outcome check_070b03337fb1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_070b03337fb1_20.context = .yes ∧ e.party check_070b03337fb1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_070b03337fb1_20.action = .yes ∧ qualification check_070b03337fb1_20 e = .yes :=
  review_iff check_070b03337fb1_20 e
example : tests check_070b03337fb1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十八条（节选）　公民、法人和其他组织有权要求市、区人民政府及其环境保护等有关部门公开大气环境质量、突发大气环境事件，以及相关的行政许可、行政处罚等信息。
明示主体的整句行使权利
-/
def check_070b03337fb1_38 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "要求市、区人民政府及其环境保护等有关部门公开大气环境质量、突发大气环境事件，以及相关的行政许可、行政处罚等信息", .right⟩
theorem rule_070b03337fb1_38 (e : Evidence) :
    review check_070b03337fb1_38 e = outcome check_070b03337fb1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_070b03337fb1_38.context = .yes ∧ e.party check_070b03337fb1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_070b03337fb1_38.action = .yes ∧ qualification check_070b03337fb1_38 e = .yes :=
  review_iff check_070b03337fb1_38 e
example : tests check_070b03337fb1_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十一条（节选）　市和区、县人民政府及其部门应当对在突发事件应对工作中做出突出贡献的单位和个人给予表彰或者奖励。
明示主体的整句履行义务
-/
def check_c747a087ce4a_11 : Rule :=
  ⟨"市和区、县人民政府及其部门", "市和区、县人民政府及其部门", "", "对在突发事件应对工作中做出突出贡献的单位和个人给予表彰或者奖励", .duty⟩
theorem rule_c747a087ce4a_11 (e : Evidence) :
    review check_c747a087ce4a_11 e = outcome check_c747a087ce4a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_11.context = .yes ∧ e.party check_c747a087ce4a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_11.action = .yes ∧ qualification check_c747a087ce4a_11 e = .yes :=
  review_iff check_c747a087ce4a_11 e
example : tests check_c747a087ce4a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十三条（节选）　公民、法人和其他组织应当服从市或者区县突发事件应急委员会、市专项应急指挥部的指挥和安排，配合做好应急处置和救援工作。
明示主体的整句履行义务
-/
def check_c747a087ce4a_53 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "服从市或者区县突发事件应急委员会、市专项应急指挥部的指挥和安排，配合做好应急处置和救援工作", .duty⟩
theorem rule_c747a087ce4a_53 (e : Evidence) :
    review check_c747a087ce4a_53 e = outcome check_c747a087ce4a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_53.context = .yes ∧ e.party check_c747a087ce4a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_53.action = .yes ∧ qualification check_c747a087ce4a_53 e = .yes :=
  review_iff check_c747a087ce4a_53 e
example : tests check_c747a087ce4a_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第八条（节选）　有关机关或者单位应当按公安机关规定的时限将协商结果报告公安机关。
明示主体的整句履行义务
-/
def check_9b2965b41970_8 : Rule :=
  ⟨"有关机关或者单位", "有关机关或者单位", "", "按公安机关规定的时限将协商结果报告公安机关", .duty⟩
theorem rule_9b2965b41970_8 (e : Evidence) :
    review check_9b2965b41970_8 e = outcome check_9b2965b41970_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b2965b41970_8.context = .yes ∧ e.party check_9b2965b41970_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b2965b41970_8.action = .yes ∧ qualification check_9b2965b41970_8 e = .yes :=
  review_iff check_9b2965b41970_8 e
example : tests check_9b2965b41970_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十七条（节选）　居民委员会、村民委员会和机场、车站、医疗机构、博物馆、旅游景区等公共场所、公共服务机构可以设立志愿服务站，构建志愿者、志愿服务组织、志愿服务对象和服务项目的对接平台，方便志愿者注册参与志愿服务活动和群众提出志愿服务需求，为开展志愿服务活动提供便利条件。
明示主体的整句选择办理
-/
def check_1c2eccfbe339_27 : Rule :=
  ⟨"居民委员会、村民委员会和机场、车站、医疗机构、博物馆、旅游景区等公共场所、公共服务机构", "居民委员会、村民委员会和机场、车站、医疗机构、博物馆、旅游景区等公共场所、公共服务机构", "", "设立志愿服务站，构建志愿者、志愿服务组织、志愿服务对象和服务项目的对接平台，方便志愿者注册参与志愿服务活动和群众提出志愿服务需求，为开展志愿服务活动提供便利条件", .choice⟩
theorem rule_1c2eccfbe339_27 (e : Evidence) :
    review check_1c2eccfbe339_27 e = outcome check_1c2eccfbe339_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c2eccfbe339_27.context = .yes ∧ e.party check_1c2eccfbe339_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c2eccfbe339_27.action = .yes ∧ qualification check_1c2eccfbe339_27 e = .yes :=
  review_iff check_1c2eccfbe339_27 e
example : tests check_1c2eccfbe339_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第六条（节选）　城市管理部门应当利用户外广告设施、牌匾标识和标语宣传品管理综合服务信息系统（以下简称综合服务信息系统）对设施规划、设施设置、巡查维护、安全管理、违规治理等情况实行动态管理，向社会提供技术咨询和服务，并与街道办事处、乡镇人民政府以及市政府有关部门共享相关信息，加强对各类设施的监督检查。
明示主体的整句履行义务
-/
def check_a7be32fafc73_6 : Rule :=
  ⟨"城市管理部门", "城市管理部门", "", "利用户外广告设施、牌匾标识和标语宣传品管理综合服务信息系统（以下简称综合服务信息系统）对设施规划、设施设置、巡查维护、安全管理、违规治理等情况实行动态管理，向社会提供技术咨询和服务，并与街道办事处、乡镇人民政府以及市政府有关部门共享相关信息，加强对各类设施的监督检查", .duty⟩
theorem rule_a7be32fafc73_6 (e : Evidence) :
    review check_a7be32fafc73_6 e = outcome check_a7be32fafc73_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7be32fafc73_6.context = .yes ∧ e.party check_a7be32fafc73_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7be32fafc73_6.action = .yes ∧ qualification check_a7be32fafc73_6 e = .yes :=
  review_iff check_a7be32fafc73_6 e
example : tests check_a7be32fafc73_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十三条（节选）　城市管理、交通和公安交通管理等行政部门应当按照国家和本市的相关规定，在主要景区周边的高速公路、城市道路、人行道路上设置景区指引标识，引导旅游者出行。
明示主体的整句履行义务
-/
def check_4c578a87a59e_23 : Rule :=
  ⟨"城市管理、交通和公安交通管理等行政部门", "城市管理、交通和公安交通管理等行政部门", "", "按照国家和本市的相关规定，在主要景区周边的高速公路、城市道路、人行道路上设置景区指引标识，引导旅游者出行", .duty⟩
theorem rule_4c578a87a59e_23 (e : Evidence) :
    review check_4c578a87a59e_23 e = outcome check_4c578a87a59e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c578a87a59e_23.context = .yes ∧ e.party check_4c578a87a59e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c578a87a59e_23.action = .yes ∧ qualification check_4c578a87a59e_23 e = .yes :=
  review_iff check_4c578a87a59e_23 e
example : tests check_4c578a87a59e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十九条（节选）　市、区人民政府及其有关部门应当保障校园安全，监督、指导学校、幼儿园等单位落实校园安全责任，建立突发事件报告、处置和协调机制，将安全、应急等知识和技能纳入校（园）长、教师培训和中小学公共安全教育内容。
明示主体的整句履行义务
-/
def check_1885527c062b_39 : Rule :=
  ⟨"市、区人民政府及其有关部门", "市、区人民政府及其有关部门", "", "保障校园安全，监督、指导学校、幼儿园等单位落实校园安全责任，建立突发事件报告、处置和协调机制，将安全、应急等知识和技能纳入校（园）长、教师培训和中小学公共安全教育内容", .duty⟩
theorem rule_1885527c062b_39 (e : Evidence) :
    review check_1885527c062b_39 e = outcome check_1885527c062b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_39.context = .yes ∧ e.party check_1885527c062b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_39.action = .yes ∧ qualification check_1885527c062b_39 e = .yes :=
  review_iff check_1885527c062b_39 e
example : tests check_1885527c062b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十三条（节选）　市、区人民政府及其有关部门应当对困境未成年人实施分类保障，采取措施满足其生活、教育、安全、医疗康复、住房等方面的基本需要。
明示主体的整句履行义务
-/
def check_1885527c062b_43 : Rule :=
  ⟨"市、区人民政府及其有关部门", "市、区人民政府及其有关部门", "", "对困境未成年人实施分类保障，采取措施满足其生活、教育、安全、医疗康复、住房等方面的基本需要", .duty⟩
theorem rule_1885527c062b_43 (e : Evidence) :
    review check_1885527c062b_43 e = outcome check_1885527c062b_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_43.context = .yes ∧ e.party check_1885527c062b_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_43.action = .yes ∧ qualification check_1885527c062b_43 e = .yes :=
  review_iff check_1885527c062b_43 e
example : tests check_1885527c062b_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十八条（节选）　建立专职消防队的单位应当保障专职消防队的业务经费和队员的社会保险、福利待遇。
明示主体的整句履行义务
-/
def check_e9ae54ac125c_68 : Rule :=
  ⟨"建立专职消防队的单位", "建立专职消防队的单位", "", "保障专职消防队的业务经费和队员的社会保险、福利待遇", .duty⟩
theorem rule_e9ae54ac125c_68 (e : Evidence) :
    review check_e9ae54ac125c_68 e = outcome check_e9ae54ac125c_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_68.context = .yes ∧ e.party check_e9ae54ac125c_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_68.action = .yes ∧ qualification check_e9ae54ac125c_68 e = .yes :=
  review_iff check_e9ae54ac125c_68 e
example : tests check_e9ae54ac125c_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十九条（节选）　市、区人民政府应当落实消防工作责任制，对本级人民政府有关部门履行消防安全职责的情况进行监督检查。
明示主体的整句履行义务
-/
def check_e9ae54ac125c_79 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "落实消防工作责任制，对本级人民政府有关部门履行消防安全职责的情况进行监督检查", .duty⟩
theorem rule_e9ae54ac125c_79 (e : Evidence) :
    review check_e9ae54ac125c_79 e = outcome check_e9ae54ac125c_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_79.context = .yes ∧ e.party check_e9ae54ac125c_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_79.action = .yes ∧ qualification check_e9ae54ac125c_79 e = .yes :=
  review_iff check_e9ae54ac125c_79 e
example : tests check_e9ae54ac125c_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十四条（节选）　人民法院、人民检察院、公安机关应当依法惩治知识产权犯罪，加大对链条式、产业化知识产权犯罪的惩治力度。
明示主体的整句履行义务
-/
def check_37cf4ece56e5_24 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "依法惩治知识产权犯罪，加大对链条式、产业化知识产权犯罪的惩治力度", .duty⟩
theorem rule_37cf4ece56e5_24 (e : Evidence) :
    review check_37cf4ece56e5_24 e = outcome check_37cf4ece56e5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_37cf4ece56e5_24.context = .yes ∧ e.party check_37cf4ece56e5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37cf4ece56e5_24.action = .yes ∧ qualification check_37cf4ece56e5_24 e = .yes :=
  review_iff check_37cf4ece56e5_24 e
example : tests check_37cf4ece56e5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第九条（节选）　各级各类学校应当将医疗急救知识和技能培训作为地方课程专题教育内容，在专业组织的指导下，开展适合学校实际和学生特点的针对性培训，提高学生的安全意识和自救、互救能力。
明示主体的整句履行义务
-/
def check_07bdbb0617bb_9 : Rule :=
  ⟨"各级各类学校", "各级各类学校", "", "将医疗急救知识和技能培训作为地方课程专题教育内容，在专业组织的指导下，开展适合学校实际和学生特点的针对性培训，提高学生的安全意识和自救、互救能力", .duty⟩
theorem rule_07bdbb0617bb_9 (e : Evidence) :
    review check_07bdbb0617bb_9 e = outcome check_07bdbb0617bb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_07bdbb0617bb_9.context = .yes ∧ e.party check_07bdbb0617bb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07bdbb0617bb_9.action = .yes ∧ qualification check_07bdbb0617bb_9 e = .yes :=
  review_iff check_07bdbb0617bb_9 e
example : tests check_07bdbb0617bb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第二十五条（节选）　道路、交通设施的管理部门应当根据通行需要，会同公安机关交通管理部门，及时增设、调换、更新非机动车限速、禁行等交通标志、标线。
明示主体的整句履行义务
-/
def check_3b6d4c5db074_25 : Rule :=
  ⟨"道路、交通设施的管理部门", "道路、交通设施的管理部门", "", "根据通行需要，会同公安机关交通管理部门，及时增设、调换、更新非机动车限速、禁行等交通标志、标线", .duty⟩
theorem rule_3b6d4c5db074_25 (e : Evidence) :
    review check_3b6d4c5db074_25 e = outcome check_3b6d4c5db074_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b6d4c5db074_25.context = .yes ∧ e.party check_3b6d4c5db074_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b6d4c5db074_25.action = .yes ∧ qualification check_3b6d4c5db074_25 e = .yes :=
  review_iff check_3b6d4c5db074_25 e
example : tests check_3b6d4c5db074_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
