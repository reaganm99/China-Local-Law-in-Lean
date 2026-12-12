import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第五条（节选）　市、县（区）人民政府应当建立停车场管理协调机制，研究解决停车场规划、建设、经营、使用以及相关管理活动中的重大问题，督促指导有关部门做好相关工作。
并列三项任务
-/
def check_3a606ca755fe_5 : Rule := ⟨"市、县（区）人民政府", "建立停车场管理协调机制", "研究解决停车场规划、建设、经营、使用以及相关管理活动中的重大问题", ["督促指导有关部门做好相关工作"]⟩
theorem rule_3a606ca755fe_5 (x : Record) :
    review check_3a606ca755fe_5 x = .missing ↔ gap check_3a606ca755fe_5 x :=
  missing_iff check_3a606ca755fe_5 x
example : tests check_3a606ca755fe_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第七条（节选）　市、县（区）人民政府应当加大公益性停车场建设的投入，并引导多元化投资，推广政府和社会资本合作模式建设公共停车场。
并列三项任务
-/
def check_3a606ca755fe_7 : Rule := ⟨"市、县（区）人民政府", "加大公益性停车场建设的投入", "并引导多元化投资", ["推广政府和社会资本合作模式建设公共停车场"]⟩
theorem rule_3a606ca755fe_7 (x : Record) :
    review check_3a606ca755fe_7 x = .missing ↔ gap check_3a606ca755fe_7 x :=
  missing_iff check_3a606ca755fe_7 x
example : tests check_3a606ca755fe_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第八条（节选）　市、县级人民政府及其有关部门应当建立健全投诉举报制度，公布联系方式。
并列两项任务
-/
def check_81b68c1c9d14_8 : Rule := ⟨"市、县级人民政府及其有关部门", "建立健全投诉举报制度", "公布联系方式", []⟩
theorem rule_81b68c1c9d14_8 (x : Record) :
    review check_81b68c1c9d14_8 x = .missing ↔ gap check_81b68c1c9d14_8 x :=
  missing_iff check_81b68c1c9d14_8 x
example : tests check_81b68c1c9d14_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十三条（节选）　市、县级人民政府应当组织生态环境等主管部门开展入河排污口的全面排查、监测、溯源，建立涉水单位名录和入河排污口清单，落实监管责任，实施分类整治和规范化建设，推动排污口排放污染物减量。
并列五项任务
-/
def check_81b68c1c9d14_13 : Rule := ⟨"市、县级人民政府", "组织生态环境等主管部门开展入河排污口的全面排查、监测、溯源", "建立涉水单位名录和入河排污口清单", ["落实监管责任", "实施分类整治和规范化建设", "推动排污口排放污染物减量"]⟩
theorem rule_81b68c1c9d14_13 (x : Record) :
    review check_81b68c1c9d14_13 x = .missing ↔ gap check_81b68c1c9d14_13 x :=
  missing_iff check_81b68c1c9d14_13 x
example : tests check_81b68c1c9d14_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第四条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，明确养犬管理专门机构，建立协调工作机制、执法联动机制和快速反应机制，组织实施养犬管理工作，落实本级养犬管理必要的人员、经费、场所、装备设施等工作保障。
并列五项任务
-/
def check_f0827efcffa1_4 : Rule := ⟨"市、县（区）人民政府", "加强对养犬管理工作的领导", "明确养犬管理专门机构", ["建立协调工作机制、执法联动机制和快速反应机制", "组织实施养犬管理工作", "落实本级养犬管理必要的人员、经费、场所、装备设施等工作保障"]⟩
theorem rule_f0827efcffa1_4 (x : Record) :
    review check_f0827efcffa1_4 x = .missing ↔ gap check_f0827efcffa1_4 x :=
  missing_iff check_f0827efcffa1_4 x
example : tests check_f0827efcffa1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十六条（节选）　市、县（区）人民政府应当加强大气污染防治，构建联防联控机制，落实污染物排放总量、浓度管控制度。
并列三项任务
-/
def check_c2c9a1e27bee_16 : Rule := ⟨"市、县（区）人民政府", "加强大气污染防治", "构建联防联控机制", ["落实污染物排放总量、浓度管控制度"]⟩
theorem rule_c2c9a1e27bee_16 (x : Record) :
    review check_c2c9a1e27bee_16 x = .missing ↔ gap check_c2c9a1e27bee_16 x :=
  missing_iff check_c2c9a1e27bee_16 x
