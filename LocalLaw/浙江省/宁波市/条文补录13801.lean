import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第四条（节选）　高新区应当以科技创新为基础，建设成为科技创新示范、科技成果孵化和辐射、人才集聚和培育的基地，实现高新技术成果的商品化、产业化和国际化。
适用语境与履行义务
-/
def check_97021d2cfcef_4 : Rule :=
  ⟨"高新区", "高新区", "", "以科技创新为基础，建设成为科技创新示范、科技成果孵化和辐射、人才集聚和培育的基地，实现高新技术成果的商品化、产业化和国际化", .duty⟩
theorem rule_97021d2cfcef_4 (e : Evidence) :
    review check_97021d2cfcef_4 e = outcome check_97021d2cfcef_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_97021d2cfcef_4.context = .yes ∧ e.party check_97021d2cfcef_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97021d2cfcef_4.action = .yes ∧ qualification check_97021d2cfcef_4 e = .yes :=
  review_iff check_97021d2cfcef_4 e
example : tests check_97021d2cfcef_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十一条（节选）　政务信息资源的开发利用应当按照统筹规划、统一标准、共享和保护相协调的要求，实现资源共享。
适用语境与履行义务
-/
def check_ee8ab006d478_21 : Rule :=
  ⟨"政务信息资源的开发利用", "政务信息资源的开发利用", "", "按照统筹规划、统一标准、共享和保护相协调的要求，实现资源共享", .duty⟩
theorem rule_ee8ab006d478_21 (e : Evidence) :
    review check_ee8ab006d478_21 e = outcome check_ee8ab006d478_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8ab006d478_21.context = .yes ∧ e.party check_ee8ab006d478_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8ab006d478_21.action = .yes ∧ qualification check_ee8ab006d478_21 e = .yes :=
  review_iff check_ee8ab006d478_21 e
example : tests check_ee8ab006d478_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第二十五条（节选）　经营性公共停车场的收费，应当区分不同情况，分别实行政府定价、政府指导价和市场调节价的定价形式。
适用语境与履行义务
-/
def check_26dac7a75827_25 : Rule :=
  ⟨"经营性公共停车场的收费", "经营性公共停车场的收费", "", "区分不同情况，分别实行政府定价、政府指导价和市场调节价的定价形式", .duty⟩
theorem rule_26dac7a75827_25 (e : Evidence) :
    review check_26dac7a75827_25 e = outcome check_26dac7a75827_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_26dac7a75827_25.context = .yes ∧ e.party check_26dac7a75827_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26dac7a75827_25.action = .yes ∧ qualification check_26dac7a75827_25 e = .yes :=
  review_iff check_26dac7a75827_25 e
example : tests check_26dac7a75827_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第十条（节选）　政府设立的公共图书馆应当在第一款规定的场所和单位设立自助图书借阅设施、图书借还服务点或者开展流动图书服务。
适用语境与履行义务
-/
def check_5d7c07634606_10 : Rule :=
  ⟨"政府设立的公共图书馆", "政府设立的公共图书馆", "", "在第一款规定的场所和单位设立自助图书借阅设施、图书借还服务点或者开展流动图书服务", .duty⟩
theorem rule_5d7c07634606_10 (e : Evidence) :
    review check_5d7c07634606_10 e = outcome check_5d7c07634606_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7c07634606_10.context = .yes ∧ e.party check_5d7c07634606_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7c07634606_10.action = .yes ∧ qualification check_5d7c07634606_10 e = .yes :=
  review_iff check_5d7c07634606_10 e
example : tests check_5d7c07634606_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十五条（节选）　实体书店可以开设集阅读、学习、展示、交流于一体的公共阅读区域，通过举办读书讲座（沙龙）、组织演讲朗读、提供阅读指导、推荐优秀读物、培训阅读服务志愿者、设置流动书摊等途径，开展阅读服务活动。
适用语境与选择办理
-/
def check_5d7c07634606_25 : Rule :=
  ⟨"实体书店", "实体书店", "", "开设集阅读、学习、展示、交流于一体的公共阅读区域，通过举办读书讲座（沙龙）、组织演讲朗读、提供阅读指导、推荐优秀读物、培训阅读服务志愿者、设置流动书摊等途径，开展阅读服务活动", .choice⟩
theorem rule_5d7c07634606_25 (e : Evidence) :
    review check_5d7c07634606_25 e = outcome check_5d7c07634606_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7c07634606_25.context = .yes ∧ e.party check_5d7c07634606_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7c07634606_25.action = .yes ∧ qualification check_5d7c07634606_25 e = .yes :=
  review_iff check_5d7c07634606_25 e
