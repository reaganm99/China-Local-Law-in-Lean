import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
-/
/- 原文节选　第八条　公民应当热爱祖国，牢固树立中国特色社会主义共同理想，自觉践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守国家法律、法规和公序良俗及其他文明行为规范。 -/
def norm_050614f793e3_8 : Norm := ⟨"公民", "热爱祖国，牢固树立中国特色社会主义共同理想，自觉践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守国家法律、法规和公序良俗及其他文明行为规范", .require⟩
theorem cases_050614f793e3_8 : Cases norm_050614f793e3_8 .aligned .opposed := obligation _ _

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
-/
/- 原文节选　第四条　各级人民政府应当加强本行政区域优化营商环境工作的组织领导，制定和完善优化营商环境工作目标和政策措施，统筹推进优化营商环境工作，及时协调、解决营商环境中存在的重大问题。 -/
def norm_06d138934ef5_4 : Norm := ⟨"各级人民政府", "加强本行政区域优化营商环境工作的组织领导，制定和完善优化营商环境工作目标和政策措施，统筹推进优化营商环境工作，及时协调、解决营商环境中存在的重大问题", .require⟩
theorem cases_06d138934ef5_4 : Cases norm_06d138934ef5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供电企业应当提高电力报装接入效率。 -/
def norm_06d138934ef5_14 : Norm := ⟨"供电企业", "提高电力报装接入效率", .require⟩
theorem cases_06d138934ef5_14 : Cases norm_06d138934ef5_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府及有关部门应当增强服务意识，按照减流程、减时限、减环节、减材料、优服务的原则，创新政务服务方式，提升政务服务效能，为市场主体提供规范、便利、高效的政务服务。 -/
def norm_06d138934ef5_20 : Norm := ⟨"各级人民政府及有关部门", "增强服务意识，按照减流程、减时限、减环节、减材料、优服务的原则，创新政务服务方式，提升政务服务效能，为市场主体提供规范、便利、高效的政务服务", .require⟩
theorem cases_06d138934ef5_20 : Cases norm_06d138934ef5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市政务服务和大数据管理部门应当组织完善全市统一的数据共享交换平台和信息共享机制，推进协调政务数据和公共服务数据的整合共享。 -/
def norm_06d138934ef5_22 : Norm := ⟨"市政务服务和大数据管理部门", "组织完善全市统一的数据共享交换平台和信息共享机制，推进协调政务数据和公共服务数据的整合共享", .require⟩
theorem cases_06d138934ef5_22 : Cases norm_06d138934ef5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府及有关部门应当建立规范化常态化政企沟通机制，为企业提供高效政务服务。 -/
def norm_06d138934ef5_25 : Norm := ⟨"各级人民政府及有关部门", "建立规范化常态化政企沟通机制，为企业提供高效政务服务", .require⟩
theorem cases_06d138934ef5_25 : Cases norm_06d138934ef5_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　行政执法机关应当加强协作，提高跨部门、跨领域联合检查效能。 -/
def norm_06d138934ef5_30 : Norm := ⟨"行政执法机关", "加强协作，提高跨部门、跨领域联合检查效能", .require⟩
theorem cases_06d138934ef5_30 : Cases norm_06d138934ef5_30 .aligned .opposed := obligation _ _

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
-/
/- 原文节选　第六条　市场监督管理主管部门应当加强电梯安全宣传教育，普及电梯安全知识。 -/
def norm_9e69ad47517e_6 : Norm := ⟨"市场监督管理主管部门", "加强电梯安全宣传教育，普及电梯安全知识", .require⟩
theorem cases_9e69ad47517e_6 : Cases norm_9e69ad47517e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　住宅建设单位应当按照法律、法规和电梯安全技术规范、相关标准等要求开展土建工程设计、施工。 -/
def norm_9e69ad47517e_7 : Norm := ⟨"住宅建设单位", "按照法律、法规和电梯安全技术规范、相关标准等要求开展土建工程设计、施工", .require⟩
theorem cases_9e69ad47517e_7 : Cases norm_9e69ad47517e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住宅建设单位应当按照国家有关电梯选型配置的具体规定和建设工程设计单位提出的电梯配置参数性能的意见，选择与建筑结构相适应，符合国家有关标准，满足消防、应急救援等要求的电梯。 -/
def norm_9e69ad47517e_8 : Norm := ⟨"住宅建设单位", "按照国家有关电梯选型配置的具体规定和建设工程设计单位提出的电梯配置参数性能的意见，选择与建筑结构相适应，符合国家有关标准，满足消防、应急救援等要求的电梯", .require⟩
theorem cases_9e69ad47517e_8 : Cases norm_9e69ad47517e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　电梯使用单位应当加强在极端天气易发、多发季节的电梯运行管理工作，根据气象预警和风险提示信息，及时采取临时停运等预防性措施，做好应急准备。 -/
def norm_9e69ad47517e_13 : Norm := ⟨"电梯使用单位", "加强在极端天气易发、多发季节的电梯运行管理工作，根据气象预警和风险提示信息，及时采取临时停运等预防性措施，做好应急准备", .require⟩
theorem cases_9e69ad47517e_13 : Cases norm_9e69ad47517e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场监督管理主管部门应当完善电梯安全智慧监管服务平台，及时汇集电梯运行监测、维护保养、检验、检测、应急处置等数据，实现电梯基础信息查询、运行状态监控、故障预警、数据收集统计分析等功能。 -/
def norm_9e69ad47517e_19 : Norm := ⟨"市场监督管理主管部门", "完善电梯安全智慧监管服务平台，及时汇集电梯运行监测、维护保养、检验、检测、应急处置等数据，实现电梯基础信息查询、运行状态监控、故障预警、数据收集统计分析等功能", .require⟩
theorem cases_9e69ad47517e_19 : Cases norm_9e69ad47517e_19 .aligned .opposed := obligation _ _

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
-/
/- 原文节选　第七条　村民委员会应当加强村民自建住房的自治管理，协助乡镇人民政府做好村民自建住房的管理和服务工作。 -/
def norm_c797a636dfcc_7 : Norm := ⟨"村民委员会", "加强村民自建住房的自治管理，协助乡镇人民政府做好村民自建住房的管理和服务工作", .require⟩
theorem cases_c797a636dfcc_7 : Cases norm_c797a636dfcc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　乡镇人民政府应当明确机构负责农村宅基地和农村自建住房建设审批和服务工作，加强农村自建住房的宣传和指导，简化审批流程和环节，建立统一窗口受理、多部门联动的联审联办制度，为村民提供便捷、高效的一站式服务。 -/
def norm_c797a636dfcc_12 : Norm := ⟨"乡镇人民政府", "明确机构负责农村宅基地和农村自建住房建设审批和服务工作，加强农村自建住房的宣传和指导，简化审批流程和环节，建立统一窗口受理、多部门联动的联审联办制度，为村民提供便捷、高效的一站式服务", .require⟩
theorem cases_c797a636dfcc_12 : Cases norm_c797a636dfcc_12 .aligned .opposed := obligation _ _

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
-/
/- 原文节选　第四条　县级以上人民政府应当加强城乡规划建设管理的组织领导，采取有效措施，做好城乡规划建设管理工作。 -/
def norm_fc9e81568cf3_4 : Norm := ⟨"县级以上人民政府", "加强城乡规划建设管理的组织领导，采取有效措施，做好城乡规划建设管理工作", .require⟩
theorem cases_fc9e81568cf3_4 : Cases norm_fc9e81568cf3_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其城乡规划主管部门应当加强对城乡规划编制、审批、实施、修改的监督检查。 -/
def norm_fc9e81568cf3_8 : Norm := ⟨"县级以上人民政府及其城乡规划主管部门", "加强对城乡规划编制、审批、实施、修改的监督检查", .require⟩
theorem cases_fc9e81568cf3_8 : Cases norm_fc9e81568cf3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当向本级人民代表大会常务委员会或者乡（镇）人民代表大会主席团报告城乡规划建设管理情况并接受监督。 -/
def norm_fc9e81568cf3_17 : Norm := ⟨"各级人民政府", "向本级人民代表大会常务委员会或者乡（镇）人民代表大会主席团报告城乡规划建设管理情况并接受监督", .require⟩
theorem cases_fc9e81568cf3_17 : Cases norm_fc9e81568cf3_17 .aligned .opposed := obligation _ _

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
-/
/- 原文节选　第五条　市人民政府应当加强对机动车停车管理工作的领导，建立综合协调机制，解决机动车停车管理工作中的重大问题。 -/
def norm_93cc26c20709_5 : Norm := ⟨"市人民政府", "加强对机动车停车管理工作的领导，建立综合协调机制，解决机动车停车管理工作中的重大问题", .require⟩
theorem cases_93cc26c20709_5 : Cases norm_93cc26c20709_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市城市管理部门应当会同公安、自然资源和规划等部门编制停车设施专项规划，报市人民政府批准后公布实施。 -/
def norm_93cc26c20709_8 : Norm := ⟨"市城市管理部门", "会同公安、自然资源和规划等部门编制停车设施专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_93cc26c20709_8 : Cases norm_93cc26c20709_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市城市管理部门应当健全城市智慧停车综合管理服务平台，推进城市停车管理与移动互联网融合发展，通过应用物联网、人工智能、车路协同等新技术，实现停车信息查询、泊位诱导、无感支付、反向寻车等功能，提高停车设施周转率。 -/
def norm_93cc26c20709_19 : Norm := ⟨"市城市管理部门", "健全城市智慧停车综合管理服务平台，推进城市停车管理与移动互联网融合发展，通过应用物联网、人工智能、车路协同等新技术，实现停车信息查询、泊位诱导、无感支付、反向寻车等功能，提高停车设施周转率", .require⟩
theorem cases_93cc26c20709_19 : Cases norm_93cc26c20709_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理部门应当建立机动车停车投诉举报制度，公布投诉举报方式，并对投诉举报及时处理。 -/
def norm_93cc26c20709_23 : Norm := ⟨"城市管理部门", "建立机动车停车投诉举报制度，公布投诉举报方式，并对投诉举报及时处理", .require⟩
theorem cases_93cc26c20709_23 : Cases norm_93cc26c20709_23 .aligned .opposed := obligation _ _

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
-/
/- 原文节选　第二十四条　交通运输主管部门应当根据公众出行需要，优化配置城市公共汽车客运资源，组织经营者提供大站快线、微循环线路、社区接驳班车、夜间班车以及定制线路等多样化城市公共汽车客运服务。 -/
def norm_010104d99d63_24 : Norm := ⟨"交通运输主管部门", "根据公众出行需要，优化配置城市公共汽车客运资源，组织经营者提供大站快线、微循环线路、社区接驳班车、夜间班车以及定制线路等多样化城市公共汽车客运服务", .require⟩
theorem cases_010104d99d63_24 : Cases norm_010104d99d63_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市公共汽车客运经营者应当按照有关规定定期维护和检测运营车辆，保证其技术性能和设施设备完好，符合机动车安全、污染物排放等标准。 -/
def norm_010104d99d63_26 : Norm := ⟨"城市公共汽车客运经营者", "按照有关规定定期维护和检测运营车辆，保证其技术性能和设施设备完好，符合机动车安全、污染物排放等标准", .require⟩
theorem cases_010104d99d63_26 : Cases norm_010104d99d63_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通运输主管部门应当对城市公共汽车客运经营者的运营情况进行监督检查，会同有关部门建立服务质量评价制度，定期对其服务质量进行评价并向社会公布。 -/
def norm_010104d99d63_33 : Norm := ⟨"交通运输主管部门", "对城市公共汽车客运经营者的运营情况进行监督检查，会同有关部门建立服务质量评价制度，定期对其服务质量进行评价并向社会公布", .require⟩
theorem cases_010104d99d63_33 : Cases norm_010104d99d63_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市公共汽车客运经营者应当在城市公共汽车客运车辆和场站醒目位置设置安全警示标识、安全疏散示意图等，为车辆配备灭火器、安全锤、车门紧急开启装置、安全隔离装置等安全应急设备，并定期检查、更换，保证安全应急设备处于良好状态。 -/
def norm_010104d99d63_36 : Norm := ⟨"城市公共汽车客运经营者", "在城市公共汽车客运车辆和场站醒目位置设置安全警示标识、安全疏散示意图等，为车辆配备灭火器、安全锤、车门紧急开启装置、安全隔离装置等安全应急设备，并定期检查、更换，保证安全应急设备处于良好状态", .require⟩
theorem cases_010104d99d63_36 : Cases norm_010104d99d63_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市公共汽车客运经营者应当依法建立重点岗位安全背景审查制度，加强驾驶员身心健康管理，加强城市公共汽车运行动态监控。 -/
def norm_010104d99d63_37 : Norm := ⟨"城市公共汽车客运经营者", "依法建立重点岗位安全背景审查制度，加强驾驶员身心健康管理，加强城市公共汽车运行动态监控", .require⟩
theorem cases_010104d99d63_37 : Cases norm_010104d99d63_37 .aligned .opposed := obligation _ _

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
-/
/- 原文节选　第十四条　任何单位和个人不得擅自占用城市道路、地下通道、人行天桥及其他公共场所设摊经营、兜售物品。 -/
def norm_f98936faa82b_14 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、地下通道、人行天桥及其他公共场所设摊经营、兜售物品", .forbid⟩
theorem cases_f98936faa82b_14 : Cases norm_f98936faa82b_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得在主要街道和重点区域上空新建架空管线设施。 -/
def norm_f98936faa82b_19 : Norm := ⟨"任何单位和个人", "在主要街道和重点区域上空新建架空管线设施", .forbid⟩
theorem cases_f98936faa82b_19 : Cases norm_f98936faa82b_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　任何单位和个人不得损坏或者擅自关闭、闲置、拆除环境卫生设施。 -/
def norm_f98936faa82b_29 : Norm := ⟨"任何单位和个人", "损坏或者擅自关闭、闲置、拆除环境卫生设施", .forbid⟩
theorem cases_f98936faa82b_29 : Cases norm_f98936faa82b_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　城市市容和环境卫生行政主管部门应当根据当地实际需要，按照规定的标准，建设、改造或者督促有关单位建设、改造公共厕所。 -/
def norm_f98936faa82b_30 : Norm := ⟨"城市市容和环境卫生行政主管部门", "根据当地实际需要，按照规定的标准，建设、改造或者督促有关单位建设、改造公共厕所", .require⟩
theorem cases_f98936faa82b_30 : Cases norm_f98936faa82b_30 .aligned .opposed := obligation _ _

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
-/
/- 原文节选　第二十五条　城市绿地养护管理单位应当按照责任划分和管理标准完善管理制度，对城市绿地进行养护管理，保持树木生长旺盛、花草整齐繁茂、绿化设施完好。 -/
def norm_64d87ce544c6_25 : Norm := ⟨"城市绿地养护管理单位", "按照责任划分和管理标准完善管理制度，对城市绿地进行养护管理，保持树木生长旺盛、花草整齐繁茂、绿化设施完好", .require⟩
theorem cases_64d87ce544c6_25 : Cases norm_64d87ce544c6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被。 -/
def norm_64d87ce544c6_26 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被", .forbid⟩
theorem cases_64d87ce544c6_26 : Cases norm_64d87ce544c6_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_64d87ce544c6_27 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_64d87ce544c6_27 : Cases norm_64d87ce544c6_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自移植、砍伐城市树木。 -/
def norm_64d87ce544c6_31 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐城市树木", .forbid⟩
theorem cases_64d87ce544c6_31 : Cases norm_64d87ce544c6_31 .opposed .aligned := prohibition _ _

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
-/
/- 原文节选　第八条　各级人民政府应当加强建设工地扬尘污染防治法律、法规的宣传教育。 -/
def norm_a44181cdb2bd_8 : Norm := ⟨"各级人民政府", "加强建设工地扬尘污染防治法律、法规的宣传教育", .require⟩
theorem cases_a44181cdb2bd_8 : Cases norm_a44181cdb2bd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当结合大气环境质量管理的要求，会同有关行政主管部门建立建设工地管理清单，实行分级分类动态管理，并将相关信息按照国家和省有关规定纳入生态环境监测网络。 -/
def norm_a44181cdb2bd_18 : Norm := ⟨"生态环境主管部门", "结合大气环境质量管理的要求，会同有关行政主管部门建立建设工地管理清单，实行分级分类动态管理，并将相关信息按照国家和省有关规定纳入生态环境监测网络", .require⟩
theorem cases_a44181cdb2bd_18 : Cases norm_a44181cdb2bd_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　负有建设工地扬尘污染防治监督管理职责的部门应当建立日常巡查制度，加强对建设工地扬尘污染防治的日常监督和现场检查。 -/
def norm_a44181cdb2bd_19 : Norm := ⟨"负有建设工地扬尘污染防治监督管理职责的部门", "建立日常巡查制度，加强对建设工地扬尘污染防治的日常监督和现场检查", .require⟩
theorem cases_a44181cdb2bd_19 : Cases norm_a44181cdb2bd_19 .aligned .opposed := obligation _ _

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
-/
/- 原文节选　第五条　市人民政府应当建立汝瓷文化保护发展统一协调机制，统筹全市汝瓷文化保护发展工作，协调解决跨区域、跨部门汝瓷文化保护发展中的重要问题。 -/
def norm_501c16c9925d_5 : Norm := ⟨"市人民政府", "建立汝瓷文化保护发展统一协调机制，统筹全市汝瓷文化保护发展工作，协调解决跨区域、跨部门汝瓷文化保护发展中的重要问题", .require⟩
theorem cases_501c16c9925d_5 : Cases norm_501c16c9925d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当对列入名录的汝瓷文化资源确定保护标志。 -/
def norm_501c16c9925d_16 : Norm := ⟨"市人民政府", "对列入名录的汝瓷文化资源确定保护标志", .require⟩
theorem cases_501c16c9925d_16 : Cases norm_501c16c9925d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当向列入汝瓷文化资源保护名录的技艺代表人颁发证书。 -/
def norm_501c16c9925d_19 : Norm := ⟨"市人民政府", "向列入汝瓷文化资源保护名录的技艺代表人颁发证书", .require⟩
theorem cases_501c16c9925d_19 : Cases norm_501c16c9925d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市标准化行政主管部门应当会同汝瓷行业协会，逐步建立完善非全手工技艺制作的汝瓷产品生产技术规范和管理规范，指导汝瓷生产单位和个人按照统一的产品生产技术规范和管理规范生产。 -/
def norm_501c16c9925d_27 : Norm := ⟨"市标准化行政主管部门", "会同汝瓷行业协会，逐步建立完善非全手工技艺制作的汝瓷产品生产技术规范和管理规范，指导汝瓷生产单位和个人按照统一的产品生产技术规范和管理规范生产", .require⟩
theorem cases_501c16c9925d_27 : Cases norm_501c16c9925d_27 .aligned .opposed := obligation _ _

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
-/
/- 原文节选　第十二条　纳入计划用水管理的取用水单位和个人应当按照批准的用水计划用水。 -/
def norm_e66fd5f03f7b_12 : Norm := ⟨"纳入计划用水管理的取用水单位和个人", "按照批准的用水计划用水", .require⟩
theorem cases_e66fd5f03f7b_12 : Cases norm_e66fd5f03f7b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　取用水单位和个人应当按照法律、法规和有关技术标准要求安装计量设施，并保证计量设施正常运行。 -/
def norm_e66fd5f03f7b_14 : Norm := ⟨"取用水单位和个人", "按照法律、法规和有关技术标准要求安装计量设施，并保证计量设施正常运行", .require⟩
theorem cases_e66fd5f03f7b_14 : Cases norm_e66fd5f03f7b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水行政主管部门应当督促、指导计划用水单位和个人按照有关规定定期开展水平衡测试，优化节水措施，提高用水效率。 -/
def norm_e66fd5f03f7b_24 : Norm := ⟨"水行政主管部门", "督促、指导计划用水单位和个人按照有关规定定期开展水平衡测试，优化节水措施，提高用水效率", .require⟩
theorem cases_e66fd5f03f7b_24 : Cases norm_e66fd5f03f7b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　采矿企业应当根据非常规水源利用规划，制定本企业矿井水综合利用方案，建设和完善矿井水综合利用设施，推进矿井水综合利用。 -/
def norm_e66fd5f03f7b_27 : Norm := ⟨"采矿企业", "根据非常规水源利用规划，制定本企业矿井水综合利用方案，建设和完善矿井水综合利用设施，推进矿井水综合利用", .require⟩
theorem cases_e66fd5f03f7b_27 : Cases norm_e66fd5f03f7b_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