example : tests check_c2c9a1e27bee_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十二条（节选）　市、县（区）人民政府应当统筹城乡建设管理，实施净化、绿化、亮化、美化工程，提升城市品位。
并列三项任务
-/
def check_c2c9a1e27bee_22 : Rule := ⟨"市、县（区）人民政府", "统筹城乡建设管理", "实施净化、绿化、亮化、美化工程", ["提升城市品位"]⟩
theorem rule_c2c9a1e27bee_22 (x : Record) :
    review check_c2c9a1e27bee_22 x = .missing ↔ gap check_c2c9a1e27bee_22 x :=
  missing_iff check_c2c9a1e27bee_22 x
example : tests check_c2c9a1e27bee_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十六条（节选）　市、县（区）人民政府应当完善公共文化服务体系，推进文化设施、文旅项目建设，创新打造城市书房、文化驿站等新型文化业态，引导在城市绿地、文化广场、郊野公园等公共活动空间开展文化体育旅游活动，推动公共文化设施的合理布局和宜游化应用。
并列五项任务
-/
def check_c2c9a1e27bee_26 : Rule := ⟨"市、县（区）人民政府", "完善公共文化服务体系", "推进文化设施、文旅项目建设", ["创新打造城市书房、文化驿站等新型文化业态", "引导在城市绿地、文化广场、郊野公园等公共活动空间开展文化体育旅游活动", "推动公共文化设施的合理布局和宜游化应用"]⟩
theorem rule_c2c9a1e27bee_26 (x : Record) :
    review check_c2c9a1e27bee_26 x = .missing ↔ gap check_c2c9a1e27bee_26 x :=
  missing_iff check_c2c9a1e27bee_26 x
example : tests check_c2c9a1e27bee_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十条（节选）　市、县（区）人民政府应当完善智慧旅游公共服务体系，建设国际化旅游综合服务平台，提升旅游行业公共服务能力。
并列三项任务
-/
def check_c2c9a1e27bee_30 : Rule := ⟨"市、县（区）人民政府", "完善智慧旅游公共服务体系", "建设国际化旅游综合服务平台", ["提升旅游行业公共服务能力"]⟩
theorem rule_c2c9a1e27bee_30 (x : Record) :
    review check_c2c9a1e27bee_30 x = .missing ↔ gap check_c2c9a1e27bee_30 x :=
  missing_iff check_c2c9a1e27bee_30 x
example : tests check_c2c9a1e27bee_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强韧性城市建设，提升城市风险防控能力，建立并完善多灾种综合监测预报预警系统，提高重要基础设施和基本公共服务设施的灾害设防水平。
并列四项任务
-/
def check_c2c9a1e27bee_32 : Rule := ⟨"市、县（区）人民政府", "加强韧性城市建设", "提升城市风险防控能力", ["建立并完善多灾种综合监测预报预警系统", "提高重要基础设施和基本公共服务设施的灾害设防水平"]⟩
theorem rule_c2c9a1e27bee_32 (x : Record) :
    review check_c2c9a1e27bee_32 x = .missing ↔ gap check_c2c9a1e27bee_32 x :=
  missing_iff check_c2c9a1e27bee_32 x
example : tests check_c2c9a1e27bee_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十六条（节选）　旅游经营者、旅游从业人员应当宣传文明旅游行为规范，引导旅游者文明旅游、安全旅游。
并列两项任务
-/
def check_c2c9a1e27bee_36 : Rule := ⟨"旅游经营者、旅游从业人员", "宣传文明旅游行为规范", "引导旅游者文明旅游、安全旅游", []⟩
theorem rule_c2c9a1e27bee_36 (x : Record) :
    review check_c2c9a1e27bee_36 x = .missing ↔ gap check_c2c9a1e27bee_36 x :=
  missing_iff check_c2c9a1e27bee_36 x