example : tests check_5d7c07634606_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五条（节选）　编制和实施国土空间规划，应当坚持以人为本，树立山水林田湖草生命共同体理念，遵循生态优先，绿色、可持续发展的原则，科学有序统筹安排生态、农业、城镇等功能空间，加强陆海统筹，协调地上地下空间，优化国土空间结构和布局，提升国土空间保护、开发、利用的质量和效率。
适用语境与履行义务
-/
def check_b3a1bd18e58b_5 : Rule :=
  ⟨"编制和实施国土空间规划", "编制和实施国土空间规划", "", "坚持以人为本，树立山水林田湖草生命共同体理念，遵循生态优先，绿色、可持续发展的原则，科学有序统筹安排生态、农业、城镇等功能空间，加强陆海统筹，协调地上地下空间，优化国土空间结构和布局，提升国土空间保护、开发、利用的质量和效率", .duty⟩
theorem rule_b3a1bd18e58b_5 (e : Evidence) :
    review check_b3a1bd18e58b_5 e = outcome check_b3a1bd18e58b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3a1bd18e58b_5.context = .yes ∧ e.party check_b3a1bd18e58b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3a1bd18e58b_5.action = .yes ∧ qualification check_b3a1bd18e58b_5 e = .yes :=
  review_iff check_b3a1bd18e58b_5 e
example : tests check_b3a1bd18e58b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十九条（节选）　乡镇卫生院、街道社区卫生服务中心和相关专业公共卫生机构应当按照规范做好六周岁以下儿童健康建档、儿童发育监测与筛查、发育偏离儿童干预或者转诊、口腔保健、眼保健、儿童残疾防治等儿童健康服务。
适用语境与履行义务
-/
def check_13ec7d6d111d_19 : Rule :=
  ⟨"乡镇卫生院、街道社区卫生服务中心和相关专业公共卫生机构", "乡镇卫生院、街道社区卫生服务中心和相关专业公共卫生机构", "", "按照规范做好六周岁以下儿童健康建档、儿童发育监测与筛查、发育偏离儿童干预或者转诊、口腔保健、眼保健、儿童残疾防治等儿童健康服务", .duty⟩
theorem rule_13ec7d6d111d_19 (e : Evidence) :
    review check_13ec7d6d111d_19 e = outcome check_13ec7d6d111d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_19.context = .yes ∧ e.party check_13ec7d6d111d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_19.action = .yes ∧ qualification check_13ec7d6d111d_19 e = .yes :=
  review_iff check_13ec7d6d111d_19 e
example : tests check_13ec7d6d111d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十一条（节选）　市和县（市、区）环境保护主管部门和其他负有大气环境保护监督管理职责的部门，应当将企业事业单位和其他生产经营者的大气环境违法信息录入企业信用信息公示系统，定期向社会公布违法者名单。
适用语境与履行义务
-/
def check_32273f68a95a_21 : Rule :=
  ⟨"市和县（市、区）环境保护主管部门和其他负有大气环境保护监督管理职责的部门", "市和县（市、区）环境保护主管部门和其他负有大气环境保护监督管理职责的部门", "", "将企业事业单位和其他生产经营者的大气环境违法信息录入企业信用信息公示系统，定期向社会公布违法者名单", .duty⟩
theorem rule_32273f68a95a_21 (e : Evidence) :
    review check_32273f68a95a_21 e = outcome check_32273f68a95a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_32273f68a95a_21.context = .yes ∧ e.party check_32273f68a95a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32273f68a95a_21.action = .yes ∧ qualification check_32273f68a95a_21 e = .yes :=
  review_iff check_32273f68a95a_21 e
example : tests check_32273f68a95a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四十条（节选）　因保护需要，城市桥涵安全保护区划定前合法修建的建（构）物的拆除、迁移或者相关行政许可的撤回，应当依法给予补偿。
限定方式与履行义务
-/
def check_d9814042bbfa_40 : Rule :=
  ⟨"因保护需要，城市桥涵安全保护区划定前合法修建的建（构）物的拆除、迁移或者相关行政许可的撤回", "因保护需要，城市桥涵安全保护区划定前合法修建的建（构）物的拆除、迁移或者相关行政许可的撤回", "依法", "给予补偿", .duty⟩
theorem rule_d9814042bbfa_40 (e : Evidence) :
    review check_d9814042bbfa_40 e = outcome check_d9814042bbfa_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9814042bbfa_40.context = .yes ∧ e.party check_d9814042bbfa_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9814042bbfa_40.action = .yes ∧ qualification check_d9814042bbfa_40 e = .yes :=
  review_iff check_d9814042bbfa_40 e
