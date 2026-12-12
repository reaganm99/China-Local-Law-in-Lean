import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
-/
/- 原文节选　第六条　县（区）人民政府自然资源部门应当根据农业农村部门提供的农民自建房新增建设用地需求，统筹安排新增建设用地计划指标，保障村民自建房建设用地。 -/
def norm_c6a002628e8d_6 : Norm := ⟨"县（区）人民政府自然资源部门", "根据农业农村部门提供的农民自建房新增建设用地需求，统筹安排新增建设用地计划指标，保障村民自建房建设用地", .require⟩
theorem cases_c6a002628e8d_6 : Cases norm_c6a002628e8d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县（区）人民政府应当根据有关法律、法规，制定符合本地实际的农村自建房建筑位置、面积、层数、层高的规范要求以及规划审批管理的实施细则。 -/
def norm_c6a002628e8d_13 : Norm := ⟨"县（区）人民政府", "根据有关法律、法规，制定符合本地实际的农村自建房建筑位置、面积、层数、层高的规范要求以及规划审批管理的实施细则", .require⟩
theorem cases_c6a002628e8d_13 : Cases norm_c6a002628e8d_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县（区）人民政府应当根据需要，统一购买施工技术、施工监理和安全鉴定服务等技术服务，为农村房屋建筑活动提供技术支持，保障监督管理。 -/
def norm_c6a002628e8d_23 : Norm := ⟨"县（区）人民政府", "根据需要，统一购买施工技术、施工监理和安全鉴定服务等技术服务，为农村房屋建筑活动提供技术支持，保障监督管理", .require⟩
theorem cases_c6a002628e8d_23 : Cases norm_c6a002628e8d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县（区）人民政府应当根据有关法律、法规，制定本行政区域内农村自建房建筑设计施工监理实施细则。 -/
def norm_c6a002628e8d_25 : Norm := ⟨"县（区）人民政府", "根据有关法律、法规，制定本行政区域内农村自建房建筑设计施工监理实施细则", .require⟩
theorem cases_c6a002628e8d_25 : Cases norm_c6a002628e8d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县（区）人民政府应当加强农村自建房用作经营场所的管理，将其纳入社会综合治理范畴，建立住房和城乡建设、市场监管、应急管理、公安机关等多部门参与，县乡村三级联动配合，社会共治的预警、监管、查处工作机制。 -/
def norm_c6a002628e8d_29 : Norm := ⟨"县（区）人民政府", "加强农村自建房用作经营场所的管理，将其纳入社会综合治理范畴，建立住房和城乡建设、市场监管、应急管理、公安机关等多部门参与，县乡村三级联动配合，社会共治的预警、监管、查处工作机制", .require⟩
theorem cases_c6a002628e8d_29 : Cases norm_c6a002628e8d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当制定农村自建房管理实施办法。 -/
def norm_c6a002628e8d_32 : Norm := ⟨"市人民政府", "制定农村自建房管理实施办法", .require⟩
theorem cases_c6a002628e8d_32 : Cases norm_c6a002628e8d_32 .aligned .opposed := obligation _ _

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
-/
/- 原文节选　第八条　教育部门应当会同规划和自然资源、住房和城乡建设、发展和改革等有关部门对中小学校、幼儿园规划建设情况进行监督检查，对监督检查中发现的问题及时提出整改意见和建议。 -/
def norm_0262f14c67f1_8 : Norm := ⟨"教育部门", "会同规划和自然资源、住房和城乡建设、发展和改革等有关部门对中小学校、幼儿园规划建设情况进行监督检查，对监督检查中发现的问题及时提出整改意见和建议", .require⟩
theorem cases_0262f14c67f1_8 : Cases norm_0262f14c67f1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　规划和自然资源部门应当按照中小学校、幼儿园布局专项规划预留中小学校、幼儿园建设用地，并核定其区位和界线。 -/
def norm_0262f14c67f1_14 : Norm := ⟨"规划和自然资源部门", "按照中小学校、幼儿园布局专项规划预留中小学校、幼儿园建设用地，并核定其区位和界线", .require⟩
theorem cases_0262f14c67f1_14 : Cases norm_0262f14c67f1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县（区）人民政府应当根据本行政区域内教育资源的实际情况，合理确定农村地区幼儿园、小学（含教学点）和初级中学布局。 -/
def norm_0262f14c67f1_19 : Norm := ⟨"县（区）人民政府", "根据本行政区域内教育资源的实际情况，合理确定农村地区幼儿园、小学（含教学点）和初级中学布局", .require⟩
theorem cases_0262f14c67f1_19 : Cases norm_0262f14c67f1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当组织有关部门汇编中小学校、幼儿园建设需要缴纳的行政事业性收费和服务性收费清单，并向社会公布。 -/
def norm_0262f14c67f1_22 : Norm := ⟨"市人民政府", "组织有关部门汇编中小学校、幼儿园建设需要缴纳的行政事业性收费和服务性收费清单，并向社会公布", .require⟩
theorem cases_0262f14c67f1_22 : Cases norm_0262f14c67f1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　设计单位应当按照国家规定的设计、建设标准和规范进行建筑设计，充分考虑教育教学需要以及中小学生和学龄前儿童使用特点，达到建筑工程质量、消防、抗震、防雷、环保、节能、卫生、安全、无障碍等标准和规范的要求。 -/
def norm_0262f14c67f1_23 : Norm := ⟨"设计单位", "按照国家规定的设计、建设标准和规范进行建筑设计，充分考虑教育教学需要以及中小学生和学龄前儿童使用特点，达到建筑工程质量、消防、抗震、防雷、环保、节能、卫生、安全、无障碍等标准和规范的要求", .require⟩
theorem cases_0262f14c67f1_23 : Cases norm_0262f14c67f1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　教育部门应当会同本级规划和自然资源、住房和城乡建设等部门，结合当地国土空间总体规划、教育改革发展需要，每五年对中小学校、幼儿园布局专项规划实施情况进行评估，并向本级人民政府提交评估报告。 -/
def norm_0262f14c67f1_29 : Norm := ⟨"教育部门", "会同本级规划和自然资源、住房和城乡建设等部门，结合当地国土空间总体规划、教育改革发展需要，每五年对中小学校、幼儿园布局专项规划实施情况进行评估，并向本级人民政府提交评估报告", .require⟩
theorem cases_0262f14c67f1_29 : Cases norm_0262f14c67f1_29 .aligned .opposed := obligation _ _

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
-/
/- 原文节选　第二十四条　县（区）人民政府应当根据辖区内老年人口规模、助餐服务需求、服务半径等因素，配置社区食堂、老年助餐点等社区助餐服务场所，为老年人提供膳食加工配制、外送或者集中用餐等服务，并保证食品安全、营养均衡。 -/
def norm_2a31c16b0e0b_24 : Norm := ⟨"县（区）人民政府", "根据辖区内老年人口规模、助餐服务需求、服务半径等因素，配置社区食堂、老年助餐点等社区助餐服务场所，为老年人提供膳食加工配制、外送或者集中用餐等服务，并保证食品安全、营养均衡", .require⟩
theorem cases_2a31c16b0e0b_24 : Cases norm_2a31c16b0e0b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　设立养老机构应当按照规定办理登记，并在其服务场所所在地的县（区）人民政府民政部门进行备案。 -/
def norm_2a31c16b0e0b_29 : Norm := ⟨"设立养老机构", "按照规定办理登记，并在其服务场所所在地的县（区）人民政府民政部门进行备案", .require⟩
theorem cases_2a31c16b0e0b_29 : Cases norm_2a31c16b0e0b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老机构应当加强对工作人员的职业道德教育和规范管理。 -/
def norm_2a31c16b0e0b_33 : Norm := ⟨"养老机构", "加强对工作人员的职业道德教育和规范管理", .require⟩
theorem cases_2a31c16b0e0b_33 : Cases norm_2a31c16b0e0b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　医疗机构应当为老年人设置预约就诊、转诊、挂号、缴费、取药等绿色通道或者优先窗口，为老年人提供便利。 -/
def norm_2a31c16b0e0b_38 : Norm := ⟨"医疗机构", "为老年人设置预约就诊、转诊、挂号、缴费、取药等绿色通道或者优先窗口，为老年人提供便利", .require⟩
theorem cases_2a31c16b0e0b_38 : Cases norm_2a31c16b0e0b_38 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市人民政府应当加强养老服务标准建设，组织相关行政主管部门和单位实施养老服务国家标准、地方标准、行业标准。 -/
def norm_2a31c16b0e0b_53 : Norm := ⟨"市人民政府", "加强养老服务标准建设，组织相关行政主管部门和单位实施养老服务国家标准、地方标准、行业标准", .require⟩
theorem cases_2a31c16b0e0b_53 : Cases norm_2a31c16b0e0b_53 .aligned .opposed := obligation _ _

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
-/
/- 原文节选　第十三条　国家湿地公园管理机构应当按照监测技术规范开展湿地公园资源动态监测，及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，根据监测情况采取相应的管理措施。 -/
def norm_812771473c87_13 : Norm := ⟨"国家湿地公园管理机构", "按照监测技术规范开展湿地公园资源动态监测，及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，根据监测情况采取相应的管理措施", .require⟩
theorem cases_812771473c87_13 : Cases norm_812771473c87_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　国家湿地公园管理机构应当加强对国家湿地公园内自然资源、生态环境和人文历史风貌资源的保护。 -/
def norm_812771473c87_14 : Norm := ⟨"国家湿地公园管理机构", "加强对国家湿地公园内自然资源、生态环境和人文历史风貌资源的保护", .require⟩
theorem cases_812771473c87_14 : Cases norm_812771473c87_14 .aligned .opposed := obligation _ _

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
-/
/- 原文节选　第十六条　市人民政府应当就规章制定程序，制定相应规定。 -/
def norm_ff67299ea24b_16 : Norm := ⟨"市人民政府", "就规章制定程序，制定相应规定", .require⟩
theorem cases_ff67299ea24b_16 : Cases norm_ff67299ea24b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民代表大会常务委员会应当在本届任期第一年的上半年编制五年立法规划，在每年的第四季度编制下年度立法计划，加强对立法工作的统筹安排。 -/
def norm_ff67299ea24b_17 : Norm := ⟨"市人民代表大会常务委员会", "在本届任期第一年的上半年编制五年立法规划，在每年的第四季度编制下年度立法计划，加强对立法工作的统筹安排", .require⟩
theorem cases_ff67299ea24b_17 : Cases norm_ff67299ea24b_17 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_ff67299ea24b_68 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_ff67299ea24b_68 : Cases norm_ff67299ea24b_68 .aligned .opposed := obligation _ _

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
-/
/- 原文节选　第七条　城市照明主管部门应当完善城市照明智能监控网络，建立健全城市照明设施的技术档案资料，逐步实现城市照明设施运行的自动化控制。 -/
def norm_d4a65dce4aa6_7 : Norm := ⟨"城市照明主管部门", "完善城市照明智能监控网络，建立健全城市照明设施的技术档案资料，逐步实现城市照明设施运行的自动化控制", .require⟩
theorem cases_d4a65dce4aa6_7 : Cases norm_d4a65dce4aa6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市照明主管部门应当建立投诉、举报受理制度。 -/
def norm_d4a65dce4aa6_8 : Norm := ⟨"城市照明主管部门", "建立投诉、举报受理制度", .require⟩
theorem cases_d4a65dce4aa6_8 : Cases norm_d4a65dce4aa6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府住房和城乡建设主管部门应当会同规划和自然资源、交通运输、文化和旅游、行政审批等主管部门，依据国土空间总体规划，组织编制城市照明专项规划，报市人民政府批准后组织实施。 -/
def norm_d4a65dce4aa6_9 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "会同规划和自然资源、交通运输、文化和旅游、行政审批等主管部门，依据国土空间总体规划，组织编制城市照明专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_d4a65dce4aa6_9 : Cases norm_d4a65dce4aa6_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市照明主管部门应当依据城市照明专项规划开展能源节约工作，优先发展和建设功能照明，严格控制城市景观照明的范围、亮度和能耗密度。 -/
def norm_d4a65dce4aa6_30 : Norm := ⟨"城市照明主管部门", "依据城市照明专项规划开展能源节约工作，优先发展和建设功能照明，严格控制城市景观照明的范围、亮度和能耗密度", .require⟩
theorem cases_d4a65dce4aa6_30 : Cases norm_d4a65dce4aa6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市照明主管部门应当建立本级城市照明智能控制系统，对城市照明设施进行智能化监控和管理，实现政府投资的城市照明设施的科学合理开关灯和亮度控制。 -/
def norm_d4a65dce4aa6_32 : Norm := ⟨"城市照明主管部门", "建立本级城市照明智能控制系统，对城市照明设施进行智能化监控和管理，实现政府投资的城市照明设施的科学合理开关灯和亮度控制", .require⟩
theorem cases_d4a65dce4aa6_32 : Cases norm_d4a65dce4aa6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市照明主管部门应当开展城市照明节能宣传、教育、培训等工作，提高城市照明节能水平。 -/
def norm_d4a65dce4aa6_34 : Norm := ⟨"城市照明主管部门", "开展城市照明节能宣传、教育、培训等工作，提高城市照明节能水平", .require⟩
theorem cases_d4a65dce4aa6_34 : Cases norm_d4a65dce4aa6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市照明主管部门应当建立城市照明能耗考核制度，定期对城市景观照明能耗等情况进行检查和考核。 -/
def norm_d4a65dce4aa6_35 : Norm := ⟨"城市照明主管部门", "建立城市照明能耗考核制度，定期对城市景观照明能耗等情况进行检查和考核", .require⟩
theorem cases_d4a65dce4aa6_35 : Cases norm_d4a65dce4aa6_35 .aligned .opposed := obligation _ _

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
-/
/- 原文节选　第八条　公民应当增强大气环境保护意识，采取低碳、节俭的生活方式，自觉履行大气环境保护义务。 -/
def norm_7d1c0d672e3e_8 : Norm := ⟨"公民", "增强大气环境保护意识，采取低碳、节俭的生活方式，自觉履行大气环境保护义务", .require⟩
theorem cases_7d1c0d672e3e_8 : Cases norm_7d1c0d672e3e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　排污单位应当建立大气环境保护责任制度，明确相关责任及责任人，并按照有关规定设置大气污染物排放口及其标志。 -/
def norm_7d1c0d672e3e_13 : Norm := ⟨"排污单位", "建立大气环境保护责任制度，明确相关责任及责任人，并按照有关规定设置大气污染物排放口及其标志", .require⟩
theorem cases_7d1c0d672e3e_13 : Cases norm_7d1c0d672e3e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　大气污染物排放企业应当根据市、县（区）人民政府制定的重污染天气应急预案，制定重污染天气应急响应操作方案，并向所在地的市、县（区）人民政府生态环境主管部门备案。 -/
def norm_7d1c0d672e3e_16 : Norm := ⟨"大气污染物排放企业", "根据市、县（区）人民政府制定的重污染天气应急预案，制定重污染天气应急响应操作方案，并向所在地的市、县（区）人民政府生态环境主管部门备案", .require⟩
theorem cases_7d1c0d672e3e_16 : Cases norm_7d1c0d672e3e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　负有大气环境保护监督管理职责的部门应当明确受理环保举报、投诉的工作机构，向社会公布举报、投诉方式，并及时依法处理。 -/
def norm_7d1c0d672e3e_17 : Norm := ⟨"负有大气环境保护监督管理职责的部门", "明确受理环保举报、投诉的工作机构，向社会公布举报、投诉方式，并及时依法处理", .require⟩
theorem cases_7d1c0d672e3e_17 : Cases norm_7d1c0d672e3e_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当根据大气环境质量改善要求，将城市建成区划定为禁煤区，并逐渐扩展。 -/
def norm_7d1c0d672e3e_19 : Norm := ⟨"市人民政府", "根据大气环境质量改善要求，将城市建成区划定为禁煤区，并逐渐扩展", .require⟩
theorem cases_7d1c0d672e3e_19 : Cases norm_7d1c0d672e3e_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_7d1c0d672e3e_34 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_7d1c0d672e3e_34 : Cases norm_7d1c0d672e3e_34 .aligned .opposed := obligation _ _

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
-/
/- 原文节选　第二十九条　公民应当热爱祖国，拥护中国共产党的领导，拥护社会主义制度。 -/
def norm_44829883b391_29 : Norm := ⟨"公民", "热爱祖国，拥护中国共产党的领导，拥护社会主义制度", .require⟩
theorem cases_44829883b391_29 : Cases norm_44829883b391_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　国家机关工作人员应当文明执行公务，着装整洁规范，平等对待服务对象。 -/
def norm_44829883b391_43 : Norm := ⟨"国家机关工作人员", "文明执行公务，着装整洁规范，平等对待服务对象", .require⟩
theorem cases_44829883b391_43 : Cases norm_44829883b391_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　有关部门应当加强日常检查，及时发现、制止、查处不文明行为。 -/
def norm_44829883b391_56 : Norm := ⟨"有关部门", "加强日常检查，及时发现、制止、查处不文明行为", .require⟩
theorem cases_44829883b391_56 : Cases norm_44829883b391_56 .aligned .opposed := obligation _ _

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
-/
/- 原文节选　第四条　市人民政府应当将海绵城市建设和管理工作纳入国民经济和社会发展规划，统筹推进全市海绵城市建设工作，协调解决海绵城市建设和管理工作中的重大问题，建立健全海绵城市建设管理体制与绩效评价考核制度，指导督促市级有关部门和县（区）人民政府履行海绵城市建设管理工作职责。 -/
def norm_f0ec535b201b_4 : Norm := ⟨"市人民政府", "将海绵城市建设和管理工作纳入国民经济和社会发展规划，统筹推进全市海绵城市建设工作，协调解决海绵城市建设和管理工作中的重大问题，建立健全海绵城市建设管理体制与绩效评价考核制度，指导督促市级有关部门和县（区）人民政府履行海绵城市建设管理工作职责", .require⟩
theorem cases_f0ec535b201b_4 : Cases norm_f0ec535b201b_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市住房和城乡建设部门应当制定海绵城市年度建设计划，报市人民政府批准后实施。 -/
def norm_f0ec535b201b_10 : Norm := ⟨"市住房和城乡建设部门", "制定海绵城市年度建设计划，报市人民政府批准后实施", .require⟩
theorem cases_f0ec535b201b_10 : Cases norm_f0ec535b201b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当组织住房和城乡建设、规划和自然资源、水行政、行政审批等有关部门依法制定海绵城市建设标准规范和技术导则。 -/
def norm_f0ec535b201b_12 : Norm := ⟨"市人民政府", "组织住房和城乡建设、规划和自然资源、水行政、行政审批等有关部门依法制定海绵城市建设标准规范和技术导则", .require⟩
theorem cases_f0ec535b201b_12 : Cases norm_f0ec535b201b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建设单位应当组织对建设工程项目中海绵城市建设内容进行专项验收。 -/
def norm_f0ec535b201b_19 : Norm := ⟨"建设单位", "组织对建设工程项目中海绵城市建设内容进行专项验收", .require⟩
theorem cases_f0ec535b201b_19 : Cases norm_f0ec535b201b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市住房和城乡建设部门应当按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，定期向社会公布。 -/
def norm_f0ec535b201b_20 : Norm := ⟨"市住房和城乡建设部门", "按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，定期向社会公布", .require⟩
theorem cases_f0ec535b201b_20 : Cases norm_f0ec535b201b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　海绵城市设施运行维护单位应当在城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，设置必要的警示标识，建立预警系统，制定应急处理预案，保障海绵城市设施设备正常运行。 -/
def norm_f0ec535b201b_24 : Norm := ⟨"海绵城市设施运行维护单位", "在城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，设置必要的警示标识，建立预警系统，制定应急处理预案，保障海绵城市设施设备正常运行", .require⟩
theorem cases_f0ec535b201b_24 : Cases norm_f0ec535b201b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　住房和城乡建设主管部门应当建立海绵城市信息管理系统，接入城市管理信息平台，实现海绵城市监测数据的融合应用，提升海绵城市建设和管理信息化水平。 -/
def norm_f0ec535b201b_27 : Norm := ⟨"住房和城乡建设主管部门", "建立海绵城市信息管理系统，接入城市管理信息平台，实现海绵城市监测数据的融合应用，提升海绵城市建设和管理信息化水平", .require⟩
theorem cases_f0ec535b201b_27 : Cases norm_f0ec535b201b_27 .aligned .opposed := obligation _ _

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
-/
/- 原文节选　第九条　各级人民政府应当加强流域生态修复与保护的宣传教育，普及相关科学知识和法律法规。 -/
def norm_c4f8107887d8_9 : Norm := ⟨"各级人民政府", "加强流域生态修复与保护的宣传教育，普及相关科学知识和法律法规", .require⟩
theorem cases_c4f8107887d8_9 : Cases norm_c4f8107887d8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当在省人民政府统一领导下，与上游同级人民政府协商，建立流域生态修复与保护协同共治机制，通过建立联席会议、签订协议等方式，推动流域生态环境的系统保护和综合治理，协调解决流域生态修复与保护中的重大问题。 -/
def norm_c4f8107887d8_10 : Norm := ⟨"市人民政府", "在省人民政府统一领导下，与上游同级人民政府协商，建立流域生态修复与保护协同共治机制，通过建立联席会议、签订协议等方式，推动流域生态环境的系统保护和综合治理，协调解决流域生态修复与保护中的重大问题", .require⟩
theorem cases_c4f8107887d8_10 : Cases norm_c4f8107887d8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当协同上游同级人民政府，建立漳河流域生态修复与保护责任共担、流域环境共治、生态效益共享的生态保护补偿机制。 -/
def norm_c4f8107887d8_12 : Norm := ⟨"市人民政府", "协同上游同级人民政府，建立漳河流域生态修复与保护责任共担、流域环境共治、生态效益共享的生态保护补偿机制", .require⟩
theorem cases_c4f8107887d8_12 : Cases norm_c4f8107887d8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县（区）人民政府应当按照相关规定，在水源地和备用水源区域的边界设立明确的地理界标、明显的警示标志。 -/
def norm_c4f8107887d8_19 : Norm := ⟨"县（区）人民政府", "按照相关规定，在水源地和备用水源区域的边界设立明确的地理界标、明显的警示标志", .require⟩
theorem cases_c4f8107887d8_19 : Cases norm_c4f8107887d8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当按照省水行政主管部门核定的漳河干流生态流量制定保障方案并组织实施，保障河湖生态健康。 -/
def norm_c4f8107887d8_29 : Norm := ⟨"市人民政府", "按照省水行政主管部门核定的漳河干流生态流量制定保障方案并组织实施，保障河湖生态健康", .require⟩
theorem cases_c4f8107887d8_29 : Cases norm_c4f8107887d8_29 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当根据本条例制定实施细则。 -/
def norm_c4f8107887d8_51 : Norm := ⟨"市人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_c4f8107887d8_51 : Cases norm_c4f8107887d8_51 .aligned .opposed := obligation _ _

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
-/
/- 原文节选　第五条　市人民政府应当加强对漳泽湖生态保护与修复工作的领导，将漳泽湖生态保护与修复工作纳入国民经济和社会发展规划，建立河湖一体化综合管理协调机制，统筹解决漳泽湖生态保护与修复、开发与利用中的重大问题。 -/
def norm_a782ba9ca328_5 : Norm := ⟨"市人民政府", "加强对漳泽湖生态保护与修复工作的领导，将漳泽湖生态保护与修复工作纳入国民经济和社会发展规划，建立河湖一体化综合管理协调机制，统筹解决漳泽湖生态保护与修复、开发与利用中的重大问题", .require⟩
theorem cases_a782ba9ca328_5 : Cases norm_a782ba9ca328_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当编制漳泽湖生态保护与修复规划，并按照规定程序报批后实施。 -/
def norm_a782ba9ca328_8 : Norm := ⟨"市人民政府", "编制漳泽湖生态保护与修复规划，并按照规定程序报批后实施", .require⟩
theorem cases_a782ba9ca328_8 : Cases norm_a782ba9ca328_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府水行政主管部门应当会同生态环境等主管部门，建立漳泽湖水质、水量、水生态一体化监测预警体系，防治水体污染，科学调度水资源，维持合理水位，保护水体生态功能。 -/
def norm_a782ba9ca328_13 : Norm := ⟨"市人民政府水行政主管部门", "会同生态环境等主管部门，建立漳泽湖水质、水量、水生态一体化监测预警体系，防治水体污染，科学调度水资源，维持合理水位，保护水体生态功能", .require⟩
theorem cases_a782ba9ca328_13 : Cases norm_a782ba9ca328_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当制定漳泽湖流域河道生态补偿办法，对漳泽湖上游河流、跨界断面以及环漳泽湖周边实行生态补偿。 -/
def norm_a782ba9ca328_19 : Norm := ⟨"市人民政府", "制定漳泽湖流域河道生态补偿办法，对漳泽湖上游河流、跨界断面以及环漳泽湖周边实行生态补偿", .require⟩
theorem cases_a782ba9ca328_19 : Cases norm_a782ba9ca328_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当根据本条例制定实施细则。 -/
def norm_a782ba9ca328_24 : Norm := ⟨"市人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_a782ba9ca328_24 : Cases norm_a782ba9ca328_24 .aligned .opposed := obligation _ _

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
-/
/- 原文节选　第八条　县（区）人民政府应当结合经济社会发展实际情况和自然条件，因地制宜确定农村生活垃圾的分类管理模式，科学合理规划、建设和配置相关设施设备，推进农村生活垃圾就地分类和资源回收利用。 -/
def norm_49cfae28f287_8 : Norm := ⟨"县（区）人民政府", "结合经济社会发展实际情况和自然条件，因地制宜确定农村生活垃圾的分类管理模式，科学合理规划、建设和配置相关设施设备，推进农村生活垃圾就地分类和资源回收利用", .require⟩
theorem cases_49cfae28f287_8 : Cases norm_49cfae28f287_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处理设施、场所。 -/
def norm_49cfae28f287_22 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处理设施、场所", .forbid⟩
theorem cases_49cfae28f287_22 : Cases norm_49cfae28f287_22 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市城市管理部门应当制定生活垃圾分类收集容器的设置和使用指南。 -/
def norm_49cfae28f287_31 : Norm := ⟨"市城市管理部门", "制定生活垃圾分类收集容器的设置和使用指南", .require⟩
theorem cases_49cfae28f287_31 : Cases norm_49cfae28f287_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当建立生活垃圾分类管理综合考核制度，将本级各部门、各县（区）人民政府履行生活垃圾分类管理职责的情况纳入考核指标，强化监督管理。 -/
def norm_49cfae28f287_45 : Norm := ⟨"市人民政府", "建立生活垃圾分类管理综合考核制度，将本级各部门、各县（区）人民政府履行生活垃圾分类管理职责的情况纳入考核指标，强化监督管理", .require⟩
theorem cases_49cfae28f287_45 : Cases norm_49cfae28f287_45 .aligned .opposed := obligation _ _

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
-/
/- 原文节选　第九条　电动车相关行业协会应当遵守国家法律、法规和社会道德风尚，建立行业自律机制，协助政府有关部门对电动车进行监督和管理。 -/
def norm_f3ddab4cf500_9 : Norm := ⟨"电动车相关行业协会", "遵守国家法律、法规和社会道德风尚，建立行业自律机制，协助政府有关部门对电动车进行监督和管理", .require⟩
theorem cases_f3ddab4cf500_9 : Cases norm_f3ddab4cf500_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关交通管理部门应当将电动车登记的条件、程序、需提交的材料和申请表示范文本等向社会公布，为公众办理电动车登记提供便利。 -/
def norm_f3ddab4cf500_24 : Norm := ⟨"公安机关交通管理部门", "将电动车登记的条件、程序、需提交的材料和申请表示范文本等向社会公布，为公众办理电动车登记提供便利", .require⟩
theorem cases_f3ddab4cf500_24 : Cases norm_f3ddab4cf500_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　电动车的驾乘人员应当佩戴安全头盔。 -/
def norm_f3ddab4cf500_26 : Norm := ⟨"电动车的驾乘人员", "佩戴安全头盔", .require⟩
theorem cases_f3ddab4cf500_26 : Cases norm_f3ddab4cf500_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市住房和城乡建设主管部门应当会同相关部门指导本市住宅小区电动车集中停放场所及充电设施配套建设。 -/
def norm_f3ddab4cf500_38 : Norm := ⟨"市住房和城乡建设主管部门", "会同相关部门指导本市住宅小区电动车集中停放场所及充电设施配套建设", .require⟩
theorem cases_f3ddab4cf500_38 : Cases norm_f3ddab4cf500_38 .aligned .opposed := obligation _ _

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
-/
/- 原文节选　第七条　市场监督管理部门应当加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识，提高自我保护能力。 -/
def norm_c8d1b7493e21_7 : Norm := ⟨"市场监督管理部门", "加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识，提高自我保护能力", .require⟩
theorem cases_c8d1b7493e21_7 : Cases norm_c8d1b7493e21_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市场监督管理部门应当会同有关部门、社会组织建立电梯使用单位、维护保养单位和检验、检测机构及其作业人员的安全信用评价体系，及时公布评价结果。 -/
def norm_c8d1b7493e21_30 : Norm := ⟨"市场监督管理部门", "会同有关部门、社会组织建立电梯使用单位、维护保养单位和检验、检测机构及其作业人员的安全信用评价体系，及时公布评价结果", .require⟩
theorem cases_c8d1b7493e21_30 : Cases norm_c8d1b7493e21_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　电梯使用单位和维护保养单位应当制定本单位的电梯事故应急专项预案，定期开展应急演练。 -/
def norm_c8d1b7493e21_31 : Norm := ⟨"电梯使用单位和维护保养单位", "制定本单位的电梯事故应急专项预案，定期开展应急演练", .require⟩
theorem cases_c8d1b7493e21_31 : Cases norm_c8d1b7493e21_31 .aligned .opposed := obligation _ _

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
-/
/- 原文节选　第六条　市人民政府应当加强对辛安泉饮用水水源地保护工作的组织领导，健全完善辛安泉饮用水水源地保护责任体系和工作推进机制，建立辛安泉饮用水水源地保护部门协调联动机制，履行饮用水水源地保护和管理职责。 -/
def norm_2d76088cec0c_6 : Norm := ⟨"市人民政府", "加强对辛安泉饮用水水源地保护工作的组织领导，健全完善辛安泉饮用水水源地保护责任体系和工作推进机制，建立辛安泉饮用水水源地保护部门协调联动机制，履行饮用水水源地保护和管理职责", .require⟩
theorem cases_2d76088cec0c_6 : Cases norm_2d76088cec0c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立健全辛安泉饮用水水源地生态保护补偿工作的相关机制。 -/
def norm_2d76088cec0c_8 : Norm := ⟨"市人民政府", "建立健全辛安泉饮用水水源地生态保护补偿工作的相关机制", .require⟩
theorem cases_2d76088cec0c_8 : Cases norm_2d76088cec0c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建设好备用水源，加强对备用水源的维护和管理，保证饮用水安全供应。 -/
def norm_2d76088cec0c_9 : Norm := ⟨"市人民政府", "建设好备用水源，加强对备用水源的维护和管理，保证饮用水安全供应", .require⟩
theorem cases_2d76088cec0c_9 : Cases norm_2d76088cec0c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　辛安泉饮用水水源地保护区所涉各级人民政府和有关部门应当组织开展辛安泉饮用水水源地水环境保护宣传教育，提高公众水环境保护意识。 -/
def norm_2d76088cec0c_10 : Norm := ⟨"辛安泉饮用水水源地保护区所涉各级人民政府和有关部门", "组织开展辛安泉饮用水水源地水环境保护宣传教育，提高公众水环境保护意识", .require⟩
theorem cases_2d76088cec0c_10 : Cases norm_2d76088cec0c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据国土空间总体规划组织制定辛安泉饮用水水源地水环境保护、水资源保护等专项规划，组织实施水污染防治、水资源保护和水生态修复工程，持续改善水环境质量。 -/
def norm_2d76088cec0c_12 : Norm := ⟨"市人民政府", "根据国土空间总体规划组织制定辛安泉饮用水水源地水环境保护、水资源保护等专项规划，组织实施水污染防治、水资源保护和水生态修复工程，持续改善水环境质量", .require⟩
theorem cases_2d76088cec0c_12 : Cases norm_2d76088cec0c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当在辛安泉饮用水水源地一、二级保护区边界设立明确的地理界标和明显的警示标志。 -/
def norm_2d76088cec0c_13 : Norm := ⟨"市人民政府", "在辛安泉饮用水水源地一、二级保护区边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_2d76088cec0c_13 : Cases norm_2d76088cec0c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当加强水环境综合治理，加快城镇中水、污水、垃圾集中收集和无害化处置设施建设，防治工业点源污染和农村农业面源污染，保障水环境安全。 -/
def norm_2d76088cec0c_25 : Norm := ⟨"各级人民政府", "加强水环境综合治理，加快城镇中水、污水、垃圾集中收集和无害化处置设施建设，防治工业点源污染和农村农业面源污染，保障水环境安全", .require⟩
theorem cases_2d76088cec0c_25 : Cases norm_2d76088cec0c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府以及可能发生水污染事故的企业事业单位应当制定水污染事故应急预案，落实预警、预防机制和保障措施，提高水污染事故防范和处置能力。 -/
def norm_2d76088cec0c_26 : Norm := ⟨"各级人民政府以及可能发生水污染事故的企业事业单位", "制定水污染事故应急预案，落实预警、预防机制和保障措施，提高水污染事故防范和处置能力", .require⟩
theorem cases_2d76088cec0c_26 : Cases norm_2d76088cec0c_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
