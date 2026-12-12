import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
-/
/- 原文节选　第十条　备案审查机构应当综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法对备案的规范性文件进行审查。 -/
def norm_f87f02e04862_10 : Norm := ⟨"备案审查机构", "综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式，依法对备案的规范性文件进行审查", .require⟩
theorem cases_f87f02e04862_10 : Cases norm_f87f02e04862_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　备案审查机构应当加强规范性文件主动审查工作，围绕常委会工作重点，结合改革发展阶段性特征，针对存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量。 -/
def norm_f87f02e04862_11 : Norm := ⟨"备案审查机构", "加强规范性文件主动审查工作，围绕常委会工作重点，结合改革发展阶段性特征，针对存在的倾向性、典型性问题，突出审查重点，提高主动审查效率和质量", .require⟩
theorem cases_f87f02e04862_11 : Cases norm_f87f02e04862_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人大常委会法制工作委员会应当每年向常委会专项报告开展备案审查工作的情况，由常委会会议审议。 -/
def norm_f87f02e04862_28 : Norm := ⟨"市人大常委会法制工作委员会", "每年向常委会专项报告开展备案审查工作的情况，由常委会会议审议", .require⟩
theorem cases_f87f02e04862_28 : Cases norm_f87f02e04862_28 .aligned .opposed := obligation _ _

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
-/
/- 原文节选　第二十条　公安机关应当建立健全养犬管理电子档案和信息管理系统，并与城市管理执法、农业农村、卫生健康等部门实现信息共享。 -/
def norm_15b3136bd09d_20 : Norm := ⟨"公安机关", "建立健全养犬管理电子档案和信息管理系统，并与城市管理执法、农业农村、卫生健康等部门实现信息共享", .require⟩
theorem cases_15b3136bd09d_20 : Cases norm_15b3136bd09d_20 .aligned .opposed := obligation _ _

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
-/
/- 原文节选　第四条　市人民政府应当建立全市统一的保护管理机构，组织编制、实施周原遗址保护总体规划，统筹协调、解决周原遗址保护、管理、研究、利用等重大问题和有关事项。 -/
def norm_9abb529e6cd5_4 : Norm := ⟨"市人民政府", "建立全市统一的保护管理机构，组织编制、实施周原遗址保护总体规划，统筹协调、解决周原遗址保护、管理、研究、利用等重大问题和有关事项", .require⟩
theorem cases_9abb529e6cd5_4 : Cases norm_9abb529e6cd5_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　遗址所在地的县人民政府应当建立群众性文物保护组织，招募群众性文物保护员，协助开展周原遗址保护工作。 -/
def norm_9abb529e6cd5_8 : Norm := ⟨"遗址所在地的县人民政府", "建立群众性文物保护组织，招募群众性文物保护员，协助开展周原遗址保护工作", .require⟩
theorem cases_9abb529e6cd5_8 : Cases norm_9abb529e6cd5_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其文物行政主管部门应当组织开展遗址保护宣传教育，普及遗址保护相关知识和法律、法规，增强社会公众的文物保护意识。 -/
def norm_9abb529e6cd5_9 : Norm := ⟨"各级人民政府及其文物行政主管部门", "组织开展遗址保护宣传教育，普及遗址保护相关知识和法律、法规，增强社会公众的文物保护意识", .require⟩
theorem cases_9abb529e6cd5_9 : Cases norm_9abb529e6cd5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　遗址所在地的县级以上文物行政主管部门应当会同相关部门建立协同机制，对周原遗址保护区域内的农业生产、房屋建设、产业发展等生产生活依法进行管理。 -/
def norm_9abb529e6cd5_18 : Norm := ⟨"遗址所在地的县级以上文物行政主管部门", "会同相关部门建立协同机制，对周原遗址保护区域内的农业生产、房屋建设、产业发展等生产生活依法进行管理", .require⟩
theorem cases_9abb529e6cd5_18 : Cases norm_9abb529e6cd5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　文物行政主管部门应当会同有关部门，完善文物保护安全防控措施，充分利用现代科技手段，对遗址保护实施数字化、智慧化管控。 -/
def norm_9abb529e6cd5_20 : Norm := ⟨"文物行政主管部门", "会同有关部门，完善文物保护安全防控措施，充分利用现代科技手段，对遗址保护实施数字化、智慧化管控", .require⟩
theorem cases_9abb529e6cd5_20 : Cases norm_9abb529e6cd5_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　周原遗址保护管理机构应当根据文物保护和安全的需要，科学核定游客最大承载量，制定游客流量控制预案，确保游客和文物安全。 -/
def norm_9abb529e6cd5_30 : Norm := ⟨"周原遗址保护管理机构", "根据文物保护和安全的需要，科学核定游客最大承载量，制定游客流量控制预案，确保游客和文物安全", .require⟩
theorem cases_9abb529e6cd5_30 : Cases norm_9abb529e6cd5_30 .aligned .opposed := obligation _ _

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
-/
/- 原文节选　第五十三条　市人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的统筹协调。 -/
def norm_b74a5cc24ea3_53 : Norm := ⟨"市人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的统筹协调", .require⟩
theorem cases_b74a5cc24ea3_53 : Cases norm_b74a5cc24ea3_53 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民代表大会常务委员会应当建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_b74a5cc24ea3_63 : Norm := ⟨"市人民代表大会常务委员会", "建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_b74a5cc24ea3_63 : Cases norm_b74a5cc24ea3_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民代表大会常务委员会应当根据国家和省立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求以及本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作。 -/
def norm_b74a5cc24ea3_65 : Norm := ⟨"市人民代表大会常务委员会", "根据国家和省立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求以及本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作", .require⟩
theorem cases_b74a5cc24ea3_65 : Cases norm_b74a5cc24ea3_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　市人民代表大会常务委员会工作委员会和办事机构应当在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切。 -/
def norm_b74a5cc24ea3_67 : Norm := ⟨"市人民代表大会常务委员会工作委员会和办事机构", "在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_b74a5cc24ea3_67 : Cases norm_b74a5cc24ea3_67 .aligned .opposed := obligation _ _

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
-/
/- 原文节选　第九条　市人民政府应当依法保障城市公共交通基础设施用地。 -/
def norm_9eb9a0c108b6_9 : Norm := ⟨"市人民政府", "依法保障城市公共交通基础设施用地", .require⟩
theorem cases_9eb9a0c108b6_9 : Cases norm_9eb9a0c108b6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市交通运输主管部门应当根据相关规划以及城市发展和公众出行需求等情况，合理确定城市公共交通线路，布局公共交通场站等设施，适时开通或者调整运营线路，并及时向社会公告，提高公共交通覆盖率。 -/
def norm_9eb9a0c108b6_11 : Norm := ⟨"市交通运输主管部门", "根据相关规划以及城市发展和公众出行需求等情况，合理确定城市公共交通线路，布局公共交通场站等设施，适时开通或者调整运营线路，并及时向社会公告，提高公共交通覆盖率", .require⟩
theorem cases_9eb9a0c108b6_11 : Cases norm_9eb9a0c108b6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市交通运输主管部门应当会同自然资源和规划、住房城乡建设、公安交通管理等部门统筹推进公交专用道建设，根据道路通行情况、道路条件和国家公共安全行业标准，科学合理划定公共交通专用道，并在有条件的路口增设公共交通专用导向车道，保障公共交通车辆优先通行。 -/
def norm_9eb9a0c108b6_16 : Norm := ⟨"市交通运输主管部门", "会同自然资源和规划、住房城乡建设、公安交通管理等部门统筹推进公交专用道建设，根据道路通行情况、道路条件和国家公共安全行业标准，科学合理划定公共交通专用道，并在有条件的路口增设公共交通专用导向车道，保障公共交通车辆优先通行", .require⟩
theorem cases_9eb9a0c108b6_16 : Cases norm_9eb9a0c108b6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市交通运输主管部门应当通过与城市公共交通企业签订运营服务协议等方式，明确城市公共交通运营有关服务标准、规范、要求以及运营服务质量评价等事项。 -/
def norm_9eb9a0c108b6_19 : Norm := ⟨"市交通运输主管部门", "通过与城市公共交通企业签订运营服务协议等方式，明确城市公共交通运营有关服务标准、规范、要求以及运营服务质量评价等事项", .require⟩
theorem cases_9eb9a0c108b6_19 : Cases norm_9eb9a0c108b6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市公共交通企业应当按照运营服务协议或者市交通运输主管部门的要求配备城市公共交通车辆，并按照规定设置车辆运营服务标识。 -/
def norm_9eb9a0c108b6_20 : Norm := ⟨"城市公共交通企业", "按照运营服务协议或者市交通运输主管部门的要求配备城市公共交通车辆，并按照规定设置车辆运营服务标识", .require⟩
theorem cases_9eb9a0c108b6_20 : Cases norm_9eb9a0c108b6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市交通运输主管部门应当优先投放低碳新能源公共交通车辆，推动公共交通车辆电动化替代，推进车辆和服务设施适老化、适儿化、无障碍化等建设和改造。 -/
def norm_9eb9a0c108b6_21 : Norm := ⟨"市交通运输主管部门", "优先投放低碳新能源公共交通车辆，推动公共交通车辆电动化替代，推进车辆和服务设施适老化、适儿化、无障碍化等建设和改造", .require⟩
theorem cases_9eb9a0c108b6_21 : Cases norm_9eb9a0c108b6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市公共交通企业应当推进城市公共交通电子站牌、出行信息服务系统等建设，提高城市公共交通信息化、智能化水平。 -/
def norm_9eb9a0c108b6_26 : Norm := ⟨"城市公共交通企业", "推进城市公共交通电子站牌、出行信息服务系统等建设，提高城市公共交通信息化、智能化水平", .require⟩
theorem cases_9eb9a0c108b6_26 : Cases norm_9eb9a0c108b6_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市交通运输主管部门应当依法对城市公共交通企业进行监督检查，维护正常的运营秩序，保障运营服务质量。 -/
def norm_9eb9a0c108b6_31 : Norm := ⟨"市交通运输主管部门", "依法对城市公共交通企业进行监督检查，维护正常的运营秩序，保障运营服务质量", .require⟩
theorem cases_9eb9a0c108b6_31 : Cases norm_9eb9a0c108b6_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府有关部门应当按照职责分工，加强对城市公共交通运营安全的监督管理，建立城市公共交通运营安全工作协作机制。 -/
def norm_9eb9a0c108b6_32 : Norm := ⟨"市人民政府有关部门", "按照职责分工，加强对城市公共交通运营安全的监督管理，建立城市公共交通运营安全工作协作机制", .require⟩
theorem cases_9eb9a0c108b6_32 : Cases norm_9eb9a0c108b6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市公共交通企业应当落实安全生产主体责任，建立健全企业安全生产管理制度和责任体系，配备专职安全生产管理人员和设施设备，加强从业人员安全教育培训，定期开展安全检查和隐患排查，增强突发事件防范和应急处置能力，保障城市公共交通运营安全。 -/
def norm_9eb9a0c108b6_33 : Norm := ⟨"城市公共交通企业", "落实安全生产主体责任，建立健全企业安全生产管理制度和责任体系，配备专职安全生产管理人员和设施设备，加强从业人员安全教育培训，定期开展安全检查和隐患排查，增强突发事件防范和应急处置能力，保障城市公共交通运营安全", .require⟩
theorem cases_9eb9a0c108b6_33 : Cases norm_9eb9a0c108b6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市交通运输主管部门应当会同有关部门制定公共交通应急预案，并报市人民政府批准。 -/
def norm_9eb9a0c108b6_37 : Norm := ⟨"市交通运输主管部门", "会同有关部门制定公共交通应急预案，并报市人民政府批准", .require⟩
theorem cases_9eb9a0c108b6_37 : Cases norm_9eb9a0c108b6_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当健全有关部门与城市公共交通企业之间的信息共享机制。 -/
def norm_9eb9a0c108b6_39 : Norm := ⟨"市人民政府", "健全有关部门与城市公共交通企业之间的信息共享机制", .require⟩
theorem cases_9eb9a0c108b6_39 : Cases norm_9eb9a0c108b6_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当将城市公共交通发展经费纳入本级财政预算，建立和完善城市公共交通补贴补偿机制，支持城市公共交通企业履行公益属性以及基础设施建设、维护和车辆购置、更新等。 -/
def norm_9eb9a0c108b6_41 : Norm := ⟨"市人民政府", "将城市公共交通发展经费纳入本级财政预算，建立和完善城市公共交通补贴补偿机制，支持城市公共交通企业履行公益属性以及基础设施建设、维护和车辆购置、更新等", .require⟩
theorem cases_9eb9a0c108b6_41 : Cases norm_9eb9a0c108b6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市财政部门应当会同交通运输、审计等部门建立城市公共交通成本规制机制，定期对城市公共交通企业成本费用进行审计和界定，合理核定财政补贴范围和额度。 -/
def norm_9eb9a0c108b6_42 : Norm := ⟨"市财政部门", "会同交通运输、审计等部门建立城市公共交通成本规制机制，定期对城市公共交通企业成本费用进行审计和界定，合理核定财政补贴范围和额度", .require⟩
theorem cases_9eb9a0c108b6_42 : Cases norm_9eb9a0c108b6_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市交通运输主管部门应当会同财政部门建立绩效考核机制，对城市公共交通企业运营进行综合绩效评价，评价结果作为绩效奖励的依据。 -/
def norm_9eb9a0c108b6_43 : Norm := ⟨"市交通运输主管部门", "会同财政部门建立绩效考核机制，对城市公共交通企业运营进行综合绩效评价，评价结果作为绩效奖励的依据", .require⟩
theorem cases_9eb9a0c108b6_43 : Cases norm_9eb9a0c108b6_43 .aligned .opposed := obligation _ _

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
-/
/- 原文节选　第十九条　任何单位和个人不得擅自占用城市道路、立交桥、过街天桥、人行地下通道以及其他公共场所摆摊设点。 -/
def norm_17caea9dfeb5_19 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、立交桥、过街天桥、人行地下通道以及其他公共场所摆摊设点", .forbid⟩
theorem cases_17caea9dfeb5_19 : Cases norm_17caea9dfeb5_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　互联网租赁车辆运营企业应当履行企业主体责任，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆。 -/
def norm_17caea9dfeb5_22 : Norm := ⟨"互联网租赁车辆运营企业", "履行企业主体责任，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆", .require⟩
theorem cases_17caea9dfeb5_22 : Cases norm_17caea9dfeb5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自设置大型户外广告设施。 -/
def norm_17caea9dfeb5_28 : Norm := ⟨"任何单位和个人", "擅自设置大型户外广告设施", .forbid⟩
theorem cases_17caea9dfeb5_28 : Cases norm_17caea9dfeb5_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　市容环卫行政主管部门应当依据市容环卫专项规划，编制城市公共厕所年度建设计划。 -/
def norm_17caea9dfeb5_32 : Norm := ⟨"市容环卫行政主管部门", "依据市容环卫专项规划，编制城市公共厕所年度建设计划", .require⟩
theorem cases_17caea9dfeb5_32 : Cases norm_17caea9dfeb5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市容环卫行政主管部门应当按照绿色低碳要求，加强环境卫生作业设施设备的保障更新。 -/
def norm_17caea9dfeb5_33 : Norm := ⟨"市容环卫行政主管部门", "按照绿色低碳要求，加强环境卫生作业设施设备的保障更新", .require⟩
theorem cases_17caea9dfeb5_33 : Cases norm_17caea9dfeb5_33 .aligned .opposed := obligation _ _

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
-/
/- 原文节选　第八条　市生态环境主管部门及其设立的派出机构和其他负有大气环境保护监督管理职责的部门应当公布举报电话、电子邮箱等，方便公众举报。 -/
def norm_0af3265117b0_8 : Norm := ⟨"市生态环境主管部门及其设立的派出机构和其他负有大气环境保护监督管理职责的部门", "公布举报电话、电子邮箱等，方便公众举报", .require⟩
theorem cases_0af3265117b0_8 : Cases norm_0af3265117b0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业事业单位和其他生产经营者应当对其排放的工业废气和有毒有害大气污染物进行监测，并保存原始监测记录。 -/
def norm_0af3265117b0_14 : Norm := ⟨"企业事业单位和其他生产经营者", "对其排放的工业废气和有毒有害大气污染物进行监测，并保存原始监测记录", .require⟩
theorem cases_0af3265117b0_14 : Cases norm_0af3265117b0_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　建设单位应当将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_0af3265117b0_33 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_0af3265117b0_33 : Cases norm_0af3265117b0_33 .aligned .opposed := obligation _ _

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
-/
/- 原文节选　第五条　市人民政府应当加强对餐厨废弃物管理的统筹协调和领导，将餐厨废弃物治理所需资金投入纳入财政预算。 -/
def norm_61bfda2ad365_5 : Norm := ⟨"市人民政府", "加强对餐厨废弃物管理的统筹协调和领导，将餐厨废弃物治理所需资金投入纳入财政预算", .require⟩
theorem cases_61bfda2ad365_5 : Cases norm_61bfda2ad365_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市管理执法主管部门应当会同自然资源和规划等相关部门编制市容环境卫生专业规划和年度建设计划，统筹安排餐厨废弃物收集、运输、处置基础设施建设的布局、规模和用地。 -/
def norm_61bfda2ad365_7 : Norm := ⟨"市城市管理执法主管部门", "会同自然资源和规划等相关部门编制市容环境卫生专业规划和年度建设计划，统筹安排餐厨废弃物收集、运输、处置基础设施建设的布局、规模和用地", .require⟩
theorem cases_61bfda2ad365_7 : Cases norm_61bfda2ad365_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定相关政策，鼓励和支持社会资金参与餐厨废弃物无害化处理和资源化利用项目建设，保障餐厨废弃物收集、运输和处置单位的合法权益。 -/
def norm_61bfda2ad365_8 : Norm := ⟨"市人民政府", "制定相关政策，鼓励和支持社会资金参与餐厨废弃物无害化处理和资源化利用项目建设，保障餐厨废弃物收集、运输和处置单位的合法权益", .require⟩
theorem cases_61bfda2ad365_8 : Cases norm_61bfda2ad365_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　餐厨废弃物产生单位和个人应当与餐厨废弃物收集、运输单位签订收运协议，并报所在区城市管理执法主管部门备案。 -/
def norm_61bfda2ad365_11 : Norm := ⟨"餐厨废弃物产生单位和个人", "与餐厨废弃物收集、运输单位签订收运协议，并报所在区城市管理执法主管部门备案", .require⟩
theorem cases_61bfda2ad365_11 : Cases norm_61bfda2ad365_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市城市管理执法主管部门应当建立健全检查考核、举报奖励、诚信监督等管理制度，对市区餐厨废弃物产生、收集、运输、处置进行监督管理。 -/
def norm_61bfda2ad365_22 : Norm := ⟨"市城市管理执法主管部门", "建立健全检查考核、举报奖励、诚信监督等管理制度，对市区餐厨废弃物产生、收集、运输、处置进行监督管理", .require⟩
theorem cases_61bfda2ad365_22 : Cases norm_61bfda2ad365_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市城市管理执法主管部门应当会同有关部门制定餐厨废弃物收集、运输和处置应急预案，建立餐厨废弃物应急处置系统，确保紧急或者特殊情况下餐厨废弃物正常收集、运输和处置。 -/
def norm_61bfda2ad365_26 : Norm := ⟨"市城市管理执法主管部门", "会同有关部门制定餐厨废弃物收集、运输和处置应急预案，建立餐厨废弃物应急处置系统，确保紧急或者特殊情况下餐厨废弃物正常收集、运输和处置", .require⟩
theorem cases_61bfda2ad365_26 : Cases norm_61bfda2ad365_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