example : tests check_d9814042bbfa_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十五条（节选）　国家机关、基层自治组织、企业事业单位和社会组织应当根据本条例和相关法律法规的规定，制定和实施文明行为规范引导措施与行业文明行为标准，并将文明行为培训纳入本单位入职培训、岗位培训内容。
适用语境与履行义务
-/
def check_c76c2ac3b521_25 : Rule :=
  ⟨"国家机关、基层自治组织、企业事业单位和社会组织", "国家机关、基层自治组织、企业事业单位和社会组织", "", "根据本条例和相关法律法规的规定，制定和实施文明行为规范引导措施与行业文明行为标准，并将文明行为培训纳入本单位入职培训、岗位培训内容", .duty⟩
theorem rule_c76c2ac3b521_25 (e : Evidence) :
    review check_c76c2ac3b521_25 e = outcome check_c76c2ac3b521_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c76c2ac3b521_25.context = .yes ∧ e.party check_c76c2ac3b521_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c76c2ac3b521_25.action = .yes ∧ qualification check_c76c2ac3b521_25 e = .yes :=
  review_iff check_c76c2ac3b521_25 e
example : tests check_c76c2ac3b521_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十五条（节选）　在法定节假日、重要庆典活动、开启或者停止运行生产装置期间等特殊时段，以及高温、台风等极端天气时，主要负责人和高级管理人员应当现场带班。
适用语境与履行义务
-/
def check_5502998de470_15 : Rule :=
  ⟨"在法定节假日、重要庆典活动、开启或者停止运行生产装置期间等特殊时段，以及高温、台风等极端天气时", "主要负责人和高级管理人员", "", "现场带班", .duty⟩
theorem rule_5502998de470_15 (e : Evidence) :
    review check_5502998de470_15 e = outcome check_5502998de470_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5502998de470_15.context = .yes ∧ e.party check_5502998de470_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5502998de470_15.action = .yes ∧ qualification check_5502998de470_15 e = .yes :=
  review_iff check_5502998de470_15 e
example : tests check_5502998de470_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十六条（节选）　工业园区、产业园区和商业综合体的管理服务单位应当依法设置安全生产管理机构或者配备安全生产管理人员。
适用语境与履行义务
-/
def check_5502998de470_16 : Rule :=
  ⟨"工业园区、产业园区和商业综合体的管理服务单位", "工业园区、产业园区和商业综合体的管理服务单位", "", "依法设置安全生产管理机构或者配备安全生产管理人员", .duty⟩
theorem rule_5502998de470_16 (e : Evidence) :
    review check_5502998de470_16 e = outcome check_5502998de470_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5502998de470_16.context = .yes ∧ e.party check_5502998de470_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5502998de470_16.action = .yes ∧ qualification check_5502998de470_16 e = .yes :=
  review_iff check_5502998de470_16 e
example : tests check_5502998de470_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十七条（节选）　在影视置景、道具制作和拍摄过程中，使用单位配备的安全生产管理人员，应当负责现场安全生产管理工作。
适用语境与履行义务
-/
def check_5502998de470_17 : Rule :=
  ⟨"在影视置景、道具制作和拍摄过程中，使用单位配备的安全生产管理人员", "在影视置景、道具制作和拍摄过程中，使用单位配备的安全生产管理人员", "", "负责现场安全生产管理工作", .duty⟩
theorem rule_5502998de470_17 (e : Evidence) :
    review check_5502998de470_17 e = outcome check_5502998de470_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5502998de470_17.context = .yes ∧ e.party check_5502998de470_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5502998de470_17.action = .yes ∧ qualification check_5502998de470_17 e = .yes :=
  review_iff check_5502998de470_17 e
example : tests check_5502998de470_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十一条（节选）　市、县（市）发展和改革部门应当会同市容环境卫生、自然资源和规划等部门，组织编制生活垃圾治理规划，并报本级人民政府批准。
适用语境与履行义务
-/
def check_1532cc55f251_11 : Rule :=
  ⟨"市、县（市）发展和改革部门", "市、县（市）发展和改革部门", "", "会同市容环境卫生、自然资源和规划等部门，组织编制生活垃圾治理规划，并报本级人民政府批准", .duty⟩
theorem rule_1532cc55f251_11 (e : Evidence) :
    review check_1532cc55f251_11 e = outcome check_1532cc55f251_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1532cc55f251_11.context = .yes ∧ e.party check_1532cc55f251_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1532cc55f251_11.action = .yes ∧ qualification check_1532cc55f251_11 e = .yes :=
  review_iff check_1532cc55f251_11 e
example : tests check_1532cc55f251_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十条（节选）　管理责任人应当按照规定的时间，将收集容器分类归集到垃圾房或者收集容器归集点，分类交付给收集、运输单位收集、运输。
适用语境与履行义务
-/
def check_1532cc55f251_20 : Rule :=
  ⟨"管理责任人", "管理责任人", "", "按照规定的时间，将收集容器分类归集到垃圾房或者收集容器归集点，分类交付给收集、运输单位收集、运输", .duty⟩
