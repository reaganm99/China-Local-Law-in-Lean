import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
-/
/- 原文节选　第四条　市人民政府应当梳理涉及物业管理的行政处罚事项和执法主体，列出清单，并予以公布。 -/
def norm_1a4ffbbdf7ea_4 : Norm := ⟨"市人民政府", "梳理涉及物业管理的行政处罚事项和执法主体，列出清单，并予以公布", .require⟩
theorem cases_1a4ffbbdf7ea_4 : Cases norm_1a4ffbbdf7ea_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市建设主管部门应当建立物业管理数字化平台，推进智慧物业建设，提高物业管理水平。 -/
def norm_1a4ffbbdf7ea_6 : Norm := ⟨"市建设主管部门", "建立物业管理数字化平台，推进智慧物业建设，提高物业管理水平", .require⟩
theorem cases_1a4ffbbdf7ea_6 : Cases norm_1a4ffbbdf7ea_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　物业服务行业协会应当加强行业自律，开展业务培训，协助处理物业管理纠纷，促进行业健康有序发展。 -/
def norm_1a4ffbbdf7ea_7 : Norm := ⟨"物业服务行业协会", "加强行业自律，开展业务培训，协助处理物业管理纠纷，促进行业健康有序发展", .require⟩
theorem cases_1a4ffbbdf7ea_7 : Cases norm_1a4ffbbdf7ea_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　建设单位应当按照国家和省的规定，承担住宅物业的保修责任。 -/
def norm_1a4ffbbdf7ea_29 : Norm := ⟨"建设单位", "按照国家和省的规定，承担住宅物业的保修责任", .require⟩
theorem cases_1a4ffbbdf7ea_29 : Cases norm_1a4ffbbdf7ea_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　业主应当按照约定支付物业费。 -/
def norm_1a4ffbbdf7ea_31 : Norm := ⟨"业主", "按照约定支付物业费", .require⟩
theorem cases_1a4ffbbdf7ea_31 : Cases norm_1a4ffbbdf7ea_31 .aligned .opposed := obligation _ _

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
-/
/- 原文节选　第三条　住房租赁当事人应当订立租赁合同。 -/
def norm_9ec12d692b17_3 : Norm := ⟨"住房租赁当事人", "订立租赁合同", .require⟩
theorem cases_9ec12d692b17_3 : Cases norm_9ec12d692b17_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　住房承租人和实际使用人不得利用承租住房从事违背公序良俗的活动。 -/
def norm_9ec12d692b17_5 : Norm := ⟨"住房承租人和实际使用人", "利用承租住房从事违背公序良俗的活动", .forbid⟩
theorem cases_9ec12d692b17_5 : Cases norm_9ec12d692b17_5 .opposed .aligned := prohibition _ _

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
-/
/- 原文节选　第二十五条　市场监督管理部门应当加强对学校、幼儿园、托育机构及其食品供应单位、周边商铺的食品安全检查。 -/
def norm_7c267787f2b9_25 : Norm := ⟨"市场监督管理部门", "加强对学校、幼儿园、托育机构及其食品供应单位、周边商铺的食品安全检查", .require⟩
theorem cases_7c267787f2b9_25 : Cases norm_7c267787f2b9_25 .aligned .opposed := obligation _ _

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
-/
/- 原文节选　第十三条　公办学校应当在保障校园安全、维护正常教学秩序的前提下，创造条件向公众开放体育设施。 -/
def norm_fa5b38d0eb39_13 : Norm := ⟨"公办学校", "在保障校园安全、维护正常教学秩序的前提下，创造条件向公众开放体育设施", .require⟩
theorem cases_fa5b38d0eb39_13 : Cases norm_fa5b38d0eb39_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　体育主管部门应当推行国家体育锻炼标准和大众体育运动水平等级评定制度，开展公益性体育技能培训。 -/
def norm_fa5b38d0eb39_14 : Norm := ⟨"体育主管部门", "推行国家体育锻炼标准和大众体育运动水平等级评定制度，开展公益性体育技能培训", .require⟩
theorem cases_fa5b38d0eb39_14 : Cases norm_fa5b38d0eb39_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　体育主管部门应当建立和完善社会体育指导员制度，在村（社区）配备相应数量的社会体育指导员，组织社会体育指导员开展传授健身技能、普及健身知识等志愿服务。 -/
def norm_fa5b38d0eb39_15 : Norm := ⟨"体育主管部门", "建立和完善社会体育指导员制度，在村（社区）配备相应数量的社会体育指导员，组织社会体育指导员开展传授健身技能、普及健身知识等志愿服务", .require⟩
theorem cases_fa5b38d0eb39_15 : Cases norm_fa5b38d0eb39_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　体育主管部门应当会同有关部门，结合本地传统文化、旅游休闲等资源，培育具有区域特色的群众性体育活动品牌。 -/
def norm_fa5b38d0eb39_16 : Norm := ⟨"体育主管部门", "会同有关部门，结合本地传统文化、旅游休闲等资源，培育具有区域特色的群众性体育活动品牌", .require⟩
theorem cases_fa5b38d0eb39_16 : Cases norm_fa5b38d0eb39_16 .aligned .opposed := obligation _ _

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
-/
/- 原文节选　第十五条　各级人民政府应当为未成年人、老年人、残疾人和流动人口等群体，提供便利可及的公共文化服务。 -/
def norm_261dd8764af0_15 : Norm := ⟨"各级人民政府", "为未成年人、老年人、残疾人和流动人口等群体，提供便利可及的公共文化服务", .require⟩
theorem cases_261dd8764af0_15 : Cases norm_261dd8764af0_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　文化主管部门和其他有关部门应当建立完善文化志愿者注册招募、服务记录、管理评价和激励保障机制。 -/
def norm_261dd8764af0_22 : Norm := ⟨"文化主管部门和其他有关部门", "建立完善文化志愿者注册招募、服务记录、管理评价和激励保障机制", .require⟩
theorem cases_261dd8764af0_22 : Cases norm_261dd8764af0_22 .aligned .opposed := obligation _ _

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
-/
/- 原文节选　第七条　养犬的个人应当具有完全民事行为能力，在本市有固定住所。 -/
def norm_9afbb6882797_7 : Norm := ⟨"养犬的个人", "具有完全民事行为能力，在本市有固定住所", .require⟩
theorem cases_9afbb6882797_7 : Cases norm_9afbb6882797_7 .aligned .opposed := obligation _ _

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_75f964af02f9_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_75f964af02f9_5 : Cases norm_75f964af02f9_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市人民代表大会常务委员会应当根据需要及时组织开展地方性法规清理工作。 -/
def norm_75f964af02f9_59 : Norm := ⟨"市人民代表大会常务委员会", "根据需要及时组织开展地方性法规清理工作", .require⟩
theorem cases_75f964af02f9_59 : Cases norm_75f964af02f9_59 .aligned .opposed := obligation _ _

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
-/
/- 原文节选　第七条　市自然资源和规划部门应当会同南湖管理机构组织编制南湖保护规划。 -/
def norm_44e3c0022ed4_7 : Norm := ⟨"市自然资源和规划部门", "会同南湖管理机构组织编制南湖保护规划", .require⟩
theorem cases_44e3c0022ed4_7 : Cases norm_44e3c0022ed4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当对南湖保护规划的实施情况和资源保护状况进行监督检查和评估。 -/
def norm_44e3c0022ed4_10 : Norm := ⟨"市人民政府", "对南湖保护规划的实施情况和资源保护状况进行监督检查和评估", .require⟩
theorem cases_44e3c0022ed4_10 : Cases norm_44e3c0022ed4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　南湖管理机构应当对南湖的自然、人文资源等进行调查和登记，建立档案，落实相应的管理和利用措施。 -/
def norm_44e3c0022ed4_11 : Norm := ⟨"南湖管理机构", "对南湖的自然、人文资源等进行调查和登记，建立档案，落实相应的管理和利用措施", .require⟩
theorem cases_44e3c0022ed4_11 : Cases norm_44e3c0022ed4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当划定嘉兴南湖中共“一大”会址、南湖革命纪念馆的保护控制范围，予以公告。 -/
def norm_44e3c0022ed4_12 : Norm := ⟨"市人民政府", "划定嘉兴南湖中共“一大”会址、南湖革命纪念馆的保护控制范围，予以公告", .require⟩
theorem cases_44e3c0022ed4_12 : Cases norm_44e3c0022ed4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　南湖管理机构应当加强对南湖水体的保护力度，保持南湖水域清洁，防止污染。 -/
def norm_44e3c0022ed4_14 : Norm := ⟨"南湖管理机构", "加强对南湖水体的保护力度，保持南湖水域清洁，防止污染", .require⟩
theorem cases_44e3c0022ed4_14 : Cases norm_44e3c0022ed4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　南湖管理机构应当根据南湖保护规划，在南湖水域合理布局体现嘉兴特色的水生植物，并合理配置能够改善水体质量的水生动植物。 -/
def norm_44e3c0022ed4_15 : Norm := ⟨"南湖管理机构", "根据南湖保护规划，在南湖水域合理布局体现嘉兴特色的水生植物，并合理配置能够改善水体质量的水生动植物", .require⟩
theorem cases_44e3c0022ed4_15 : Cases norm_44e3c0022ed4_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　南湖管理机构应当按照规定配备或者建设必要的通讯、应急、残疾人无障碍通道、救援救助等服务设施，建立标识系统。 -/
def norm_44e3c0022ed4_22 : Norm := ⟨"南湖管理机构", "按照规定配备或者建设必要的通讯、应急、残疾人无障碍通道、救援救助等服务设施，建立标识系统", .require⟩
theorem cases_44e3c0022ed4_22 : Cases norm_44e3c0022ed4_22 .aligned .opposed := obligation _ _

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
-/
/- 原文节选　第六条　有关行业协会应当加强对本行业内危险化学品安全管理工作的指导培训，协助应急管理等部门做好有关工作。 -/
def norm_7077e3a24dc4_6 : Norm := ⟨"有关行业协会", "加强对本行业内危险化学品安全管理工作的指导培训，协助应急管理等部门做好有关工作", .require⟩
theorem cases_7077e3a24dc4_6 : Cases norm_7077e3a24dc4_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　危险化学品单位应当加强企业安全生产标准化建设，提高安全管理水平和事故防范能力。 -/
def norm_7077e3a24dc4_10 : Norm := ⟨"危险化学品单位", "加强企业安全生产标准化建设，提高安全管理水平和事故防范能力", .require⟩
theorem cases_7077e3a24dc4_10 : Cases norm_7077e3a24dc4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　危险化学品单位应当开展安全风险因素辨识和分级，制定风险管控措施，并向从业人员公布主要风险点、风险类别、风险等级和应急措施。 -/
def norm_7077e3a24dc4_11 : Norm := ⟨"危险化学品单位", "开展安全风险因素辨识和分级，制定风险管控措施，并向从业人员公布主要风险点、风险类别、风险等级和应急措施", .require⟩
theorem cases_7077e3a24dc4_11 : Cases norm_7077e3a24dc4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　产生废弃危险化学品的单位应当按照国家有关规定处置废弃危险化学品及其包装物、容器。 -/
def norm_7077e3a24dc4_15 : Norm := ⟨"产生废弃危险化学品的单位", "按照国家有关规定处置废弃危险化学品及其包装物、容器", .require⟩
theorem cases_7077e3a24dc4_15 : Cases norm_7077e3a24dc4_15 .aligned .opposed := obligation _ _

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
-/
/- 原文节选　第八条　网格化服务管理主管部门应当会同有关职能部门制定网格化服务管理事项清单，向社会公布后实施。 -/
def norm_e11cdba5adc5_8 : Norm := ⟨"网格化服务管理主管部门", "会同有关职能部门制定网格化服务管理事项清单，向社会公布后实施", .require⟩
theorem cases_e11cdba5adc5_8 : Cases norm_e11cdba5adc5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　网格化服务管理主管部门应当建立网格事项分层分类办理机制，厘清不同层级、部门之间职责边界，完善信息收集、问题发现、事件上报、任务交办、协同处置、结果反馈等工作流程。 -/
def norm_e11cdba5adc5_10 : Norm := ⟨"网格化服务管理主管部门", "建立网格事项分层分类办理机制，厘清不同层级、部门之间职责边界，完善信息收集、问题发现、事件上报、任务交办、协同处置、结果反馈等工作流程", .require⟩
theorem cases_e11cdba5adc5_10 : Cases norm_e11cdba5adc5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　网格化服务管理主管部门应当依托一体化智能化公共数据平台，加强数字化建设，完善网格化服务管理信息平台，加强数据归集、回流、开发、利用，为网格化服务管理工作提供数据支撑。 -/
def norm_e11cdba5adc5_16 : Norm := ⟨"网格化服务管理主管部门", "依托一体化智能化公共数据平台，加强数字化建设，完善网格化服务管理信息平台，加强数据归集、回流、开发、利用，为网格化服务管理工作提供数据支撑", .require⟩
theorem cases_e11cdba5adc5_16 : Cases norm_e11cdba5adc5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网格化服务管理主管部门应当建立数据安全管理和应急处置机制，保障数据安全。 -/
def norm_e11cdba5adc5_17 : Norm := ⟨"网格化服务管理主管部门", "建立数据安全管理和应急处置机制，保障数据安全", .require⟩
theorem cases_e11cdba5adc5_17 : Cases norm_e11cdba5adc5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　网格化服务管理主管部门应当会同相关职能部门开展业务培训，提升综合素质和能力，提高服务管理水平。 -/
def norm_e11cdba5adc5_21 : Norm := ⟨"网格化服务管理主管部门", "会同相关职能部门开展业务培训，提升综合素质和能力，提高服务管理水平", .require⟩
theorem cases_e11cdba5adc5_21 : Cases norm_e11cdba5adc5_21 .aligned .opposed := obligation _ _

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
-/
/- 原文节选　第五条　建设主管部门应当会同有关部门通过座谈会、论证会等形式征求意见，组织编制行道树树种规划，报同级人民政府批准后公布实施。 -/
def norm_410af4dcbffe_5 : Norm := ⟨"建设主管部门", "会同有关部门通过座谈会、论证会等形式征求意见，组织编制行道树树种规划，报同级人民政府批准后公布实施", .require⟩
theorem cases_410af4dcbffe_5 : Cases norm_410af4dcbffe_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市建设主管部门应当建立绿化工程质量评估机制，推进绿化行业信用监管。 -/
def norm_410af4dcbffe_7 : Norm := ⟨"市建设主管部门", "建立绿化工程质量评估机制，推进绿化行业信用监管", .require⟩
theorem cases_410af4dcbffe_7 : Cases norm_410af4dcbffe_7 .aligned .opposed := obligation _ _

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
-/
/- 原文节选　第四条　市人民政府应当加强对大运河遗产保护的组织领导。 -/
def norm_0731239c3c7e_4 : Norm := ⟨"市人民政府", "加强对大运河遗产保护的组织领导", .require⟩
theorem cases_0731239c3c7e_4 : Cases norm_0731239c3c7e_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文物主管部门应当会同有关部门，组织编制嘉兴市大运河世界文化遗产保护规划（以下简称市大运河遗产保护规划），报市人民政府批准后实施。 -/
def norm_0731239c3c7e_8 : Norm := ⟨"市文物主管部门", "会同有关部门，组织编制嘉兴市大运河世界文化遗产保护规划（以下简称市大运河遗产保护规划），报市人民政府批准后实施", .require⟩
theorem cases_0731239c3c7e_8 : Cases norm_0731239c3c7e_8 .aligned .opposed := obligation _ _

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
-/
/- 原文节选　第六条　市精神文明建设工作机构应当会同有关部门组织制定公共文明行为公约。 -/
def norm_93a09c89a283_6 : Norm := ⟨"市精神文明建设工作机构", "会同有关部门组织制定公共文明行为公约", .require⟩
theorem cases_93a09c89a283_6 : Cases norm_93a09c89a283_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　互联网租赁非机动车经营者应当科学、有序投放车辆，采用设置电子围栏等技术规范停放秩序。 -/
def norm_93a09c89a283_11 : Norm := ⟨"互联网租赁非机动车经营者", "科学、有序投放车辆，采用设置电子围栏等技术规范停放秩序", .require⟩
theorem cases_93a09c89a283_11 : Cases norm_93a09c89a283_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有条件的场所和单位应当配备自动体外除颤仪等急救设备。 -/
def norm_93a09c89a283_19 : Norm := ⟨"有条件的场所和单位", "配备自动体外除颤仪等急救设备", .require⟩
theorem cases_93a09c89a283_19 : Cases norm_93a09c89a283_19 .aligned .opposed := obligation _ _

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
-/
/- 原文节选　第四条　市人民政府应当加强对智能网联车辆道路测试与应用促进工作的领导，协调解决重大问题，制定促进智能网联车辆产业发展的政策措施，优化产业发展环境。 -/
def norm_2a059e1b9798_4 : Norm := ⟨"市人民政府", "加强对智能网联车辆道路测试与应用促进工作的领导，协调解决重大问题，制定促进智能网联车辆产业发展的政策措施，优化产业发展环境", .require⟩
theorem cases_2a059e1b9798_4 : Cases norm_2a059e1b9798_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市经济和信息化部门应当会同市公安、市交通运输、市住房和城乡建设部门根据国家和省有关规定制定道路测试与应用管理的具体办法。 -/
def norm_2a059e1b9798_6 : Norm := ⟨"市经济和信息化部门", "会同市公安、市交通运输、市住房和城乡建设部门根据国家和省有关规定制定道路测试与应用管理的具体办法", .require⟩
theorem cases_2a059e1b9798_6 : Cases norm_2a059e1b9798_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　桐乡市人民政府应当加强智能网联车辆基础设施建设与智慧城市基础设施建设衔接融合，充分利用现有道路开展智能化路侧基础设施建设，推动交通信号机和交通标志标识等联网改造，实现与城市级平台互联互通，探索建立多杆合一、多感合一等发展模式。 -/
def norm_2a059e1b9798_13 : Norm := ⟨"桐乡市人民政府", "加强智能网联车辆基础设施建设与智慧城市基础设施建设衔接融合，充分利用现有道路开展智能化路侧基础设施建设，推动交通信号机和交通标志标识等联网改造，实现与城市级平台互联互通，探索建立多杆合一、多感合一等发展模式", .require⟩
theorem cases_2a059e1b9798_13 : Cases norm_2a059e1b9798_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　桐乡市人民政府及其有关部门应当通过政策支持、市场培育等方式，促进智能网联车辆检验检测产业发展，构建智能网联车辆测试评价体系，提升智能网联车辆以及关键零部件的测试评价与检测认证能力。 -/
def norm_2a059e1b9798_15 : Norm := ⟨"桐乡市人民政府及其有关部门", "通过政策支持、市场培育等方式，促进智能网联车辆检验检测产业发展，构建智能网联车辆测试评价体系，提升智能网联车辆以及关键零部件的测试评价与检测认证能力", .require⟩
theorem cases_2a059e1b9798_15 : Cases norm_2a059e1b9798_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　桐乡市人民政府应当推动政策、数据、标准、场景等异地互联互通互认共享，为多场景、多领域、跨区域的智能网联车辆道路测试与应用提供支持。 -/
def norm_2a059e1b9798_16 : Norm := ⟨"桐乡市人民政府", "推动政策、数据、标准、场景等异地互联互通互认共享，为多场景、多领域、跨区域的智能网联车辆道路测试与应用提供支持", .require⟩
theorem cases_2a059e1b9798_16 : Cases norm_2a059e1b9798_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当依托一体化智能化公共数据平台，统筹建立智能网联车辆道路测试与应用服务管理平台，依法处理智能网联车辆道路测试、应用活动信息和有关基础设施信息，开展智能网联车辆道路测试与应用监督管理和应急处置，支持车辆安全运行。 -/
def norm_2a059e1b9798_18 : Norm := ⟨"市人民政府", "依托一体化智能化公共数据平台，统筹建立智能网联车辆道路测试与应用服务管理平台，依法处理智能网联车辆道路测试、应用活动信息和有关基础设施信息，开展智能网联车辆道路测试与应用监督管理和应急处置，支持车辆安全运行", .require⟩
theorem cases_2a059e1b9798_18 : Cases norm_2a059e1b9798_18 .aligned .opposed := obligation _ _

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
-/
/- 原文节选　第十四条　市城市管理部门应当依托一体化智能化公共数据平台，建立市级智慧停车平台，为社会公众提供信息查询、停车引导等服务。 -/
def norm_b6589fee1801_14 : Norm := ⟨"市城市管理部门", "依托一体化智能化公共数据平台，建立市级智慧停车平台，为社会公众提供信息查询、停车引导等服务", .require⟩
theorem cases_b6589fee1801_14 : Cases norm_b6589fee1801_14 .aligned .opposed := obligation _ _

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
-/
/- 原文节选　第十四条　市场监督管理部门应当会同有关部门推动完善知识产权价值评估制度，推进知识产权评估标准化，引进和培育具有较强公信力和市场认可度的评估机构，为金融机构开展知识产权质押融资、知识产权保险、知识产权证券化等业务提供支撑。 -/
def norm_5af9795e48ed_14 : Norm := ⟨"市场监督管理部门", "会同有关部门推动完善知识产权价值评估制度，推进知识产权评估标准化，引进和培育具有较强公信力和市场认可度的评估机构，为金融机构开展知识产权质押融资、知识产权保险、知识产权证券化等业务提供支撑", .require⟩
theorem cases_5af9795e48ed_14 : Cases norm_5af9795e48ed_14 .aligned .opposed := obligation _ _

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
-/
/- 原文节选　第六条　各级人民政府及其有关部门应当加强秸秆露天禁烧的宣传教育，普及秸秆综合利用知识，引导公民、企业等参与秸秆露天禁烧和综合利用工作，增强全社会的生态保护意识和法治观念。 -/
def norm_29dd184984ab_6 : Norm := ⟨"各级人民政府及其有关部门", "加强秸秆露天禁烧的宣传教育，普及秸秆综合利用知识，引导公民、企业等参与秸秆露天禁烧和综合利用工作，增强全社会的生态保护意识和法治观念", .require⟩
theorem cases_29dd184984ab_6 : Cases norm_29dd184984ab_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当合理布局秸秆收贮点，推进秸秆综合利用项目和工程建设，支持开展秸秆的收集、贮存、运输和综合利用。 -/
def norm_29dd184984ab_12 : Norm := ⟨"各级人民政府", "合理布局秸秆收贮点，推进秸秆综合利用项目和工程建设，支持开展秸秆的收集、贮存、运输和综合利用", .require⟩
theorem cases_29dd184984ab_12 : Cases norm_29dd184984ab_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府农业经济主管部门应当建立秸秆资源信息平台，引导农业经营主体、秸秆综合利用企业、农业经纪人等开展秸秆综合利用。 -/
def norm_29dd184984ab_14 : Norm := ⟨"市人民政府农业经济主管部门", "建立秸秆资源信息平台，引导农业经营主体、秸秆综合利用企业、农业经纪人等开展秸秆综合利用", .require⟩
theorem cases_29dd184984ab_14 : Cases norm_29dd184984ab_14 .aligned .opposed := obligation _ _

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
-/
/- 原文节选　第六条　行政机关应当依托全省统一的数字化行政执法平台组织实施综合查一次工作。 -/
def norm_67aa02b4bbb1_6 : Norm := ⟨"行政机关", "依托全省统一的数字化行政执法平台组织实施综合查一次工作", .require⟩
theorem cases_67aa02b4bbb1_6 : Cases norm_67aa02b4bbb1_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　综合查一次场景清单明确的牵头部门应当会同协同部门，编制跨部门综合查一次年度检查计划，并征求综合行政执法指导机构的意见。 -/
def norm_67aa02b4bbb1_8 : Norm := ⟨"综合查一次场景清单明确的牵头部门", "会同协同部门，编制跨部门综合查一次年度检查计划，并征求综合行政执法指导机构的意见", .require⟩
theorem cases_67aa02b4bbb1_8 : Cases norm_67aa02b4bbb1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　行政机关应当根据综合查一次年度检查计划制定具体检查任务，落实“双随机、一公开”要求，科学确定检查对象、数量、方式和检查人员。 -/
def norm_67aa02b4bbb1_9 : Norm := ⟨"行政机关", "根据综合查一次年度检查计划制定具体检查任务，落实“双随机、一公开”要求，科学确定检查对象、数量、方式和检查人员", .require⟩
theorem cases_67aa02b4bbb1_9 : Cases norm_67aa02b4bbb1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　综合行政执法指导机构应当综合考虑检查对象、检查方式、检查时长、检查频次等因素，运用数字化手段加强对跨部门综合查一次年度检查计划及具体检查任务的统筹。 -/
def norm_67aa02b4bbb1_10 : Norm := ⟨"综合行政执法指导机构", "综合考虑检查对象、检查方式、检查时长、检查频次等因素，运用数字化手段加强对跨部门综合查一次年度检查计划及具体检查任务的统筹", .require⟩
theorem cases_67aa02b4bbb1_10 : Cases norm_67aa02b4bbb1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　综合行政执法指导机构应当加强对综合查一次工作的检查协同、任务实施等情况的督促落实。 -/
def norm_67aa02b4bbb1_13 : Norm := ⟨"综合行政执法指导机构", "加强对综合查一次工作的检查协同、任务实施等情况的督促落实", .require⟩
theorem cases_67aa02b4bbb1_13 : Cases norm_67aa02b4bbb1_13 .aligned .opposed := obligation _ _

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
-/
/- 原文节选　第四条　市人民政府应当加强西塘古镇保护工作，统筹协调古镇保护中的重大事项。 -/
def norm_91d68ef1e1d6_4 : Norm := ⟨"市人民政府", "加强西塘古镇保护工作，统筹协调古镇保护中的重大事项", .require⟩
theorem cases_91d68ef1e1d6_4 : Cases norm_91d68ef1e1d6_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　西塘古镇保护机构应当会同建设、文物等主管部门编制西塘古镇保护名录，并公开征求意见，报嘉善县人民政府批准后向社会公布。 -/
def norm_91d68ef1e1d6_8 : Norm := ⟨"西塘古镇保护机构", "会同建设、文物等主管部门编制西塘古镇保护名录，并公开征求意见，报嘉善县人民政府批准后向社会公布", .require⟩
theorem cases_91d68ef1e1d6_8 : Cases norm_91d68ef1e1d6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　西塘古镇保护机构应当建立核心保护范围内居民和经营者的电动自行车、电动摩托车信息登记制度，按照规范为核心保护范围内居民和经营者设置集中或者相对集中的电动自行车、电动摩托车停放、充电场所，设置符合国家标准的限时充电设施。 -/
def norm_91d68ef1e1d6_12 : Norm := ⟨"西塘古镇保护机构", "建立核心保护范围内居民和经营者的电动自行车、电动摩托车信息登记制度，按照规范为核心保护范围内居民和经营者设置集中或者相对集中的电动自行车、电动摩托车停放、充电场所，设置符合国家标准的限时充电设施", .require⟩
theorem cases_91d68ef1e1d6_12 : Cases norm_91d68ef1e1d6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　西塘古镇保护机构应当统筹规划古镇保护范围内的经营业态，合理安排市场布局，重点发展具有古镇文化旅游特色的产业。 -/
def norm_91d68ef1e1d6_16 : Norm := ⟨"西塘古镇保护机构", "统筹规划古镇保护范围内的经营业态，合理安排市场布局，重点发展具有古镇文化旅游特色的产业", .require⟩
theorem cases_91d68ef1e1d6_16 : Cases norm_91d68ef1e1d6_16 .aligned .opposed := obligation _ _

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
-/
/- 原文节选　第四条　餐饮业行业协会应当加强行业自律,规范行业行为，发挥引导、服务作用，积极推广使用餐饮业油烟污染防治的先进技术。 -/
def norm_b6c7f9a13011_4 : Norm := ⟨"餐饮业行业协会", "加强行业自律,规范行业行为，发挥引导、服务作用，积极推广使用餐饮业油烟污染防治的先进技术", .require⟩
theorem cases_b6c7f9a13011_4 : Cases norm_b6c7f9a13011_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生态环境部门应当建立餐饮业油烟在线监控系统平台，加强对餐饮业油烟净化设施运行情况的监督管理。 -/
def norm_b6c7f9a13011_9 : Norm := ⟨"生态环境部门", "建立餐饮业油烟在线监控系统平台，加强对餐饮业油烟净化设施运行情况的监督管理", .require⟩
theorem cases_b6c7f9a13011_9 : Cases norm_b6c7f9a13011_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
