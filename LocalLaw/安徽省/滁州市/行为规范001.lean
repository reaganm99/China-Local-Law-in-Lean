import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
-/
/- 原文节选　第十七条　文化主管部门应当开展非物质文化遗产代表性项目和代表性传承人的数字化保护工作，运用文字、录音、录像、多媒体等方式，对其核心技艺进行全面记录，建立数据库。 -/
def norm_a13211c19c37_17 : Norm := ⟨"文化主管部门", "开展非物质文化遗产代表性项目和代表性传承人的数字化保护工作，运用文字、录音、录像、多媒体等方式，对其核心技艺进行全面记录，建立数据库", .require⟩
theorem cases_a13211c19c37_17 : Cases norm_a13211c19c37_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文化主管部门应当制定非物质文化遗产人才培养计划，组织代表性传承人进入高等院校、中等职业学校、研究机构学习、研修。 -/
def norm_a13211c19c37_18 : Norm := ⟨"文化主管部门", "制定非物质文化遗产人才培养计划，组织代表性传承人进入高等院校、中等职业学校、研究机构学习、研修", .require⟩
theorem cases_a13211c19c37_18 : Cases norm_a13211c19c37_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育主管部门应当引导中小学校将具有本地特色的非物质文化遗产知识纳入素质教育内容，采取课堂教学与社会实践相结合的方法，普及非物质文化遗产知识。 -/
def norm_a13211c19c37_23 : Norm := ⟨"教育主管部门", "引导中小学校将具有本地特色的非物质文化遗产知识纳入素质教育内容，采取课堂教学与社会实践相结合的方法，普及非物质文化遗产知识", .require⟩
theorem cases_a13211c19c37_23 : Cases norm_a13211c19c37_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文化主管部门应当建立本级非物质文化遗产代表性项目评估制度，定期对代表性项目的保护情况进行评估，评估结果向社会公布。 -/
def norm_a13211c19c37_28 : Norm := ⟨"文化主管部门", "建立本级非物质文化遗产代表性项目评估制度，定期对代表性项目的保护情况进行评估，评估结果向社会公布", .require⟩
theorem cases_a13211c19c37_28 : Cases norm_a13211c19c37_28 .aligned .opposed := obligation _ _

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
-/
/- 原文节选　第六条　市人民政府应当加强对明中都城和明皇陵遗址保护工作的领导，研究解决遗址保护中的重大问题，并给予政策和资金支持。 -/
def norm_71b5291fa827_6 : Norm := ⟨"市人民政府", "加强对明中都城和明皇陵遗址保护工作的领导，研究解决遗址保护中的重大问题，并给予政策和资金支持", .require⟩
theorem cases_71b5291fa827_6 : Cases norm_71b5291fa827_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县人民政府应当将明中都城和明皇陵遗址保护经费纳入年度财政预算。 -/
def norm_71b5291fa827_9 : Norm := ⟨"县人民政府", "将明中都城和明皇陵遗址保护经费纳入年度财政预算", .require⟩
theorem cases_71b5291fa827_9 : Cases norm_71b5291fa827_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县人民政府应当制定明中都城和明皇陵遗址安全应急预案。 -/
def norm_71b5291fa827_17 : Norm := ⟨"县人民政府", "制定明中都城和明皇陵遗址安全应急预案", .require⟩
theorem cases_71b5291fa827_17 : Cases norm_71b5291fa827_17 .aligned .opposed := obligation _ _

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
-/
/- 原文节选　第六条　村（居）民委员会应当引导村（居）民保护和合理利用乡村旅游资源，绿化美化乡村环境，将文明旅游、诚信经营纳入村规民约，协助有关部门和乡（镇）人民政府、街道办事处做好乡村旅游监督管理、纠纷处理等工作。 -/
def norm_6aea984817b4_6 : Norm := ⟨"村（居）民委员会", "引导村（居）民保护和合理利用乡村旅游资源，绿化美化乡村环境，将文明旅游、诚信经营纳入村规民约，协助有关部门和乡（镇）人民政府、街道办事处做好乡村旅游监督管理、纠纷处理等工作", .require⟩
theorem cases_6aea984817b4_6 : Cases norm_6aea984817b4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　乡村旅游有关行业组织应当发挥服务、引导、协调等作用，加强行业自律，规范行业竞争，促进诚信经营，开展行业交流和协作，维护会员的合法权益。 -/
def norm_6aea984817b4_7 : Norm := ⟨"乡村旅游有关行业组织", "发挥服务、引导、协调等作用，加强行业自律，规范行业竞争，促进诚信经营，开展行业交流和协作，维护会员的合法权益", .require⟩
theorem cases_6aea984817b4_7 : Cases norm_6aea984817b4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当协同推进乡村旅游资源的开发利用，鼓励引导市场主体参与乡村旅游开发建设。 -/
def norm_6aea984817b4_9 : Norm := ⟨"各级人民政府及其有关部门", "协同推进乡村旅游资源的开发利用，鼓励引导市场主体参与乡村旅游开发建设", .require⟩
theorem cases_6aea984817b4_9 : Cases norm_6aea984817b4_9 .aligned .opposed := obligation _ _

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
-/
/- 原文节选　第九条　各级人民政府及其有关部门应当构建亲清新型政商关系，建立常态高效的市场主体意见征集机制，采用多种方式及时倾听和回应市场主体的反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题，完善政策互动交流、服务评价和信息反馈机制。 -/
def norm_3a4a2cfe2c46_9 : Norm := ⟨"各级人民政府及其有关部门", "构建亲清新型政商关系，建立常态高效的市场主体意见征集机制，采用多种方式及时倾听和回应市场主体的反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题，完善政策互动交流、服务评价和信息反馈机制", .require⟩
theorem cases_3a4a2cfe2c46_9 : Cases norm_3a4a2cfe2c46_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级税务机关应当严格落实国家各项减税降费政策，简化办理手续，确保市场主体各项税费优惠应享尽享。 -/
def norm_3a4a2cfe2c46_20 : Norm := ⟨"各级税务机关", "严格落实国家各项减税降费政策，简化办理手续，确保市场主体各项税费优惠应享尽享", .require⟩
theorem cases_3a4a2cfe2c46_20 : Cases norm_3a4a2cfe2c46_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　数据管理部门应当建立政务信息资源归集、共享、交换和应用机制，建设数字政务公共平台，促进和规范公共数据共享和利用。 -/
def norm_3a4a2cfe2c46_30 : Norm := ⟨"数据管理部门", "建立政务信息资源归集、共享、交换和应用机制，建设数字政务公共平台，促进和规范公共数据共享和利用", .require⟩
theorem cases_3a4a2cfe2c46_30 : Cases norm_3a4a2cfe2c46_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　行政审批部门应当会同有关部门编制并公布行政审批中介服务事项清单，并实行动态管理。 -/
def norm_3a4a2cfe2c46_32 : Norm := ⟨"行政审批部门", "会同有关部门编制并公布行政审批中介服务事项清单，并实行动态管理", .require⟩
theorem cases_3a4a2cfe2c46_32 : Cases norm_3a4a2cfe2c46_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公共服务单位应当将供水、供电、供气、供热、排水与污水处理、通信接入工程纳入工程建设项目审批综合服务窗口，明确办理标准。 -/
def norm_3a4a2cfe2c46_35 : Norm := ⟨"公共服务单位", "将供水、供电、供气、供热、排水与污水处理、通信接入工程纳入工程建设项目审批综合服务窗口，明确办理标准", .require⟩
theorem cases_3a4a2cfe2c46_35 : Cases norm_3a4a2cfe2c46_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　综合行政执法部门和相关部门应当建立健全跨部门、跨区域行政执法协商联动、案件会商、信息共享机制。 -/
def norm_3a4a2cfe2c46_38 : Norm := ⟨"综合行政执法部门和相关部门", "建立健全跨部门、跨区域行政执法协商联动、案件会商、信息共享机制", .require⟩
theorem cases_3a4a2cfe2c46_38 : Cases norm_3a4a2cfe2c46_38 .aligned .opposed := obligation _ _

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
-/
/- 原文节选　第九条　物业服务行业协会应当加强行业自律，规范服务行为，促进物业服务行业健康发展。 -/
def norm_a25b383dc692_9 : Norm := ⟨"物业服务行业协会", "加强行业自律，规范服务行为，促进物业服务行业健康发展", .require⟩
theorem cases_a25b383dc692_9 : Cases norm_a25b383dc692_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_a25b383dc692_24 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_a25b383dc692_24 : Cases norm_a25b383dc692_24 .aligned .opposed := obligation _ _

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
-/
/- 原文节选　第二十七条　市人民政府应当建立光伏产业发展专家咨询机制，为光伏产业发展战略、决策提供专业支持。 -/
def norm_b70f48f99b83_27 : Norm := ⟨"市人民政府", "建立光伏产业发展专家咨询机制，为光伏产业发展战略、决策提供专业支持", .require⟩
theorem cases_b70f48f99b83_27 : Cases norm_b70f48f99b83_27 .aligned .opposed := obligation _ _

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
-/
/- 原文节选　第六条　家庭成员应当尊重、关心和照顾老年人，鼓励家庭成员与老年人共同居住或者就近居住。 -/
def norm_0b0baaf00115_6 : Norm := ⟨"家庭成员", "尊重、关心和照顾老年人，鼓励家庭成员与老年人共同居住或者就近居住", .require⟩
theorem cases_0b0baaf00115_6 : Cases norm_0b0baaf00115_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　人民政府应当加快健全覆盖城乡的三级养老服务网络，完善养老服务综合平台，整合养老服务资源信息，推进养老服务数据标准化和规范应用，实现养老服务信息与户籍、医疗、社会保险、社会救助等信息共享。 -/
def norm_0b0baaf00115_13 : Norm := ⟨"人民政府", "加快健全覆盖城乡的三级养老服务网络，完善养老服务综合平台，整合养老服务资源信息，推进养老服务数据标准化和规范应用，实现养老服务信息与户籍、医疗、社会保险、社会救助等信息共享", .require⟩
theorem cases_0b0baaf00115_13 : Cases norm_0b0baaf00115_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　养老机构应当参照国家统一的养老机构服务协议示范文本，与收住老年人或者其代理人签订服务协议，明确各方权利和义务，按照协议约定的内容以及建筑、消防、食品安全、医疗卫生、特种设备等法律、法规和强制性标准开展服务活动。 -/
def norm_0b0baaf00115_23 : Norm := ⟨"养老机构", "参照国家统一的养老机构服务协议示范文本，与收住老年人或者其代理人签订服务协议，明确各方权利和义务，按照协议约定的内容以及建筑、消防、食品安全、医疗卫生、特种设备等法律、法规和强制性标准开展服务活动", .require⟩
theorem cases_0b0baaf00115_23 : Cases norm_0b0baaf00115_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　养老机构应当保障老年人信息安全，建立老年人信息档案，收集、保管服务协议等相关资料。 -/
def norm_0b0baaf00115_24 : Norm := ⟨"养老机构", "保障老年人信息安全，建立老年人信息档案，收集、保管服务协议等相关资料", .require⟩
theorem cases_0b0baaf00115_24 : Cases norm_0b0baaf00115_24 .aligned .opposed := obligation _ _

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
-/
/- 原文节选　第二十七条　任何单位和个人不得擅自砍伐、移植城市绿化树木。 -/
def norm_49cd2bc0ffd3_27 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植城市绿化树木", .forbid⟩
theorem cases_49cd2bc0ffd3_27 : Cases norm_49cd2bc0ffd3_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　城市绿化行政主管部门应当会同林业等有关部门加强对城市绿化植物病虫害的防治指导，推广生物防治技术，建立病情和植物病虫害疫情监测预报网络，健全有害生物预警预防控制体系，做好植物检疫和有害生物防治。 -/
def norm_49cd2bc0ffd3_30 : Norm := ⟨"城市绿化行政主管部门", "会同林业等有关部门加强对城市绿化植物病虫害的防治指导，推广生物防治技术，建立病情和植物病虫害疫情监测预报网络，健全有害生物预警预防控制体系，做好植物检疫和有害生物防治", .require⟩
theorem cases_49cd2bc0ffd3_30 : Cases norm_49cd2bc0ffd3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市绿化行政主管部门应当对城市古树名木以及树龄在五十年以上的古树后备资源进行鉴定、定级，建立档案，设立标志，划定保护范围，明确养护管理责任人，进行重点保护。 -/
def norm_49cd2bc0ffd3_31 : Norm := ⟨"城市绿化行政主管部门", "对城市古树名木以及树龄在五十年以上的古树后备资源进行鉴定、定级，建立档案，设立标志，划定保护范围，明确养护管理责任人，进行重点保护", .require⟩
theorem cases_49cd2bc0ffd3_31 : Cases norm_49cd2bc0ffd3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市绿化行政主管部门应当加强对城市绿化资源的调查、监测和监控，建立城市绿化管理信息系统，依法及时向社会公布绿化规划、建设、养护和管理的相关信息。 -/
def norm_49cd2bc0ffd3_32 : Norm := ⟨"城市绿化行政主管部门", "加强对城市绿化资源的调查、监测和监控，建立城市绿化管理信息系统，依法及时向社会公布绿化规划、建设、养护和管理的相关信息", .require⟩
theorem cases_49cd2bc0ffd3_32 : Cases norm_49cd2bc0ffd3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市绿化行政主管部门应当加强对城市绿化工作的监督检查，密切与公安、林业、行政执法等部门的工作协调，建立信息共享、案情通报、案件移送等制度，依法查处城市绿化违法行为。 -/
def norm_49cd2bc0ffd3_33 : Norm := ⟨"城市绿化行政主管部门", "加强对城市绿化工作的监督检查，密切与公安、林业、行政执法等部门的工作协调，建立信息共享、案情通报、案件移送等制度，依法查处城市绿化违法行为", .require⟩
theorem cases_49cd2bc0ffd3_33 : Cases norm_49cd2bc0ffd3_33 .aligned .opposed := obligation _ _

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
-/
/- 原文节选　第五条　各级人民政府应当加强扬尘污染防治法律法规的宣传教育，增强全社会自觉防治扬尘污染的意识。 -/
def norm_ad7f44e6dc70_5 : Norm := ⟨"各级人民政府", "加强扬尘污染防治法律法规的宣传教育，增强全社会自觉防治扬尘污染的意识", .require⟩
theorem cases_ad7f44e6dc70_5 : Cases norm_ad7f44e6dc70_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　企业事业单位和其他生产经营者应当自觉履行扬尘污染防治义务，采取有效措施，防止、减少扬尘污染，对污染所造成的损害依法承担责任。 -/
def norm_ad7f44e6dc70_6 : Norm := ⟨"企业事业单位和其他生产经营者", "自觉履行扬尘污染防治义务，采取有效措施，防止、减少扬尘污染，对污染所造成的损害依法承担责任", .require⟩
theorem cases_ad7f44e6dc70_6 : Cases norm_ad7f44e6dc70_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当在施工合同中明确施工单位扬尘污染防治责任，并将扬尘污染防治费用纳入工程安全文明施工措施费，作为不可竞争费用纳入工程建设成本，足额拨付施工单位，专款专用。 -/
def norm_ad7f44e6dc70_9 : Norm := ⟨"建设单位", "在施工合同中明确施工单位扬尘污染防治责任，并将扬尘污染防治费用纳入工程安全文明施工措施费，作为不可竞争费用纳入工程建设成本，足额拨付施工单位，专款专用", .require⟩
theorem cases_ad7f44e6dc70_9 : Cases norm_ad7f44e6dc70_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　负有扬尘污染防治监督管理职责的部门应当依法对扬尘污染防治工作实施监督管理和现场检查。 -/
def norm_ad7f44e6dc70_27 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法对扬尘污染防治工作实施监督管理和现场检查", .require⟩
theorem cases_ad7f44e6dc70_27 : Cases norm_ad7f44e6dc70_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　环境保护主管部门应当会同有关部门确定并公布本年度重点扬尘污染源，对被列为重点扬尘污染源的单位实行重点监管。 -/
def norm_ad7f44e6dc70_28 : Norm := ⟨"环境保护主管部门", "会同有关部门确定并公布本年度重点扬尘污染源，对被列为重点扬尘污染源的单位实行重点监管", .require⟩
theorem cases_ad7f44e6dc70_28 : Cases norm_ad7f44e6dc70_28 .aligned .opposed := obligation _ _

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
-/
/- 原文节选　第八条　公民应当具有符合社会主义核心价值观要求的基本行为规范和文明素养。 -/
def norm_1b32cbeff3d9_8 : Norm := ⟨"公民", "具有符合社会主义核心价值观要求的基本行为规范和文明素养", .require⟩
theorem cases_1b32cbeff3d9_8 : Cases norm_1b32cbeff3d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　互联网信息管理部门应当完善网络信息监管机制，引导文明上网，净化网络空间，推动网络文明建设。 -/
def norm_1b32cbeff3d9_16 : Norm := ⟨"互联网信息管理部门", "完善网络信息监管机制，引导文明上网，净化网络空间，推动网络文明建设", .require⟩
theorem cases_1b32cbeff3d9_16 : Cases norm_1b32cbeff3d9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关交通管理部门应当科学设置交通信号，完善道路监控系统建设，加强交通管理和文明出行宣传，及时记录、制止交通出行不文明行为，依法查处交通违法行为。 -/
def norm_1b32cbeff3d9_17 : Norm := ⟨"公安机关交通管理部门", "科学设置交通信号，完善道路监控系统建设，加强交通管理和文明出行宣传，及时记录、制止交通出行不文明行为，依法查处交通违法行为", .require⟩
theorem cases_1b32cbeff3d9_17 : Cases norm_1b32cbeff3d9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市管理行政执法部门应当完善市容环境管理网络，加强监管、依法查处城市管理中的不文明行为。 -/
def norm_1b32cbeff3d9_18 : Norm := ⟨"城市管理行政执法部门", "完善市容环境管理网络，加强监管、依法查处城市管理中的不文明行为", .require⟩
theorem cases_1b32cbeff3d9_18 : Cases norm_1b32cbeff3d9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　物业服务企业应当及时劝阻、制止物业管理区域内的不文明行为，劝阻、制止无效的，及时向有关行政主管部门报告。 -/
def norm_1b32cbeff3d9_23 : Norm := ⟨"物业服务企业", "及时劝阻、制止物业管理区域内的不文明行为，劝阻、制止无效的，及时向有关行政主管部门报告", .require⟩
theorem cases_1b32cbeff3d9_23 : Cases norm_1b32cbeff3d9_23 .aligned .opposed := obligation _ _

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
-/
/- 原文节选　第七条　市人民政府应当将风景名胜区的保护工作纳入国民经济和社会发展规划。 -/
def norm_a247c38206bb_7 : Norm := ⟨"市人民政府", "将风景名胜区的保护工作纳入国民经济和社会发展规划", .require⟩
theorem cases_a247c38206bb_7 : Cases norm_a247c38206bb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　风景名胜区管理机构应当按照风景名胜区规划编制年度建设计划，报市人民政府批准后组织实施。 -/
def norm_a247c38206bb_13 : Norm := ⟨"风景名胜区管理机构", "按照风景名胜区规划编制年度建设计划，报市人民政府批准后组织实施", .require⟩
theorem cases_a247c38206bb_13 : Cases norm_a247c38206bb_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　风景名胜区管理机构应当严格保护风景名胜区内的古建筑、古遗址、摩崖石刻等文物古迹，划定具体保护范围，作出标志说明，制定保护措施。 -/
def norm_a247c38206bb_22 : Norm := ⟨"风景名胜区管理机构", "严格保护风景名胜区内的古建筑、古遗址、摩崖石刻等文物古迹，划定具体保护范围，作出标志说明，制定保护措施", .require⟩
theorem cases_a247c38206bb_22 : Cases norm_a247c38206bb_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　风景名胜区管理机构应当做好风景名胜区绿化、护林、防火、水土保持、病虫害防治等工作，保护野生动物生长栖息环境和野生植物生长环境。 -/
def norm_a247c38206bb_31 : Norm := ⟨"风景名胜区管理机构", "做好风景名胜区绿化、护林、防火、水土保持、病虫害防治等工作，保护野生动物生长栖息环境和野生植物生长环境", .require⟩
theorem cases_a247c38206bb_31 : Cases norm_a247c38206bb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　风景名胜区管理机构应当按照风景名胜区规划要求，合理利用风景名胜资源，培育文化旅游产业，建设智慧景区，发挥综合效益。 -/
def norm_a247c38206bb_32 : Norm := ⟨"风景名胜区管理机构", "按照风景名胜区规划要求，合理利用风景名胜资源，培育文化旅游产业，建设智慧景区，发挥综合效益", .require⟩
theorem cases_a247c38206bb_32 : Cases norm_a247c38206bb_32 .aligned .opposed := obligation _ _

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
-/
/- 原文节选　第五条　餐饮行业协会应当发挥行业自律作用，推广减少餐厨垃圾产生的技术和方法，将餐厨垃圾管理纳入行业激励范围。 -/
def norm_c34574dd3030_5 : Norm := ⟨"餐饮行业协会", "发挥行业自律作用，推广减少餐厨垃圾产生的技术和方法，将餐厨垃圾管理纳入行业激励范围", .require⟩
theorem cases_c34574dd3030_5 : Cases norm_c34574dd3030_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当制定餐厨垃圾管理和利用的具体实施办法。 -/
def norm_c34574dd3030_23 : Norm := ⟨"市人民政府", "制定餐厨垃圾管理和利用的具体实施办法", .require⟩
theorem cases_c34574dd3030_23 : Cases norm_c34574dd3030_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
