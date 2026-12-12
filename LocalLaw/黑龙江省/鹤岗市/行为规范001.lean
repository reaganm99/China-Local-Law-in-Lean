import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
-/
/- 原文节选　第十条　殡葬服务机构应当设置追思堂等场所，为文明祭祀活动提供便利。 -/
def norm_c876273e193c_10 : Norm := ⟨"殡葬服务机构", "设置追思堂等场所，为文明祭祀活动提供便利", .require⟩
theorem cases_c876273e193c_10 : Cases norm_c876273e193c_10 .aligned .opposed := obligation _ _

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_b2cfa1cf6481_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_b2cfa1cf6481_10 : Cases norm_b2cfa1cf6481_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。 -/
def norm_b2cfa1cf6481_11 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_b2cfa1cf6481_11 : Cases norm_b2cfa1cf6481_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　常务委员会法制工作机构应当向市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构和市人民政府法制工作机构等单位征集立法规划和年度立法计划的建议项目。 -/
def norm_b2cfa1cf6481_20 : Norm := ⟨"常务委员会法制工作机构", "向市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构和市人民政府法制工作机构等单位征集立法规划和年度立法计划的建议项目", .require⟩
theorem cases_b2cfa1cf6481_20 : Cases norm_b2cfa1cf6481_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　常务委员会法制工作机构应当召开立项会议，组织有关专家围绕立法规划和年度立法计划建议项目，从立法的必要性、合理性、可行性、立法时机、预期实施效果等方面逐一进行论证，并听取有关专门委员会、常务委员会有关工作机构和市人民政府法制工作机构意见，形成立法规划草案和年度立法计划草案。 -/
def norm_b2cfa1cf6481_23 : Norm := ⟨"常务委员会法制工作机构", "召开立项会议，组织有关专家围绕立法规划和年度立法计划建议项目，从立法的必要性、合理性、可行性、立法时机、预期实施效果等方面逐一进行论证，并听取有关专门委员会、常务委员会有关工作机构和市人民政府法制工作机构意见，形成立法规划草案和年度立法计划草案", .require⟩
theorem cases_b2cfa1cf6481_23 : Cases norm_b2cfa1cf6481_23 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切、解读条文。 -/
def norm_b2cfa1cf6481_63 : Norm := ⟨"常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切、解读条文", .require⟩
theorem cases_b2cfa1cf6481_63 : Cases norm_b2cfa1cf6481_63 .aligned .opposed := obligation _ _

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
-/
/- 原文节选　第七条　市公园广场行政主管部门应当制定公园广场管理服务、养护技术等细则，规范公园广场的管理服务和养护作业，并向社会公布公园广场管理机构的名称、地址和电话等相关信息。 -/
def norm_2908e4d3bf54_7 : Norm := ⟨"市公园广场行政主管部门", "制定公园广场管理服务、养护技术等细则，规范公园广场的管理服务和养护作业，并向社会公布公园广场管理机构的名称、地址和电话等相关信息", .require⟩
theorem cases_2908e4d3bf54_7 : Cases norm_2908e4d3bf54_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公园广场行政主管部门应当会同自然资源、生态环境、住房和城乡建设等行政主管部门，对划定的绿线保护范围实施严格管控。 -/
def norm_2908e4d3bf54_10 : Norm := ⟨"公园广场行政主管部门", "会同自然资源、生态环境、住房和城乡建设等行政主管部门，对划定的绿线保护范围实施严格管控", .require⟩
theorem cases_2908e4d3bf54_10 : Cases norm_2908e4d3bf54_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境行政主管部门应当在公园广场内设置噪声监测点，公园广场管理机构配合生态环境行政主管部门对公园广场内因活动产生的噪声进行不定期监测。 -/
def norm_2908e4d3bf54_21 : Norm := ⟨"生态环境行政主管部门", "在公园广场内设置噪声监测点，公园广场管理机构配合生态环境行政主管部门对公园广场内因活动产生的噪声进行不定期监测", .require⟩
theorem cases_2908e4d3bf54_21 : Cases norm_2908e4d3bf54_21 .aligned .opposed := obligation _ _

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
-/
/- 原文节选　第七条　村民委员会应当建立健全农村人居环境卫生保洁制度，建立稳定的农村保洁队伍，按照人口规模、作业范围、劳动强度等合理配置保洁人员。 -/
def norm_82cd2ca53bbc_7 : Norm := ⟨"村民委员会", "建立健全农村人居环境卫生保洁制度，建立稳定的农村保洁队伍，按照人口规模、作业范围、劳动强度等合理配置保洁人员", .require⟩
theorem cases_82cd2ca53bbc_7 : Cases norm_82cd2ca53bbc_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人应当遵守农村人居环境卫生管理规定。 -/
def norm_82cd2ca53bbc_8 : Norm := ⟨"任何单位和个人", "遵守农村人居环境卫生管理规定", .require⟩
theorem cases_82cd2ca53bbc_8 : Cases norm_82cd2ca53bbc_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当利用广播、电视、报刊、互联网等传统媒体和新媒体，开展农村人居环境卫生宣传工作。 -/
def norm_82cd2ca53bbc_9 : Norm := ⟨"各级人民政府", "利用广播、电视、报刊、互联网等传统媒体和新媒体，开展农村人居环境卫生宣传工作", .require⟩
theorem cases_82cd2ca53bbc_9 : Cases norm_82cd2ca53bbc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当根据当地经济条件、地理位置等实际情况，推行适合农村特点的生活垃圾分类和资源化利用方式，引导农村居民进行垃圾分类，完善垃圾收集、转运、处置体系。 -/
def norm_82cd2ca53bbc_12 : Norm := ⟨"各级人民政府", "根据当地经济条件、地理位置等实际情况，推行适合农村特点的生活垃圾分类和资源化利用方式，引导农村居民进行垃圾分类，完善垃圾收集、转运、处置体系", .require⟩
theorem cases_82cd2ca53bbc_12 : Cases norm_82cd2ca53bbc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县（区）人民政府应当编制农村生活污水治理规划，明确治理范围、治理模式和排放标准。 -/
def norm_82cd2ca53bbc_13 : Norm := ⟨"县（区）人民政府", "编制农村生活污水治理规划，明确治理范围、治理模式和排放标准", .require⟩
theorem cases_82cd2ca53bbc_13 : Cases norm_82cd2ca53bbc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当合理布局建设农村公共厕所，建立管护机制，加强日常管理。 -/
def norm_82cd2ca53bbc_17 : Norm := ⟨"各级人民政府", "合理布局建设农村公共厕所，建立管护机制，加强日常管理", .require⟩
theorem cases_82cd2ca53bbc_17 : Cases norm_82cd2ca53bbc_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　乡（镇）人民政府和村民委员会应当建立农村人居环境卫生管理日常巡查机制，督促有关单位和个人依法履行环境卫生维护责任。 -/
def norm_82cd2ca53bbc_21 : Norm := ⟨"乡（镇）人民政府和村民委员会", "建立农村人居环境卫生管理日常巡查机制，督促有关单位和个人依法履行环境卫生维护责任", .require⟩
theorem cases_82cd2ca53bbc_21 : Cases norm_82cd2ca53bbc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当加强对农村环境卫生管理的监督，设立并公布举报电话和其他投诉举报方式。 -/
def norm_82cd2ca53bbc_22 : Norm := ⟨"各级人民政府", "加强对农村环境卫生管理的监督，设立并公布举报电话和其他投诉举报方式", .require⟩
theorem cases_82cd2ca53bbc_22 : Cases norm_82cd2ca53bbc_22 .aligned .opposed := obligation _ _

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
-/
/- 原文节选　第四条　市人民政府及有关部门应当加强对湿地保护工作的领导。 -/
def norm_8b0888674abe_4 : Norm := ⟨"市人民政府及有关部门", "加强对湿地保护工作的领导", .require⟩
theorem cases_8b0888674abe_4 : Cases norm_8b0888674abe_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　湿地所在地县级人民政府应当建立湿地保护协调联动机制。 -/
def norm_8b0888674abe_5 : Norm := ⟨"湿地所在地县级人民政府", "建立湿地保护协调联动机制", .require⟩
theorem cases_8b0888674abe_5 : Cases norm_8b0888674abe_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　嘟噜河湿地管理机构应当按照监测技术规范协同开展湿地动态监测、评估和预警工作。 -/
def norm_8b0888674abe_7 : Norm := ⟨"嘟噜河湿地管理机构", "按照监测技术规范协同开展湿地动态监测、评估和预警工作", .require⟩
theorem cases_8b0888674abe_7 : Cases norm_8b0888674abe_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　嘟噜河湿地管理机构应当会同有关部门定期协同开展湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，建立统一的信息发布和共享机制。 -/
def norm_8b0888674abe_8 : Norm := ⟨"嘟噜河湿地管理机构", "会同有关部门定期协同开展湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查，建立统一的信息发布和共享机制", .require⟩
theorem cases_8b0888674abe_8 : Cases norm_8b0888674abe_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　嘟噜河湿地管理机构应当根据湿地保护规划编制湿地修复方案，按照经批准的湿地修复方案进行协同修复，并根据需要开展修复效果后期评估。 -/
def norm_8b0888674abe_9 : Norm := ⟨"嘟噜河湿地管理机构", "根据湿地保护规划编制湿地修复方案，按照经批准的湿地修复方案进行协同修复，并根据需要开展修复效果后期评估", .require⟩
theorem cases_8b0888674abe_9 : Cases norm_8b0888674abe_9 .aligned .opposed := obligation _ _

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
-/
/- 原文节选　第九条　各级人民政府应当建立城乡规划工作的公众参与制度。 -/
def norm_f83da281729f_9 : Norm := ⟨"各级人民政府", "建立城乡规划工作的公众参与制度", .require⟩
theorem cases_f83da281729f_9 : Cases norm_f83da281729f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各有关行政主管部门应当组织编制基础设施、公共服务设施、环境保护、防灾减灾、沉陷区综合治理、城市交通、绿地系统、旅游、河湖水系、低影响开发雨水系统、住房建设、商业网点等有关专项规划。 -/
def norm_f83da281729f_15 : Norm := ⟨"各有关行政主管部门", "组织编制基础设施、公共服务设施、环境保护、防灾减灾、沉陷区综合治理、城市交通、绿地系统、旅游、河湖水系、低影响开发雨水系统、住房建设、商业网点等有关专项规划", .require⟩
theorem cases_f83da281729f_15 : Cases norm_f83da281729f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城乡规划主管部门应当依法对建设项目实施规划许可。 -/
def norm_f83da281729f_29 : Norm := ⟨"城乡规划主管部门", "依法对建设项目实施规划许可", .require⟩
theorem cases_f83da281729f_29 : Cases norm_f83da281729f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城乡规划主管部门应当加强城市道路、配套基础设施以及地下管线建设的规划管理和综合协调，统筹各专业管线的规划和建设，建立统一的综合地下管线地理信息公共服务平台。 -/
def norm_f83da281729f_32 : Norm := ⟨"城乡规划主管部门", "加强城市道路、配套基础设施以及地下管线建设的规划管理和综合协调，统筹各专业管线的规划和建设，建立统一的综合地下管线地理信息公共服务平台", .require⟩
theorem cases_f83da281729f_32 : Cases norm_f83da281729f_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城乡规划主管部门不得对一个建设工程规划许可证所许可的内容分期进行规划条件核实。 -/
def norm_f83da281729f_52 : Norm := ⟨"城乡规划主管部门", "对一个建设工程规划许可证所许可的内容分期进行规划条件核实", .forbid⟩
theorem cases_f83da281729f_52 : Cases norm_f83da281729f_52 .opposed .aligned := prohibition _ _