example : tests check_c2c9a1e27bee_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十一条（节选）　市、县（区）人民政府应当设立国际一流旅游城市建设工作专项资金，鼓励全市各类金融机构依法创新金融产品，吸引各类社会资金加大投入，促进旅游事业投资主体多元化。
并列四项任务
-/
def check_c2c9a1e27bee_51 : Rule := ⟨"市、县（区）人民政府", "设立国际一流旅游城市建设工作专项资金", "鼓励全市各类金融机构依法创新金融产品", ["吸引各类社会资金加大投入", "促进旅游事业投资主体多元化"]⟩
theorem rule_c2c9a1e27bee_51 (x : Record) :
    review check_c2c9a1e27bee_51 x = .missing ↔ gap check_c2c9a1e27bee_51 x :=
  missing_iff check_c2c9a1e27bee_51 x
example : tests check_c2c9a1e27bee_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第十四条（节选）　区人民政府应当加强对历史风貌区和历史街巷的保护整治，保护历史风貌区和历史街巷的传统风貌、空间尺度、街巷走向和特色铺地。
并列两项任务
-/
def check_0dc296fb761a_14 : Rule := ⟨"区人民政府", "加强对历史风貌区和历史街巷的保护整治", "保护历史风貌区和历史街巷的传统风貌、空间尺度、街巷走向和特色铺地", []⟩
theorem rule_0dc296fb761a_14 (x : Record) :
    review check_0dc296fb761a_14 x = .missing ↔ gap check_0dc296fb761a_14 x :=
  missing_iff check_0dc296fb761a_14 x
example : tests check_0dc296fb761a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第四条（节选）　市、县区人民政府应当建立健全多元化、多渠道的海绵城市建设投融资机制，鼓励引导社会资本参与海绵城市投资建设和运营管理。
并列两项任务
-/
def check_0b9e448314bf_4 : Rule := ⟨"市、县区人民政府", "建立健全多元化、多渠道的海绵城市建设投融资机制", "鼓励引导社会资本参与海绵城市投资建设和运营管理", []⟩
theorem rule_0b9e448314bf_4 (x : Record) :
    review check_0b9e448314bf_4 x = .missing ↔ gap check_0b9e448314bf_4 x :=
  missing_iff check_0b9e448314bf_4 x
example : tests check_0b9e448314bf_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第六条（节选）　市、县区人民政府应当加强海绵城市人才队伍建设，鼓励、支持海绵城市科学技术研究，推广应用新技术、新工艺、新设备和新材料，发挥科学技术在海绵城市建设管理中的支撑作用。
并列四项任务
-/
def check_0b9e448314bf_6 : Rule := ⟨"市、县区人民政府", "加强海绵城市人才队伍建设", "鼓励、支持海绵城市科学技术研究", ["推广应用新技术、新工艺、新设备和新材料", "发挥科学技术在海绵城市建设管理中的支撑作用"]⟩
theorem rule_0b9e448314bf_6 (x : Record) :
    review check_0b9e448314bf_6 x = .missing ↔ gap check_0b9e448314bf_6 x :=
  missing_iff check_0b9e448314bf_6 x
example : tests check_0b9e448314bf_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第六条（节选）　市、县（区）人民政府应当加强对物业管理工作的领导，建立由街道办事处、乡（镇）人民政府和住建、城管执法、公安、民政等主管部门以及有关单位参加的物业管理联席会议制度，明确各级政府和有关部门、单位职责，建立协调联动机制，研究、解决辖区内物业管理重大问题。
并列五项任务
-/
def check_a896823fe225_6 : Rule := ⟨"市、县（区）人民政府", "加强对物业管理工作的领导", "建立由街道办事处、乡（镇）人民政府和住建、城管执法、公安、民政等主管部门以及有关单位参加的物业管理联席会议制度", ["明确各级政府和有关部门、单位职责", "建立协调联动机制", "研究、解决辖区内物业管理重大问题"]⟩
theorem rule_a896823fe225_6 (x : Record) :
    review check_a896823fe225_6 x = .missing ↔ gap check_a896823fe225_6 x :=
  missing_iff check_a896823fe225_6 x
example : tests check_a896823fe225_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三条（节选）　市、县（区）人民政府应当加强对电力设施保护工作的领导，建立完善综合协调和联合执法机制，构建政府统一领导、企业依法保护、群众积极参与、全社会大力支持的工作格局。
并列三项任务
-/
def check_c52397c7c526_3 : Rule := ⟨"市、县（区）人民政府", "加强对电力设施保护工作的领导", "建立完善综合协调和联合执法机制", ["构建政府统一领导、企业依法保护、群众积极参与、全社会大力支持的工作格局"]⟩
theorem rule_c52397c7c526_3 (x : Record) :
    review check_c52397c7c526_3 x = .missing ↔ gap check_c52397c7c526_3 x :=
  missing_iff check_c52397c7c526_3 x
