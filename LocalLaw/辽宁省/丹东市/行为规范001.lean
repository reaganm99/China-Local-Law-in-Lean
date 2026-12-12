import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
-/
/- 原文节选　第二十条　市人民代表大会代表应当按时出席会议。 -/
def norm_62d3c5eccecc_20 : Norm := ⟨"市人民代表大会代表", "按时出席会议", .require⟩
theorem cases_62d3c5eccecc_20 : Cases norm_62d3c5eccecc_20 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_62d3c5eccecc_60 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_62d3c5eccecc_60 : Cases norm_62d3c5eccecc_60 .aligned .opposed := obligation _ _

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
-/
/- 原文节选　第五十条　法制工作委员会应当将地方性法规草案送相关领域的市人民代表大会代表、县（市）区人民代表大会常务委员会、有关部门、组织和专家征求意见。 -/
def norm_ceb1fe453721_50 : Norm := ⟨"法制工作委员会", "将地方性法规草案送相关领域的市人民代表大会代表、县（市）区人民代表大会常务委员会、有关部门、组织和专家征求意见", .require⟩
theorem cases_ceb1fe453721_50 : Cases norm_ceb1fe453721_50 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　常务委员会应当根据法律、行政法规、本省的地方性法规的制定、修改或者废止情况，以及地方性法规的实施情况，全国人民代表大会常务委员会、国务院、辽宁省人民代表大会常务委员会关于法规清理工作的要求等，及时对地方性法规进行清理。 -/
def norm_ceb1fe453721_76 : Norm := ⟨"常务委员会", "根据法律、行政法规、本省的地方性法规的制定、修改或者废止情况，以及地方性法规的实施情况，全国人民代表大会常务委员会、国务院、辽宁省人民代表大会常务委员会关于法规清理工作的要求等，及时对地方性法规进行清理", .require⟩
theorem cases_ceb1fe453721_76 : Cases norm_ceb1fe453721_76 .aligned .opposed := obligation _ _

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
-/
/- 原文节选　第二十四条　卫生健康部门应当加强基层医疗机构建设，完善基层医疗卫生服务网络，推动医疗卫生服务延伸至社区、家庭。 -/
def norm_76b65bc62918_24 : Norm := ⟨"卫生健康部门", "加强基层医疗机构建设，完善基层医疗卫生服务网络，推动医疗卫生服务延伸至社区、家庭", .require⟩
theorem cases_76b65bc62918_24 : Cases norm_76b65bc62918_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　设立养老机构应当符合国家规定的有关条件并依法办理登记备案。 -/
def norm_76b65bc62918_26 : Norm := ⟨"设立养老机构", "符合国家规定的有关条件并依法办理登记备案", .require⟩
theorem cases_76b65bc62918_26 : Cases norm_76b65bc62918_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当按照国家有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任制，完善安全保障措施，定期开展安全检查，及时消除安全隐患。 -/
def norm_76b65bc62918_30 : Norm := ⟨"养老机构", "按照国家有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任制，完善安全保障措施，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_76b65bc62918_30 : Cases norm_76b65bc62918_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，按照不同照料护理等级配备养老护理人员。 -/
def norm_76b65bc62918_31 : Norm := ⟨"养老机构", "配备与服务、运营相适应的管理人员和专业技术人员，按照不同照料护理等级配备养老护理人员", .require⟩
theorem cases_76b65bc62918_31 : Cases norm_76b65bc62918_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老机构应当在老年人入住前，对老年人进行能力评估并建立档案，根据评估结果确定照料护理等级。 -/
def norm_76b65bc62918_33 : Norm := ⟨"养老机构", "在老年人入住前，对老年人进行能力评估并建立档案，根据评估结果确定照料护理等级", .require⟩
theorem cases_76b65bc62918_33 : Cases norm_76b65bc62918_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老机构应当与收住的老年人或者其代理人订立养老服务合同，明确双方的权利和义务。 -/
def norm_76b65bc62918_34 : Norm := ⟨"养老机构", "与收住的老年人或者其代理人订立养老服务合同，明确双方的权利和义务", .require⟩
theorem cases_76b65bc62918_34 : Cases norm_76b65bc62918_34 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　养老服务机构应当定期组织从业人员开展职业道德教育和职业技能培训。 -/
def norm_76b65bc62918_58 : Norm := ⟨"养老服务机构", "定期组织从业人员开展职业道德教育和职业技能培训", .require⟩
theorem cases_76b65bc62918_58 : Cases norm_76b65bc62918_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市民政部门应当建立健全养老服务机构等级评定制度，定期对养老服务机构的设施设备、人员配备、管理水平、服务质量等进行评定。 -/
def norm_76b65bc62918_61 : Norm := ⟨"市民政部门", "建立健全养老服务机构等级评定制度，定期对养老服务机构的设施设备、人员配备、管理水平、服务质量等进行评定", .require⟩
theorem cases_76b65bc62918_61 : Cases norm_76b65bc62918_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　市人民政府应当加强养老服务标准建设，组织有关部门和单位实施养老服务国家标准、行业标准，根据需要制定养老服务地方标准。 -/
def norm_76b65bc62918_64 : Norm := ⟨"市人民政府", "加强养老服务标准建设，组织有关部门和单位实施养老服务国家标准、行业标准，根据需要制定养老服务地方标准", .require⟩
theorem cases_76b65bc62918_64 : Cases norm_76b65bc62918_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　养老服务行业协会应当组织建立健全行业自律规范，推动行业诚信体系建设和养老服务标准实施，提升养老服务质量。 -/
def norm_76b65bc62918_67 : Norm := ⟨"养老服务行业协会", "组织建立健全行业自律规范，推动行业诚信体系建设和养老服务标准实施，提升养老服务质量", .require⟩
theorem cases_76b65bc62918_67 : Cases norm_76b65bc62918_67 .aligned .opposed := obligation _ _

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
-/
/- 原文节选　第七条　县（市）区人民政府应当将农村垃圾处置设施、场所的建设用地、建设规划纳入土地使用规划、城乡建设规划。 -/
def norm_78f27b9850b9_7 : Norm := ⟨"县（市）区人民政府", "将农村垃圾处置设施、场所的建设用地、建设规划纳入土地使用规划、城乡建设规划", .require⟩
theorem cases_78f27b9850b9_7 : Cases norm_78f27b9850b9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　垃圾集中处理设施运营单位应当按照国家有关部门规定的技术标准处置垃圾，并采取有效措施，保护和改善设施周边的生态环境。 -/
def norm_78f27b9850b9_17 : Norm := ⟨"垃圾集中处理设施运营单位", "按照国家有关部门规定的技术标准处置垃圾，并采取有效措施，保护和改善设施周边的生态环境", .require⟩
theorem cases_78f27b9850b9_17 : Cases norm_78f27b9850b9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自拆除、迁移、改建、停用农村垃圾收集、转运、处置设施、场所或者擅自改变其用途。 -/
def norm_78f27b9850b9_18 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、改建、停用农村垃圾收集、转运、处置设施、场所或者擅自改变其用途", .forbid⟩
theorem cases_78f27b9850b9_18 : Cases norm_78f27b9850b9_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得擅自在本市行政区域内的乡镇、村（社区）倾倒、堆放、遗撒、焚烧垃圾。 -/
def norm_78f27b9850b9_19 : Norm := ⟨"任何单位和个人", "擅自在本市行政区域内的乡镇、村（社区）倾倒、堆放、遗撒、焚烧垃圾", .forbid⟩
theorem cases_78f27b9850b9_19 : Cases norm_78f27b9850b9_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　垃圾处理设施所在地县（市）区人民政府应当建立健全垃圾处理设施建设和运营监管制度，及时督促整改不符合规定的行为，确保达到无害化处理的要求，并向社会公开相关信息。 -/
def norm_78f27b9850b9_22 : Norm := ⟨"垃圾处理设施所在地县（市）区人民政府", "建立健全垃圾处理设施建设和运营监管制度，及时督促整改不符合规定的行为，确保达到无害化处理的要求，并向社会公开相关信息", .require⟩
theorem cases_78f27b9850b9_22 : Cases norm_78f27b9850b9_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当根据法律、法规和本条例的规定，制定农村垃圾管理实施细则并负责解释。 -/
def norm_78f27b9850b9_35 : Norm := ⟨"市人民政府", "根据法律、法规和本条例的规定，制定农村垃圾管理实施细则并负责解释", .require⟩
theorem cases_78f27b9850b9_35 : Cases norm_78f27b9850b9_35 .aligned .opposed := obligation _ _

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
-/
/- 原文节选　第八条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_afed4ad3c930_8 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_afed4ad3c930_8 : Cases norm_afed4ad3c930_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设单位应当根据控制性详细规划和规划条件的要求，委托具有相应资质的规划设计单位，编制建设项目修建性详细规划或者建设工程设计方案总平面图，报市、县（市）城乡规划主管部门审定。 -/
def norm_afed4ad3c930_24 : Norm := ⟨"建设单位", "根据控制性详细规划和规划条件的要求，委托具有相应资质的规划设计单位，编制建设项目修建性详细规划或者建设工程设计方案总平面图，报市、县（市）城乡规划主管部门审定", .require⟩
theorem cases_afed4ad3c930_24 : Cases norm_afed4ad3c930_24 .aligned .opposed := obligation _ _

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
-/
/- 原文节选　第六条　供热行政主管部门应当会同发展改革、城乡规划、生态环境等部门，根据城市总体规划，编制市、县供热专项规划，报本级人民政府批准后实施。 -/
def norm_428261599381_6 : Norm := ⟨"供热行政主管部门", "会同发展改革、城乡规划、生态环境等部门，根据城市总体规划，编制市、县供热专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_428261599381_6 : Cases norm_428261599381_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　供热行政主管部门应当根据供热专项规划，统筹安排热源建设和管网布局。 -/
def norm_428261599381_7 : Norm := ⟨"供热行政主管部门", "根据供热专项规划，统筹安排热源建设和管网布局", .require⟩
theorem cases_428261599381_7 : Cases norm_428261599381_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　供热行政主管部门应当建立供热工程档案管理制度。 -/
def norm_428261599381_12 : Norm := ⟨"供热行政主管部门", "建立供热工程档案管理制度", .require⟩
theorem cases_428261599381_12 : Cases norm_428261599381_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供热单位应当按照相应的技术标准和供热行政主管部门的要求，制定供热设施更新、改造和维修计划并组织实施，并在每年10月15日前完成年度检修工作，保证供热期内设施完好。 -/
def norm_428261599381_14 : Norm := ⟨"供热单位", "按照相应的技术标准和供热行政主管部门的要求，制定供热设施更新、改造和维修计划并组织实施，并在每年10月15日前完成年度检修工作，保证供热期内设施完好", .require⟩
theorem cases_428261599381_14 : Cases norm_428261599381_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热单位应当向用户提供质量合格的供热服务，做好热费收缴、咨询服务、设施运行管理等日常工作。 -/
def norm_428261599381_25 : Norm := ⟨"供热单位", "向用户提供质量合格的供热服务，做好热费收缴、咨询服务、设施运行管理等日常工作", .require⟩
theorem cases_428261599381_25 : Cases norm_428261599381_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　供热单位应当按照价格主管部门核定的供热价格和计缴费办法收取热费，并出具税务部门统一印制的专用票据。 -/
def norm_428261599381_34 : Norm := ⟨"供热单位", "按照价格主管部门核定的供热价格和计缴费办法收取热费，并出具税务部门统一印制的专用票据", .require⟩
theorem cases_428261599381_34 : Cases norm_428261599381_34 .aligned .opposed := obligation _ _

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
-/
/- 原文节选　第三十条　精神文明建设工作机构应当会同有关部门组织开展文明单位、文明村镇（社区）、文明校园、文明家庭和道德模范、“丹东好人”等先进典型评选表彰活动，建立健全表彰奖励制度，推动文明行为促进工作。 -/
def norm_2de90f02b8fc_30 : Norm := ⟨"精神文明建设工作机构", "会同有关部门组织开展文明单位、文明村镇（社区）、文明校园、文明家庭和道德模范、“丹东好人”等先进典型评选表彰活动，建立健全表彰奖励制度，推动文明行为促进工作", .require⟩
theorem cases_2de90f02b8fc_30 : Cases norm_2de90f02b8fc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公共场所经营管理单位应当设置文明引导标识，按照有关规定配备爱心座椅、轮椅、母婴室、无障碍卫生间等便民设施和必要的急救设备及药品。 -/
def norm_2de90f02b8fc_34 : Norm := ⟨"公共场所经营管理单位", "设置文明引导标识，按照有关规定配备爱心座椅、轮椅、母婴室、无障碍卫生间等便民设施和必要的急救设备及药品", .require⟩
theorem cases_2de90f02b8fc_34 : Cases norm_2de90f02b8fc_34 .aligned .opposed := obligation _ _

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
-/
/- 原文节选　第八条　住建部门应当依据国土空间总体规划和城市综合交通体系规划，组织编制停车设施专项规划，制定年度实施计划，建立评估反馈和跟踪监督机制。 -/
def norm_29cafb5215a4_8 : Norm := ⟨"住建部门", "依据国土空间总体规划和城市综合交通体系规划，组织编制停车设施专项规划，制定年度实施计划，建立评估反馈和跟踪监督机制", .require⟩
theorem cases_29cafb5215a4_8 : Cases norm_29cafb5215a4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然资源行政主管部门应当制定新建、改建、扩建公共建筑和居住小区等配建停车泊位的标准。 -/
def norm_29cafb5215a4_10 : Norm := ⟨"自然资源行政主管部门", "制定新建、改建、扩建公共建筑和居住小区等配建停车泊位的标准", .require⟩
theorem cases_29cafb5215a4_10 : Cases norm_29cafb5215a4_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，妨碍机动车停放和行人通行。 -/
def norm_29cafb5215a4_20 : Norm := ⟨"任何单位和个人", "擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，妨碍机动车停放和行人通行", .forbid⟩
theorem cases_29cafb5215a4_20 : Cases norm_29cafb5215a4_20 .opposed .aligned := prohibition _ _

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
-/
/- 原文节选　第九条　县级以上气象主管机构和其他相关单位应当采取多种形式向社会宣传气象灾害防御、气候资源保护开发利用法律法规，普及气象灾害防御知识，增强社会公众防御气象灾害和气候资源保护开发利用意识。 -/
def norm_a57559c58517_9 : Norm := ⟨"县级以上气象主管机构和其他相关单位", "采取多种形式向社会宣传气象灾害防御、气候资源保护开发利用法律法规，普及气象灾害防御知识，增强社会公众防御气象灾害和气候资源保护开发利用意识", .require⟩
theorem cases_a57559c58517_9 : Cases norm_a57559c58517_9 .aligned .opposed := obligation _ _

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
-/
/- 原文节选　第五条　各级人民政府应当将河道整治、运行、维修、养护、保洁等管理经费纳入财政预算。 -/
def norm_094012389146_5 : Norm := ⟨"各级人民政府", "将河道整治、运行、维修、养护、保洁等管理经费纳入财政预算", .require⟩
theorem cases_094012389146_5 : Cases norm_094012389146_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强河道管理宣传教育，引导公众自觉遵守河道管理有关法律法规。 -/
def norm_094012389146_7 : Norm := ⟨"各级人民政府", "加强河道管理宣传教育，引导公众自觉遵守河道管理有关法律法规", .require⟩
theorem cases_094012389146_7 : Cases norm_094012389146_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　区人民政府应当组织编制城市片区水系规划。 -/
def norm_094012389146_20 : Norm := ⟨"区人民政府", "组织编制城市片区水系规划", .require⟩
theorem cases_094012389146_20 : Cases norm_094012389146_20 .aligned .opposed := obligation _ _

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
-/
/- 原文节选　第二十三条　各相关主管部门应当加强统筹，深入开展红色文化理论研究。 -/
def norm_c4f8dae6f95c_23 : Norm := ⟨"各相关主管部门", "加强统筹，深入开展红色文化理论研究", .require⟩
theorem cases_c4f8dae6f95c_23 : Cases norm_c4f8dae6f95c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育主管部门应当推动红色文化进校园，将红色文化融入思想政治、文化知识、社会实践等教育教学内容。 -/
def norm_c4f8dae6f95c_27 : Norm := ⟨"教育主管部门", "推动红色文化进校园，将红色文化融入思想政治、文化知识、社会实践等教育教学内容", .require⟩
theorem cases_c4f8dae6f95c_27 : Cases norm_c4f8dae6f95c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文化和旅游主管部门应当指导开发红色旅游线路、经典景区，培育红色旅游品牌，研发红色文化创意产品，完善红色旅游服务，深化红色旅游区域合作。 -/
def norm_c4f8dae6f95c_28 : Norm := ⟨"文化和旅游主管部门", "指导开发红色旅游线路、经典景区，培育红色旅游品牌，研发红色文化创意产品，完善红色旅游服务，深化红色旅游区域合作", .require⟩
theorem cases_c4f8dae6f95c_28 : Cases norm_c4f8dae6f95c_28 .aligned .opposed := obligation _ _

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
-/
/- 原文节选　第六条　草莓行业协会应当加强行业自律，提升服务能力，引导草莓生产经营者依法生产经营，开展技术培训与交流、信息共享、品牌推介、行业诚信建设等活动，保护知识产权，维护品牌信誉，依法为草莓生产经营者提供服务。 -/
def norm_b7136f5f1f43_6 : Norm := ⟨"草莓行业协会", "加强行业自律，提升服务能力，引导草莓生产经营者依法生产经营，开展技术培训与交流、信息共享、品牌推介、行业诚信建设等活动，保护知识产权，维护品牌信誉，依法为草莓生产经营者提供服务", .require⟩
theorem cases_b7136f5f1f43_6 : Cases norm_b7136f5f1f43_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　草莓生产经营者应当依照法律、法规和有关安全标准从事草莓生产经营活动，并对其生产、加工、销售的草莓及其产品质量安全负责，诚信自律，接受社会监督，承担社会责任。 -/
def norm_b7136f5f1f43_7 : Norm := ⟨"草莓生产经营者", "依照法律、法规和有关安全标准从事草莓生产经营活动，并对其生产、加工、销售的草莓及其产品质量安全负责，诚信自律，接受社会监督，承担社会责任", .require⟩
theorem cases_b7136f5f1f43_7 : Cases norm_b7136f5f1f43_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织编制草莓产业发展规划，将草莓产业发展纳入国民经济和社会发展规划。 -/
def norm_b7136f5f1f43_8 : Norm := ⟨"市人民政府", "组织编制草莓产业发展规划，将草莓产业发展纳入国民经济和社会发展规划", .require⟩
theorem cases_b7136f5f1f43_8 : Cases norm_b7136f5f1f43_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市农业农村主管部门应当组织开展草莓产业标准化建设，会同有关部门依法建立和完善草莓种植、加工、储存、运输、销售等全产业链标准体系，促进草莓产业高质量发展。 -/
def norm_b7136f5f1f43_10 : Norm := ⟨"市农业农村主管部门", "组织开展草莓产业标准化建设，会同有关部门依法建立和完善草莓种植、加工、储存、运输、销售等全产业链标准体系，促进草莓产业高质量发展", .require⟩
theorem cases_b7136f5f1f43_10 : Cases norm_b7136f5f1f43_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　气象主管机构应当加强丹东草莓种植区气象监测，建立草莓种植气象数据库，与农业农村主管部门共享气象数据，为草莓种植提供气象支持。 -/
def norm_b7136f5f1f43_13 : Norm := ⟨"气象主管机构", "加强丹东草莓种植区气象监测，建立草莓种植气象数据库，与农业农村主管部门共享气象数据，为草莓种植提供气象支持", .require⟩
theorem cases_b7136f5f1f43_13 : Cases norm_b7136f5f1f43_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市农业农村主管部门应当加强对草莓种质资源的保护和利用，建立健全草莓优良种质资源档案和种质资源圃（库），完善草莓良种繁育体系。 -/
def norm_b7136f5f1f43_14 : Norm := ⟨"市农业农村主管部门", "加强对草莓种质资源的保护和利用，建立健全草莓优良种质资源档案和种质资源圃（库），完善草莓良种繁育体系", .require⟩
theorem cases_b7136f5f1f43_14 : Cases norm_b7136f5f1f43_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市农业农村主管部门应当加强草莓种苗繁育体系建设，制定适于本地区应用推广的草莓种苗脱毒和育苗技术规程，制定和推广丹东草莓种苗质量标准，鼓励优质商品化草莓种苗的繁育和应用，加强丹东草莓繁育生产技术推广。 -/
def norm_b7136f5f1f43_15 : Norm := ⟨"市农业农村主管部门", "加强草莓种苗繁育体系建设，制定适于本地区应用推广的草莓种苗脱毒和育苗技术规程，制定和推广丹东草莓种苗质量标准，鼓励优质商品化草莓种苗的繁育和应用，加强丹东草莓繁育生产技术推广", .require⟩
theorem cases_b7136f5f1f43_15 : Cases norm_b7136f5f1f43_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　商品化草莓种苗生产经营者应当依法取得种苗生产经营许可证，保证生产经营活动依法运行。 -/
def norm_b7136f5f1f43_17 : Norm := ⟨"商品化草莓种苗生产经营者", "依法取得种苗生产经营许可证，保证生产经营活动依法运行", .require⟩
theorem cases_b7136f5f1f43_17 : Cases norm_b7136f5f1f43_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当组织有关部门制定科学合理、可推广执行的草莓质量等级标准，推动形成以市场调节为基础、信息公开和标准引导为辅助的草莓分级定价机制。 -/
def norm_b7136f5f1f43_24 : Norm := ⟨"市人民政府", "组织有关部门制定科学合理、可推广执行的草莓质量等级标准，推动形成以市场调节为基础、信息公开和标准引导为辅助的草莓分级定价机制", .require⟩
theorem cases_b7136f5f1f43_24 : Cases norm_b7136f5f1f43_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市商务主管部门应当指导发展丹东草莓国内贸易和对外贸易，采取加强市场研究、提供信息和营销服务等措施，支持草莓生产经营者拓展国内国际市场。 -/
def norm_b7136f5f1f43_28 : Norm := ⟨"市商务主管部门", "指导发展丹东草莓国内贸易和对外贸易，采取加强市场研究、提供信息和营销服务等措施，支持草莓生产经营者拓展国内国际市场", .require⟩
theorem cases_b7136f5f1f43_28 : Cases norm_b7136f5f1f43_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府有关部门应当建立草莓及其产品质量安全全程追溯制度，各级人民政府有关部门按照规定将质量安全信息录入相关食品安全追溯管理信息平台。 -/
def norm_b7136f5f1f43_32 : Norm := ⟨"市人民政府有关部门", "建立草莓及其产品质量安全全程追溯制度，各级人民政府有关部门按照规定将质量安全信息录入相关食品安全追溯管理信息平台", .require⟩
theorem cases_b7136f5f1f43_32 : Cases norm_b7136f5f1f43_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当建立健全丹东草莓品牌运行管理制度，加强地理标志证明商标、地理标志保护产品的保护，增强丹东草莓品牌市场竞争力。 -/
def norm_b7136f5f1f43_35 : Norm := ⟨"市人民政府", "建立健全丹东草莓品牌运行管理制度，加强地理标志证明商标、地理标志保护产品的保护，增强丹东草莓品牌市场竞争力", .require⟩
theorem cases_b7136f5f1f43_35 : Cases norm_b7136f5f1f43_35 .aligned .opposed := obligation _ _

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
-/
/- 原文节选　第五条　丹东市人民政府应当加强对自然保护区工作的领导。 -/
def norm_402e035083e1_5 : Norm := ⟨"丹东市人民政府", "加强对自然保护区工作的领导", .require⟩
theorem cases_402e035083e1_5 : Cases norm_402e035083e1_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然保护区所在地的各级人民政府应当加强对自然保护区消防工作的领导、监督和检查，制定消防应急预案，确保消防安全。 -/
def norm_402e035083e1_10 : Norm := ⟨"自然保护区所在地的各级人民政府", "加强对自然保护区消防工作的领导、监督和检查，制定消防应急预案，确保消防安全", .require⟩
theorem cases_402e035083e1_10 : Cases norm_402e035083e1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自然保护区管理机构应当对动植物、土壤、气候等方面进行调查研究，适时建立动植物标本室，对独特物种向国家有关部门提请收录收藏于基因库或者种子库。 -/
def norm_402e035083e1_12 : Norm := ⟨"自然保护区管理机构", "对动植物、土壤、气候等方面进行调查研究，适时建立动植物标本室，对独特物种向国家有关部门提请收录收藏于基因库或者种子库", .require⟩
theorem cases_402e035083e1_12 : Cases norm_402e035083e1_12 .aligned .opposed := obligation _ _

end LocalLaw.Duty