/- 原文节选　第五十五条　县人民政府应当向市人民政府报告上年度城乡规划的编制、审批、实施和修改情况。 -/
def norm_f83da281729f_55 : Norm := ⟨"县人民政府", "向市人民政府报告上年度城乡规划的编制、审批、实施和修改情况", .require⟩
theorem cases_f83da281729f_55 : Cases norm_f83da281729f_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　城乡规划主管部门应当会同城市管理综合执法部门建立信息共享制度和执法联动机制，加强对城乡规划工作的监督检查和对违法建设的查处。 -/
def norm_f83da281729f_56 : Norm := ⟨"城乡规划主管部门", "会同城市管理综合执法部门建立信息共享制度和执法联动机制，加强对城乡规划工作的监督检查和对违法建设的查处", .require⟩
theorem cases_f83da281729f_56 : Cases norm_f83da281729f_56 .aligned .opposed := obligation _ _

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
-/
/- 原文节选　第八条　供热单位应当提前做好供热系统的调试、运行，按时供热，保证供热温度达到本规定或者合同约定的温度标准。 -/
def norm_1231b0edbeaa_8 : Norm := ⟨"供热单位", "提前做好供热系统的调试、运行，按时供热，保证供热温度达到本规定或者合同约定的温度标准", .require⟩
theorem cases_1231b0edbeaa_8 : Cases norm_1231b0edbeaa_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　供热主管部门应当建立供热信息平台管理制度和供热举报、投诉及争议解决机制，及时受理和解决用户诉求。 -/
def norm_1231b0edbeaa_12 : Norm := ⟨"供热主管部门", "建立供热信息平台管理制度和供热举报、投诉及争议解决机制，及时受理和解决用户诉求", .require⟩
theorem cases_1231b0edbeaa_12 : Cases norm_1231b0edbeaa_12 .aligned .opposed := obligation _ _

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
-/
/- 原文节选　第六条　任何单位和个人应当自觉维护城市公厕的清洁卫生，爱护城市公厕的设施设备。 -/
def norm_1f9db7944e8a_6 : Norm := ⟨"任何单位和个人", "自觉维护城市公厕的清洁卫生，爱护城市公厕的设施设备", .require⟩
theorem cases_1f9db7944e8a_6 : Cases norm_1f9db7944e8a_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城市公厕行政主管部门应当根据城市居住人口密度和流动人口数量以及公共场所等特定地区的需要，制定城市公厕建设规划。 -/
def norm_1f9db7944e8a_9 : Norm := ⟨"市城市公厕行政主管部门", "根据城市居住人口密度和流动人口数量以及公共场所等特定地区的需要，制定城市公厕建设规划", .require⟩
theorem cases_1f9db7944e8a_9 : Cases norm_1f9db7944e8a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自拆除、迁移城市公厕或者改变其性质。 -/
def norm_1f9db7944e8a_14 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移城市公厕或者改变其性质", .forbid⟩
theorem cases_1f9db7944e8a_14 : Cases norm_1f9db7944e8a_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　市城市公厕行政主管部门应当根据国家、省等有关规定，制定城市公厕的管理、服务等标准。 -/
def norm_1f9db7944e8a_16 : Norm := ⟨"市城市公厕行政主管部门", "根据国家、省等有关规定，制定城市公厕的管理、服务等标准", .require⟩
theorem cases_1f9db7944e8a_16 : Cases norm_1f9db7944e8a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市公厕管理单位应当设置明显的、符合国家规定的公厕标志，并确保标志安全牢固、完好整洁。 -/
def norm_1f9db7944e8a_20 : Norm := ⟨"城市公厕管理单位", "设置明显的、符合国家规定的公厕标志，并确保标志安全牢固、完好整洁", .require⟩
theorem cases_1f9db7944e8a_20 : Cases norm_1f9db7944e8a_20 .aligned .opposed := obligation _ _

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
-/
/- 原文节选　第十二条　居民委员会应当排查登记独自居住的老年人、残障人士、瘫痪病人及其他特殊人员，帮助其排查消除火灾隐患。 -/
def norm_c95a34ffa890_12 : Norm := ⟨"居民委员会", "排查登记独自居住的老年人、残障人士、瘫痪病人及其他特殊人员，帮助其排查消除火灾隐患", .require⟩
theorem cases_c95a34ffa890_12 : Cases norm_c95a34ffa890_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　住房和城乡建设主管部门应当依法督促、协调、指导电动车停放场所及充电设施的建设。 -/
def norm_c95a34ffa890_18 : Norm := ⟨"住房和城乡建设主管部门", "依法督促、协调、指导电动车停放场所及充电设施的建设", .require⟩
theorem cases_c95a34ffa890_18 : Cases norm_c95a34ffa890_18 .aligned .opposed := obligation _ _

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
-/
/- 原文节选　第八条　市容环境卫生主管部门应当会同有关部门建立建筑垃圾管理信息平台，按照规定实行联单管理，实现相关管理信息共享，推进建筑垃圾收集、转移、处置等全过程监控和信息化追溯。 -/
def norm_2c926536c027_8 : Norm := ⟨"市容环境卫生主管部门", "会同有关部门建立建筑垃圾管理信息平台，按照规定实行联单管理，实现相关管理信息共享，推进建筑垃圾收集、转移、处置等全过程监控和信息化追溯", .require⟩
theorem cases_2c926536c027_8 : Cases norm_2c926536c027_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　施工单位应当编制建筑垃圾处理方案，并在开工前向工程所在地县（区）市容环境卫生主管部门备案。 -/
def norm_2c926536c027_10 : Norm := ⟨"施工单位", "编制建筑垃圾处理方案，并在开工前向工程所在地县（区）市容环境卫生主管部门备案", .require⟩
theorem cases_2c926536c027_10 : Cases norm_2c926536c027_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建筑垃圾运输单位应当建立建筑垃圾运输管理制度和运输管理台账，保证运输车辆符合建筑垃圾运输管理规范。 -/
def norm_2c926536c027_16 : Norm := ⟨"建筑垃圾运输单位", "建立建筑垃圾运输管理制度和运输管理台账，保证运输车辆符合建筑垃圾运输管理规范", .require⟩
theorem cases_2c926536c027_16 : Cases norm_2c926536c027_16 .aligned .opposed := obligation _ _

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
-/
/- 原文节选　第十四条　市容环境卫生行政主管部门应当会同相关部门制定餐厨垃圾收集、运输、处置应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收集、运输、处置。 -/
def norm_98797d239613_14 : Norm := ⟨"市容环境卫生行政主管部门", "会同相关部门制定餐厨垃圾收集、运输、处置应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收集、运输、处置", .require⟩
theorem cases_98797d239613_14 : Cases norm_98797d239613_14 .aligned .opposed := obligation _ _

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
-/
/- 原文节选　第四条　市人民政府应当将饮用水水源保护工作纳入国民经济和社会发展规划，加大公共财政对饮用水水源保护的投入，并建立饮用水水源保护的协调机制。 -/
def norm_3fd96715f185_4 : Norm := ⟨"市人民政府", "将饮用水水源保护工作纳入国民经济和社会发展规划，加大公共财政对饮用水水源保护的投入，并建立饮用水水源保护的协调机制", .require⟩
theorem cases_3fd96715f185_4 : Cases norm_3fd96715f185_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　饮用水水源保护区所在地的区人民政府应当做好本辖区内的饮用水水源环境保护工作，配合市政府有关部门做好饮用水水源环境保护的监督管理工作。 -/
def norm_3fd96715f185_6 : Norm := ⟨"饮用水水源保护区所在地的区人民政府", "做好本辖区内的饮用水水源环境保护工作，配合市政府有关部门做好饮用水水源环境保护的监督管理工作", .require⟩
theorem cases_3fd96715f185_6 : Cases norm_3fd96715f185_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府和有关部门应当组织开展饮用水水源保护宣传教育，普及饮用水水源保护的法律、法规和科学知识，增强公众饮用水水源保护意识。 -/
def norm_3fd96715f185_7 : Norm := ⟨"各级人民政府和有关部门", "组织开展饮用水水源保护宣传教育，普及饮用水水源保护的法律、法规和科学知识，增强公众饮用水水源保护意识", .require⟩
theorem cases_3fd96715f185_7 : Cases norm_3fd96715f185_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水行政主管部门应当在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，并在饮用水水源一级保护区周边生活生产活动频繁区域设置防护隔离设施。 -/
def norm_3fd96715f185_15 : Norm := ⟨"水行政主管部门", "在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，并在饮用水水源一级保护区周边生活生产活动频繁区域设置防护隔离设施", .require⟩
theorem cases_3fd96715f185_15 : Cases norm_3fd96715f185_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当加强对穿越饮用水水源保护区车辆的道路交通安全管理，在保护区内设置禁行或限行标志。 -/
def norm_3fd96715f185_17 : Norm := ⟨"公安机关", "加强对穿越饮用水水源保护区车辆的道路交通安全管理，在保护区内设置禁行或限行标志", .require⟩
theorem cases_3fd96715f185_17 : Cases norm_3fd96715f185_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当组织有关部门建立饮用水水源保护联合监测、联合执法、应急联动、信息共享的协作机制，并督促有关部门落实饮用水水源监管职责。 -/
def norm_3fd96715f185_18 : Norm := ⟨"市人民政府", "组织有关部门建立饮用水水源保护联合监测、联合执法、应急联动、信息共享的协作机制，并督促有关部门落实饮用水水源监管职责", .require⟩
theorem cases_3fd96715f185_18 : Cases norm_3fd96715f185_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当组织安排相关部门，根据保护饮用水水源的实际需要，建设完善村镇和林业施业区生活污水、生活垃圾处理设施，防止污染物直接排入饮用水水源。 -/
def norm_3fd96715f185_19 : Norm := ⟨"市人民政府", "组织安排相关部门，根据保护饮用水水源的实际需要，建设完善村镇和林业施业区生活污水、生活垃圾处理设施，防止污染物直接排入饮用水水源", .require⟩
theorem cases_3fd96715f185_19 : Cases norm_3fd96715f185_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当构建专业化、正规化的应急管理体系，组织有关单位建立专业的应急队伍和专家库，加强应急监测能力建设，提高饮用水水源风险预防和应急管理能力。 -/
def norm_3fd96715f185_20 : Norm := ⟨"市人民政府", "构建专业化、正规化的应急管理体系，组织有关单位建立专业的应急队伍和专家库，加强应急监测能力建设，提高饮用水水源风险预防和应急管理能力", .require⟩
theorem cases_3fd96715f185_20 : Cases norm_3fd96715f185_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得破坏、擅自移动饮用水水源保护区地理界标、警示标志和防护隔离设施。 -/
def norm_3fd96715f185_21 : Norm := ⟨"任何单位和个人", "破坏、擅自移动饮用水水源保护区地理界标、警示标志和防护隔离设施", .forbid⟩
theorem cases_3fd96715f185_21 : Cases norm_3fd96715f185_21 .opposed .aligned := prohibition _ _

end LocalLaw.Duty
