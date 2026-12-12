import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
-/
/- 原文节选　第九条　万峰湖保护范围内水电站以及其他生产经营者应当采取有效措施，消除或者减少生产运行对生态环境的影响，支持和配合有关部门做好万峰湖保护工作。 -/
def norm_ab2bef1e2114_9 : Norm := ⟨"万峰湖保护范围内水电站以及其他生产经营者", "采取有效措施，消除或者减少生产运行对生态环境的影响，支持和配合有关部门做好万峰湖保护工作", .require⟩
theorem cases_ab2bef1e2114_9 : Cases norm_ab2bef1e2114_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市生态环境主管部门应当会同有关部门和隆林各族自治县、西林县人民政府依法编制本行政区域内万峰湖生态环境保护实施方案，报市人民政府批准后实施。 -/
def norm_ab2bef1e2114_13 : Norm := ⟨"市生态环境主管部门", "会同有关部门和隆林各族自治县、西林县人民政府依法编制本行政区域内万峰湖生态环境保护实施方案，报市人民政府批准后实施", .require⟩
theorem cases_ab2bef1e2114_13 : Cases norm_ab2bef1e2114_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市生态环境主管部门应当会同有关部门指导隆林各族自治县、西林县人民政府规划设置万峰湖水质日常监测点位。 -/
def norm_ab2bef1e2114_16 : Norm := ⟨"市生态环境主管部门", "会同有关部门指导隆林各族自治县、西林县人民政府规划设置万峰湖水质日常监测点位", .require⟩
theorem cases_ab2bef1e2114_16 : Cases norm_ab2bef1e2114_16 .aligned .opposed := obligation _ _

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
-/
/- 原文节选　第十四条　建设单位应当按照规划设计标准和停车配建指标的要求建设停车场。 -/
def norm_d8bfaac483b1_14 : Norm := ⟨"建设单位", "按照规划设计标准和停车配建指标的要求建设停车场", .require⟩
theorem cases_d8bfaac483b1_14 : Cases norm_d8bfaac483b1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自改变批准建成的停车场使用性质或者缩小使用范围。 -/
def norm_d8bfaac483b1_15 : Norm := ⟨"任何单位和个人", "擅自改变批准建成的停车场使用性质或者缩小使用范围", .forbid⟩
theorem cases_d8bfaac483b1_15 : Cases norm_d8bfaac483b1_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　城市管理监督部门应当根据方便群众出行需求，会同公安机关交通管理、住房和城乡建设部门，在大中型商场、农贸市场、旅游景点、车站、码头、学校、医院周边等客流集中地段，合理规划设置共享交通工具停车站点。 -/
def norm_d8bfaac483b1_17 : Norm := ⟨"城市管理监督部门", "根据方便群众出行需求，会同公安机关交通管理、住房和城乡建设部门，在大中型商场、农贸市场、旅游景点、车站、码头、学校、医院周边等客流集中地段，合理规划设置共享交通工具停车站点", .require⟩
theorem cases_d8bfaac483b1_17 : Cases norm_d8bfaac483b1_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市管理监督部门应当会同公安机关交通管理、大数据发展部门建立健全城市公共停车信息系统，通过网络、停车诱导指示牌等方式，向社会公众提供停车信息服务。 -/
def norm_d8bfaac483b1_18 : Norm := ⟨"城市管理监督部门", "会同公安机关交通管理、大数据发展部门建立健全城市公共停车信息系统，通过网络、停车诱导指示牌等方式，向社会公众提供停车信息服务", .require⟩
theorem cases_d8bfaac483b1_18 : Cases norm_d8bfaac483b1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　提供有偿服务的公共停车场和专用停车场经营者应当依法办理市场主体登记等手续。 -/
def norm_d8bfaac483b1_22 : Norm := ⟨"提供有偿服务的公共停车场和专用停车场经营者", "依法办理市场主体登记等手续", .require⟩
theorem cases_d8bfaac483b1_22 : Cases norm_d8bfaac483b1_22 .aligned .opposed := obligation _ _

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
-/
/- 原文节选　第十九条　农贸市场经营管理者应当及时维护维修市场内摊（店）、道路、通风采光、消防、安全、给排水、用电、卫生、停车等设施设备，确保其完好有效。 -/
def norm_a218b639cc4c_19 : Norm := ⟨"农贸市场经营管理者", "及时维护维修市场内摊（店）、道路、通风采光、消防、安全、给排水、用电、卫生、停车等设施设备，确保其完好有效", .require⟩
theorem cases_a218b639cc4c_19 : Cases norm_a218b639cc4c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农贸市场经营管理者应当加强农贸市场内的车辆管理。 -/
def norm_a218b639cc4c_24 : Norm := ⟨"农贸市场经营管理者", "加强农贸市场内的车辆管理", .require⟩
theorem cases_a218b639cc4c_24 : Cases norm_a218b639cc4c_24 .aligned .opposed := obligation _ _

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
-/
/- 原文节选　第七条　市人民政府应当根据需要，逐步建立健全右江流域水环境横向生态保护补偿机制，制定右江流域水环境横向生态保护补偿办法，合理确定补偿基准、补偿方式以及补偿标准。 -/
def norm_61ffad8d2e7d_7 : Norm := ⟨"市人民政府", "根据需要，逐步建立健全右江流域水环境横向生态保护补偿机制，制定右江流域水环境横向生态保护补偿办法，合理确定补偿基准、补偿方式以及补偿标准", .require⟩
theorem cases_61ffad8d2e7d_7 : Cases norm_61ffad8d2e7d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立健全右江流域水环境保护联合防治协调机制，定期研究右江流域水环境保护重大事项，协调处理跨县（市、区）水污染纠纷，解决右江流域水环境保护重大问题。 -/
def norm_61ffad8d2e7d_10 : Norm := ⟨"市人民政府", "建立健全右江流域水环境保护联合防治协调机制，定期研究右江流域水环境保护重大事项，协调处理跨县（市、区）水污染纠纷，解决右江流域水环境保护重大问题", .require⟩
theorem cases_61ffad8d2e7d_10 : Cases norm_61ffad8d2e7d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门应当加强对入河排污口的管理，建立本行政区域内入河排污口档案，并定期检查。 -/
def norm_61ffad8d2e7d_15 : Norm := ⟨"生态环境主管部门", "加强对入河排污口的管理，建立本行政区域内入河排污口档案，并定期检查", .require⟩
theorem cases_61ffad8d2e7d_15 : Cases norm_61ffad8d2e7d_15 .aligned .opposed := obligation _ _

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
-/
/- 原文节选　第七条　城市绿化行政主管部门应当会同同级自然资源行政主管部门等编制本级城市绿地系统专项规划，报本级人民政府批准后，纳入国土空间规划。 -/
def norm_b254d3e25eaa_7 : Norm := ⟨"城市绿化行政主管部门", "会同同级自然资源行政主管部门等编制本级城市绿地系统专项规划，报本级人民政府批准后，纳入国土空间规划", .require⟩
theorem cases_b254d3e25eaa_7 : Cases norm_b254d3e25eaa_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　自然资源行政主管部门应当在国土空间规划中划定城市绿线，按照法定程序批准后实施，并向社会公布，接受公众监督。 -/
def norm_b254d3e25eaa_8 : Norm := ⟨"自然资源行政主管部门", "在国土空间规划中划定城市绿线，按照法定程序批准后实施，并向社会公布，接受公众监督", .require⟩
theorem cases_b254d3e25eaa_8 : Cases norm_b254d3e25eaa_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市绿化行政主管部门应当建立城市绿化资源档案和城市绿化用地数字化管理系统，会同有关部门定期开展城市绿化资源调查，对城市绿化实行动态管理。 -/
def norm_b254d3e25eaa_17 : Norm := ⟨"城市绿化行政主管部门", "建立城市绿化资源档案和城市绿化用地数字化管理系统，会同有关部门定期开展城市绿化资源调查，对城市绿化实行动态管理", .require⟩
theorem cases_b254d3e25eaa_17 : Cases norm_b254d3e25eaa_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自改变城市绿化用地用途，利用绿化用地修建通行道路、铺设硬化地面或者设置停车场地等。 -/
def norm_b254d3e25eaa_22 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化用地用途，利用绿化用地修建通行道路、铺设硬化地面或者设置停车场地等", .forbid⟩
theorem cases_b254d3e25eaa_22 : Cases norm_b254d3e25eaa_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_b254d3e25eaa_23 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_b254d3e25eaa_23 : Cases norm_b254d3e25eaa_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得随意移植城市树木。 -/
def norm_b254d3e25eaa_26 : Norm := ⟨"任何单位和个人", "随意移植城市树木", .forbid⟩
theorem cases_b254d3e25eaa_26 : Cases norm_b254d3e25eaa_26 .opposed .aligned := prohibition _ _

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
-/
/- 原文节选　第二十三条　任何单位和个人不得占用城市道路从事车辆维修、清洗等经营活动。 -/
def norm_5e148edcf900_23 : Norm := ⟨"任何单位和个人", "占用城市道路从事车辆维修、清洗等经营活动", .forbid⟩
theorem cases_5e148edcf900_23 : Cases norm_5e148edcf900_23 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人应当自觉维护市容和环境卫生，有权对破坏市容和环境卫生的行为进行劝阻和举报。 -/
def norm_5e148edcf900_30 : Norm := ⟨"任何单位和个人", "自觉维护市容和环境卫生，有权对破坏市容和环境卫生的行为进行劝阻和举报", .require⟩
theorem cases_5e148edcf900_30 : Cases norm_5e148edcf900_30 .aligned .opposed := obligation _ _

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
-/
/- 原文节选　第十二条　德保县人民政府农业农村主管部门应当依法配合国家畜禽遗传资源基因库挑选符合种用标准的德保矮马，采集其卵子、精液、胚胎、基因物质等遗传材料，纳入基因库进行保存。 -/
def norm_08596994b7e2_12 : Norm := ⟨"德保县人民政府农业农村主管部门", "依法配合国家畜禽遗传资源基因库挑选符合种用标准的德保矮马，采集其卵子、精液、胚胎、基因物质等遗传材料，纳入基因库进行保存", .require⟩
theorem cases_08596994b7e2_12 : Cases norm_08596994b7e2_12 .aligned .opposed := obligation _ _

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
-/
/- 原文节选　第五条　生态环境主管部门与其他负有扬尘污染防治监督管理职责的行政主管部门应当建立举报、奖励制度，并以“12345”市民服务热线平台为基础建立健全举报投诉协调处理机制。 -/
def norm_dda2eaa1bdba_5 : Norm := ⟨"生态环境主管部门与其他负有扬尘污染防治监督管理职责的行政主管部门", "建立举报、奖励制度，并以“12345”市民服务热线平台为基础建立健全举报投诉协调处理机制", .require⟩
theorem cases_dda2eaa1bdba_5 : Cases norm_dda2eaa1bdba_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市生态环境主管部门应当会同有关行政主管部门根据环境空气质量监测数据，结合行业特点、工程规模、地理位置、污染程度等因素，确定重点扬尘污染源单位名录，并向社会公布。 -/
def norm_dda2eaa1bdba_8 : Norm := ⟨"市生态环境主管部门", "会同有关行政主管部门根据环境空气质量监测数据，结合行业特点、工程规模、地理位置、污染程度等因素，确定重点扬尘污染源单位名录，并向社会公布", .require⟩
theorem cases_dda2eaa1bdba_8 : Cases norm_dda2eaa1bdba_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有扬尘污染防治监督管理职责的行政主管部门应当建立日常巡查制度，依法对扬尘污染防治工作进行监督检查。 -/
def norm_dda2eaa1bdba_23 : Norm := ⟨"负有扬尘污染防治监督管理职责的行政主管部门", "建立日常巡查制度，依法对扬尘污染防治工作进行监督检查", .require⟩
theorem cases_dda2eaa1bdba_23 : Cases norm_dda2eaa1bdba_23 .aligned .opposed := obligation _ _

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
-/
/- 原文节选　第二十五条　市人民政府应当建立水库水质保护数据平台，实现负有水库水质保护管理责任的各级人民政府及其有关行政主管部门、管理机构共享水库水质监测等相关数据信息。 -/
def norm_1f6e60c8bd0c_25 : Norm := ⟨"市人民政府", "建立水库水质保护数据平台，实现负有水库水质保护管理责任的各级人民政府及其有关行政主管部门、管理机构共享水库水质监测等相关数据信息", .require⟩
theorem cases_1f6e60c8bd0c_25 : Cases norm_1f6e60c8bd0c_25 .aligned .opposed := obligation _ _

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
-/
/- 原文节选　第十一条　市人民代表大会及其常务委员会应当加强对本市立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_a34a827487c2_11 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对本市立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_a34a827487c2_11 : Cases norm_a34a827487c2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常务委员会法制工作机构应当向市人民代表大会各专门委员会、市人民政府及其各有关部门、县（市、区）人民代表大会常务委员会、市人民代表大会代表和社会各界公开征集立法规划和年度立法计划项目。 -/
def norm_a34a827487c2_18 : Norm := ⟨"常务委员会法制工作机构", "向市人民代表大会各专门委员会、市人民政府及其各有关部门、县（市、区）人民代表大会常务委员会、市人民代表大会代表和社会各界公开征集立法规划和年度立法计划项目", .require⟩
theorem cases_a34a827487c2_18 : Cases norm_a34a827487c2_18 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_a34a827487c2_75 : Norm := ⟨"市人民代表大会及其常务委员会", "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_a34a827487c2_75 : Cases norm_a34a827487c2_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　常务委员会应当根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和县（市、区）人民代表大会常务委员会、乡镇（街道）、高等院校、行业组织、企事业单位对法规草案、立法工作的意见。 -/
def norm_a34a827487c2_77 : Norm := ⟨"常务委员会", "根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和县（市、区）人民代表大会常务委员会、乡镇（街道）、高等院校、行业组织、企事业单位对法规草案、立法工作的意见", .require⟩
theorem cases_a34a827487c2_77 : Cases norm_a34a827487c2_77 .aligned .opposed := obligation _ _

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
-/
/- 原文节选　第六条　市人民政府农业农村主管部门应当加强芒果种质资源的普查、保护、创新与利用工作，建立芒果种质资源圃（库）。 -/
def norm_ce0ed6dd129c_6 : Norm := ⟨"市人民政府农业农村主管部门", "加强芒果种质资源的普查、保护、创新与利用工作，建立芒果种质资源圃（库）", .require⟩
theorem cases_ce0ed6dd129c_6 : Cases norm_ce0ed6dd129c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府市场监督管理部门应当会同有关部门建立健全芒果种质资源保护利用、种植、分级、贮藏保鲜、包装、运输、加工、销售等全产业链标准，推进标准体系建设。 -/
def norm_ce0ed6dd129c_20 : Norm := ⟨"市人民政府市场监督管理部门", "会同有关部门建立健全芒果种质资源保护利用、种植、分级、贮藏保鲜、包装、运输、加工、销售等全产业链标准，推进标准体系建设", .require⟩
theorem cases_ce0ed6dd129c_20 : Cases norm_ce0ed6dd129c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当制定芒果品牌体系战略规划，明确发展目标、品牌定位、品牌形象、品牌推广以及保障措施。 -/
def norm_ce0ed6dd129c_24 : Norm := ⟨"市人民政府", "制定芒果品牌体系战略规划，明确发展目标、品牌定位、品牌形象、品牌推广以及保障措施", .require⟩
theorem cases_ce0ed6dd129c_24 : Cases norm_ce0ed6dd129c_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当运用芒果产业大数据平台，归集芒果生产、加工、销售等全产业链数据，发布有关供求信息、价格信息、产业政策等。 -/
def norm_ce0ed6dd129c_36 : Norm := ⟨"市人民政府", "运用芒果产业大数据平台，归集芒果生产、加工、销售等全产业链数据，发布有关供求信息、价格信息、产业政策等", .require⟩
theorem cases_ce0ed6dd129c_36 : Cases norm_ce0ed6dd129c_36 .aligned .opposed := obligation _ _

end LocalLaw.Duty
