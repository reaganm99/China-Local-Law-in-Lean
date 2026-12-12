import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
-/
/- 原文节选　第十九条　教育主管部门应当会同发展改革、财政等部门，根据中小学校、幼儿园布局专项规划和入学需求，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年政府投资计划。 -/
def norm_582952536ed1_19 : Norm := ⟨"教育主管部门", "会同发展改革、财政等部门，根据中小学校、幼儿园布局专项规划和入学需求，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年政府投资计划", .require⟩
theorem cases_582952536ed1_19 : Cases norm_582952536ed1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　开发建设单位应当在住宅建设项目施工现场和房屋销售现场，公示配套建设幼儿园的办学规模、标准、计划开工和竣工日期等信息。 -/
def norm_582952536ed1_29 : Norm := ⟨"开发建设单位", "在住宅建设项目施工现场和房屋销售现场，公示配套建设幼儿园的办学规模、标准、计划开工和竣工日期等信息", .require⟩
theorem cases_582952536ed1_29 : Cases norm_582952536ed1_29 .aligned .opposed := obligation _ _

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
-/
/- 原文节选　第二十八条　建设单位和个人应当按照规划条件或者规划指标进行建设。 -/
def norm_a828623c4362_28 : Norm := ⟨"建设单位和个人", "按照规划条件或者规划指标进行建设", .require⟩
theorem cases_a828623c4362_28 : Cases norm_a828623c4362_28 .aligned .opposed := obligation _ _

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
-/
/- 原文节选　第七条　交通运输主管部门应当会同发展改革、公安、财政、自然资源和规划、住房和城乡建设等部门，充分考虑公众出行实际需求，科学编制公共交通专项规划，报本级人民政府批准后实施。 -/
def norm_897f0c3823e0_7 : Norm := ⟨"交通运输主管部门", "会同发展改革、公安、财政、自然资源和规划、住房和城乡建设等部门，充分考虑公众出行实际需求，科学编制公共交通专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_897f0c3823e0_7 : Cases norm_897f0c3823e0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自拆除、迁移、占用城市公共汽电车客运设施。 -/
def norm_897f0c3823e0_10 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、占用城市公共汽电车客运设施", .forbid⟩
theorem cases_897f0c3823e0_10 : Cases norm_897f0c3823e0_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　运营企业应当通过便于公众知晓的方式，及时公开运营线路、停靠站点、运营时间、发车间隔、票价等信息，并提供方便快捷的信息查询服务。 -/
def norm_897f0c3823e0_13 : Norm := ⟨"运营企业", "通过便于公众知晓的方式，及时公开运营线路、停靠站点、运营时间、发车间隔、票价等信息，并提供方便快捷的信息查询服务", .require⟩
theorem cases_897f0c3823e0_13 : Cases norm_897f0c3823e0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　运营企业应当依照法律、法规和国家有关规定，对未成年人、老年人、残疾人、孕妇、现役军人、退役军人、消防救援人员等群体乘坐公共汽电车出行提供便利服务、票价减免等优待。 -/
def norm_897f0c3823e0_15 : Norm := ⟨"运营企业", "依照法律、法规和国家有关规定，对未成年人、老年人、残疾人、孕妇、现役军人、退役军人、消防救援人员等群体乘坐公共汽电车出行提供便利服务、票价减免等优待", .require⟩
theorem cases_897f0c3823e0_15 : Cases norm_897f0c3823e0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　交通运输主管部门应当建立运营企业服务质量监督管理制度，定期组织开展社会公众满意度调查和服务质量评价，并及时将调查和评价结果向社会公布。 -/
def norm_897f0c3823e0_19 : Norm := ⟨"交通运输主管部门", "建立运营企业服务质量监督管理制度，定期组织开展社会公众满意度调查和服务质量评价，并及时将调查和评价结果向社会公布", .require⟩
theorem cases_897f0c3823e0_19 : Cases norm_897f0c3823e0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　运营企业应当落实安全生产主体责任，建立健全企业安全生产管理制度和责任体系，构建安全风险分级管控和隐患排查治理双重预防机制，设置安全生产管理机构或者配备专职安全生产管理人员，定期开展安全检查，加强安全乘车和应急知识宣传教育。 -/
def norm_897f0c3823e0_21 : Norm := ⟨"运营企业", "落实安全生产主体责任，建立健全企业安全生产管理制度和责任体系，构建安全风险分级管控和隐患排查治理双重预防机制，设置安全生产管理机构或者配备专职安全生产管理人员，定期开展安全检查，加强安全乘车和应急知识宣传教育", .require⟩
theorem cases_897f0c3823e0_21 : Cases norm_897f0c3823e0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　交通运输主管部门应当会同有关部门制定城市公共汽电车客运突发事件应急预案，报本级人民政府批准。 -/
def norm_897f0c3823e0_22 : Norm := ⟨"交通运输主管部门", "会同有关部门制定城市公共汽电车客运突发事件应急预案，报本级人民政府批准", .require⟩
theorem cases_897f0c3823e0_22 : Cases norm_897f0c3823e0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　运营企业应当在运营车辆和场站醒目位置设置安全警示标志、安全疏散示意图等，安装符合国家标准的车辆卫星定位设备和电子监控系统，按照国家有关标准配备灭火器、安全锤以及安全隔离、紧急报警、车门紧急开启等安全设备，并定期检查、更换，保证安全设备处于良好状态。 -/
def norm_897f0c3823e0_23 : Norm := ⟨"运营企业", "在运营车辆和场站醒目位置设置安全警示标志、安全疏散示意图等，安装符合国家标准的车辆卫星定位设备和电子监控系统，按照国家有关标准配备灭火器、安全锤以及安全隔离、紧急报警、车门紧急开启等安全设备，并定期检查、更换，保证安全设备处于良好状态", .require⟩
theorem cases_897f0c3823e0_23 : Cases norm_897f0c3823e0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　运营企业应当落实有关劳动保护法律、法规与政策，加强重点岗位人员人文关怀，改善工作环境，妥善解决就餐、临时休息等实际问题，定期开展体检和心理疏导。 -/
def norm_897f0c3823e0_24 : Norm := ⟨"运营企业", "落实有关劳动保护法律、法规与政策，加强重点岗位人员人文关怀，改善工作环境，妥善解决就餐、临时休息等实际问题，定期开展体检和心理疏导", .require⟩
theorem cases_897f0c3823e0_24 : Cases norm_897f0c3823e0_24 .aligned .opposed := obligation _ _

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
-/
/- 原文节选　第十三条　城市市容环境卫生主管部门应当加强对责任区城市市容和环境卫生的监督、检查。 -/
def norm_b10c271d7b12_13 : Norm := ⟨"城市市容环境卫生主管部门", "加强对责任区城市市容和环境卫生的监督、检查", .require⟩
theorem cases_b10c271d7b12_13 : Cases norm_b10c271d7b12_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得在城市道路或者公共场地临时堆放物料，搭建临时建筑物、构筑物或者其他设施。 -/
def norm_b10c271d7b12_15 : Norm := ⟨"任何单位和个人", "在城市道路或者公共场地临时堆放物料，搭建临时建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_b10c271d7b12_15 : Cases norm_b10c271d7b12_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　城市市容环境卫生主管部门应当根据城市市容和环境卫生专项规划，统一组织环境卫生设施的建设和管理。 -/
def norm_b10c271d7b12_28 : Norm := ⟨"城市市容环境卫生主管部门", "根据城市市容和环境卫生专项规划，统一组织环境卫生设施的建设和管理", .require⟩
theorem cases_b10c271d7b12_28 : Cases norm_b10c271d7b12_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市市容环境卫生主管部门应当按照规定和需要，建设、改造水冲式公共厕所。 -/
def norm_b10c271d7b12_30 : Norm := ⟨"城市市容环境卫生主管部门", "按照规定和需要，建设、改造水冲式公共厕所", .require⟩
theorem cases_b10c271d7b12_30 : Cases norm_b10c271d7b12_30 .aligned .opposed := obligation _ _

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
-/
/- 原文节选　第十七条　市环境卫生主管部门应当会同生态环境、商务等部门，根据国家、省有关规定编制城市生活垃圾分类投放操作指南，明确其指导目录、标志、标识、投放规则等，并向社会公布。 -/
def norm_7c1199979800_17 : Norm := ⟨"市环境卫生主管部门", "会同生态环境、商务等部门，根据国家、省有关规定编制城市生活垃圾分类投放操作指南，明确其指导目录、标志、标识、投放规则等，并向社会公布", .require⟩
theorem cases_7c1199979800_17 : Cases norm_7c1199979800_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　环境卫生主管部门应当建立城市生活垃圾分类监督管理制度，对城市生活垃圾分类投放管理责任人以及分类收集、分类运输、分类处理单位进行监督检查。 -/
def norm_7c1199979800_29 : Norm := ⟨"环境卫生主管部门", "建立城市生活垃圾分类监督管理制度，对城市生活垃圾分类投放管理责任人以及分类收集、分类运输、分类处理单位进行监督检查", .require⟩
theorem cases_7c1199979800_29 : Cases norm_7c1199979800_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　环境卫生主管部门应当逐步建立城市生活垃圾分类管理信息系统，对生活垃圾分类投放、分类收集、分类运输、分类处理进行全流程监督管理。 -/
def norm_7c1199979800_30 : Norm := ⟨"环境卫生主管部门", "逐步建立城市生活垃圾分类管理信息系统，对生活垃圾分类投放、分类收集、分类运输、分类处理进行全流程监督管理", .require⟩
theorem cases_7c1199979800_30 : Cases norm_7c1199979800_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　环境卫生主管部门应当会同有关部门，根据有关规定和本地实际情况，编制城市生活垃圾分类管理应急预案，建立应急处理机制，确保紧急或者特殊情况下生活垃圾正常投放、收集、运输和处理。 -/
def norm_7c1199979800_31 : Norm := ⟨"环境卫生主管部门", "会同有关部门，根据有关规定和本地实际情况，编制城市生活垃圾分类管理应急预案，建立应急处理机制，确保紧急或者特殊情况下生活垃圾正常投放、收集、运输和处理", .require⟩
theorem cases_7c1199979800_31 : Cases norm_7c1199979800_31 .aligned .opposed := obligation _ _

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
-/
/- 原文节选　第十八条　绿地养护管理单位和个人应当按照绿化养护规范对城市绿地进行养护管理，对影响居民日常生活或者存在安全隐患的树木及时修剪、移植或者砍伐。 -/
def norm_669c880f94e6_18 : Norm := ⟨"绿地养护管理单位和个人", "按照绿化养护规范对城市绿地进行养护管理，对影响居民日常生活或者存在安全隐患的树木及时修剪、移植或者砍伐", .require⟩
theorem cases_669c880f94e6_18 : Cases norm_669c880f94e6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_669c880f94e6_20 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_669c880f94e6_20 : Cases norm_669c880f94e6_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得损坏城市绿化树木。 -/
def norm_669c880f94e6_21 : Norm := ⟨"任何单位和个人", "损坏城市绿化树木", .forbid⟩
theorem cases_669c880f94e6_21 : Cases norm_669c880f94e6_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自更换行道树种。 -/
def norm_669c880f94e6_23 : Norm := ⟨"任何单位和个人", "擅自更换行道树种", .forbid⟩
theorem cases_669c880f94e6_23 : Cases norm_669c880f94e6_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　城市绿化主管部门应当建立城市绿化植物病虫害疫情监测、预报网络，编制灾害事件应急预案，健全城市绿化植物病虫害预警预防控制体系。 -/
def norm_669c880f94e6_25 : Norm := ⟨"城市绿化主管部门", "建立城市绿化植物病虫害疫情监测、预报网络，编制灾害事件应急预案，健全城市绿化植物病虫害预警预防控制体系", .require⟩
theorem cases_669c880f94e6_25 : Cases norm_669c880f94e6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿化主管部门应当建立城市绿化监管体系，定期进行绿化资源核查，完善绿化管理信息系统，向社会公布城市绿化、养护、管理等相关信息。 -/
def norm_669c880f94e6_26 : Norm := ⟨"城市绿化主管部门", "建立城市绿化监管体系，定期进行绿化资源核查，完善绿化管理信息系统，向社会公布城市绿化、养护、管理等相关信息", .require⟩
theorem cases_669c880f94e6_26 : Cases norm_669c880f94e6_26 .aligned .opposed := obligation _ _

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
-/
/- 原文节选　第六条　各级人民政府应当加强扬尘污染防治法律法规的宣传教育，增强全社会防治扬尘污染的意识。 -/
def norm_da13e6aa35ea_6 : Norm := ⟨"各级人民政府", "加强扬尘污染防治法律法规的宣传教育，增强全社会防治扬尘污染的意识", .require⟩
theorem cases_da13e6aa35ea_6 : Cases norm_da13e6aa35ea_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门应当建立扬尘污染环境监测网络，加强对扬尘污染的监控，定期发布扬尘污染信息，并实现各监督管理部门之间信息共享。 -/
def norm_da13e6aa35ea_22 : Norm := ⟨"生态环境主管部门", "建立扬尘污染环境监测网络，加强对扬尘污染的监控，定期发布扬尘污染信息，并实现各监督管理部门之间信息共享", .require⟩
theorem cases_da13e6aa35ea_22 : Cases norm_da13e6aa35ea_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有扬尘污染防治监督管理职责的部门应当将处置产生扬尘污染的单位和个人的违法信息依法纳入公共信用信息平台，记入信用档案，并向社会公布。 -/
def norm_da13e6aa35ea_23 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "将处置产生扬尘污染的单位和个人的违法信息依法纳入公共信用信息平台，记入信用档案，并向社会公布", .require⟩
theorem cases_da13e6aa35ea_23 : Cases norm_da13e6aa35ea_23 .aligned .opposed := obligation _ _

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
-/
/- 原文节选　第九条　公民应当热爱祖国，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，自觉遵守法律、法规和公序良俗。 -/
def norm_85561b286fe0_9 : Norm := ⟨"公民", "热爱祖国，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，自觉遵守法律、法规和公序良俗", .require⟩
theorem cases_85561b286fe0_9 : Cases norm_85561b286fe0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公民应当文明上网、理性表达，不信谣传谣，自觉抵制不良信息，积极传播正能量。 -/
def norm_85561b286fe0_19 : Norm := ⟨"公民", "文明上网、理性表达，不信谣传谣，自觉抵制不良信息，积极传播正能量", .require⟩
theorem cases_85561b286fe0_19 : Cases norm_85561b286fe0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当尊重和崇尚杰出历史人物、英雄烈士和模范人物。 -/
def norm_85561b286fe0_21 : Norm := ⟨"公民", "尊重和崇尚杰出历史人物、英雄烈士和模范人物", .require⟩
theorem cases_85561b286fe0_21 : Cases norm_85561b286fe0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育机构应当推进文明校园建设，将文明行为规范纳入文明校园创建和思想政治教育课内容。 -/
def norm_85561b286fe0_28 : Norm := ⟨"教育机构", "推进文明校园建设，将文明行为规范纳入文明校园创建和思想政治教育课内容", .require⟩
theorem cases_85561b286fe0_28 : Cases norm_85561b286fe0_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗机构应当制定文明医疗规范，加强医德医风教育，优化服务流程，公开医务信息，加强医患沟通，维护良好医疗环境。 -/
def norm_85561b286fe0_29 : Norm := ⟨"医疗机构", "制定文明医疗规范，加强医德医风教育，优化服务流程，公开医务信息，加强医患沟通，维护良好医疗环境", .require⟩
theorem cases_85561b286fe0_29 : Cases norm_85561b286fe0_29 .aligned .opposed := obligation _ _

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
-/
/- 原文节选　第五条　市人民政府应当组织生态环境、公安、交通运输、大数据管理等部门建立机动车和非道路移动机械基本信息、排放污染物信息、排放检验信息、维修治理信息、监管执法信息等信息互通和数据资源共享机制。 -/
def norm_d63706766b0d_5 : Norm := ⟨"市人民政府", "组织生态环境、公安、交通运输、大数据管理等部门建立机动车和非道路移动机械基本信息、排放污染物信息、排放检验信息、维修治理信息、监管执法信息等信息互通和数据资源共享机制", .require⟩
theorem cases_d63706766b0d_5 : Cases norm_d63706766b0d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生态环境主管部门应当按照规定建立非道路移动机械信息管理平台，对在本市使用的非道路移动机械进行编码登记，实行环保标牌管理。 -/
def norm_d63706766b0d_12 : Norm := ⟨"生态环境主管部门", "按照规定建立非道路移动机械信息管理平台，对在本市使用的非道路移动机械进行编码登记，实行环保标牌管理", .require⟩
theorem cases_d63706766b0d_12 : Cases norm_d63706766b0d_12 .aligned .opposed := obligation _ _

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
-/
/- 原文节选　第十六条　生态环境主管部门应当适时对沙澧河水体进行监测，确保水质稳定达标。 -/
def norm_0db1a9cfba58_16 : Norm := ⟨"生态环境主管部门", "适时对沙澧河水体进行监测，确保水质稳定达标", .require⟩
theorem cases_0db1a9cfba58_16 : Cases norm_0db1a9cfba58_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　风景区管理机构应当建立健全管理制度，落实管护责任，保持风景区环境整洁、设施完好、秩序优良。 -/
def norm_0db1a9cfba58_24 : Norm := ⟨"风景区管理机构", "建立健全管理制度，落实管护责任，保持风景区环境整洁、设施完好、秩序优良", .require⟩
theorem cases_0db1a9cfba58_24 : Cases norm_0db1a9cfba58_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　风景区管理机构应当完善旅游公共服务，建设旅游基础设施，建立旅游咨询平台，合理设置游览标志和安全警示等标牌。 -/
def norm_0db1a9cfba58_25 : Norm := ⟨"风景区管理机构", "完善旅游公共服务，建设旅游基础设施，建立旅游咨询平台，合理设置游览标志和安全警示等标牌", .require⟩
theorem cases_0db1a9cfba58_25 : Cases norm_0db1a9cfba58_25 .aligned .opposed := obligation _ _

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
-/
/- 原文节选　第九条　水行政主管部门应当会同有关部门编制河湖保护与管理规划，报本级人民政府批准。 -/
def norm_dca7a61bd553_9 : Norm := ⟨"水行政主管部门", "会同有关部门编制河湖保护与管理规划，报本级人民政府批准", .require⟩
theorem cases_dca7a61bd553_9 : Cases norm_dca7a61bd553_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水行政主管部门应当按照河湖管理权限拟订河湖管理范围，广泛征求意见后，报本级人民政府划定，并向社会公布。 -/
def norm_dca7a61bd553_16 : Norm := ⟨"水行政主管部门", "按照河湖管理权限拟订河湖管理范围，广泛征求意见后，报本级人民政府划定，并向社会公布", .require⟩
theorem cases_dca7a61bd553_16 : Cases norm_dca7a61bd553_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当根据划定的河湖管理范围，规范设置界桩和标识牌。 -/
def norm_dca7a61bd553_17 : Norm := ⟨"水行政主管部门", "根据划定的河湖管理范围，规范设置界桩和标识牌", .require⟩
theorem cases_dca7a61bd553_17 : Cases norm_dca7a61bd553_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　水行政主管部门应当按照有关规定划定涵、闸、水坝、泵站、水电站的管理范围，并设立警示标志。 -/
def norm_dca7a61bd553_21 : Norm := ⟨"水行政主管部门", "按照有关规定划定涵、闸、水坝、泵站、水电站的管理范围，并设立警示标志", .require⟩
theorem cases_dca7a61bd553_21 : Cases norm_dca7a61bd553_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水行政主管部门应当采取措施，加强河道堤防和河湖岸线水土保持工作，防止水土流失。 -/
def norm_dca7a61bd553_24 : Norm := ⟨"水行政主管部门", "采取措施，加强河道堤防和河湖岸线水土保持工作，防止水土流失", .require⟩
theorem cases_dca7a61bd553_24 : Cases norm_dca7a61bd553_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　水行政主管部门应当加强河湖保护信息化建设，整合监测技术和设备，优化监测站（点）布局，对河湖水质、水量、水生态、排污口、采砂以及河湖岸线情况进行监测和预警，提高河湖保护监测能力。 -/
def norm_dca7a61bd553_25 : Norm := ⟨"水行政主管部门", "加强河湖保护信息化建设，整合监测技术和设备，优化监测站（点）布局，对河湖水质、水量、水生态、排污口、采砂以及河湖岸线情况进行监测和预警，提高河湖保护监测能力", .require⟩
theorem cases_dca7a61bd553_25 : Cases norm_dca7a61bd553_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　生态环境主管部门应当按照河湖水质控制目标，采取措施对河湖水质进行管控，保证出界断面水质达标。 -/
def norm_dca7a61bd553_32 : Norm := ⟨"生态环境主管部门", "按照河湖水质控制目标，采取措施对河湖水质进行管控，保证出界断面水质达标", .require⟩
theorem cases_dca7a61bd553_32 : Cases norm_dca7a61bd553_32 .aligned .opposed := obligation _ _

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
-/
/- 原文节选　第七条　市人民政府及澧河干支流所在地人民政府应当以水质稳定达标为目标，开展流域联动综合治理，加强水生态环境保护，涵养水源，保护水质。 -/
def norm_3f0334e0b49b_7 : Norm := ⟨"市人民政府及澧河干支流所在地人民政府", "以水质稳定达标为目标，开展流域联动综合治理，加强水生态环境保护，涵养水源，保护水质", .require⟩
theorem cases_3f0334e0b49b_7 : Cases norm_3f0334e0b49b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当在澧河集中式饮用水水源一级保护区、二级保护区和准保护区的边界设立明确的地理界标和明显的警示标志，在一级保护区设置隔离防护设施。 -/
def norm_3f0334e0b49b_10 : Norm := ⟨"市人民政府", "在澧河集中式饮用水水源一级保护区、二级保护区和准保护区的边界设立明确的地理界标和明显的警示标志，在一级保护区设置隔离防护设施", .require⟩
theorem cases_3f0334e0b49b_10 : Cases norm_3f0334e0b49b_10 .aligned .opposed := obligation _ _

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
-/
/- 原文节选　第七条　物业管理行业协会应当依法制定和组织实施自律性规范，接受物业管理主管部门的监督管理，编制服务标准，组织业务培训，对物业服务人之间的纠纷进行行业调解，维护物业服务人合法权益，推动物业服务行业健康发展。 -/
def norm_4a578a5cf8b0_7 : Norm := ⟨"物业管理行业协会", "依法制定和组织实施自律性规范，接受物业管理主管部门的监督管理，编制服务标准，组织业务培训，对物业服务人之间的纠纷进行行业调解，维护物业服务人合法权益，推动物业服务行业健康发展", .require⟩
theorem cases_4a578a5cf8b0_7 : Cases norm_4a578a5cf8b0_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设单位应当按照国家规定的保修期限和保修范围承担物业的保修责任，及时处理解决物业质量缺陷、配套设施设备不完善、设施设备技术不达标问题。 -/
def norm_4a578a5cf8b0_21 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围承担物业的保修责任，及时处理解决物业质量缺陷、配套设施设备不完善、设施设备技术不达标问题", .require⟩
theorem cases_4a578a5cf8b0_21 : Cases norm_4a578a5cf8b0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　业主应当根据物业服务合同约定的付费方式和标准支付物业服务费。 -/
def norm_4a578a5cf8b0_27 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准支付物业服务费", .require⟩
theorem cases_4a578a5cf8b0_27 : Cases norm_4a578a5cf8b0_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　业主应当按照规定足额缴存维修资金。 -/
def norm_4a578a5cf8b0_35 : Norm := ⟨"业主", "按照规定足额缴存维修资金", .require⟩
theorem cases_4a578a5cf8b0_35 : Cases norm_4a578a5cf8b0_35 .aligned .opposed := obligation _ _

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
-/
/- 原文节选　第九条　互联网租赁电动自行车企业应当履行主体责任，按照规定登记上牌、加强车辆维护、设置电子围栏、随车提供安全头盔并保证正常使用。 -/
def norm_ba19949f90c4_9 : Norm := ⟨"互联网租赁电动自行车企业", "履行主体责任，按照规定登记上牌、加强车辆维护、设置电子围栏、随车提供安全头盔并保证正常使用", .require⟩
theorem cases_ba19949f90c4_9 : Cases norm_ba19949f90c4_9 .aligned .opposed := obligation _ _

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
-/
/- 原文节选　第四条　市人民政府应当加强对贾湖遗址保护工作的领导，协调解决保护工作中的重大问题。 -/
def norm_76d96d07e4de_4 : Norm := ⟨"市人民政府", "加强对贾湖遗址保护工作的领导，协调解决保护工作中的重大问题", .require⟩
theorem cases_76d96d07e4de_4 : Cases norm_76d96d07e4de_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　舞阳县人民政府文物行政部门应当组织编制贾湖遗址保护规划，依法报请省人民政府批准后公布实施，并报国务院文物行政部门备案。 -/
def norm_76d96d07e4de_13 : Norm := ⟨"舞阳县人民政府文物行政部门", "组织编制贾湖遗址保护规划，依法报请省人民政府批准后公布实施，并报国务院文物行政部门备案", .require⟩
theorem cases_76d96d07e4de_13 : Cases norm_76d96d07e4de_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　贾湖遗址保护管理机构应当定期对遗址及周边环境进行监测，形成监测报告，并按照规定向上级文物行政部门报告。 -/
def norm_76d96d07e4de_18 : Norm := ⟨"贾湖遗址保护管理机构", "定期对遗址及周边环境进行监测，形成监测报告，并按照规定向上级文物行政部门报告", .require⟩
theorem cases_76d96d07e4de_18 : Cases norm_76d96d07e4de_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　贾湖遗址保护管理机构应当落实安全直接责任，建立健全安全管理制度，加强日常安全检查、巡查，按要求制定遗址保护应急预案并定期开展应急演练。 -/
def norm_76d96d07e4de_19 : Norm := ⟨"贾湖遗址保护管理机构", "落实安全直接责任，建立健全安全管理制度，加强日常安全检查、巡查，按要求制定遗址保护应急预案并定期开展应急演练", .require⟩
theorem cases_76d96d07e4de_19 : Cases norm_76d96d07e4de_19 .aligned .opposed := obligation _ _

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
-/
/- 原文节选　第三条　各级人民政府应当组织开展本行政区域的黑臭水体调查和治理工作，建立健全长效机制，实行河湖长制管理，科学制定黑臭水体治理方案，系统推进黑臭水体整治，防止水体返黑返臭。 -/
def norm_eef22d6a95b2_3 : Norm := ⟨"各级人民政府", "组织开展本行政区域的黑臭水体调查和治理工作，建立健全长效机制，实行河湖长制管理，科学制定黑臭水体治理方案，系统推进黑臭水体整治，防止水体返黑返臭", .require⟩
theorem cases_eef22d6a95b2_3 : Cases norm_eef22d6a95b2_3 .aligned .opposed := obligation _ _

end LocalLaw.Duty