example : tests check_c52397c7c526_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第四条（节选）　市、县（区）人民政府应当设立专项资金，鼓励和扶持酿酒葡萄基地建设、酿酒葡萄适栽品种研发、项目建设和升级改造、技术引进与创新、产区品牌建设和葡萄酒专业技术人才培养等工作。
并列两项任务
-/
def check_f0eaa9326ff2_4 : Rule := ⟨"市、县（区）人民政府", "设立专项资金", "鼓励和扶持酿酒葡萄基地建设、酿酒葡萄适栽品种研发、项目建设和升级改造、技术引进与创新、产区品牌建设和葡萄酒专业技术人才培养等工作", []⟩
theorem rule_f0eaa9326ff2_4 (x : Record) :
    review check_f0eaa9326ff2_4 x = .missing ↔ gap check_f0eaa9326ff2_4 x :=
  missing_iff check_f0eaa9326ff2_4 x
example : tests check_f0eaa9326ff2_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第九条（节选）　市、县（区）人民政府应当完善产区的道路、水利、电力等基础设施，推进葡萄酒产业聚集区、葡萄酒小产区、葡萄酒小镇和葡萄酒酒庄等相关产业建设。
并列两项任务
-/
def check_f0eaa9326ff2_9 : Rule := ⟨"市、县（区）人民政府", "完善产区的道路、水利、电力等基础设施", "推进葡萄酒产业聚集区、葡萄酒小产区、葡萄酒小镇和葡萄酒酒庄等相关产业建设", []⟩
theorem rule_f0eaa9326ff2_9 (x : Record) :
    review check_f0eaa9326ff2_9 x = .missing ↔ gap check_f0eaa9326ff2_9 x :=
  missing_iff check_f0eaa9326ff2_9 x
example : tests check_f0eaa9326ff2_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第六条（节选）　县级人民政府市容和环境卫生主管部门应当组织对本行政区域内的餐厨废弃物进行收集、运输、处置，加强监督管理，查处餐厨废弃物投放、收集、运输、处置中的违法行为。
并列三项任务
-/
def check_20ee58507ca0_6 : Rule := ⟨"县级人民政府市容和环境卫生主管部门", "组织对本行政区域内的餐厨废弃物进行收集、运输、处置", "加强监督管理", ["查处餐厨废弃物投放、收集、运输、处置中的违法行为"]⟩
theorem rule_20ee58507ca0_6 (x : Record) :
    review check_20ee58507ca0_6 x = .missing ↔ gap check_20ee58507ca0_6 x :=
  missing_iff check_20ee58507ca0_6 x
example : tests check_20ee58507ca0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第九条（节选）　市、县级人民政府应当组织开展多种形式的饮用水水源地保护宣传教育活动，鼓励和支持基层群众性自治组织、社会组织、志愿者开展饮用水水源地保护的相关工作，提高公众参与饮用水水源地保护的意识和能力；
并列三项任务
-/
def check_52659eff2075_9 : Rule := ⟨"市、县级人民政府", "组织开展多种形式的饮用水水源地保护宣传教育活动", "鼓励和支持基层群众性自治组织、社会组织、志愿者开展饮用水水源地保护的相关工作", ["提高公众参与饮用水水源地保护的意识和能力"]⟩
theorem rule_52659eff2075_9 (x : Record) :
    review check_52659eff2075_9 x = .missing ↔ gap check_52659eff2075_9 x :=
  missing_iff check_52659eff2075_9 x
example : tests check_52659eff2075_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第十一条（节选）　财政主管部门应当提高资金使用效率，加大饮用水水源地生态保护补偿资金等经费的转移支付力度。
并列两项任务
-/
def check_52659eff2075_11 : Rule := ⟨"财政主管部门", "提高资金使用效率", "加大饮用水水源地生态保护补偿资金等经费的转移支付力度", []⟩
theorem rule_52659eff2075_11 (x : Record) :
    review check_52659eff2075_11 x = .missing ↔ gap check_52659eff2075_11 x :=
  missing_iff check_52659eff2075_11 x
example : tests check_52659eff2075_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