theorem rule_1532cc55f251_20 (e : Evidence) :
    review check_1532cc55f251_20 e = outcome check_1532cc55f251_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1532cc55f251_20.context = .yes ∧ e.party check_1532cc55f251_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1532cc55f251_20.action = .yes ∧ qualification check_1532cc55f251_20 e = .yes :=
  review_iff check_1532cc55f251_20 e
example : tests check_1532cc55f251_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十七条（节选）　市和区（县、市）人民政府应当根据传统产业升级需求，巩固提升传统优势制造产业，推动高端化、智能化、绿色化转型发展。
适用语境与履行义务
-/
def check_934c12544aa9_17 : Rule :=
  ⟨"市和区（县、市）人民政府", "市和区（县、市）人民政府", "", "根据传统产业升级需求，巩固提升传统优势制造产业，推动高端化、智能化、绿色化转型发展", .duty⟩
theorem rule_934c12544aa9_17 (e : Evidence) :
    review check_934c12544aa9_17 e = outcome check_934c12544aa9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_17.context = .yes ∧ e.party check_934c12544aa9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_17.action = .yes ∧ qualification check_934c12544aa9_17 e = .yes :=
  review_iff check_934c12544aa9_17 e
example : tests check_934c12544aa9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第十条（节选）　卫生行政部门应当为非精神科执业医师接受精神卫生知识教育创造条件，提高其促进精神健康和识别精神障碍的能力。
适用语境与履行义务
-/
def check_37398e1d1bef_10 : Rule :=
  ⟨"卫生行政部门", "卫生行政部门", "", "为非精神科执业医师接受精神卫生知识教育创造条件，提高其促进精神健康和识别精神障碍的能力", .duty⟩
theorem rule_37398e1d1bef_10 (e : Evidence) :
    review check_37398e1d1bef_10 e = outcome check_37398e1d1bef_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_10.context = .yes ∧ e.party check_37398e1d1bef_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_10.action = .yes ∧ qualification check_37398e1d1bef_10 e = .yes :=
  review_iff check_37398e1d1bef_10 e
example : tests check_37398e1d1bef_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十一条（节选）　住宅小区建设单位应当按照有关设计规范和建设工程停车配建指标规定配建非机动车停车设施。
适用语境与履行义务
-/
def check_019cb12078a6_21 : Rule :=
  ⟨"住宅小区建设单位", "住宅小区建设单位", "", "按照有关设计规范和建设工程停车配建指标规定配建非机动车停车设施", .duty⟩
theorem rule_019cb12078a6_21 (e : Evidence) :
    review check_019cb12078a6_21 e = outcome check_019cb12078a6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_019cb12078a6_21.context = .yes ∧ e.party check_019cb12078a6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_019cb12078a6_21.action = .yes ∧ qualification check_019cb12078a6_21 e = .yes :=
  review_iff check_019cb12078a6_21 e
example : tests check_019cb12078a6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第三十四条（节选）　加害人因违反人身安全保护令,被人民法院列入失信被执行人名单的,有关部门或者机构应当依法将其失信信息纳入公共信用信息系统,实施失信惩戒。
限定方式与履行义务
-/
def check_12ca3594e2e8_34 : Rule :=
  ⟨"加害人因违反人身安全保护令,被人民法院列入失信被执行人名单的,有关部门或者机构", "加害人因违反人身安全保护令,被人民法院列入失信被执行人名单的,有关部门或者机构", "依法", "将其失信信息纳入公共信用信息系统,实施失信惩戒", .duty⟩
theorem rule_12ca3594e2e8_34 (e : Evidence) :
    review check_12ca3594e2e8_34 e = outcome check_12ca3594e2e8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ca3594e2e8_34.context = .yes ∧ e.party check_12ca3594e2e8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ca3594e2e8_34.action = .yes ∧ qualification check_12ca3594e2e8_34 e = .yes :=
  review_iff check_12ca3594e2e8_34 e
example : tests check_12ca3594e2e8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十五条（节选）　新区可以在户籍、农村住房、创业、就业、购买公共服务等领域进行制度创新。
适用语境与选择办理
-/
def check_434b2668630b_25 : Rule :=
  ⟨"新区", "新区", "", "在户籍、农村住房、创业、就业、购买公共服务等领域进行制度创新", .choice⟩
theorem rule_434b2668630b_25 (e : Evidence) :
    review check_434b2668630b_25 e = outcome check_434b2668630b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_434b2668630b_25.context = .yes ∧ e.party check_434b2668630b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_434b2668630b_25.action = .yes ∧ qualification check_434b2668630b_25 e = .yes :=
  review_iff check_434b2668630b_25 e
example : tests check_434b2668630b_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
