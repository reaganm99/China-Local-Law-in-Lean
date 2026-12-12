import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
-/
/- 原文节选　第六条　乡村旅游行业组织应当加强对会员的管理，积极参与乡村旅游的标准制定、服务评价、产品推介等活动，开展法治和诚信宣传教育，引导会员守法经营、诚信服务、公平竞争，维护会员合法权益。 -/
def norm_3a90b009dca9_6 : Norm := ⟨"乡村旅游行业组织", "加强对会员的管理，积极参与乡村旅游的标准制定、服务评价、产品推介等活动，开展法治和诚信宣传教育，引导会员守法经营、诚信服务、公平竞争，维护会员合法权益", .require⟩
theorem cases_3a90b009dca9_6 : Cases norm_3a90b009dca9_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府及相关部门应当依托农业优势特色产业、历史人文等资源发展乡村旅游，支持、促进、推动农文旅深度融合，培育乡村旅游新业态、新模式。 -/
def norm_3a90b009dca9_23 : Norm := ⟨"各级人民政府及相关部门", "依托农业优势特色产业、历史人文等资源发展乡村旅游，支持、促进、推动农文旅深度融合，培育乡村旅游新业态、新模式", .require⟩
theorem cases_3a90b009dca9_23 : Cases norm_3a90b009dca9_23 .aligned .opposed := obligation _ _

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全立法工作机制，有序开展立法活动，发挥在立法工作中的主导作用。 -/
def norm_76f97ed2bf2d_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全立法工作机制，有序开展立法活动，发挥在立法工作中的主导作用", .require⟩
theorem cases_76f97ed2bf2d_4 : Cases norm_76f97ed2bf2d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关机关和部门应当按照立法计划，做好地方性法规的起草工作。 -/
def norm_76f97ed2bf2d_13 : Norm := ⟨"有关机关和部门", "按照立法计划，做好地方性法规的起草工作", .require⟩
theorem cases_76f97ed2bf2d_13 : Cases norm_76f97ed2bf2d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　地方性法规起草责任单位应当根据年度立法计划，制定起草工作方案，保障制定地方性法规草案按时高质量完成。 -/
def norm_76f97ed2bf2d_14 : Norm := ⟨"地方性法规起草责任单位", "根据年度立法计划，制定起草工作方案，保障制定地方性法规草案按时高质量完成", .require⟩
theorem cases_76f97ed2bf2d_14 : Cases norm_76f97ed2bf2d_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　常务委员会应当建立常务委员会基层立法联系点和立法基地制度，按照规定设立基层立法联系点和立法基地，深入听取基层群众、专家学者和有关方面对地方性法规草案和地方立法工作的意见。 -/
def norm_76f97ed2bf2d_47 : Norm := ⟨"常务委员会", "建立常务委员会基层立法联系点和立法基地制度，按照规定设立基层立法联系点和立法基地，深入听取基层群众、专家学者和有关方面对地方性法规草案和地方立法工作的意见", .require⟩
theorem cases_76f97ed2bf2d_47 : Cases norm_76f97ed2bf2d_47 .aligned .opposed := obligation _ _

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域内的土壤污染防治和安全利用负责，加强对土壤污染防治工作的领导。 -/
def norm_4d5eaad957ba_4 : Norm := ⟨"各级人民政府", "对本行政区域内的土壤污染防治和安全利用负责，加强对土壤污染防治工作的领导", .require⟩
theorem cases_4d5eaad957ba_4 : Cases norm_4d5eaad957ba_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府生态环境主管部门应当会同发展改革、农业农村、自然资源和规划、住房城乡建设、林业和草原等主管部门，根据生态环境保护规划要求、土地用途、土壤污染状况普查和详查以及监测结果等，编制土壤污染防治规划，报本级人民政府批准后公布实施。 -/
def norm_4d5eaad957ba_7 : Norm := ⟨"市人民政府生态环境主管部门", "会同发展改革、农业农村、自然资源和规划、住房城乡建设、林业和草原等主管部门，根据生态环境保护规划要求、土地用途、土壤污染状况普查和详查以及监测结果等，编制土壤污染防治规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_4d5eaad957ba_7 : Cases norm_4d5eaad957ba_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府生态环境主管部门应当按照国家有关规定，根据有毒有害物质排放等情况，制定本行政区域土壤污染重点监管单位名录，向社会公开并适时更新。 -/
def norm_4d5eaad957ba_11 : Norm := ⟨"市人民政府生态环境主管部门", "按照国家有关规定，根据有毒有害物质排放等情况，制定本行政区域土壤污染重点监管单位名录，向社会公开并适时更新", .require⟩
theorem cases_4d5eaad957ba_11 : Cases norm_4d5eaad957ba_11 .aligned .opposed := obligation _ _

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
-/
/- 原文节选　第七条　供热行政主管部门应当会同发展改革、自然资源和规划、生态环境等有关部门，依据城市国土空间规划，组织编制本级的供热专项规划,报本级人民政府批准后实施。 -/
def norm_8bd86154a2e1_7 : Norm := ⟨"供热行政主管部门", "会同发展改革、自然资源和规划、生态环境等有关部门，依据城市国土空间规划，组织编制本级的供热专项规划,报本级人民政府批准后实施", .require⟩
theorem cases_8bd86154a2e1_7 : Cases norm_8bd86154a2e1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供热行政主管部门应当建立供热信息平台管理制度和供用热举报、投诉及争议解决制度，及时受理和解决热用户诉求。 -/
def norm_8bd86154a2e1_19 : Norm := ⟨"供热行政主管部门", "建立供热信息平台管理制度和供用热举报、投诉及争议解决制度，及时受理和解决热用户诉求", .require⟩
theorem cases_8bd86154a2e1_19 : Cases norm_8bd86154a2e1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供热单位应当建立热用户室温检测制度。 -/
def norm_8bd86154a2e1_22 : Norm := ⟨"供热单位", "建立热用户室温检测制度", .require⟩
theorem cases_8bd86154a2e1_22 : Cases norm_8bd86154a2e1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当采取措施，逐步推进供热计量和按照供热量收费。 -/
def norm_8bd86154a2e1_24 : Norm := ⟨"县级以上人民政府", "采取措施，逐步推进供热计量和按照供热量收费", .require⟩
theorem cases_8bd86154a2e1_24 : Cases norm_8bd86154a2e1_24 .aligned .opposed := obligation _ _

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
-/
/- 原文节选　第六条　市人民政府市容和环境卫生行政主管部门应当会同有关部门，结合本市实际制定严于国家和省规定的城市容貌标准、环境卫生质量标准，报市人民政府批准后公布实施。 -/
def norm_08bf0beaa2b4_6 : Norm := ⟨"市人民政府市容和环境卫生行政主管部门", "会同有关部门，结合本市实际制定严于国家和省规定的城市容貌标准、环境卫生质量标准，报市人民政府批准后公布实施", .require⟩
theorem cases_08bf0beaa2b4_6 : Cases norm_08bf0beaa2b4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当充分利用广播、电视、报刊、网络等媒体，加强城市市容和环境卫生法律、法规以及相关知识的宣传教育，增强公民文明意识。 -/
def norm_08bf0beaa2b4_7 : Norm := ⟨"各级人民政府", "充分利用广播、电视、报刊、网络等媒体，加强城市市容和环境卫生法律、法规以及相关知识的宣传教育，增强公民文明意识", .require⟩
theorem cases_08bf0beaa2b4_7 : Cases norm_08bf0beaa2b4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建设单位应当按照规划设计要求和环境卫生设施设置标准，配套建设环境卫生设施，并与主体工程同时设计、同时施工、同时投入使用。 -/
def norm_08bf0beaa2b4_19 : Norm := ⟨"建设单位", "按照规划设计要求和环境卫生设施设置标准，配套建设环境卫生设施，并与主体工程同时设计、同时施工、同时投入使用", .require⟩
theorem cases_08bf0beaa2b4_19 : Cases norm_08bf0beaa2b4_19 .aligned .opposed := obligation _ _

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
-/
/- 原文节选　第七条　物业管理行业协会应当加强行业自律管理,规范从业行为,促进诚信经营,培训从业人员,提高物业服务水平。 -/
def norm_cde8c0d8a177_7 : Norm := ⟨"物业管理行业协会", "加强行业自律管理,规范从业行为,促进诚信经营,培训从业人员,提高物业服务水平", .require⟩
theorem cases_cde8c0d8a177_7 : Cases norm_cde8c0d8a177_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　建设单位应当在物业交付使用十五日前,与选聘的物业服务人完成物业共用部位、共用设施设备的承接查验工作。 -/
def norm_cde8c0d8a177_20 : Norm := ⟨"建设单位", "在物业交付使用十五日前,与选聘的物业服务人完成物业共用部位、共用设施设备的承接查验工作", .require⟩
theorem cases_cde8c0d8a177_20 : Cases norm_cde8c0d8a177_20 .aligned .opposed := obligation _ _

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
-/
/- 原文节选　第六条　本市各级人民政府及其相关部门应当整合现有资源，建立完善市、县、乡镇、街道、村、社区基层矛盾纠纷排查化解平台，推进数据平台互联互通，建立健全信息共享机制。 -/
def norm_c6a337a87b6d_6 : Norm := ⟨"本市各级人民政府及其相关部门", "整合现有资源，建立完善市、县、乡镇、街道、村、社区基层矛盾纠纷排查化解平台，推进数据平台互联互通，建立健全信息共享机制", .require⟩
theorem cases_c6a337a87b6d_6 : Cases norm_c6a337a87b6d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　行政机关应当依法及时纠正违法或者不适当的行政执法行为。 -/
def norm_c6a337a87b6d_11 : Norm := ⟨"行政机关", "依法及时纠正违法或者不适当的行政执法行为", .require⟩
theorem cases_c6a337a87b6d_11 : Cases norm_c6a337a87b6d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　本市各级人民政府及其相关部门应当充分发挥基层矛盾纠纷排查化解平台作用，建立健全排查预警机制，及时收集矛盾纠纷信息，做到早发现、早分析、早预防、早处置。 -/
def norm_c6a337a87b6d_12 : Norm := ⟨"本市各级人民政府及其相关部门", "充分发挥基层矛盾纠纷排查化解平台作用，建立健全排查预警机制，及时收集矛盾纠纷信息，做到早发现、早分析、早预防、早处置", .require⟩
theorem cases_c6a337a87b6d_12 : Cases norm_c6a337a87b6d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　卫生健康主管部门应当会同有关部门及群团组织、社会组织、专业医疗服务机构等，搭建基层心理服务平台，完善心理危机干预和心理援助机制，加强心理健康知识宣传教育，为群众提供专业心理服务。 -/
def norm_c6a337a87b6d_16 : Norm := ⟨"卫生健康主管部门", "会同有关部门及群团组织、社会组织、专业医疗服务机构等，搭建基层心理服务平台，完善心理危机干预和心理援助机制，加强心理健康知识宣传教育，为群众提供专业心理服务", .require⟩
theorem cases_c6a337a87b6d_16 : Cases norm_c6a337a87b6d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当推进村、社区警格员与网格化服务管理融合，全面动态掌握辖区基本治安要素，及时接受和研判预警信息，依法开展矛盾纠纷化解工作。 -/
def norm_c6a337a87b6d_26 : Norm := ⟨"公安机关", "推进村、社区警格员与网格化服务管理融合，全面动态掌握辖区基本治安要素，及时接受和研判预警信息，依法开展矛盾纠纷化解工作", .require⟩
theorem cases_c6a337a87b6d_26 : Cases norm_c6a337a87b6d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　其他基层有关单位应当按照各自职责，做好基层矛盾纠纷化解工作。 -/
def norm_c6a337a87b6d_28 : Norm := ⟨"其他基层有关单位", "按照各自职责，做好基层矛盾纠纷化解工作", .require⟩
theorem cases_c6a337a87b6d_28 : Cases norm_c6a337a87b6d_28 .aligned .opposed := obligation _ _

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
-/
/- 原文节选　第八条　工业生产企业应当加强精细化管理，采取集中收集处理和密闭、围挡、遮盖、清扫、洒水等措施，严格控制粉尘和气态污染物的排放。 -/
def norm_6aecc2db863b_8 : Norm := ⟨"工业生产企业", "加强精细化管理，采取集中收集处理和密闭、围挡、遮盖、清扫、洒水等措施，严格控制粉尘和气态污染物的排放", .require⟩
theorem cases_6aecc2db863b_8 : Cases norm_6aecc2db863b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，确保达标排放。 -/
def norm_6aecc2db863b_16 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，确保达标排放", .require⟩
theorem cases_6aecc2db863b_16 : Cases norm_6aecc2db863b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　重点用车单位应当按照规定建立重型柴油车污染防治责任制度和环保达标保障体系，确保本单位使用车辆符合相关排放标准。 -/
def norm_6aecc2db863b_21 : Norm := ⟨"重点用车单位", "按照规定建立重型柴油车污染防治责任制度和环保达标保障体系，确保本单位使用车辆符合相关排放标准", .require⟩
theorem cases_6aecc2db863b_21 : Cases norm_6aecc2db863b_21 .aligned .opposed := obligation _ _

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
-/
/- 原文节选　第八条　养老服务行业协会应当建立居家养老服务行业自律机制，积极参与居家养老服务工作。 -/
def norm_20d0fb88607a_8 : Norm := ⟨"养老服务行业协会", "建立居家养老服务行业自律机制，积极参与居家养老服务工作", .require⟩
theorem cases_20d0fb88607a_8 : Cases norm_20d0fb88607a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　住房和城乡建设等部门应当制定计划，积极落实好国家有关优惠政策，推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的适老生活服务设施的改造和安装。 -/
def norm_20d0fb88607a_12 : Norm := ⟨"住房和城乡建设等部门", "制定计划，积极落实好国家有关优惠政策，推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的适老生活服务设施的改造和安装", .require⟩
theorem cases_20d0fb88607a_12 : Cases norm_20d0fb88607a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　卫生健康主管部门应当完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，指导并督促基层医疗卫生服务机构为居家老年人提供相关服务。 -/
def norm_20d0fb88607a_17 : Norm := ⟨"卫生健康主管部门", "完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，指导并督促基层医疗卫生服务机构为居家老年人提供相关服务", .require⟩
theorem cases_20d0fb88607a_17 : Cases norm_20d0fb88607a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　居家养老服务机构应当根据市人民政府制定的居家养老服务规范制定具体的服务细则，明确服务项目、服务内容以及收费标准等，并在机构显著位置进行公示，接受社会公众的监督。 -/
def norm_20d0fb88607a_22 : Norm := ⟨"居家养老服务机构", "根据市人民政府制定的居家养老服务规范制定具体的服务细则，明确服务项目、服务内容以及收费标准等，并在机构显著位置进行公示，接受社会公众的监督", .require⟩
theorem cases_20d0fb88607a_22 : Cases norm_20d0fb88607a_22 .aligned .opposed := obligation _ _

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
-/
/- 原文节选　第十条　市人民政府应当设立工业遗产保护与利用专家委员会，由文物、工业、历史、文化、科技、规划、建筑、旅游和法律等方面的专业人士组成，为工业遗产普查、认定工作提供咨询，对工业遗产进行评审。 -/
def norm_0e2179c0ff4c_10 : Norm := ⟨"市人民政府", "设立工业遗产保护与利用专家委员会，由文物、工业、历史、文化、科技、规划、建筑、旅游和法律等方面的专业人士组成，为工业遗产普查、认定工作提供咨询，对工业遗产进行评审", .require⟩
theorem cases_0e2179c0ff4c_10 : Cases norm_0e2179c0ff4c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文物主管部门应当向社会公示工业遗产保护责任人，并定期对工业遗产保护情况进行监督检查。 -/
def norm_0e2179c0ff4c_18 : Norm := ⟨"文物主管部门", "向社会公示工业遗产保护责任人，并定期对工业遗产保护情况进行监督检查", .require⟩
theorem cases_0e2179c0ff4c_18 : Cases norm_0e2179c0ff4c_18 .aligned .opposed := obligation _ _

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
-/
/- 原文节选　第三条　各级人民政府应当创造良好的快递业营商环境，支持经营快递业务的企业创新商业模式和服务方式，引导经营快递业务的企业加强服务质量管理、健全规章制度、完善安全保障措施，为用户提供迅速、准确、安全、方便的快递服务，并依法保障经营快递业务的企业及其从业人员的合法权益。 -/
def norm_ac6330a8d3fd_3 : Norm := ⟨"各级人民政府", "创造良好的快递业营商环境，支持经营快递业务的企业创新商业模式和服务方式，引导经营快递业务的企业加强服务质量管理、健全规章制度、完善安全保障措施，为用户提供迅速、准确、安全、方便的快递服务，并依法保障经营快递业务的企业及其从业人员的合法权益", .require⟩
theorem cases_ac6330a8d3fd_3 : Cases norm_ac6330a8d3fd_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　邮政管理机构应当与公安、国家安全、海关、市场监督管理等有关部门相互配合，建立健全快递安全监管机制，加强对快递业安全运行的监测预警，收集、共享与快递业安全运行有关的信息，依法处理影响快递业安全运行的事件。 -/
def norm_ac6330a8d3fd_7 : Norm := ⟨"邮政管理机构", "与公安、国家安全、海关、市场监督管理等有关部门相互配合，建立健全快递安全监管机制，加强对快递业安全运行的监测预警，收集、共享与快递业安全运行有关的信息，依法处理影响快递业安全运行的事件", .require⟩
theorem cases_ac6330a8d3fd_7 : Cases norm_ac6330a8d3fd_7 .aligned .opposed := obligation _ _

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
-/
/- 原文节选　第五条　公民应当支持和积极参与文明行为促进工作，有权劝阻、制止、投诉、举报不文明行为，对文明行为促进工作提出意见和建议。 -/
def norm_f63ef00251ed_5 : Norm := ⟨"公民", "支持和积极参与文明行为促进工作，有权劝阻、制止、投诉、举报不文明行为，对文明行为促进工作提出意见和建议", .require⟩
theorem cases_f63ef00251ed_5 : Cases norm_f63ef00251ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　公民应当热爱祖国，践行社会主义核心价值观，遵纪守法，保护生态，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守宪法、法律、法规、公序良俗及其他文明行为规范。 -/
def norm_f63ef00251ed_6 : Norm := ⟨"公民", "热爱祖国，践行社会主义核心价值观，遵纪守法，保护生态，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守宪法、法律、法规、公序良俗及其他文明行为规范", .require⟩
theorem cases_f63ef00251ed_6 : Cases norm_f63ef00251ed_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　财政部门应当将文明行为促进工作所需经费列入同级财政预算，支持、引导单位和个人以提供资金、技术、劳动力、媒介资源等方式参与文明行为促进工作。 -/
def norm_f63ef00251ed_23 : Norm := ⟨"财政部门", "将文明行为促进工作所需经费列入同级财政预算，支持、引导单位和个人以提供资金、技术、劳动力、媒介资源等方式参与文明行为促进工作", .require⟩
theorem cases_f63ef00251ed_23 : Cases norm_f63ef00251ed_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育主管部门和学校应当开展文明校园创建活动，推进中华优秀传统文化教育，开展文明行为、文明礼仪教育，并将其纳入中小学校、幼儿园的教学内容。 -/
def norm_f63ef00251ed_24 : Norm := ⟨"教育主管部门和学校", "开展文明校园创建活动，推进中华优秀传统文化教育，开展文明行为、文明礼仪教育，并将其纳入中小学校、幼儿园的教学内容", .require⟩
theorem cases_f63ef00251ed_24 : Cases norm_f63ef00251ed_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旅游和文化广电主管部门应当加强行业监管，规范旅行社、导游、景区景点经营管理单位经营服务行为，促进诚信经营、文明服务。 -/
def norm_f63ef00251ed_25 : Norm := ⟨"旅游和文化广电主管部门", "加强行业监管，规范旅行社、导游、景区景点经营管理单位经营服务行为，促进诚信经营、文明服务", .require⟩
theorem cases_f63ef00251ed_25 : Cases norm_f63ef00251ed_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　网信管理部门应当加强网络文明建设，监测网络不文明行为，打击网络违法行为。 -/
def norm_f63ef00251ed_27 : Norm := ⟨"网信管理部门", "加强网络文明建设，监测网络不文明行为，打击网络违法行为", .require⟩
theorem cases_f63ef00251ed_27 : Cases norm_f63ef00251ed_27 .aligned .opposed := obligation _ _

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
-/
/- 原文节选　第六条　旅游行业组织应当加强行业自律，建立行业诚信自律规则和行业诚信档案，发挥提供服务、规范行为等作用，维护行业合法权益和公平竞争，并接受旅游主管部门的指导和监督。 -/
def norm_6c421be4ed2c_6 : Norm := ⟨"旅游行业组织", "加强行业自律，建立行业诚信自律规则和行业诚信档案，发挥提供服务、规范行为等作用，维护行业合法权益和公平竞争，并接受旅游主管部门的指导和监督", .require⟩
theorem cases_6c421be4ed2c_6 : Cases norm_6c421be4ed2c_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府旅游主管部门应当会同相关部门对本行政区域内的文化资源和旅游资源进行普查、评价，建立并定期更新旅游资源数据库，建立健全旅游资源保护情况通报制度，构建旅游资源保护体系，规范旅游资源的保护利用。 -/
def norm_6c421be4ed2c_9 : Norm := ⟨"县级以上人民政府旅游主管部门", "会同相关部门对本行政区域内的文化资源和旅游资源进行普查、评价，建立并定期更新旅游资源数据库，建立健全旅游资源保护情况通报制度，构建旅游资源保护体系，规范旅游资源的保护利用", .require⟩
theorem cases_6c421be4ed2c_9 : Cases norm_6c421be4ed2c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旅游经营者应当注重理念、技术、产品、服务和模式创新，加快线上线下融合发展，提高现代化管理水平，增强发展新动能。 -/
def norm_6c421be4ed2c_12 : Norm := ⟨"旅游经营者", "注重理念、技术、产品、服务和模式创新，加快线上线下融合发展，提高现代化管理水平，增强发展新动能", .require⟩
theorem cases_6c421be4ed2c_12 : Cases norm_6c421be4ed2c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得以提供交通、餐饮、住宿、免费导游、优惠门票等服务为由，非法拦截车辆，纠缠、围堵、追逐旅游者，诱导消费。 -/
def norm_6c421be4ed2c_25 : Norm := ⟨"任何单位和个人", "以提供交通、餐饮、住宿、免费导游、优惠门票等服务为由，非法拦截车辆，纠缠、围堵、追逐旅游者，诱导消费", .forbid⟩
theorem cases_6c421be4ed2c_25 : Cases norm_6c421be4ed2c_25 .opposed .aligned := prohibition _ _

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
-/
/- 原文节选　第五条　地方各级人民政府应当加强对停车场规划、建设、管理等工作的组织领导，建立统一协调机制，研究解决停车场建设、管理中的重大问题，督促指导有关部门做好相关工作。 -/
def norm_7715a93d7ca0_5 : Norm := ⟨"地方各级人民政府", "加强对停车场规划、建设、管理等工作的组织领导，建立统一协调机制，研究解决停车场建设、管理中的重大问题，督促指导有关部门做好相关工作", .require⟩
theorem cases_7715a93d7ca0_5 : Cases norm_7715a93d7ca0_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　地方各级人民政府应当有序推进城市智慧停车管理信息平台建设，完善智能停车引导系统，推行智慧停车管理模式，采用智能化、信息化手段进行机动车停放管理，提高服务水平。 -/
def norm_7715a93d7ca0_7 : Norm := ⟨"地方各级人民政府", "有序推进城市智慧停车管理信息平台建设，完善智能停车引导系统，推行智慧停车管理模式，采用智能化、信息化手段进行机动车停放管理，提高服务水平", .require⟩
theorem cases_7715a93d7ca0_7 : Cases norm_7715a93d7ca0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当按照国家和地方停车场配建标准和设计规范建设停车场，配建照明、通讯、排水、通风、消防和安全防范等设施，并按照标准设置无障碍停车泊位，按照一定比例配置电动汽车充电设施或预留建设安装条件。 -/
def norm_7715a93d7ca0_12 : Norm := ⟨"建设单位", "按照国家和地方停车场配建标准和设计规范建设停车场，配建照明、通讯、排水、通风、消防和安全防范等设施，并按照标准设置无障碍停车泊位，按照一定比例配置电动汽车充电设施或预留建设安装条件", .require⟩
theorem cases_7715a93d7ca0_12 : Cases norm_7715a93d7ca0_12 .aligned .opposed := obligation _ _

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
-/
/- 原文节选　第四条　地方各级人民政府应当加强村容村貌管理工作的组织领导，将村容村貌专项规划纳入国民经济和社会发展规划、国土空间总体规划,所需经费列入本级财政预算。 -/
def norm_463ffca66613_4 : Norm := ⟨"地方各级人民政府", "加强村容村貌管理工作的组织领导，将村容村貌专项规划纳入国民经济和社会发展规划、国土空间总体规划,所需经费列入本级财政预算", .require⟩
theorem cases_463ffca66613_4 : Cases norm_463ffca66613_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　任何单位和个人应当维护村容村貌和环境卫生,对损害、破坏村容村貌和环境卫生的行为,有权制止和举报。 -/
def norm_463ffca66613_6 : Norm := ⟨"任何单位和个人", "维护村容村貌和环境卫生,对损害、破坏村容村貌和环境卫生的行为,有权制止和举报", .require⟩
theorem cases_463ffca66613_6 : Cases norm_463ffca66613_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　地方各级人民政府及有关部门应当组织开展多种形式的宣传教育,提高村民主动参与村容村貌建设管理和保护农村生态环境的意识,鼓励支持社会参与农村村容村貌的建设和管理。 -/
def norm_463ffca66613_7 : Norm := ⟨"地方各级人民政府及有关部门", "组织开展多种形式的宣传教育,提高村民主动参与村容村貌建设管理和保护农村生态环境的意识,鼓励支持社会参与农村村容村貌的建设和管理", .require⟩
theorem cases_463ffca66613_7 : Cases norm_463ffca66613_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方各级政府应当加强村庄道路、供水、排水、供电、通讯等农村生产生活基础设施、公共服务设施的规划和建设。 -/
def norm_463ffca66613_11 : Norm := ⟨"地方各级政府", "加强村庄道路、供水、排水、供电、通讯等农村生产生活基础设施、公共服务设施的规划和建设", .require⟩
theorem cases_463ffca66613_11 : Cases norm_463ffca66613_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地方各级人民政府应当加强农村生活垃圾污染环境的防治,鼓励农村生活垃圾源头减量。 -/
def norm_463ffca66613_16 : Norm := ⟨"地方各级人民政府", "加强农村生活垃圾污染环境的防治,鼓励农村生活垃圾源头减量", .require⟩
theorem cases_463ffca66613_16 : Cases norm_463ffca66613_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　地方各级人民政府应当推进农村生活污水处理设施建设,逐步实现建设污水收集管网进行收集,或者就地建设处理终端进行治理,推动城镇污水管网向周边村庄延伸覆盖,实现达标排放。 -/
def norm_463ffca66613_21 : Norm := ⟨"地方各级人民政府", "推进农村生活污水处理设施建设,逐步实现建设污水收集管网进行收集,或者就地建设处理终端进行治理,推动城镇污水管网向周边村庄延伸覆盖,实现达标排放", .require⟩
theorem cases_463ffca66613_21 : Cases norm_463ffca66613_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　乡（镇）人民政府应当确定管理部门或者专门人员,负责本辖区内农村生活污水处理设施运行维护管理工作,村民委员会协助做好本村污水处理设施的日常管理工作。 -/
def norm_463ffca66613_22 : Norm := ⟨"乡（镇）人民政府", "确定管理部门或者专门人员,负责本辖区内农村生活污水处理设施运行维护管理工作,村民委员会协助做好本村污水处理设施的日常管理工作", .require⟩
theorem cases_463ffca66613_22 : Cases norm_463ffca66613_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府应当推进农村厕所改造工作,合理选择改厕模式,取缔露天粪坑,同步实施厕所粪污治理。 -/
def norm_463ffca66613_25 : Norm := ⟨"县级人民政府", "推进农村厕所改造工作,合理选择改厕模式,取缔露天粪坑,同步实施厕所粪污治理", .require⟩
theorem cases_463ffca66613_25 : Cases norm_463ffca66613_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得在建（构）筑物的外墙、街道和交通路口及公用设施、树木上涂写、刻划、张贴商业性宣传品。 -/
def norm_463ffca66613_28 : Norm := ⟨"任何单位和个人", "在建（构）筑物的外墙、街道和交通路口及公用设施、树木上涂写、刻划、张贴商业性宣传品", .forbid⟩
theorem cases_463ffca66613_28 : Cases norm_463ffca66613_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自违法砍伐村庄内部及周边、河道沟渠两侧、荒山荒坡、乡村道路和田间通道两侧的树木,破坏植被。 -/
def norm_463ffca66613_31 : Norm := ⟨"任何单位和个人", "擅自违法砍伐村庄内部及周边、河道沟渠两侧、荒山荒坡、乡村道路和田间通道两侧的树木,破坏植被", .forbid⟩
theorem cases_463ffca66613_31 : Cases norm_463ffca66613_31 .opposed .aligned := prohibition _ _

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
-/
/- 原文节选　第六条　地方各级人民政府应当将林长制、河湖长制工作经费纳入同级财政预算。 -/
def norm_b1d9a93b99b6_6 : Norm := ⟨"地方各级人民政府", "将林长制、河湖长制工作经费纳入同级财政预算", .require⟩
theorem cases_b1d9a93b99b6_6 : Cases norm_b1d9a93b99b6_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级和乡级人民政府应当为林长责任区域统筹配备护林员。 -/
def norm_b1d9a93b99b6_13 : Norm := ⟨"县级和乡级人民政府", "为林长责任区域统筹配备护林员", .require⟩
theorem cases_b1d9a93b99b6_13 : Cases norm_b1d9a93b99b6_13 .aligned .opposed := obligation _ _

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
-/
/- 原文节选　第七条　各级人民政府应当加强水源涵养法律、法规和相关知识的宣传教育，引导群众积极参与水源涵养保护工作。 -/
def norm_29d50d881d55_7 : Norm := ⟨"各级人民政府", "加强水源涵养法律、法规和相关知识的宣传教育，引导群众积极参与水源涵养保护工作", .require⟩
theorem cases_29d50d881d55_7 : Cases norm_29d50d881d55_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当坚持宜林则林、适地适树原则，植树造林、护林防灾，加大森林植被保护力度，扩大森林覆盖面积。 -/
def norm_29d50d881d55_10 : Norm := ⟨"各级人民政府", "坚持宜林则林、适地适树原则，植树造林、护林防灾，加大森林植被保护力度，扩大森林覆盖面积", .require⟩
theorem cases_29d50d881d55_10 : Cases norm_29d50d881d55_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当加强农村环境综合整治，因地制宜、采取有效措施对农村生活垃圾、生活污水进行集中处置和无害化处理。 -/
def norm_29d50d881d55_24 : Norm := ⟨"各级人民政府", "加强农村环境综合整治，因地制宜、采取有效措施对农村生活垃圾、生活污水进行集中处置和无害化处理", .require⟩
theorem cases_29d50d881d55_24 : Cases norm_29d50d881d55_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当严格落实河长制，明确河长的职责和保护范围，各级河长对辖区的河湖管理和保护负总责。 -/
def norm_29d50d881d55_26 : Norm := ⟨"各级人民政府", "严格落实河长制，明确河长的职责和保护范围，各级河长对辖区的河湖管理和保护负总责", .require⟩
theorem cases_29d50d881d55_26 : Cases norm_29d50d881d55_26 .aligned .opposed := obligation _ _

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
-/
/- 原文节选　第七条　市人民政府应当建设全市统一的社会信用信息平台，汇集有关部门、组织和地方建立的信用信息服务系统，实现社会信用信息跨部门、跨领域、跨地区互联互通、共享使用。 -/
def norm_c9bfc578c8ab_7 : Norm := ⟨"市人民政府", "建设全市统一的社会信用信息平台，汇集有关部门、组织和地方建立的信用信息服务系统，实现社会信用信息跨部门、跨领域、跨地区互联互通、共享使用", .require⟩
theorem cases_c9bfc578c8ab_7 : Cases norm_c9bfc578c8ab_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　本市各级人民政府应当鼓励和支持全社会参与社会信用体系建设，增强守法履约意识，自觉遵守公序良俗，履行社会责任，弘扬诚信文化，共同提升全社会信用水平。 -/
def norm_c9bfc578c8ab_8 : Norm := ⟨"本市各级人民政府", "鼓励和支持全社会参与社会信用体系建设，增强守法履约意识，自觉遵守公序良俗，履行社会责任，弘扬诚信文化，共同提升全社会信用水平", .require⟩
theorem cases_c9bfc578c8ab_8 : Cases norm_c9bfc578c8ab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　本市各级人民政府应当加强政务诚信建设，坚持依法行政、政务公开、守信践诺，建立健全守信践诺、诚信监测治理机制和失信记录、失信责任追究制度，增强决策透明度，提升政府公信力。 -/
def norm_c9bfc578c8ab_9 : Norm := ⟨"本市各级人民政府", "加强政务诚信建设，坚持依法行政、政务公开、守信践诺，建立健全守信践诺、诚信监测治理机制和失信记录、失信责任追究制度，增强决策透明度，提升政府公信力", .require⟩
theorem cases_c9bfc578c8ab_9 : Cases norm_c9bfc578c8ab_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　社会成员应当遵循诚信原则，树立信用意识，秉持诚实、恪守承诺，关注自身信用状况，维护自身良好信用，提升全社会诚信水平。 -/
def norm_c9bfc578c8ab_13 : Norm := ⟨"社会成员", "遵循诚信原则，树立信用意识，秉持诚实、恪守承诺，关注自身信用状况，维护自身良好信用，提升全社会诚信水平", .require⟩
theorem cases_c9bfc578c8ab_13 : Cases norm_c9bfc578c8ab_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法机关应当加强司法公信建设，严格公正司法，推进司法公开，完善监督制约机制，维护社会公平正义，提高司法公信力。 -/
def norm_c9bfc578c8ab_14 : Norm := ⟨"司法机关", "加强司法公信建设，严格公正司法，推进司法公开，完善监督制约机制，维护社会公平正义，提高司法公信力", .require⟩
theorem cases_c9bfc578c8ab_14 : Cases norm_c9bfc578c8ab_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　信息提供单位会同社会信用主管部门应当加强信用记录建设，建立守信和失信名单制度，依照法律、法规和国家有关规定确定联合激励和惩戒事项，明确激励惩戒的对象和措施、实施主体等内容，并向社会公布。 -/
def norm_c9bfc578c8ab_22 : Norm := ⟨"信息提供单位会同社会信用主管部门", "加强信用记录建设，建立守信和失信名单制度，依照法律、法规和国家有关规定确定联合激励和惩戒事项，明确激励惩戒的对象和措施、实施主体等内容，并向社会公布", .require⟩
theorem cases_c9bfc578c8ab_22 : Cases norm_c9bfc578c8ab_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市社会信用主管部门及其他公共信息提供单位应当建立以信用为基础的新型监管机制，采取信用积分、信用评级等方式，对社会信用主体实行分类、分级和动态监管。 -/
def norm_c9bfc578c8ab_27 : Norm := ⟨"市社会信用主管部门及其他公共信息提供单位", "建立以信用为基础的新型监管机制，采取信用积分、信用评级等方式，对社会信用主体实行分类、分级和动态监管", .require⟩
theorem cases_c9bfc578c8ab_27 : Cases norm_c9bfc578c8ab_27 .aligned .opposed := obligation _ _

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
-/
/- 原文节选　第十八条　工业企业应当加强内部用水管理，建立节水管理制度，推广高效冷却、洗涤、循环用水、废污水回用、高耗水生产工艺替代等节水技术和工艺，建设节水型企业。 -/
def norm_3a026e843f07_18 : Norm := ⟨"工业企业", "加强内部用水管理，建立节水管理制度，推广高效冷却、洗涤、循环用水、废污水回用、高耗水生产工艺替代等节水技术和工艺，建设节水型企业", .require⟩
theorem cases_3a026e843f07_18 : Cases norm_3a026e843f07_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公共供水企业应当按照国家有关标准和规范要求，推行供水管网分区计量管理，对公共供水管网等供水设施进行维护和管理，定期进行管网巡查，发现漏损及时维修、改造。 -/
def norm_3a026e843f07_20 : Norm := ⟨"公共供水企业", "按照国家有关标准和规范要求，推行供水管网分区计量管理，对公共供水管网等供水设施进行维护和管理，定期进行管网巡查，发现漏损及时维修、改造", .require⟩
theorem cases_3a026e843f07_20 : Cases norm_3a026e843f07_20 .aligned .opposed := obligation _ _

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
-/
/- 原文节选　第七条　县级以上人民政府应当将加强野外用火管理基础设施建设纳入国民经济和社会发展规划，将加强野外用火管理经费纳入本级财政预算。 -/
def norm_ca3c3155b874_7 : Norm := ⟨"县级以上人民政府", "将加强野外用火管理基础设施建设纳入国民经济和社会发展规划，将加强野外用火管理经费纳入本级财政预算", .require⟩
theorem cases_ca3c3155b874_7 : Cases norm_ca3c3155b874_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当支持野外用火管理工作科学技术研究与运用，推广先进监测手段、防火灭火技术和设施设备，在重点区域配备检测、监测装备，提高野外火源监测和火灾扑救能力。 -/
def norm_ca3c3155b874_8 : Norm := ⟨"县级以上人民政府及其有关部门", "支持野外用火管理工作科学技术研究与运用，推广先进监测手段、防火灭火技术和设施设备，在重点区域配备检测、监测装备，提高野外火源监测和火灾扑救能力", .require⟩
theorem cases_ca3c3155b874_8 : Cases norm_ca3c3155b874_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　旅游景区景点经营单位应当制定防火用火管理措施，配齐消防队伍、配备消防设施，严格管控区域内野外用火行为。 -/
def norm_ca3c3155b874_15 : Norm := ⟨"旅游景区景点经营单位", "制定防火用火管理措施，配齐消防队伍、配备消防设施，严格管控区域内野外用火行为", .require⟩
theorem cases_ca3c3155b874_15 : Cases norm_ca3c3155b874_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级林业和草原主管部门应当指导乡镇人民政府根据森林、草原分布状况和防火工作需要，加强护林护草员队伍建设，推行森林、草原防火网格化管理。 -/
def norm_ca3c3155b874_17 : Norm := ⟨"县级林业和草原主管部门", "指导乡镇人民政府根据森林、草原分布状况和防火工作需要，加强护林护草员队伍建设，推行森林、草原防火网格化管理", .require⟩
theorem cases_ca3c3155b874_17 : Cases norm_ca3c3155b874_17 .aligned .opposed := obligation _ _

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
-/
/- 原文节选　第十七条　旅游和文化主管部门及其他有关部门应当把非物质文化遗产的宣传展示，融入传统节日、文化和自然遗产日等活动中，将非物质文化遗产列为本行政区域旅游形象宣传内容，加大传播力度。 -/
def norm_e1996166b936_17 : Norm := ⟨"旅游和文化主管部门及其他有关部门", "把非物质文化遗产的宣传展示，融入传统节日、文化和自然遗产日等活动中，将非物质文化遗产列为本行政区域旅游形象宣传内容，加大传播力度", .require⟩
theorem cases_e1996166b936_17 : Cases norm_e1996166b936_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
