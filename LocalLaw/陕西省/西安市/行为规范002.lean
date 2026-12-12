import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
-/
/- 原文节选　第十条　工业企业应当严格执行节能法律、法规和强制性节能标准，建立健全能源管理制度，制定企业节能计划，完善节能目标考核体系，提高能源利用效率。 -/
def norm_a705fd01a9b7_10 : Norm := ⟨"工业企业", "严格执行节能法律、法规和强制性节能标准，建立健全能源管理制度，制定企业节能计划，完善节能目标考核体系，提高能源利用效率", .require⟩
theorem cases_a705fd01a9b7_10 : Cases norm_a705fd01a9b7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　工业企业应当加强用能设备管理，定期进行检修及维护保养，提高设备运行效率。 -/
def norm_a705fd01a9b7_11 : Norm := ⟨"工业企业", "加强用能设备管理，定期进行检修及维护保养，提高设备运行效率", .require⟩
theorem cases_a705fd01a9b7_11 : Cases norm_a705fd01a9b7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　工业企业应当对各类能源消耗实行分级分类计量，配备和使用合格的能源计量器具，依法对计量器具进行检定或者校准，确保原始数据真实、准确、完整。 -/
def norm_a705fd01a9b7_12 : Norm := ⟨"工业企业", "对各类能源消耗实行分级分类计量，配备和使用合格的能源计量器具，依法对计量器具进行检定或者校准，确保原始数据真实、准确、完整", .require⟩
theorem cases_a705fd01a9b7_12 : Cases norm_a705fd01a9b7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　工业企业应当建立健全能源消耗原始记录和统计台账制度，定期对用能设备及能源利用状况进行分析，按照规定报送相关统计数据和资料。 -/
def norm_a705fd01a9b7_13 : Norm := ⟨"工业企业", "建立健全能源消耗原始记录和统计台账制度，定期对用能设备及能源利用状况进行分析，按照规定报送相关统计数据和资料", .require⟩
theorem cases_a705fd01a9b7_13 : Cases norm_a705fd01a9b7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何工业企业不得对能源消费实行包费制。 -/
def norm_a705fd01a9b7_15 : Norm := ⟨"任何工业企业", "对能源消费实行包费制", .forbid⟩
theorem cases_a705fd01a9b7_15 : Cases norm_a705fd01a9b7_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　工业企业应当制定节能教育培训计划，定期对员工进行岗位技术培训，开展工业节能法律、法规和政策宣传教育。 -/
def norm_a705fd01a9b7_16 : Norm := ⟨"工业企业", "制定节能教育培训计划，定期对员工进行岗位技术培训，开展工业节能法律、法规和政策宣传教育", .require⟩
theorem cases_a705fd01a9b7_16 : Cases norm_a705fd01a9b7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　重点用能工业企业应当按照工业节能目标及要求，制定年度节能计划，建立节能工作目标责任制。 -/
def norm_a705fd01a9b7_19 : Norm := ⟨"重点用能工业企业", "按照工业节能目标及要求，制定年度节能计划，建立节能工作目标责任制", .require⟩
theorem cases_a705fd01a9b7_19 : Cases norm_a705fd01a9b7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　重点用能工业企业应当建立能源管理体系，通过节能监测、内部审核、节能技术改造等措施，实现能源利用全过程管理。 -/
def norm_a705fd01a9b7_20 : Norm := ⟨"重点用能工业企业", "建立能源管理体系，通过节能监测、内部审核、节能技术改造等措施，实现能源利用全过程管理", .require⟩
theorem cases_a705fd01a9b7_20 : Cases norm_a705fd01a9b7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　重点用能工业企业应当根据能源消费总量和生产场所集中程度、生产工艺复杂程度，设立能源统计、计量、技术和综合管理岗位，聘任具有节能专业知识、实际工作经验及中级以上技术职称的人员担任能源管理负责人，并按照有关规定进行备案。 -/
def norm_a705fd01a9b7_21 : Norm := ⟨"重点用能工业企业", "根据能源消费总量和生产场所集中程度、生产工艺复杂程度，设立能源统计、计量、技术和综合管理岗位，聘任具有节能专业知识、实际工作经验及中级以上技术职称的人员担任能源管理负责人，并按照有关规定进行备案", .require⟩
theorem cases_a705fd01a9b7_21 : Cases norm_a705fd01a9b7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　重点用能工业企业应当按照规定报送企业能源利用状况报告。 -/
def norm_a705fd01a9b7_22 : Norm := ⟨"重点用能工业企业", "按照规定报送企业能源利用状况报告", .require⟩
theorem cases_a705fd01a9b7_22 : Cases norm_a705fd01a9b7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市工业信息行政部门应当根据本市节能专项规划，编制工业节能规划并组织实施。 -/
def norm_a705fd01a9b7_25 : Norm := ⟨"市工业信息行政部门", "根据本市节能专项规划，编制工业节能规划并组织实施", .require⟩
theorem cases_a705fd01a9b7_25 : Cases norm_a705fd01a9b7_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　工业信息行政部门应当会同发展改革部门，结合工业能源消费情况和工业经济发展状况，研究提出本辖区工业能源消费总量控制目标和强度控制目标，实行目标管理。 -/
def norm_a705fd01a9b7_26 : Norm := ⟨"工业信息行政部门", "会同发展改革部门，结合工业能源消费情况和工业经济发展状况，研究提出本辖区工业能源消费总量控制目标和强度控制目标，实行目标管理", .require⟩
theorem cases_a705fd01a9b7_26 : Cases norm_a705fd01a9b7_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　工业信息行政部门应当会同发展改革部门对重点用能工业企业下达节能目标，并对目标完成情况进行考核评价，结果向社会公布。 -/
def norm_a705fd01a9b7_27 : Norm := ⟨"工业信息行政部门", "会同发展改革部门对重点用能工业企业下达节能目标，并对目标完成情况进行考核评价，结果向社会公布", .require⟩
theorem cases_a705fd01a9b7_27 : Cases norm_a705fd01a9b7_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　工业信息行政部门应当建立工业节能管理岗位人员和专业技术人员的教育培训机制，组织开展工业节能政策法规宣传和岗位培训。 -/
def norm_a705fd01a9b7_30 : Norm := ⟨"工业信息行政部门", "建立工业节能管理岗位人员和专业技术人员的教育培训机制，组织开展工业节能政策法规宣传和岗位培训", .require⟩
theorem cases_a705fd01a9b7_30 : Cases norm_a705fd01a9b7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市节能监察机构应当对重点用能工业企业报送的能源利用状况报告进行审查。 -/
def norm_a705fd01a9b7_34 : Norm := ⟨"市节能监察机构", "对重点用能工业企业报送的能源利用状况报告进行审查", .require⟩
theorem cases_a705fd01a9b7_34 : Cases norm_a705fd01a9b7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　节能监察人员应当取得行政执法资格，熟悉节能法律、法规和标准，具备开展工业节能监察工作需要的业务素质和能力。 -/
def norm_a705fd01a9b7_36 : Norm := ⟨"节能监察人员", "取得行政执法资格，熟悉节能法律、法规和标准，具备开展工业节能监察工作需要的业务素质和能力", .require⟩
theorem cases_a705fd01a9b7_36 : Cases norm_a705fd01a9b7_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市节能监察机构应当根据对被监察单位的监察情况，编制工业节能监察报告，提出处理意见，跟踪检查限期整改通知书及节能监察报告改进意见的落实情况。 -/
def norm_a705fd01a9b7_42 : Norm := ⟨"市节能监察机构", "根据对被监察单位的监察情况，编制工业节能监察报告，提出处理意见，跟踪检查限期整改通知书及节能监察报告改进意见的落实情况", .require⟩
theorem cases_a705fd01a9b7_42 : Cases norm_a705fd01a9b7_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市节能监察机构应当加强工业节能监察信息化建设，建立工业节能监察监管平台，增强预警分析能力，提升节能监察效能。 -/
def norm_a705fd01a9b7_45 : Norm := ⟨"市节能监察机构", "加强工业节能监察信息化建设，建立工业节能监察监管平台，增强预警分析能力，提升节能监察效能", .require⟩
theorem cases_a705fd01a9b7_45 : Cases norm_a705fd01a9b7_45 .aligned .opposed := obligation _ _

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
-/
/- 原文节选　第十条　市政工程设施管理部门应当加强对城市道路、桥涵、排水设施、防洪设施、照明设施的巡视检查，保障其功能完好。 -/
def norm_138cc67b1861_10 : Norm := ⟨"市政工程设施管理部门", "加强对城市道路、桥涵、排水设施、防洪设施、照明设施的巡视检查，保障其功能完好", .require⟩
theorem cases_138cc67b1861_10 : Cases norm_138cc67b1861_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用、出租和转让道路建设用地。 -/
def norm_138cc67b1861_20 : Norm := ⟨"任何单位和个人", "擅自占用、出租和转让道路建设用地", .forbid⟩
theorem cases_138cc67b1861_20 : Cases norm_138cc67b1861_20 .opposed .aligned := prohibition _ _

/- 原文节选　第四十四条　市政工程设施管理部门应当对排水用户的雨、污水排放情况进行监督检查。 -/
def norm_138cc67b1861_44 : Norm := ⟨"市政工程设施管理部门", "对排水用户的雨、污水排放情况进行监督检查", .require⟩
theorem cases_138cc67b1861_44 : Cases norm_138cc67b1861_44 .aligned .opposed := obligation _ _

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
-/
/- 原文节选　第五条　市人民政府应当制定建筑垃圾综合利用优惠政策，扶持和发展建筑垃圾综合利用项目，加强对建筑垃圾综合利用的研究开发与转化应用，提高建筑垃圾综合利用的水平。 -/
def norm_d115a318d2bd_5 : Norm := ⟨"市人民政府", "制定建筑垃圾综合利用优惠政策，扶持和发展建筑垃圾综合利用项目，加强对建筑垃圾综合利用的研究开发与转化应用，提高建筑垃圾综合利用的水平", .require⟩
theorem cases_d115a318d2bd_5 : Cases norm_d115a318d2bd_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区县人民政府应当建立健全建筑垃圾消纳管理工作机制，组织实施建筑垃圾消纳场建设规划，优先保障建筑垃圾消纳场的建设用地，鼓励社会投资建设和经营建筑垃圾消纳场。 -/
def norm_d115a318d2bd_25 : Norm := ⟨"区县人民政府", "建立健全建筑垃圾消纳管理工作机制，组织实施建筑垃圾消纳场建设规划，优先保障建筑垃圾消纳场的建设用地，鼓励社会投资建设和经营建筑垃圾消纳场", .require⟩
theorem cases_d115a318d2bd_25 : Cases norm_d115a318d2bd_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当建立、整合和完善建筑垃圾运输全程监控系统和信息共享平台，实现城市管理、公安机关交通管理联动，加强对建筑垃圾排放、运输、消纳等处置活动的监督管理。 -/
def norm_d115a318d2bd_43 : Norm := ⟨"市人民政府", "建立、整合和完善建筑垃圾运输全程监控系统和信息共享平台，实现城市管理、公安机关交通管理联动，加强对建筑垃圾排放、运输、消纳等处置活动的监督管理", .require⟩
theorem cases_d115a318d2bd_43 : Cases norm_d115a318d2bd_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市城市管理部门应当建立健全建筑垃圾运输安全诚信综合评价体系，对运输企业实施市场退出机制。 -/
def norm_d115a318d2bd_46 : Norm := ⟨"市城市管理部门", "建立健全建筑垃圾运输安全诚信综合评价体系，对运输企业实施市场退出机制", .require⟩
theorem cases_d115a318d2bd_46 : Cases norm_d115a318d2bd_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　公安机关交通管理部门应当加强对建筑垃圾运输人及驾驶人的安全教育，加大对建筑垃圾运输车辆违法行为监管力度。 -/
def norm_d115a318d2bd_47 : Norm := ⟨"公安机关交通管理部门", "加强对建筑垃圾运输人及驾驶人的安全教育，加大对建筑垃圾运输车辆违法行为监管力度", .require⟩
theorem cases_d115a318d2bd_47 : Cases norm_d115a318d2bd_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市管理部门应当建立日常巡查制度，及时发现和查处建筑垃圾违法处置行为，采取有效措施，对无证排放、无证运输、无证消纳和在城市道路、绿化带、农田及其他非指定场所随意倾倒建筑垃圾等严重违法行为进行查处。 -/
def norm_d115a318d2bd_48 : Norm := ⟨"城市管理部门", "建立日常巡查制度，及时发现和查处建筑垃圾违法处置行为，采取有效措施，对无证排放、无证运输、无证消纳和在城市道路、绿化带、农田及其他非指定场所随意倾倒建筑垃圾等严重违法行为进行查处", .require⟩
theorem cases_d115a318d2bd_48 : Cases norm_d115a318d2bd_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市住房建设行政主管部门应当将建筑施工单位处置建筑垃圾情况，纳入建筑业企业诚信综合评价体系进行管理。 -/
def norm_d115a318d2bd_50 : Norm := ⟨"市住房建设行政主管部门", "将建筑施工单位处置建筑垃圾情况，纳入建筑业企业诚信综合评价体系进行管理", .require⟩
theorem cases_d115a318d2bd_50 : Cases norm_d115a318d2bd_50 .aligned .opposed := obligation _ _

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
-/
/- 原文节选　第七条　市住房建设行政主管部门应当加强对建筑装饰装修行业协会的指导，推进行业自律。 -/
def norm_f4013dba9c85_7 : Norm := ⟨"市住房建设行政主管部门", "加强对建筑装饰装修行业协会的指导，推进行业自律", .require⟩
theorem cases_f4013dba9c85_7 : Cases norm_f4013dba9c85_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建筑装饰装修设计单位应当按照工程建设强制性标准和国家规定的工程设计深度要求进行设计，并对设计质量负责。 -/
def norm_f4013dba9c85_11 : Norm := ⟨"建筑装饰装修设计单位", "按照工程建设强制性标准和国家规定的工程设计深度要求进行设计，并对设计质量负责", .require⟩
theorem cases_f4013dba9c85_11 : Cases norm_f4013dba9c85_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当自领取施工许可证之日起三个月内开工。 -/
def norm_f4013dba9c85_22 : Norm := ⟨"建设单位", "自领取施工许可证之日起三个月内开工", .require⟩
theorem cases_f4013dba9c85_22 : Cases norm_f4013dba9c85_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建设单位应当全面履行管理职责，确保公共建筑装饰装修工程质量符合法律、法规，以及工程建设强制性标准和合同约定，对工程质量承担全面责任。 -/
def norm_f4013dba9c85_23 : Norm := ⟨"建设单位", "全面履行管理职责，确保公共建筑装饰装修工程质量符合法律、法规，以及工程建设强制性标准和合同约定，对工程质量承担全面责任", .require⟩
theorem cases_f4013dba9c85_23 : Cases norm_f4013dba9c85_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公共建筑装饰装修施工单位应当在施工现场设立公示牌，公示企业名称、施工负责人姓名和联系方式、开工与竣工日期、住房建设行政主管部门的投诉电话。 -/
def norm_f4013dba9c85_25 : Norm := ⟨"公共建筑装饰装修施工单位", "在施工现场设立公示牌，公示企业名称、施工负责人姓名和联系方式、开工与竣工日期、住房建设行政主管部门的投诉电话", .require⟩
theorem cases_f4013dba9c85_25 : Cases norm_f4013dba9c85_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公共建筑装饰装修施工单位应当建立健全施工质量检验制度，严格工序管理，做好隐蔽工程的质量检查和记录。 -/
def norm_f4013dba9c85_26 : Norm := ⟨"公共建筑装饰装修施工单位", "建立健全施工质量检验制度，严格工序管理，做好隐蔽工程的质量检查和记录", .require⟩
theorem cases_f4013dba9c85_26 : Cases norm_f4013dba9c85_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　装饰装修企业不得在装饰装修合同中以格式条款不合理地免除或者减轻自身责任，加重房屋建筑使用者责任或者限制、排除房屋建筑使用者主要权利。 -/
def norm_f4013dba9c85_32 : Norm := ⟨"装饰装修企业", "在装饰装修合同中以格式条款不合理地免除或者减轻自身责任，加重房屋建筑使用者责任或者限制、排除房屋建筑使用者主要权利", .forbid⟩
theorem cases_f4013dba9c85_32 : Cases norm_f4013dba9c85_32 .opposed .aligned := prohibition _ _

/- 原文节选　第五十条　住房建设行政主管部门应当建立建筑装饰装修工程质量、安全监督管理的协调机制，与相关管理部门加强配合，共同做好建筑装饰装修工程质量安全管理工作。 -/
def norm_f4013dba9c85_50 : Norm := ⟨"住房建设行政主管部门", "建立建筑装饰装修工程质量、安全监督管理的协调机制，与相关管理部门加强配合，共同做好建筑装饰装修工程质量安全管理工作", .require⟩
theorem cases_f4013dba9c85_50 : Cases norm_f4013dba9c85_50 .aligned .opposed := obligation _ _

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
-/
/- 原文节选　第二十七条　施工图设计文件审查机构应当对房屋建筑工程、市政基础设施工程施工图设计文件中涉及公共利益、公众安全、工程建设强制性标准的内容进行审查。 -/
def norm_09679902a487_27 : Norm := ⟨"施工图设计文件审查机构", "对房屋建筑工程、市政基础设施工程施工图设计文件中涉及公共利益、公众安全、工程建设强制性标准的内容进行审查", .require⟩
theorem cases_09679902a487_27 : Cases norm_09679902a487_27 .aligned .opposed := obligation _ _

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
-/
/- 原文节选　第八条　开发区管理委员会应当按照创新、精干、高效的原则，建立有利于服务企业、适应市场经济需要的管理体制和运行机制。 -/
def norm_55d766e71e23_8 : Norm := ⟨"开发区管理委员会", "按照创新、精干、高效的原则，建立有利于服务企业、适应市场经济需要的管理体制和运行机制", .require⟩
theorem cases_55d766e71e23_8 : Cases norm_55d766e71e23_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　开发区管理委员会应当公开有关审批事项的条件、标准、时限和程序，公开开发区的政务和服务承诺及信息。 -/
def norm_55d766e71e23_12 : Norm := ⟨"开发区管理委员会", "公开有关审批事项的条件、标准、时限和程序，公开开发区的政务和服务承诺及信息", .require⟩
theorem cases_55d766e71e23_12 : Cases norm_55d766e71e23_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　开发区管理委员会应当在引入风险投资、金融、电信、邮政、物流、设备租赁、中介等配套服务方面，为企业提供方便条件，创造良好的投资与经营环境。 -/
def norm_55d766e71e23_13 : Norm := ⟨"开发区管理委员会", "在引入风险投资、金融、电信、邮政、物流、设备租赁、中介等配套服务方面，为企业提供方便条件，创造良好的投资与经营环境", .require⟩
theorem cases_55d766e71e23_13 : Cases norm_55d766e71e23_13 .aligned .opposed := obligation _ _

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
-/
/- 原文节选　第六条　市人民政府应当建立户外广告设置综合协调机制，协调解决户外广告设置管理中的重大问题。 -/
def norm_99a294d7202d_6 : Norm := ⟨"市人民政府", "建立户外广告设置综合协调机制，协调解决户外广告设置管理中的重大问题", .require⟩
theorem cases_99a294d7202d_6 : Cases norm_99a294d7202d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　户外广告设置行政主管部门应当会同资源规划、市场监管、公安等部门组织编制户外广告设置规划，报同级人民政府批准后实施。 -/
def norm_99a294d7202d_7 : Norm := ⟨"户外广告设置行政主管部门", "会同资源规划、市场监管、公安等部门组织编制户外广告设置规划，报同级人民政府批准后实施", .require⟩
theorem cases_99a294d7202d_7 : Cases norm_99a294d7202d_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　户外广告设置行政主管部门应当会同相关部门根据户外广告设置规划，设置公益广告设施，发布公益广告，并及时更新广告内容。 -/
def norm_99a294d7202d_31 : Norm := ⟨"户外广告设置行政主管部门", "会同相关部门根据户外广告设置规划，设置公益广告设施，发布公益广告，并及时更新广告内容", .require⟩
theorem cases_99a294d7202d_31 : Cases norm_99a294d7202d_31 .aligned .opposed := obligation _ _

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
-/
/- 原文节选　第十二条　建设单位应当在建设前制定扬尘污染防治方案并报送相关管理部门。 -/
def norm_725e4391ea74_12 : Norm := ⟨"建设单位", "在建设前制定扬尘污染防治方案并报送相关管理部门", .require⟩
theorem cases_725e4391ea74_12 : Cases norm_725e4391ea74_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　负有扬尘污染防治管理监督职责的部门应当依法对扬尘污染防治工作进行现场检查。 -/
def norm_725e4391ea74_41 : Norm := ⟨"负有扬尘污染防治管理监督职责的部门", "依法对扬尘污染防治工作进行现场检查", .require⟩
theorem cases_725e4391ea74_41 : Cases norm_725e4391ea74_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当整合扬尘污染防治工作监管信息，实现扬尘污染防治工作监测网络和数字化管理信息共享。 -/
def norm_725e4391ea74_42 : Norm := ⟨"市人民政府", "整合扬尘污染防治工作监管信息，实现扬尘污染防治工作监测网络和数字化管理信息共享", .require⟩
theorem cases_725e4391ea74_42 : Cases norm_725e4391ea74_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　相关管理部门应当将处置产生扬尘污染单位和个人的违法信息录入信用管理系统，并及时向社会公布。 -/
def norm_725e4391ea74_43 : Norm := ⟨"相关管理部门", "将处置产生扬尘污染单位和个人的违法信息录入信用管理系统，并及时向社会公布", .require⟩
theorem cases_725e4391ea74_43 : Cases norm_725e4391ea74_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市生态环境主管部门应当分析城市环境空气颗粒物来源，确定和公布重点扬尘污染源。 -/
def norm_725e4391ea74_44 : Norm := ⟨"市生态环境主管部门", "分析城市环境空气颗粒物来源，确定和公布重点扬尘污染源", .require⟩
theorem cases_725e4391ea74_44 : Cases norm_725e4391ea74_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　扬尘污染防治管理监督部门应当建立扬尘污染及监管工作举报制度，公布受理方式。 -/
def norm_725e4391ea74_45 : Norm := ⟨"扬尘污染防治管理监督部门", "建立扬尘污染及监管工作举报制度，公布受理方式", .require⟩
theorem cases_725e4391ea74_45 : Cases norm_725e4391ea74_45 .aligned .opposed := obligation _ _

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
-/
/- 原文节选　第八条　市人民政府及有关部门应当向西安市荣誉市民提供本市经济社会发展的有关信息，与其保持经常联系，加强对西安市荣誉市民事迹的宣传。 -/
def norm_890ec2f34624_8 : Norm := ⟨"市人民政府及有关部门", "向西安市荣誉市民提供本市经济社会发展的有关信息，与其保持经常联系，加强对西安市荣誉市民事迹的宣传", .require⟩
theorem cases_890ec2f34624_8 : Cases norm_890ec2f34624_8 .aligned .opposed := obligation _ _

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
-/
/- 原文节选　第五条　市人民政府应当加强对散装水泥推广应用工作的领导，将其纳入国民经济和社会发展计划。 -/
def norm_dda4074896c1_5 : Norm := ⟨"市人民政府", "加强对散装水泥推广应用工作的领导，将其纳入国民经济和社会发展计划", .require⟩
theorem cases_dda4074896c1_5 : Cases norm_dda4074896c1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　水泥生产企业应当配置散装水泥发放设施和运输设备。 -/
def norm_dda4074896c1_8 : Norm := ⟨"水泥生产企业", "配置散装水泥发放设施和运输设备", .require⟩
theorem cases_dda4074896c1_8 : Cases norm_dda4074896c1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当将使用散装水泥或预拌混凝土、预拌砂浆的费用纳入工程预、决算。 -/
def norm_dda4074896c1_15 : Norm := ⟨"建设单位", "将使用散装水泥或预拌混凝土、预拌砂浆的费用纳入工程预、决算", .require⟩
theorem cases_dda4074896c1_15 : Cases norm_dda4074896c1_15 .aligned .opposed := obligation _ _

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
-/
/- 原文节选　第七条　卫生健康行政部门应当为六十五周岁以上常住老年人提供每年一次免费健康体检、中医药保健指导等健康管理服务，积极引导医疗卫生机构开展医养结合服务。 -/
def norm_6506d34250ff_7 : Norm := ⟨"卫生健康行政部门", "为六十五周岁以上常住老年人提供每年一次免费健康体检、中医药保健指导等健康管理服务，积极引导医疗卫生机构开展医养结合服务", .require⟩
theorem cases_6506d34250ff_7 : Cases norm_6506d34250ff_7 .aligned .opposed := obligation _ _

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
-/
/- 原文节选　第九条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，树立社会责任意识、规则意识、奉献意识，遵守法律法规、公序良俗及其他文明行为规范。 -/
def norm_b941546247ee_9 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，树立社会责任意识、规则意识、奉献意识，遵守法律法规、公序良俗及其他文明行为规范", .require⟩
theorem cases_b941546247ee_9 : Cases norm_b941546247ee_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当爱护生态环境，珍惜自然资源。 -/
def norm_b941546247ee_16 : Norm := ⟨"公民", "爱护生态环境，珍惜自然资源", .require⟩
theorem cases_b941546247ee_16 : Cases norm_b941546247ee_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公民应当文明上网。 -/
def norm_b941546247ee_18 : Norm := ⟨"公民", "文明上网", .require⟩
theorem cases_b941546247ee_18 : Cases norm_b941546247ee_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市精神文明建设指导委员会应当确定年度社会文明促进主题，由市精神文明建设指导委员会办公室制定相应的工作计划并组织实施。 -/
def norm_b941546247ee_32 : Norm := ⟨"市精神文明建设指导委员会", "确定年度社会文明促进主题，由市精神文明建设指导委员会办公室制定相应的工作计划并组织实施", .require⟩
theorem cases_b941546247ee_32 : Cases norm_b941546247ee_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　教育行政管理部门和教育机构应当将文明行为规范纳入教育、教学内容，培养师生文明习惯和文明风气。 -/
def norm_b941546247ee_34 : Norm := ⟨"教育行政管理部门和教育机构", "将文明行为规范纳入教育、教学内容，培养师生文明习惯和文明风气", .require⟩
theorem cases_b941546247ee_34 : Cases norm_b941546247ee_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　卫生计生行政管理部门和医疗卫生机构应当将文明行医纳入医疗管理工作规范，加强医护人员职业道德建设，维护文明就医秩序。 -/
def norm_b941546247ee_35 : Norm := ⟨"卫生计生行政管理部门和医疗卫生机构", "将文明行医纳入医疗管理工作规范，加强医护人员职业道德建设，维护文明就医秩序", .require⟩
theorem cases_b941546247ee_35 : Cases norm_b941546247ee_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　互联网租赁自行车（共享单车）运营企业应当落实对车辆停放的管理责任，采取有效措施规范用户停车行为，及时清理违规停放、存在安全隐患和不能使用的车辆。 -/
def norm_b941546247ee_41 : Norm := ⟨"互联网租赁自行车（共享单车）运营企业", "落实对车辆停放的管理责任，采取有效措施规范用户停车行为，及时清理违规停放、存在安全隐患和不能使用的车辆", .require⟩
theorem cases_b941546247ee_41 : Cases norm_b941546247ee_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　互联网信息管理部门应当加强对网络不文明行为的监测，依法查处网络信息传播中的违法行为。 -/
def norm_b941546247ee_44 : Norm := ⟨"互联网信息管理部门", "加强对网络不文明行为的监测，依法查处网络信息传播中的违法行为", .require⟩
theorem cases_b941546247ee_44 : Cases norm_b941546247ee_44 .aligned .opposed := obligation _ _

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
-/
/- 原文节选　第九条　市文化旅游主管部门应当根据全市旅游发展规划，会同有关部门指导区县人民政府编制乡村旅游、特色街区、重大旅游项目等专项规划。 -/
def norm_14146639e4df_9 : Norm := ⟨"市文化旅游主管部门", "根据全市旅游发展规划，会同有关部门指导区县人民政府编制乡村旅游、特色街区、重大旅游项目等专项规划", .require⟩
theorem cases_14146639e4df_9 : Cases norm_14146639e4df_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市文化旅游主管部门应当对本市旅游资源进行普查和评估，建立旅游资源数据库，对旅游资源实行分类管理，协调指导旅游资源保护和开发利用。 -/
def norm_14146639e4df_12 : Norm := ⟨"市文化旅游主管部门", "对本市旅游资源进行普查和评估，建立旅游资源数据库，对旅游资源实行分类管理，协调指导旅游资源保护和开发利用", .require⟩
theorem cases_14146639e4df_12 : Cases norm_14146639e4df_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当在年度财政预算中，安排旅游发展专项资金，用于旅游发展规划编制、旅游市场开拓、旅游公共服务设施建设、旅游新业态培育、重大旅游项目扶持、旅游专业人才培养等方面。 -/
def norm_14146639e4df_16 : Norm := ⟨"市人民政府", "在年度财政预算中，安排旅游发展专项资金，用于旅游发展规划编制、旅游市场开拓、旅游公共服务设施建设、旅游新业态培育、重大旅游项目扶持、旅游专业人才培养等方面", .require⟩
theorem cases_14146639e4df_16 : Cases norm_14146639e4df_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当推进旅游与文化、农业、金融、科技、体育、工业、商业、会展等相关产业的融合发展，培育新型旅游业态。 -/
def norm_14146639e4df_19 : Norm := ⟨"市人民政府", "推进旅游与文化、农业、金融、科技、体育、工业、商业、会展等相关产业的融合发展，培育新型旅游业态", .require⟩
theorem cases_14146639e4df_19 : Cases norm_14146639e4df_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当利用关中平原城市群旅游资源优势，建立健全与其他城市间的区域旅游合作机制。 -/
def norm_14146639e4df_23 : Norm := ⟨"市人民政府", "利用关中平原城市群旅游资源优势，建立健全与其他城市间的区域旅游合作机制", .require⟩
theorem cases_14146639e4df_23 : Cases norm_14146639e4df_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当引导金融机构增设外汇兑换点，完善外币兑换和国际化信用服务，推动境外旅客购物离境退税信息管理系统建设，推进中国（陕西）自由贸易试验区西安区域、中心城区、车站、主要景区等设立离境退税商店，促进境外旅游者购物消费。 -/
def norm_14146639e4df_24 : Norm := ⟨"市人民政府", "引导金融机构增设外汇兑换点，完善外币兑换和国际化信用服务，推动境外旅客购物离境退税信息管理系统建设，推进中国（陕西）自由贸易试验区西安区域、中心城区、车站、主要景区等设立离境退税商店，促进境外旅游者购物消费", .require⟩
theorem cases_14146639e4df_24 : Cases norm_14146639e4df_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当合理布局轨道交通和公共交通线路，科学设置站点，开通旅游客运专线、旅游观光公交线路，为旅游者提供便捷的交通服务。 -/
def norm_14146639e4df_28 : Norm := ⟨"市人民政府", "合理布局轨道交通和公共交通线路，科学设置站点，开通旅游客运专线、旅游观光公交线路，为旅游者提供便捷的交通服务", .require⟩
theorem cases_14146639e4df_28 : Cases norm_14146639e4df_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　旅游客运经营者应当按照旅游运输合同提供旅游运输服务。 -/
def norm_14146639e4df_43 : Norm := ⟨"旅游客运经营者", "按照旅游运输合同提供旅游运输服务", .require⟩
theorem cases_14146639e4df_43 : Cases norm_14146639e4df_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　区县人民政府和开发区管理委员会应当结合本区域实际，开发地域文化浓郁、生态环境良好、具有保护价值的关中古村古镇、古民居等旅游资源，举办具有地方特色的节庆活动，建设具有历史记忆、地域特点、民俗风情的个性化旅游村镇。 -/
def norm_14146639e4df_53 : Norm := ⟨"区县人民政府和开发区管理委员会", "结合本区域实际，开发地域文化浓郁、生态环境良好、具有保护价值的关中古村古镇、古民居等旅游资源，举办具有地方特色的节庆活动，建设具有历史记忆、地域特点、民俗风情的个性化旅游村镇", .require⟩
theorem cases_14146639e4df_53 : Cases norm_14146639e4df_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　文化旅游主管部门应当会同有关部门以及景区管理机构建立旅游目的地安全风险提示制度，通过网站、旅游公共信息服务平台、手机短信及公众易查阅的媒体渠道，及时准确向旅游者和旅游经营者发布气象、地质、道路、交通流量、客流量预警、公共卫生状况等旅游安全警示信息。 -/
def norm_14146639e4df_58 : Norm := ⟨"文化旅游主管部门", "会同有关部门以及景区管理机构建立旅游目的地安全风险提示制度，通过网站、旅游公共信息服务平台、手机短信及公众易查阅的媒体渠道，及时准确向旅游者和旅游经营者发布气象、地质、道路、交通流量、客流量预警、公共卫生状况等旅游安全警示信息", .require⟩
theorem cases_14146639e4df_58 : Cases norm_14146639e4df_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　旅游经营者应当建立安全管理责任制，严格执行旅游安全管理规定，健全相关的管理制度和应急预案，设立安全管理机构或者配备专门人员，配置必要的安全设施设备并加强维护和保养，定期开展旅游安全教育培训，组织安全应急演练。 -/
def norm_14146639e4df_59 : Norm := ⟨"旅游经营者", "建立安全管理责任制，严格执行旅游安全管理规定，健全相关的管理制度和应急预案，设立安全管理机构或者配备专门人员，配置必要的安全设施设备并加强维护和保养，定期开展旅游安全教育培训，组织安全应急演练", .require⟩
theorem cases_14146639e4df_59 : Cases norm_14146639e4df_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　市人民政府应当明确旅游投诉、举报的统一受理机构，在旅行社经营场所、游客服务中心、旅游集散中心、主要交通枢纽站点、旅游购物场所、景区、宾馆酒店等公共场所公布旅游投诉、举报方式，确保投诉、举报渠道畅通。 -/
def norm_14146639e4df_66 : Norm := ⟨"市人民政府", "明确旅游投诉、举报的统一受理机构，在旅行社经营场所、游客服务中心、旅游集散中心、主要交通枢纽站点、旅游购物场所、景区、宾馆酒店等公共场所公布旅游投诉、举报方式，确保投诉、举报渠道畅通", .require⟩
theorem cases_14146639e4df_66 : Cases norm_14146639e4df_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　市文化旅游主管部门和有关部门应当加强旅游市场诚信体系建设，建立和完善旅游经营者、旅游从业人员的诚信记录和信息共享机制，通过公共信用信息平台公开旅游经营者和旅游从业人员的失信惩戒记录等信用信息。 -/
def norm_14146639e4df_67 : Norm := ⟨"市文化旅游主管部门和有关部门", "加强旅游市场诚信体系建设，建立和完善旅游经营者、旅游从业人员的诚信记录和信息共享机制，通过公共信用信息平台公开旅游经营者和旅游从业人员的失信惩戒记录等信用信息", .require⟩
theorem cases_14146639e4df_67 : Cases norm_14146639e4df_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市文化旅游主管部门和有关部门应当建立健全旅游不文明行为记录制度。 -/
def norm_14146639e4df_68 : Norm := ⟨"市文化旅游主管部门和有关部门", "建立健全旅游不文明行为记录制度", .require⟩
theorem cases_14146639e4df_68 : Cases norm_14146639e4df_68 .aligned .opposed := obligation _ _

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
-/
/- 原文节选　第七条　市人民政府应当开展智慧交通城市建设，建立全市统一的停车信息管理服务系统，整合停车数据信息，实行实时动态管理，实现全市停车泊位一网统管。 -/
def norm_e298ba20766e_7 : Norm := ⟨"市人民政府", "开展智慧交通城市建设，建立全市统一的停车信息管理服务系统，整合停车数据信息，实行实时动态管理，实现全市停车泊位一网统管", .require⟩
theorem cases_e298ba20766e_7 : Cases norm_e298ba20766e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市住房建设行政主管部门应当根据城市国土空间总体规划、综合交通规划，结合城市建设发展需要，在停车资源普查的基础上，会同发改、资源规划、交通、公安、城管等部门组织编制公共停车场专项规划，并纳入控制性详细规划。 -/
def norm_e298ba20766e_11 : Norm := ⟨"市住房建设行政主管部门", "根据城市国土空间总体规划、综合交通规划，结合城市建设发展需要，在停车资源普查的基础上，会同发改、资源规划、交通、公安、城管等部门组织编制公共停车场专项规划，并纳入控制性详细规划", .require⟩
theorem cases_e298ba20766e_11 : Cases norm_e298ba20766e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当在用地取得、城建费用减免、资金补助和经营环境优化等方面制定投资建设公共停车场的优惠政策。 -/
def norm_e298ba20766e_14 : Norm := ⟨"市人民政府", "在用地取得、城建费用减免、资金补助和经营环境优化等方面制定投资建设公共停车场的优惠政策", .require⟩
theorem cases_e298ba20766e_14 : Cases norm_e298ba20766e_14 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　任何单位和个人不得将废弃的机动车在道路路内停车泊位停放。 -/
def norm_e298ba20766e_57 : Norm := ⟨"任何单位和个人", "将废弃的机动车在道路路内停车泊位停放", .forbid⟩
theorem cases_e298ba20766e_57 : Cases norm_e298ba20766e_57 .opposed .aligned := prohibition _ _

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
-/
/- 原文节选　第五条　市人民政府应当制定、实施机动车和非道路移动机械排气污染防治规划，健全监督管理体系，控制污染物排放总量，保障经费投入，并将污染防治工作纳入年度目标责任考核。 -/
def norm_ae33cec9d551_5 : Norm := ⟨"市人民政府", "制定、实施机动车和非道路移动机械排气污染防治规划，健全监督管理体系，控制污染物排放总量，保障经费投入，并将污染防治工作纳入年度目标责任考核", .require⟩
theorem cases_ae33cec9d551_5 : Cases norm_ae33cec9d551_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织生态环境、公安、交通、住建、农业等部门建立机动车和非道路移动机械排气污染防治信息共享机制，实现排放检验、监督抽测、超标查处、维修治理等信息共享。 -/
def norm_ae33cec9d551_6 : Norm := ⟨"市人民政府", "组织生态环境、公安、交通、住建、农业等部门建立机动车和非道路移动机械排气污染防治信息共享机制，实现排放检验、监督抽测、超标查处、维修治理等信息共享", .require⟩
theorem cases_ae33cec9d551_6 : Cases norm_ae33cec9d551_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当加强报废机动车回收管理，采取经济补偿、限制使用、加强超标排放监管等措施，引导、鼓励、支持淘汰高排放机动车和非道路移动机械。 -/
def norm_ae33cec9d551_19 : Norm := ⟨"市人民政府", "加强报废机动车回收管理，采取经济补偿、限制使用、加强超标排放监管等措施，引导、鼓励、支持淘汰高排放机动车和非道路移动机械", .require⟩
theorem cases_ae33cec9d551_19 : Cases norm_ae33cec9d551_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市交通运输主管部门应当向社会公布本市从事机动车排气污染治理的维修企业名录，方便机动车所有人或者使用人进行选择。 -/
def norm_ae33cec9d551_30 : Norm := ⟨"市交通运输主管部门", "向社会公布本市从事机动车排气污染治理的维修企业名录，方便机动车所有人或者使用人进行选择", .require⟩
theorem cases_ae33cec9d551_30 : Cases norm_ae33cec9d551_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　生态环境主管部门应当采用电子标签、电子围栏、实时定位、排气监控等方式对非道路移动机械的污染物排放状况进行监督管理。 -/
def norm_ae33cec9d551_45 : Norm := ⟨"生态环境主管部门", "采用电子标签、电子围栏、实时定位、排气监控等方式对非道路移动机械的污染物排放状况进行监督管理", .require⟩
theorem cases_ae33cec9d551_45 : Cases norm_ae33cec9d551_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市生态环境主管部门应当建立非道路移动机械信息管理系统，对编码登记、排放检验及进出场（厂）情况等进行监督管理。 -/
def norm_ae33cec9d551_46 : Norm := ⟨"市生态环境主管部门", "建立非道路移动机械信息管理系统，对编码登记、排放检验及进出场（厂）情况等进行监督管理", .require⟩
theorem cases_ae33cec9d551_46 : Cases norm_ae33cec9d551_46 .aligned .opposed := obligation _ _

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
-/
/- 原文节选　第十条　区县人民政府应当引导自然条件良好、人口较多、具有区位优势和发展潜力的村庄，采取扩建、改造等方式吸引周边自然村农户向该地聚居，逐步发展为中心村或者小城镇。 -/
def norm_d93acc19c5bc_10 : Norm := ⟨"区县人民政府", "引导自然条件良好、人口较多、具有区位优势和发展潜力的村庄，采取扩建、改造等方式吸引周边自然村农户向该地聚居，逐步发展为中心村或者小城镇", .require⟩
theorem cases_d93acc19c5bc_10 : Cases norm_d93acc19c5bc_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区县住房建设行政主管部门应当建立质量安全流动抽查与定点监督检查制度，加强基础设施、公共设施、企业生产经营性设施建设项目施工质量的监督检查。 -/
def norm_d93acc19c5bc_25 : Norm := ⟨"区县住房建设行政主管部门", "建立质量安全流动抽查与定点监督检查制度，加强基础设施、公共设施、企业生产经营性设施建设项目施工质量的监督检查", .require⟩
theorem cases_d93acc19c5bc_25 : Cases norm_d93acc19c5bc_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　村民委员会应当组织村民学习住宅建设技术与质量安全知识，帮助村民做好住宅建设的施工管理和质量安全工作。 -/
def norm_d93acc19c5bc_31 : Norm := ⟨"村民委员会", "组织村民学习住宅建设技术与质量安全知识，帮助村民做好住宅建设的施工管理和质量安全工作", .require⟩
theorem cases_d93acc19c5bc_31 : Cases norm_d93acc19c5bc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　区县人民政府应当引导村民在住宅建设、改造中使用环保节能的新型材料，推广沼气、太阳能、风能、水能等清洁型能源，并提供技术指导和适当的资金补助。 -/
def norm_d93acc19c5bc_38 : Norm := ⟨"区县人民政府", "引导村民在住宅建设、改造中使用环保节能的新型材料，推广沼气、太阳能、风能、水能等清洁型能源，并提供技术指导和适当的资金补助", .require⟩
theorem cases_d93acc19c5bc_38 : Cases norm_d93acc19c5bc_38 .aligned .opposed := obligation _ _

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
-/
/- 原文节选　第八条　市住房建设行政主管部门应当会同有关部门编制本市民用建筑节能专项规划，报市人民政府批准后组织实施。 -/
def norm_954c46650cc6_8 : Norm := ⟨"市住房建设行政主管部门", "会同有关部门编制本市民用建筑节能专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_954c46650cc6_8 : Cases norm_954c46650cc6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　发展改革部门应当会同住房建设行政主管部门对固定资产投资项目中的民用建筑节能评估报告进行审查。 -/
def norm_954c46650cc6_15 : Norm := ⟨"发展改革部门", "会同住房建设行政主管部门对固定资产投资项目中的民用建筑节能评估报告进行审查", .require⟩
theorem cases_954c46650cc6_15 : Cases norm_954c46650cc6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　住房建设行政主管部门应当加强对新建民用建筑工程执行建筑节能标准及规范情况的监督检查。 -/
def norm_954c46650cc6_17 : Norm := ⟨"住房建设行政主管部门", "加强对新建民用建筑工程执行建筑节能标准及规范情况的监督检查", .require⟩
theorem cases_954c46650cc6_17 : Cases norm_954c46650cc6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当向施工单位和工程监理单位提供审查合格的施工图设计文件，并在施工现场公示使用的节能技术、产品信息和采取的节能措施。 -/
def norm_954c46650cc6_18 : Norm := ⟨"建设单位", "向施工单位和工程监理单位提供审查合格的施工图设计文件，并在施工现场公示使用的节能技术、产品信息和采取的节能措施", .require⟩
theorem cases_954c46650cc6_18 : Cases norm_954c46650cc6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　施工图设计文件审查机构应当按照民用建筑节能强制性标准和规范对民用建筑工程项目的施工图设计文件进行审查。 -/
def norm_954c46650cc6_20 : Norm := ⟨"施工图设计文件审查机构", "按照民用建筑节能强制性标准和规范对民用建筑工程项目的施工图设计文件进行审查", .require⟩
theorem cases_954c46650cc6_20 : Cases norm_954c46650cc6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　施工单位应当按照民用建筑节能强制性标准、规范和施工图设计文件组织施工，编制建筑节能工程专项施工方案，建立节能材料、产品查验制度。 -/
def norm_954c46650cc6_21 : Norm := ⟨"施工单位", "按照民用建筑节能强制性标准、规范和施工图设计文件组织施工，编制建筑节能工程专项施工方案，建立节能材料、产品查验制度", .require⟩
theorem cases_954c46650cc6_21 : Cases norm_954c46650cc6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　监理单位应当按照民用建筑节能强制性标准和施工图设计文件编制民用建筑工程节能专项监理实施细则，并依法实施监理。 -/
def norm_954c46650cc6_22 : Norm := ⟨"监理单位", "按照民用建筑节能强制性标准和施工图设计文件编制民用建筑工程节能专项监理实施细则，并依法实施监理", .require⟩
theorem cases_954c46650cc6_22 : Cases norm_954c46650cc6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设工程质量监督机构应当对新建民用建筑节能标准执行情况进行监督检查。 -/
def norm_954c46650cc6_24 : Norm := ⟨"建设工程质量监督机构", "对新建民用建筑节能标准执行情况进行监督检查", .require⟩
theorem cases_954c46650cc6_24 : Cases norm_954c46650cc6_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当制定民用建筑应用可再生能源的鼓励政策，支持、引导本市民用建筑项目应用可再生能源。 -/
def norm_954c46650cc6_42 : Norm := ⟨"市人民政府", "制定民用建筑应用可再生能源的鼓励政策，支持、引导本市民用建筑项目应用可再生能源", .require⟩
theorem cases_954c46650cc6_42 : Cases norm_954c46650cc6_42 .aligned .opposed := obligation _ _

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
-/
/- 原文节选　第十六条　联合监测网成员单位应当及时向市气象主管机构提供真实、准确的气象信息和雨情、水情、旱情等监测信息。 -/
def norm_d54a50f9525d_16 : Norm := ⟨"联合监测网成员单位", "及时向市气象主管机构提供真实、准确的气象信息和雨情、水情、旱情等监测信息", .require⟩
theorem cases_d54a50f9525d_16 : Cases norm_d54a50f9525d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　通讯部门应当确保气象通信线路、无线电专用频道和信道畅通，保障气象灾害信息的传输。 -/
def norm_d54a50f9525d_19 : Norm := ⟨"通讯部门", "确保气象通信线路、无线电专用频道和信道畅通，保障气象灾害信息的传输", .require⟩
theorem cases_d54a50f9525d_19 : Cases norm_d54a50f9525d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　气象灾害发生地的单位和个人应当服从所在地人民政府的指挥和安排，配合人民政府采取应急处置措施，积极参加应急救援工作，协助维护社会秩序。 -/
def norm_d54a50f9525d_28 : Norm := ⟨"气象灾害发生地的单位和个人", "服从所在地人民政府的指挥和安排，配合人民政府采取应急处置措施，积极参加应急救援工作，协助维护社会秩序", .require⟩
theorem cases_d54a50f9525d_28 : Cases norm_d54a50f9525d_28 .aligned .opposed := obligation _ _

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
-/
/- 原文节选　第十八条　实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，自行监测所排放的水污染物，保存原始监测记录并对监测数据的真实性和准确性负责。 -/
def norm_13c7196527c7_18 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，自行监测所排放的水污染物，保存原始监测记录并对监测数据的真实性和准确性负责", .require⟩
theorem cases_13c7196527c7_18 : Cases norm_13c7196527c7_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生态环境主管部门应当会同有关部门建立健全水环境质量和污染源监测预警体系，加强对重点污染源、重点河流断面、饮用水水源地、地下水、水功能区等的监测、预警和监督管理。 -/
def norm_13c7196527c7_19 : Norm := ⟨"生态环境主管部门", "会同有关部门建立健全水环境质量和污染源监测预警体系，加强对重点污染源、重点河流断面、饮用水水源地、地下水、水功能区等的监测、预警和监督管理", .require⟩
theorem cases_13c7196527c7_19 : Cases norm_13c7196527c7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　企业事业单位应当建立水污染防治责任制度，明确单位负责人和相关人员的责任，依法制定本单位的水污染事故应急方案，做好应急准备，定期进行演练。 -/
def norm_13c7196527c7_24 : Norm := ⟨"企业事业单位", "建立水污染防治责任制度，明确单位负责人和相关人员的责任，依法制定本单位的水污染事故应急方案，做好应急准备，定期进行演练", .require⟩
theorem cases_13c7196527c7_24 : Cases norm_13c7196527c7_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染环境。 -/
def norm_13c7196527c7_31 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的全部废水，防止污染环境", .require⟩
theorem cases_13c7196527c7_31 : Cases norm_13c7196527c7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　企业应当采用原材料利用效率高、污染物排放量少的清洁工艺，并加强管理，减少水污染物的产生。 -/
def norm_13c7196527c7_33 : Norm := ⟨"企业", "采用原材料利用效率高、污染物排放量少的清洁工艺，并加强管理，减少水污染物的产生", .require⟩
theorem cases_13c7196527c7_33 : Cases norm_13c7196527c7_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　餐饮业经营者应当按照技术规范配置相应的沉砂、隔油或者其他油污废水处理设施，并定期清疏、维护，保证其正常运行，外排水质达标。 -/
def norm_13c7196527c7_40 : Norm := ⟨"餐饮业经营者", "按照技术规范配置相应的沉砂、隔油或者其他油污废水处理设施，并定期清疏、维护，保证其正常运行，外排水质达标", .require⟩
theorem cases_13c7196527c7_40 : Cases norm_13c7196527c7_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　农业部门应当制定并组织实施本辖区农业面源污染综合防治方案，积极推广节水灌溉、测土配方施肥等技术以及低毒低残留农药的使用，组织开展病虫害绿色防控，实施农药、化肥减量工程，减少种植业的水污染物排放。 -/
def norm_13c7196527c7_44 : Norm := ⟨"农业部门", "制定并组织实施本辖区农业面源污染综合防治方案，积极推广节水灌溉、测土配方施肥等技术以及低毒低残留农药的使用，组织开展病虫害绿色防控，实施农药、化肥减量工程，减少种植业的水污染物排放", .require⟩
theorem cases_13c7196527c7_44 : Cases norm_13c7196527c7_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　区县人民政府应当科学划定渔业功能区，在重点水域划定水产养殖区、限养区和禁养区。 -/
def norm_13c7196527c7_48 : Norm := ⟨"区县人民政府", "科学划定渔业功能区，在重点水域划定水产养殖区、限养区和禁养区", .require⟩
theorem cases_13c7196527c7_48 : Cases norm_13c7196527c7_48 .aligned .opposed := obligation _ _

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
-/
/- 原文节选　第十五条　各级卫生计生行政管理部门应当按照属地化管理、市民化服务的原则，积极开展宣传教育、生殖保健和咨询服务活动，加强对流动人口计划生育技术服务质量的管理，满足流动人口计划生育和生殖健康需求。 -/
def norm_4c967de3368c_15 : Norm := ⟨"各级卫生计生行政管理部门", "按照属地化管理、市民化服务的原则，积极开展宣传教育、生殖保健和咨询服务活动，加强对流动人口计划生育技术服务质量的管理，满足流动人口计划生育和生殖健康需求", .require⟩
theorem cases_4c967de3368c_15 : Cases norm_4c967de3368c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　卫生计生行政管理部门应当统一组织免费避孕药具的供应、发放和管理。 -/
def norm_4c967de3368c_29 : Norm := ⟨"卫生计生行政管理部门", "统一组织免费避孕药具的供应、发放和管理", .require⟩
theorem cases_4c967de3368c_29 : Cases norm_4c967de3368c_29 .aligned .opposed := obligation _ _

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
-/
/- 原文节选　第八条　市人民政府应当成立由有关部门和专家、学者组成的湿地保护专家委员会，对编制湿地保护规划、拟定湿地名录、制定湿地生态保护方案及其他湿地保护与利用活动提供技术咨询和评审意见。 -/
def norm_216763adea20_8 : Norm := ⟨"市人民政府", "成立由有关部门和专家、学者组成的湿地保护专家委员会，对编制湿地保护规划、拟定湿地名录、制定湿地生态保护方案及其他湿地保护与利用活动提供技术咨询和评审意见", .require⟩
theorem cases_216763adea20_8 : Cases norm_216763adea20_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市湿地保护行政主管部门应当会同市水行政、生态环境、发改、财政、住建、交通、文化旅游等部门，编制本市湿地保护规划，报市人民政府批准后组织实施。 -/
def norm_216763adea20_13 : Norm := ⟨"市湿地保护行政主管部门", "会同市水行政、生态环境、发改、财政、住建、交通、文化旅游等部门，编制本市湿地保护规划，报市人民政府批准后组织实施", .require⟩
theorem cases_216763adea20_13 : Cases norm_216763adea20_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　湿地保护主管部门应当在列入湿地名录的湿地设立保护界标，标明湿地的名称、类型、保护级别、保护范围、保护部门、责任单位等事项。 -/
def norm_216763adea20_21 : Norm := ⟨"湿地保护主管部门", "在列入湿地名录的湿地设立保护界标，标明湿地的名称、类型、保护级别、保护范围、保护部门、责任单位等事项", .require⟩
theorem cases_216763adea20_21 : Cases norm_216763adea20_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当根据湿地保护需要，建立湿地生态效益补偿机制，对因保护湿地生态需要，致使合法权益受损的相关权利人给予补偿。 -/
def norm_216763adea20_29 : Norm := ⟨"市人民政府", "根据湿地保护需要，建立湿地生态效益补偿机制，对因保护湿地生态需要，致使合法权益受损的相关权利人给予补偿", .require⟩
theorem cases_216763adea20_29 : Cases norm_216763adea20_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　湿地保护行政主管部门应当对湿地自然保护区实验区和湿地公园内的基础设施和公共服务设施建设进行统一规划、合理布局。 -/
def norm_216763adea20_39 : Norm := ⟨"湿地保护行政主管部门", "对湿地自然保护区实验区和湿地公园内的基础设施和公共服务设施建设进行统一规划、合理布局", .require⟩
theorem cases_216763adea20_39 : Cases norm_216763adea20_39 .aligned .opposed := obligation _ _

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
-/
/- 原文节选　第七条　市燃气行政主管部门应当会同发改、资源规划等部门，依据国民经济和社会发展规划、土地利用总体规划、城乡规划等组织编制市燃气发展规划，报市人民政府批准后组织实施。 -/
def norm_4e370f67cd8c_7 : Norm := ⟨"市燃气行政主管部门", "会同发改、资源规划等部门，依据国民经济和社会发展规划、土地利用总体规划、城乡规划等组织编制市燃气发展规划，报市人民政府批准后组织实施", .require⟩
theorem cases_4e370f67cd8c_7 : Cases norm_4e370f67cd8c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当建立健全燃气设施工程档案管理制度，及时向市、区县城建档案馆和有关部门移交燃气设施工程档案。 -/
def norm_4e370f67cd8c_13 : Norm := ⟨"建设单位", "建立健全燃气设施工程档案管理制度，及时向市、区县城建档案馆和有关部门移交燃气设施工程档案", .require⟩
theorem cases_4e370f67cd8c_13 : Cases norm_4e370f67cd8c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　燃气经营企业应当依法经营，建立健全用户服务制度，规范服务行为，提高服务质量。 -/
def norm_4e370f67cd8c_22 : Norm := ⟨"燃气经营企业", "依法经营，建立健全用户服务制度，规范服务行为，提高服务质量", .require⟩
theorem cases_4e370f67cd8c_22 : Cases norm_4e370f67cd8c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营企业应当向用户持续、稳定、安全供应符合国家质量标准的燃气。 -/
def norm_4e370f67cd8c_23 : Norm := ⟨"燃气经营企业", "向用户持续、稳定、安全供应符合国家质量标准的燃气", .require⟩
theorem cases_4e370f67cd8c_23 : Cases norm_4e370f67cd8c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　燃气经营企业应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离、高压、冷冻等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_4e370f67cd8c_29 : Norm := ⟨"燃气经营企业", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离、高压、冷冻等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_4e370f67cd8c_29 : Cases norm_4e370f67cd8c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　燃气经营企业应当委托具有安全评估资质的专业机构，按照技术规范确定的时限，对燃气输配管网进行安全评估，并将安全评估报告报燃气行政主管部门。 -/
def norm_4e370f67cd8c_30 : Norm := ⟨"燃气经营企业", "委托具有安全评估资质的专业机构，按照技术规范确定的时限，对燃气输配管网进行安全评估，并将安全评估报告报燃气行政主管部门", .require⟩
theorem cases_4e370f67cd8c_30 : Cases norm_4e370f67cd8c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　燃气经营企业应当建立安全检查、安全防护、维修保养、事故抢险、抢修等制度。 -/
def norm_4e370f67cd8c_37 : Norm := ⟨"燃气经营企业", "建立安全检查、安全防护、维修保养、事故抢险、抢修等制度", .require⟩
theorem cases_4e370f67cd8c_37 : Cases norm_4e370f67cd8c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　燃气经营企业应当制定燃气突发事件应急处置预案，报燃气行政主管部门、开发区管理委员会备案。 -/
def norm_4e370f67cd8c_38 : Norm := ⟨"燃气经营企业", "制定燃气突发事件应急处置预案，报燃气行政主管部门、开发区管理委员会备案", .require⟩
theorem cases_4e370f67cd8c_38 : Cases norm_4e370f67cd8c_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　燃气经营企业应当在生产、储存、输配、充装、销售等场所安装燃气泄漏报警和自动切断装置。 -/
def norm_4e370f67cd8c_39 : Norm := ⟨"燃气经营企业", "在生产、储存、输配、充装、销售等场所安装燃气泄漏报警和自动切断装置", .require⟩
theorem cases_4e370f67cd8c_39 : Cases norm_4e370f67cd8c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　教育行政部门应当将燃气安全知识纳入中小学安全教育内容，并对学校开展安全教育情况进行监督。 -/
def norm_4e370f67cd8c_47 : Norm := ⟨"教育行政部门", "将燃气安全知识纳入中小学安全教育内容，并对学校开展安全教育情况进行监督", .require⟩
theorem cases_4e370f67cd8c_47 : Cases norm_4e370f67cd8c_47 .aligned .opposed := obligation _ _

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
-/
/- 原文节选　第六条　居民委员会应当协助街道办事处、镇人民政府和开发区管理委员会开展社区管理、社区服务中与物业管理有关的工作。 -/
def norm_299bd6a0a564_6 : Norm := ⟨"居民委员会", "协助街道办事处、镇人民政府和开发区管理委员会开展社区管理、社区服务中与物业管理有关的工作", .require⟩
theorem cases_299bd6a0a564_6 : Cases norm_299bd6a0a564_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　物业管理行业协会应当加强行业自律管理，规范服务行为，制定并监督实施物业服务规范，促进物业服务行业科学、规范、健康发展。 -/
def norm_299bd6a0a564_7 : Norm := ⟨"物业管理行业协会", "加强行业自律管理，规范服务行为，制定并监督实施物业服务规范，促进物业服务行业科学、规范、健康发展", .require⟩
theorem cases_299bd6a0a564_7 : Cases norm_299bd6a0a564_7 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　业主应当根据物业服务合同的约定交纳物业服务费。 -/
def norm_299bd6a0a564_66 : Norm := ⟨"业主", "根据物业服务合同的约定交纳物业服务费", .require⟩
theorem cases_299bd6a0a564_66 : Cases norm_299bd6a0a564_66 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　市物业管理行政主管部门应当建立物业服务企业信用评价体系，对物业服务企业、项目负责人的信用信息实行动态管理，向社会公布评价结果。 -/
def norm_299bd6a0a564_77 : Norm := ⟨"市物业管理行政主管部门", "建立物业服务企业信用评价体系，对物业服务企业、项目负责人的信用信息实行动态管理，向社会公布评价结果", .require⟩
theorem cases_299bd6a0a564_77 : Cases norm_299bd6a0a564_77 .aligned .opposed := obligation _ _

/- 原文节选　第八十四条　建设单位应当依照国务院及其住房建设行政主管部门的规定对物业保修期内的建设工程质量承担保修义务。 -/
def norm_299bd6a0a564_84 : Norm := ⟨"建设单位", "依照国务院及其住房建设行政主管部门的规定对物业保修期内的建设工程质量承担保修义务", .require⟩
theorem cases_299bd6a0a564_84 : Cases norm_299bd6a0a564_84 .aligned .opposed := obligation _ _

/- 原文节选　第八十六条　商品住宅的业主应当在办理房屋入住手续前，将首期住宅专项维修资金足额存入住宅专项维修资金专户。 -/
def norm_299bd6a0a564_86 : Norm := ⟨"商品住宅的业主", "在办理房屋入住手续前，将首期住宅专项维修资金足额存入住宅专项维修资金专户", .require⟩
theorem cases_299bd6a0a564_86 : Cases norm_299bd6a0a564_86 .aligned .opposed := obligation _ _

/- 原文节选　第九十二条　市人民政府应当制定住宅专项维修资金管理办法。 -/
def norm_299bd6a0a564_92 : Norm := ⟨"市人民政府", "制定住宅专项维修资金管理办法", .require⟩
theorem cases_299bd6a0a564_92 : Cases norm_299bd6a0a564_92 .aligned .opposed := obligation _ _

/- 原文节选　第九十八条　开发区管理委员会应当履行本条例第九十六条、第九十七条规定的职责。 -/
def norm_299bd6a0a564_98 : Norm := ⟨"开发区管理委员会", "履行本条例第九十六条、第九十七条规定的职责", .require⟩
theorem cases_299bd6a0a564_98 : Cases norm_299bd6a0a564_98 .aligned .opposed := obligation _ _

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
-/
/- 原文节选　第五条　公安机关应当建立特种行业治安管理综合信息系统，运用信息化管理技术，提高特种行业治安管理效能。 -/
def norm_89ac5b2ca3da_5 : Norm := ⟨"公安机关", "建立特种行业治安管理综合信息系统，运用信息化管理技术，提高特种行业治安管理效能", .require⟩
theorem cases_89ac5b2ca3da_5 : Cases norm_89ac5b2ca3da_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旅馆业经营者应当取得公安机关颁发的《特种行业许可证》。 -/
def norm_89ac5b2ca3da_8 : Norm := ⟨"旅馆业经营者", "取得公安机关颁发的《特种行业许可证》", .require⟩
theorem cases_89ac5b2ca3da_8 : Cases norm_89ac5b2ca3da_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当如实记录监督检查的情况和处理结果，并由检查人员和被检查者签字确认。 -/
def norm_89ac5b2ca3da_31 : Norm := ⟨"公安机关", "如实记录监督检查的情况和处理结果，并由检查人员和被检查者签字确认", .require⟩
theorem cases_89ac5b2ca3da_31 : Cases norm_89ac5b2ca3da_31 .aligned .opposed := obligation _ _

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
-/
/- 原文节选　第十四条　市卫生健康行政部门应当会同资源规划、城管、公安、交通等有关部门，根据便利献血、布局合理的原则，综合考虑交通、人流量、环境卫生等实际情况以及城市管理要求，按照每个区县至少设置一个献血屋（点）的标准，编制献血屋（点）设置规划，报市人民政府批准后组织实施。 -/
def norm_9bda1af5ee4e_14 : Norm := ⟨"市卫生健康行政部门", "会同资源规划、城管、公安、交通等有关部门，根据便利献血、布局合理的原则，综合考虑交通、人流量、环境卫生等实际情况以及城市管理要求，按照每个区县至少设置一个献血屋（点）的标准，编制献血屋（点）设置规划，报市人民政府批准后组织实施", .require⟩
theorem cases_9bda1af5ee4e_14 : Cases norm_9bda1af5ee4e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市卫生健康行政部门应当根据献血工作需要，会同公安、城管等部门确定流动献血车停靠地点和时段。 -/
def norm_9bda1af5ee4e_15 : Norm := ⟨"市卫生健康行政部门", "根据献血工作需要，会同公安、城管等部门确定流动献血车停靠地点和时段", .require⟩
theorem cases_9bda1af5ee4e_15 : Cases norm_9bda1af5ee4e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市卫生健康行政部门应当建立血液管理信息系统，优化采血、供血、用血和费用核销信息化管理，实现卫生健康部门、血站、医疗机构之间信息的互联互通。 -/
def norm_9bda1af5ee4e_16 : Norm := ⟨"市卫生健康行政部门", "建立血液管理信息系统，优化采血、供血、用血和费用核销信息化管理，实现卫生健康部门、血站、医疗机构之间信息的互联互通", .require⟩
theorem cases_9bda1af5ee4e_16 : Cases norm_9bda1af5ee4e_16 .aligned .opposed := obligation _ _

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
-/
/- 原文节选　第八条　市生态环境主管部门应当会同资源规划、财政、公安、城管、交通、住建等有关部门，编制环境噪声污染防治规划，报市人民政府批准后实施。 -/
def norm_0ca721803c3d_8 : Norm := ⟨"市生态环境主管部门", "会同资源规划、财政、公安、城管、交通、住建等有关部门，编制环境噪声污染防治规划，报市人民政府批准后实施", .require⟩
theorem cases_0ca721803c3d_8 : Cases norm_0ca721803c3d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生态环境主管部门和其他依法行使环境噪声监督管理职责的部门应当根据环境噪声污染防治规划，分别制定实施方案，并向社会公布。 -/
def norm_0ca721803c3d_9 : Norm := ⟨"生态环境主管部门和其他依法行使环境噪声监督管理职责的部门", "根据环境噪声污染防治规划，分别制定实施方案，并向社会公布", .require⟩
theorem cases_0ca721803c3d_9 : Cases norm_0ca721803c3d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市生态环境主管部门应当根据国家声环境质量标准，划分本市的声环境功能区，报市人民政府批准后实施，并向社会公布。 -/
def norm_0ca721803c3d_10 : Norm := ⟨"市生态环境主管部门", "根据国家声环境质量标准，划分本市的声环境功能区，报市人民政府批准后实施，并向社会公布", .require⟩
theorem cases_0ca721803c3d_10 : Cases norm_0ca721803c3d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　资源规划主管部门应当按照声环境质量标准及民用建筑隔声设计规范，提出划定噪声敏感建筑物与可能产生环境噪声污染的工业企业和城市公共设施的噪声控制要求。 -/
def norm_0ca721803c3d_12 : Norm := ⟨"资源规划主管部门", "按照声环境质量标准及民用建筑隔声设计规范，提出划定噪声敏感建筑物与可能产生环境噪声污染的工业企业和城市公共设施的噪声控制要求", .require⟩
theorem cases_0ca721803c3d_12 : Cases norm_0ca721803c3d_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　住房建设行政主管部门应当组织推广使用低噪声建筑施工设备和工艺。 -/
def norm_0ca721803c3d_26 : Norm := ⟨"住房建设行政主管部门", "组织推广使用低噪声建筑施工设备和工艺", .require⟩
theorem cases_0ca721803c3d_26 : Cases norm_0ca721803c3d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　建设单位应当在施工现场显著位置公布噪声污染防治方案、负责人及其联系方式、投诉渠道等。 -/
def norm_0ca721803c3d_29 : Norm := ⟨"建设单位", "在施工现场显著位置公布噪声污染防治方案、负责人及其联系方式、投诉渠道等", .require⟩
theorem cases_0ca721803c3d_29 : Cases norm_0ca721803c3d_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　生态环境主管部门应当会同有关部门合理设置环境噪声监测网络，逐步在商业区、噪声敏感建筑物集中区域及其附近的广场、公园设置噪声自动监测和显示设施，组织开展区域声环境质量监测，定期向社会公布监测数据和声环境质量报告。 -/
def norm_0ca721803c3d_41 : Norm := ⟨"生态环境主管部门", "会同有关部门合理设置环境噪声监测网络，逐步在商业区、噪声敏感建筑物集中区域及其附近的广场、公园设置噪声自动监测和显示设施，组织开展区域声环境质量监测，定期向社会公布监测数据和声环境质量报告", .require⟩
theorem cases_0ca721803c3d_41 : Cases norm_0ca721803c3d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　生态环境主管部门应当会同有关部门在噪声敏感建筑物集中区域及其附近的广场、公园等公共场所设置标志牌，公布区域环境噪声最高限值。 -/
def norm_0ca721803c3d_42 : Norm := ⟨"生态环境主管部门", "会同有关部门在噪声敏感建筑物集中区域及其附近的广场、公园等公共场所设置标志牌，公布区域环境噪声最高限值", .require⟩
theorem cases_0ca721803c3d_42 : Cases norm_0ca721803c3d_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　住房建设行政主管部门应当加强对民用建筑隔声设计和施工强制性标准执行情况的监督管理，推广使用降噪、防振的产品和材料。 -/
def norm_0ca721803c3d_43 : Norm := ⟨"住房建设行政主管部门", "加强对民用建筑隔声设计和施工强制性标准执行情况的监督管理，推广使用降噪、防振的产品和材料", .require⟩
theorem cases_0ca721803c3d_43 : Cases norm_0ca721803c3d_43 .aligned .opposed := obligation _ _

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
-/
/- 原文节选　第八条　区县人民政府应当加强农村生活垃圾分类管理工作，保护和改善农村人居环境。 -/
def norm_bd90f033091b_8 : Norm := ⟨"区县人民政府", "加强农村生活垃圾分类管理工作，保护和改善农村人居环境", .require⟩
theorem cases_bd90f033091b_8 : Cases norm_bd90f033091b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市城市管理部门应当会同发改、资源规划、住建、生态环境等部门，根据经济社会发展和环境保护的需要，组织编制生活垃圾分类管理规划，并纳入市容环境卫生专项规划，报市人民政府批准后实施。 -/
def norm_bd90f033091b_14 : Norm := ⟨"市城市管理部门", "会同发改、资源规划、住建、生态环境等部门，根据经济社会发展和环境保护的需要，组织编制生活垃圾分类管理规划，并纳入市容环境卫生专项规划，报市人民政府批准后实施", .require⟩
theorem cases_bd90f033091b_14 : Cases norm_bd90f033091b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　区县人民政府应当依据本市生活垃圾分类管理规划，编制生活垃圾分类区域详细规划，按年度制定生活垃圾收集、运输、处理设施建设计划和实施方案，并组织实施。 -/
def norm_bd90f033091b_15 : Norm := ⟨"区县人民政府", "依据本市生活垃圾分类管理规划，编制生活垃圾分类区域详细规划，按年度制定生活垃圾收集、运输、处理设施建设计划和实施方案，并组织实施", .require⟩
theorem cases_bd90f033091b_15 : Cases norm_bd90f033091b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市商务行政管理部门应当会同市城市管理部门组织编制再生资源回收网点建设规划，建立健全再生资源回收体系。 -/
def norm_bd90f033091b_16 : Norm := ⟨"市商务行政管理部门", "会同市城市管理部门组织编制再生资源回收网点建设规划，建立健全再生资源回收体系", .require⟩
theorem cases_bd90f033091b_16 : Cases norm_bd90f033091b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　区县人民政府应当根据需要统筹安排建设农村生活垃圾收集、运输、处理设施，合理布局可回收物网点，促进农村生活垃圾源头减量、资源化利用和无害化处理。 -/
def norm_bd90f033091b_19 : Norm := ⟨"区县人民政府", "根据需要统筹安排建设农村生活垃圾收集、运输、处理设施，合理布局可回收物网点，促进农村生活垃圾源头减量、资源化利用和无害化处理", .require⟩
theorem cases_bd90f033091b_19 : Cases norm_bd90f033091b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城市管理部门应当编制本市生活垃圾分类指南，明确分类的标识、颜色及投放、收集、运输、处理规则等内容，并向社会公布。 -/
def norm_bd90f033091b_21 : Norm := ⟨"市城市管理部门", "编制本市生活垃圾分类指南，明确分类的标识、颜色及投放、收集、运输、处理规则等内容，并向社会公布", .require⟩
theorem cases_bd90f033091b_21 : Cases norm_bd90f033091b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　区县人民政府应当制定生活垃圾分类管理实施方案并组织实施。 -/
def norm_bd90f033091b_22 : Norm := ⟨"区县人民政府", "制定生活垃圾分类管理实施方案并组织实施", .require⟩
theorem cases_bd90f033091b_22 : Cases norm_bd90f033091b_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　餐饮经营者应当将厨余垃圾交由取得相应资质的单位进行收集、运输、处理。 -/
def norm_bd90f033091b_41 : Norm := ⟨"餐饮经营者", "将厨余垃圾交由取得相应资质的单位进行收集、运输、处理", .require⟩
theorem cases_bd90f033091b_41 : Cases norm_bd90f033091b_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市城市管理部门应当会同市商务、发改、财政等部门，编制低价值可回收物目录，拟定低价值可回收物资源化利用优惠政策。 -/
def norm_bd90f033091b_52 : Norm := ⟨"市城市管理部门", "会同市商务、发改、财政等部门，编制低价值可回收物目录，拟定低价值可回收物资源化利用优惠政策", .require⟩
theorem cases_bd90f033091b_52 : Cases norm_bd90f033091b_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市城市管理部门应当会同市大数据、商务、生态环境、农业等部门，建立生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处理等信息，实现全流程监管，并向社会公众提供分类投放、预约回收等查询服务。 -/
def norm_bd90f033091b_57 : Norm := ⟨"市城市管理部门", "会同市大数据、商务、生态环境、农业等部门，建立生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处理等信息，实现全流程监管，并向社会公众提供分类投放、预约回收等查询服务", .require⟩
theorem cases_bd90f033091b_57 : Cases norm_bd90f033091b_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　城市管理部门应当对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估。 -/
def norm_bd90f033091b_62 : Norm := ⟨"城市管理部门", "对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估", .require⟩
theorem cases_bd90f033091b_62 : Cases norm_bd90f033091b_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　城市管理部门应当会同有关部门建立生活垃圾分类收集、运输和处理单位的信用记录制度，将单位的违法行为和处理结果等相关信用记录纳入全国信用信息共享平台。 -/
def norm_bd90f033091b_63 : Norm := ⟨"城市管理部门", "会同有关部门建立生活垃圾分类收集、运输和处理单位的信用记录制度，将单位的违法行为和处理结果等相关信用记录纳入全国信用信息共享平台", .require⟩
theorem cases_bd90f033091b_63 : Cases norm_bd90f033091b_63 .aligned .opposed := obligation _ _

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
-/
/- 原文节选　第八条　负有知识产权保护职责的市级部门应当会同司法机关和有关部门落实技术调查官制度，逐步完善各领域技术调查官名录库。 -/
def norm_37092a90541d_8 : Norm := ⟨"负有知识产权保护职责的市级部门", "会同司法机关和有关部门落实技术调查官制度，逐步完善各领域技术调查官名录库", .require⟩
theorem cases_37092a90541d_8 : Cases norm_37092a90541d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　版权主管部门应当加强版权保护力度，引导权利人依法进行作品登记，完善版权产业重点企业和重点产品（作品）保护机制，探索运用区块链、人工智能等新技术在版权保护中的实施和运用。 -/
def norm_37092a90541d_10 : Norm := ⟨"版权主管部门", "加强版权保护力度，引导权利人依法进行作品登记，完善版权产业重点企业和重点产品（作品）保护机制，探索运用区块链、人工智能等新技术在版权保护中的实施和运用", .require⟩
theorem cases_37092a90541d_10 : Cases norm_37092a90541d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　负有知识产权保护职责的部门及有关部门应当支持企业、高等学校、科研机构、知识产权服务机构等加强知识产权创造、储备和转化运用，推动高价值专利前瞻性布局，实施产业专利导航工程，布局核心技术专利集群，引导各类资本参与专利密集型产品的培育，发展专利密集型产业，促进专利与产业发展融合。 -/
def norm_37092a90541d_11 : Norm := ⟨"负有知识产权保护职责的部门及有关部门", "支持企业、高等学校、科研机构、知识产权服务机构等加强知识产权创造、储备和转化运用，推动高价值专利前瞻性布局，实施产业专利导航工程，布局核心技术专利集群，引导各类资本参与专利密集型产品的培育，发展专利密集型产业，促进专利与产业发展融合", .require⟩
theorem cases_37092a90541d_11 : Cases norm_37092a90541d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市场监督管理（知识产权）部门应当支持企业制定符合自身发展特点的商标品牌战略，培育知名商标品牌。 -/
def norm_37092a90541d_12 : Norm := ⟨"市场监督管理（知识产权）部门", "支持企业制定符合自身发展特点的商标品牌战略，培育知名商标品牌", .require⟩
theorem cases_37092a90541d_12 : Cases norm_37092a90541d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市场监督管理（知识产权）部门应当引导市场主体以及高等学校、科研机构等单位建立健全商业秘密保护制度，通过约定保密义务、签订竞业限制协议、加强秘密载体管控、使用商业秘密保护软件或者区块链存证、公证存证等方式保护商业秘密。 -/
def norm_37092a90541d_14 : Norm := ⟨"市场监督管理（知识产权）部门", "引导市场主体以及高等学校、科研机构等单位建立健全商业秘密保护制度，通过约定保密义务、签订竞业限制协议、加强秘密载体管控、使用商业秘密保护软件或者区块链存证、公证存证等方式保护商业秘密", .require⟩
theorem cases_37092a90541d_14 : Cases norm_37092a90541d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市场监督管理（知识产权）部门应当会同有关部门推动建立数据领域知识产权保护机制，依法保护数据收集、存储、使用、加工、传输等活动中形成的知识产权，指导权利人做好数据领域知识产权登记以及数字技术、产品、服务的知识产权规范经营和侵权风险防范。 -/
def norm_37092a90541d_16 : Norm := ⟨"市场监督管理（知识产权）部门", "会同有关部门推动建立数据领域知识产权保护机制，依法保护数据收集、存储、使用、加工、传输等活动中形成的知识产权，指导权利人做好数据领域知识产权登记以及数字技术、产品、服务的知识产权规范经营和侵权风险防范", .require⟩
theorem cases_37092a90541d_16 : Cases norm_37092a90541d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　文化旅游部门应当会同有关部门加强西安鼓乐、秦腔、关中传统民居营造技艺、栎阳木刻、大漆制作技艺、关中传统中药炮制技艺等非物质文化遗产的知识产权保护。 -/
def norm_37092a90541d_17 : Norm := ⟨"文化旅游部门", "会同有关部门加强西安鼓乐、秦腔、关中传统民居营造技艺、栎阳木刻、大漆制作技艺、关中传统中药炮制技艺等非物质文化遗产的知识产权保护", .require⟩
theorem cases_37092a90541d_17 : Cases norm_37092a90541d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　大型专业化市场经营者应当加强知识产权保护规范化市场建设，建立知识产权保护管理制度，引导市场内经营主体树立知识产权保护意识，积极防范并协调处理知识产权纠纷，对发现的知识产权侵权行为及时报告负有知识产权保护职责的部门。 -/
def norm_37092a90541d_18 : Norm := ⟨"大型专业化市场经营者", "加强知识产权保护规范化市场建设，建立知识产权保护管理制度，引导市场内经营主体树立知识产权保护意识，积极防范并协调处理知识产权纠纷，对发现的知识产权侵权行为及时报告负有知识产权保护职责的部门", .require⟩
theorem cases_37092a90541d_18 : Cases norm_37092a90541d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负有知识产权保护职责的部门应当加强对知识产权服务机构及其代理人员的培育、引导和监管，推动知识产权服务业规范有序发展。 -/
def norm_37092a90541d_24 : Norm := ⟨"负有知识产权保护职责的部门", "加强对知识产权服务机构及其代理人员的培育、引导和监管，推动知识产权服务业规范有序发展", .require⟩
theorem cases_37092a90541d_24 : Cases norm_37092a90541d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市市场监督管理（知识产权）部门应当动态更新行政执法事项清单，推进建立涵盖线索核查、立案调查、处罚决定、执法监督全流程行政执法标准体系，规范行政执法行为，提高行政执法水平。 -/
def norm_37092a90541d_26 : Norm := ⟨"市市场监督管理（知识产权）部门", "动态更新行政执法事项清单，推进建立涵盖线索核查、立案调查、处罚决定、执法监督全流程行政执法标准体系，规范行政执法行为，提高行政执法水平", .require⟩
theorem cases_37092a90541d_26 : Cases norm_37092a90541d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府及其有关部门应当加强市知识产权保护中心建设，支持其开展快速预审、快速确权、快速维权等综合服务。 -/
def norm_37092a90541d_27 : Norm := ⟨"市人民政府及其有关部门", "加强市知识产权保护中心建设，支持其开展快速预审、快速确权、快速维权等综合服务", .require⟩
theorem cases_37092a90541d_27 : Cases norm_37092a90541d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市市场监督管理（知识产权）部门应当会同有关单位加强海外知识产权纠纷应对指导，健全涉外知识产权保护服务平台，完善知识产权海外维权专家库，及时发布风险预警提示，提供信息查询、法律咨询、维权援助等服务。 -/
def norm_37092a90541d_28 : Norm := ⟨"市市场监督管理（知识产权）部门", "会同有关单位加强海外知识产权纠纷应对指导，健全涉外知识产权保护服务平台，完善知识产权海外维权专家库，及时发布风险预警提示，提供信息查询、法律咨询、维权援助等服务", .require⟩
theorem cases_37092a90541d_28 : Cases norm_37092a90541d_28 .aligned .opposed := obligation _ _

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
-/
/- 原文节选　第十条　各级人民政府应当结合各类环境保护活动，加强环境保护法律法规的宣传教育，普及生态环境保护知识，增强公众节约意识、环保意识、生态意识。 -/
def norm_d3c2dd0ec7f5_10 : Norm := ⟨"各级人民政府", "结合各类环境保护活动，加强环境保护法律法规的宣传教育，普及生态环境保护知识，增强公众节约意识、环保意识、生态意识", .require⟩
theorem cases_d3c2dd0ec7f5_10 : Cases norm_d3c2dd0ec7f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　秦岭范围内的基层群众性自治组织和其他有关单位应当教育所属人员增强生态环境保护意识，协助配合当地人民政府做好秦岭生态环境保护工作。 -/
def norm_d3c2dd0ec7f5_14 : Norm := ⟨"秦岭范围内的基层群众性自治组织和其他有关单位", "教育所属人员增强生态环境保护意识，协助配合当地人民政府做好秦岭生态环境保护工作", .require⟩
theorem cases_d3c2dd0ec7f5_14 : Cases norm_d3c2dd0ec7f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市秦岭生态环境保护管理部门应当建立秦岭生态环境保护综合监管信息系统，实现信息共享。 -/
def norm_d3c2dd0ec7f5_15 : Norm := ⟨"市秦岭生态环境保护管理部门", "建立秦岭生态环境保护综合监管信息系统，实现信息共享", .require⟩
theorem cases_d3c2dd0ec7f5_15 : Cases norm_d3c2dd0ec7f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立完善秦岭生态环境保护网格化管理制度。 -/
def norm_d3c2dd0ec7f5_18 : Norm := ⟨"市人民政府", "建立完善秦岭生态环境保护网格化管理制度", .require⟩
theorem cases_d3c2dd0ec7f5_18 : Cases norm_d3c2dd0ec7f5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市秦岭生态环境保护委员会应当结合国土空间规划要求，根据省秦岭生态环境保护总体规划，组织有关部门依法编制秦岭生态环境保护规划，经市人民政府批准后公布实施，报市人民代表大会常务委员会和省人民政府备案。 -/
def norm_d3c2dd0ec7f5_26 : Norm := ⟨"市秦岭生态环境保护委员会", "结合国土空间规划要求，根据省秦岭生态环境保护总体规划，组织有关部门依法编制秦岭生态环境保护规划，经市人民政府批准后公布实施，报市人民代表大会常务委员会和省人民政府备案", .require⟩
theorem cases_d3c2dd0ec7f5_26 : Cases norm_d3c2dd0ec7f5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　相关区县秦岭生态环境保护委员会应当根据省秦岭生态环境保护总体规划、秦岭生态环境保护规划，组织有关部门制定秦岭生态环境保护实施方案，绘制本辖区秦岭生态环境保护规划分区保护详图，经相关区县人民政府批准后公布实施，报相关区县人民代表大会常务委员会和市人民政府备案。 -/
def norm_d3c2dd0ec7f5_28 : Norm := ⟨"相关区县秦岭生态环境保护委员会", "根据省秦岭生态环境保护总体规划、秦岭生态环境保护规划，组织有关部门制定秦岭生态环境保护实施方案，绘制本辖区秦岭生态环境保护规划分区保护详图，经相关区县人民政府批准后公布实施，报相关区县人民代表大会常务委员会和市人民政府备案", .require⟩
theorem cases_d3c2dd0ec7f5_28 : Cases norm_d3c2dd0ec7f5_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市秦岭生态环境保护管理部门应当按照秦岭生态环境保护标志、标牌、界桩设置标准和办法，设置核心保护区、重点保护区和一般保护区的保护标志、标牌、界桩。 -/
def norm_d3c2dd0ec7f5_41 : Norm := ⟨"市秦岭生态环境保护管理部门", "按照秦岭生态环境保护标志、标牌、界桩设置标准和办法，设置核心保护区、重点保护区和一般保护区的保护标志、标牌、界桩", .require⟩
theorem cases_d3c2dd0ec7f5_41 : Cases norm_d3c2dd0ec7f5_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府及其有关部门应当依法组织或者委托有关机构，对秦岭自然资源进行调查、监测、评估，建立档案，全面掌握秦岭生态系统构成、分布与动态变化，为秦岭生态环境保护提供科学依据。 -/
def norm_d3c2dd0ec7f5_42 : Norm := ⟨"市人民政府及其有关部门", "依法组织或者委托有关机构，对秦岭自然资源进行调查、监测、评估，建立档案，全面掌握秦岭生态系统构成、分布与动态变化，为秦岭生态环境保护提供科学依据", .require⟩
theorem cases_d3c2dd0ec7f5_42 : Cases norm_d3c2dd0ec7f5_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当严格执行水资源开发利用控制、用水效率控制、水功能区限制纳污制度，采取措施保护植被，涵养水源，防御水灾害，防治水污染，保护水生态，加强河道岸线管控，维护管理蓄水、引水、调水、供水和节水设施，保证水资源可持续利用。 -/
def norm_d3c2dd0ec7f5_46 : Norm := ⟨"各级人民政府", "严格执行水资源开发利用控制、用水效率控制、水功能区限制纳污制度，采取措施保护植被，涵养水源，防御水灾害，防治水污染，保护水生态，加强河道岸线管控，维护管理蓄水、引水、调水、供水和节水设施，保证水资源可持续利用", .require⟩
theorem cases_d3c2dd0ec7f5_46 : Cases norm_d3c2dd0ec7f5_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　气象主管机构应当充分利用有利的气象条件，采取人工影响天气等技术措施，科学利用空中云水资源，增加秦岭水源涵养量。 -/
def norm_d3c2dd0ec7f5_48 : Norm := ⟨"气象主管机构", "充分利用有利的气象条件，采取人工影响天气等技术措施，科学利用空中云水资源，增加秦岭水源涵养量", .require⟩
theorem cases_d3c2dd0ec7f5_48 : Cases norm_d3c2dd0ec7f5_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当建立秦岭植被防火责任制，健全防火制度，划定责任区，落实防火责任，划定防火区，规定防火期，加强防火宣传和用火管理，完善防火指挥系统和火情监测预警体系，编制火灾应急预案，建立火灾扑救队伍，配备必要的防火设施设备，做好秦岭植被防火工作。 -/
def norm_d3c2dd0ec7f5_53 : Norm := ⟨"各级人民政府", "建立秦岭植被防火责任制，健全防火制度，划定责任区，落实防火责任，划定防火区，规定防火期，加强防火宣传和用火管理，完善防火指挥系统和火情监测预警体系，编制火灾应急预案，建立火灾扑救队伍，配备必要的防火设施设备，做好秦岭植被防火工作", .require⟩
theorem cases_d3c2dd0ec7f5_53 : Cases norm_d3c2dd0ec7f5_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当组织文物、文化旅游、民族宗教、住建部门对秦岭范围内的文物古迹、革命遗址、古栈道、古镇古村、名人故居、非物质文化遗产、寺观教堂和有明确文字记载且在历史上有一定影响的遗迹等人文资源进行调查、登记，建立档案，制定秦岭人文资源保护名录。 -/
def norm_d3c2dd0ec7f5_56 : Norm := ⟨"市人民政府", "组织文物、文化旅游、民族宗教、住建部门对秦岭范围内的文物古迹、革命遗址、古栈道、古镇古村、名人故居、非物质文化遗产、寺观教堂和有明确文字记载且在历史上有一定影响的遗迹等人文资源进行调查、登记，建立档案，制定秦岭人文资源保护名录", .require⟩
theorem cases_d3c2dd0ec7f5_56 : Cases norm_d3c2dd0ec7f5_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　文化旅游部门应当对与秦岭有关的历史事件、文学艺术、地名典故、传统技艺等非物质文化遗产进行整理、研究、保护和利用。 -/
def norm_d3c2dd0ec7f5_60 : Norm := ⟨"文化旅游部门", "对与秦岭有关的历史事件、文学艺术、地名典故、传统技艺等非物质文化遗产进行整理、研究、保护和利用", .require⟩
theorem cases_d3c2dd0ec7f5_60 : Cases norm_d3c2dd0ec7f5_60 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　市人民政府应当根据国家和省人民政府有关规定，建立健全生态保护补偿机制，加大财政转移支付力度，依法对秦岭生态环境保护地区给予生态保护补偿，指导和推进生态环境受益地区与生态保护地区、流域下游与上游之间通过协商或者按照市场规则建立横向补偿关系。 -/
def norm_d3c2dd0ec7f5_75 : Norm := ⟨"市人民政府", "根据国家和省人民政府有关规定，建立健全生态保护补偿机制，加大财政转移支付力度，依法对秦岭生态环境保护地区给予生态保护补偿，指导和推进生态环境受益地区与生态保护地区、流域下游与上游之间通过协商或者按照市场规则建立横向补偿关系", .require⟩
theorem cases_d3c2dd0ec7f5_75 : Cases norm_d3c2dd0ec7f5_75 .aligned .opposed := obligation _ _

/- 原文节选　第八十三条　市秦岭生态环境保护管理部门应当建立完善公众参与秦岭生态环境保护工作机制，收集、研究公众对秦岭生态环境保护规划的编制实施、保护措施、利用服务、监督管理等方面的意见建议，加强秦岭生态环境保护工作。 -/
def norm_d3c2dd0ec7f5_83 : Norm := ⟨"市秦岭生态环境保护管理部门", "建立完善公众参与秦岭生态环境保护工作机制，收集、研究公众对秦岭生态环境保护规划的编制实施、保护措施、利用服务、监督管理等方面的意见建议，加强秦岭生态环境保护工作", .require⟩
theorem cases_d3c2dd0ec7f5_83 : Cases norm_d3c2dd0ec7f5_83 .aligned .opposed := obligation _ _

/- 原文节选　第八十四条　市人民政府应当定期组织秦岭生态环境保护综合评估。 -/
def norm_d3c2dd0ec7f5_84 : Norm := ⟨"市人民政府", "定期组织秦岭生态环境保护综合评估", .require⟩
theorem cases_d3c2dd0ec7f5_84 : Cases norm_d3c2dd0ec7f5_84 .aligned .opposed := obligation _ _

/- 原文节选　第八十五条　市人民政府应当组织实施生态环境损害赔偿制度。 -/
def norm_d3c2dd0ec7f5_85 : Norm := ⟨"市人民政府", "组织实施生态环境损害赔偿制度", .require⟩
theorem cases_d3c2dd0ec7f5_85 : Cases norm_d3c2dd0ec7f5_85 .aligned .opposed := obligation _ _

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
-/
/- 原文节选　第十一条　统计人员应当具备执行统计任务所需要的专业知识。 -/
def norm_96b0e35bfeda_11 : Norm := ⟨"统计人员", "具备执行统计任务所需要的专业知识", .require⟩
theorem cases_96b0e35bfeda_11 : Cases norm_96b0e35bfeda_11 .aligned .opposed := obligation _ _

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
-/
/- 原文节选　第十三条　水行政主管部门应当会同有关部门，根据节水规划、用水总量和用水强度控制指标，制定本行政区域年度用水计划，对年度用水实行总量控制，推进水资源集约节约利用。 -/
def norm_4cd559c5f47e_13 : Norm := ⟨"水行政主管部门", "会同有关部门，根据节水规划、用水总量和用水强度控制指标，制定本行政区域年度用水计划，对年度用水实行总量控制，推进水资源集约节约利用", .require⟩
theorem cases_4cd559c5f47e_13 : Cases norm_4cd559c5f47e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　计划用水单位应当建立健全节约用水制度，按要求做好用水统计工作，建立用水、节水台账，按时向水行政主管部门报送计划用水有关资料，加强对用水、节水设施和设备的日常维护管理。 -/
def norm_4cd559c5f47e_16 : Norm := ⟨"计划用水单位", "建立健全节约用水制度，按要求做好用水统计工作，建立用水、节水台账，按时向水行政主管部门报送计划用水有关资料，加强对用水、节水设施和设备的日常维护管理", .require⟩
theorem cases_4cd559c5f47e_16 : Cases norm_4cd559c5f47e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水行政主管部门应当督促用水单位根据国家和本省有关规定定期开展水平衡测试，根据测试结果改进用水方式或者生产工艺。 -/
def norm_4cd559c5f47e_19 : Norm := ⟨"水行政主管部门", "督促用水单位根据国家和本省有关规定定期开展水平衡测试，根据测试结果改进用水方式或者生产工艺", .require⟩
theorem cases_4cd559c5f47e_19 : Cases norm_4cd559c5f47e_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　工业企业应当建立节约用水管理制度，采用分质供水、高效冷却和洗涤、循环用水、废水处理回用等先进、适用节水技术、工艺和设备，对耗水量高的技术、工艺和设备进行节水技术改造，降低单位产品（产值）耗水量，提高水资源的重复利用率。 -/
def norm_4cd559c5f47e_30 : Norm := ⟨"工业企业", "建立节约用水管理制度，采用分质供水、高效冷却和洗涤、循环用水、废水处理回用等先进、适用节水技术、工艺和设备，对耗水量高的技术、工艺和设备进行节水技术改造，降低单位产品（产值）耗水量，提高水资源的重复利用率", .require⟩
theorem cases_4cd559c5f47e_30 : Cases norm_4cd559c5f47e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供水单位和自建用水管网设施单位应当加强管网设施的运行、维护和管理，建立管网设施漏损控制体系，加强日常巡查与维护，定期测漏、检修，及时抢修，降低管网漏损率。 -/
def norm_4cd559c5f47e_36 : Norm := ⟨"供水单位和自建用水管网设施单位", "加强管网设施的运行、维护和管理，建立管网设施漏损控制体系，加强日常巡查与维护，定期测漏、检修，及时抢修，降低管网漏损率", .require⟩
theorem cases_4cd559c5f47e_36 : Cases norm_4cd559c5f47e_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　水行政主管部门应当按照国家和本省有关规定实行节水信用管理制度，依法将用水单位的违法信息录入信用信息平台。 -/
def norm_4cd559c5f47e_42 : Norm := ⟨"水行政主管部门", "按照国家和本省有关规定实行节水信用管理制度，依法将用水单位的违法信息录入信用信息平台", .require⟩
theorem cases_4cd559c5f47e_42 : Cases norm_4cd559c5f47e_42 .aligned .opposed := obligation _ _

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
-/
/- 原文节选　第三条　市人民政府应当坚持十分珍惜和合理利用土地的方针，将蔬菜基地的建设与发展规划纳入城市总体规划和国民经济与社会发展计划。 -/
def norm_3b62a3db8c7f_3 : Norm := ⟨"市人民政府", "坚持十分珍惜和合理利用土地的方针，将蔬菜基地的建设与发展规划纳入城市总体规划和国民经济与社会发展计划", .require⟩
theorem cases_3b62a3db8c7f_3 : Cases norm_3b62a3db8c7f_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　蔬菜生产经营者应当增加对菜田的投入，改良土壤，选育良种，应用新技术，增施有机肥料，使用无公害农药，防止水土流失和污染，提高蔬菜的产量和质量。 -/
def norm_3b62a3db8c7f_12 : Norm := ⟨"蔬菜生产经营者", "增加对菜田的投入，改良土壤，选育良种，应用新技术，增施有机肥料，使用无公害农药，防止水土流失和污染，提高蔬菜的产量和质量", .require⟩
theorem cases_3b62a3db8c7f_12 : Cases norm_3b62a3db8c7f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强对蔬菜基地及其基础设施的管理和保护工作。 -/
def norm_3b62a3db8c7f_13 : Norm := ⟨"各级人民政府", "加强对蔬菜基地及其基础设施的管理和保护工作", .require⟩
theorem cases_3b62a3db8c7f_13 : Cases norm_3b62a3db8c7f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自占用蔬菜基地或者改变其用途。 -/
def norm_3b62a3db8c7f_14 : Norm := ⟨"任何单位和个人", "擅自占用蔬菜基地或者改变其用途", .forbid⟩
theorem cases_3b62a3db8c7f_14 : Cases norm_3b62a3db8c7f_14 .opposed .aligned := prohibition _ _

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
-/
/- 原文节选　第五条　市人民政府应当统筹领导中介服务监督管理工作，建立健全部门协同配合、行业组织自律、信用信息共享、社会共同监督的中介服务综合监管体系，为形成统一开放、竞争有序的中介服务市场提供服务和支持。 -/
def norm_9e51e4e5653c_5 : Norm := ⟨"市人民政府", "统筹领导中介服务监督管理工作，建立健全部门协同配合、行业组织自律、信用信息共享、社会共同监督的中介服务综合监管体系，为形成统一开放、竞争有序的中介服务市场提供服务和支持", .require⟩
theorem cases_9e51e4e5653c_5 : Cases norm_9e51e4e5653c_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　中介服务机构及其从业人员应当遵循科学公正和诚实信用原则，恪守职业道德，遵守执业技术规范，依法开展中介服务活动，保证出具结论客观、真实。 -/
def norm_9e51e4e5653c_9 : Norm := ⟨"中介服务机构及其从业人员", "遵循科学公正和诚实信用原则，恪守职业道德，遵守执业技术规范，依法开展中介服务活动，保证出具结论客观、真实", .require⟩
theorem cases_9e51e4e5653c_9 : Cases norm_9e51e4e5653c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　行业主管部门应当制定中介服务的规范和标准，指导督促中介服务机构建立服务制度，规范中介服务机构及从业人员执业行为，依法对中介服务机构执业情况进行监督检查，调查和处理违规收费、出具虚假证明或报告、谋取不正当利益、扰乱市场秩序等违法违规行为。 -/
def norm_9e51e4e5653c_15 : Norm := ⟨"行业主管部门", "制定中介服务的规范和标准，指导督促中介服务机构建立服务制度，规范中介服务机构及从业人员执业行为，依法对中介服务机构执业情况进行监督检查，调查和处理违规收费、出具虚假证明或报告、谋取不正当利益、扰乱市场秩序等违法违规行为", .require⟩
theorem cases_9e51e4e5653c_15 : Cases norm_9e51e4e5653c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　行业协会应当依照法律法规规定，细化本行业中介服务的规范和标准，指导本行业中介服务机构提高服务质量，规范监督从业人员执业行为，配合行业主管部门维护中介服务市场秩序。 -/
def norm_9e51e4e5653c_16 : Norm := ⟨"行业协会", "依照法律法规规定，细化本行业中介服务的规范和标准，指导本行业中介服务机构提高服务质量，规范监督从业人员执业行为，配合行业主管部门维护中介服务市场秩序", .require⟩
theorem cases_9e51e4e5653c_16 : Cases norm_9e51e4e5653c_16 .aligned .opposed := obligation _ _

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
-/
/- 原文节选　第三条　市人民政府应当制定并组织实施道路交通安全管理规划，完善道路交通安全基础设施，加大道路交通安全的科技投入，整合道路交通资源，健全城市建设项目交通影响评价制度。 -/
def norm_7a974c3dd5b4_3 : Norm := ⟨"市人民政府", "制定并组织实施道路交通安全管理规划，完善道路交通安全基础设施，加大道路交通安全的科技投入，整合道路交通资源，健全城市建设项目交通影响评价制度", .require⟩
theorem cases_7a974c3dd5b4_3 : Cases norm_7a974c3dd5b4_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当加大财政投入，优先发展城市公共交通，完善公共交通基础设施，建成与城市规模、经济和社会发展相适应的公共交通系统。 -/
def norm_7a974c3dd5b4_6 : Norm := ⟨"市人民政府", "加大财政投入，优先发展城市公共交通，完善公共交通基础设施，建成与城市规模、经济和社会发展相适应的公共交通系统", .require⟩
theorem cases_7a974c3dd5b4_6 : Cases norm_7a974c3dd5b4_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公安机关交通管理部门应当为车辆和驾驶人提供交通违法信息查询服务。 -/
def norm_7a974c3dd5b4_10 : Norm := ⟨"公安机关交通管理部门", "为车辆和驾驶人提供交通违法信息查询服务", .require⟩
theorem cases_7a974c3dd5b4_10 : Cases norm_7a974c3dd5b4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织有关部门，根据道路通行情况，定期研究确定道路交通拥堵分级标准，制定或调整道路交通拥堵应急处置预案。 -/
def norm_7a974c3dd5b4_15 : Norm := ⟨"市人民政府", "组织有关部门，根据道路通行情况，定期研究确定道路交通拥堵分级标准，制定或调整道路交通拥堵应急处置预案", .require⟩
theorem cases_7a974c3dd5b4_15 : Cases norm_7a974c3dd5b4_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市公安机关交通管理部门应当根据市区道路交通情况，完善快速出警机制，及时疏导交通，处置交通事故。 -/
def norm_7a974c3dd5b4_43 : Norm := ⟨"市公安机关交通管理部门", "根据市区道路交通情况，完善快速出警机制，及时疏导交通，处置交通事故", .require⟩
theorem cases_7a974c3dd5b4_43 : Cases norm_7a974c3dd5b4_43 .aligned .opposed := obligation _ _

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
-/
/- 原文节选　第十八条　公安机关应当建立犬类管理信息系统和犬只管理电子档案，实行电子标识跟踪监管。 -/
def norm_763c0c26e42b_18 : Norm := ⟨"公安机关", "建立犬类管理信息系统和犬只管理电子档案，实行电子标识跟踪监管", .require⟩
theorem cases_763c0c26e42b_18 : Cases norm_763c0c26e42b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公安机关应当建立日常巡查制度，及时发现和查处无证犬只及其他违法养犬行为。 -/
def norm_763c0c26e42b_19 : Norm := ⟨"公安机关", "建立日常巡查制度，及时发现和查处无证犬只及其他违法养犬行为", .require⟩
theorem cases_763c0c26e42b_19 : Cases norm_763c0c26e42b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农业行政主管部门应当分区域指定动物防疫机构和动物诊疗机构实施犬只检疫免疫，为犬只检疫免疫提供安全、便捷的服务。 -/
def norm_763c0c26e42b_22 : Norm := ⟨"农业行政主管部门", "分区域指定动物防疫机构和动物诊疗机构实施犬只检疫免疫，为犬只检疫免疫提供安全、便捷的服务", .require⟩
theorem cases_763c0c26e42b_22 : Cases norm_763c0c26e42b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　农业行政主管部门应当定期对狂犬病状况进行监测和风险评估，根据评估结果制定相应的狂犬病预防、控制措施。 -/
def norm_763c0c26e42b_26 : Norm := ⟨"农业行政主管部门", "定期对狂犬病状况进行监测和风险评估，根据评估结果制定相应的狂犬病预防、控制措施", .require⟩
theorem cases_763c0c26e42b_26 : Cases norm_763c0c26e42b_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　居住区的业主委员会应当将限制养犬自治管理事项，纳入物业管理规约。 -/
def norm_763c0c26e42b_35 : Norm := ⟨"居住区的业主委员会", "将限制养犬自治管理事项，纳入物业管理规约", .require⟩
theorem cases_763c0c26e42b_35 : Cases norm_763c0c26e42b_35 .aligned .opposed := obligation _ _

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
-/
/- 原文节选　第二十四条　供热企业应当根据集中供热经营许可证确定的供热方式和供热范围提供热源、发展用户。 -/
def norm_e4c0864c3966_24 : Norm := ⟨"供热企业", "根据集中供热经营许可证确定的供热方式和供热范围提供热源、发展用户", .require⟩
theorem cases_e4c0864c3966_24 : Cases norm_e4c0864c3966_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　供热企业应当建立用户室内温度抽测制度，按照有关标准规范设置用户室内温度检测点，使用符合标准并检定合格的计量器具，定期对用户室内温度进行检测。 -/
def norm_e4c0864c3966_32 : Norm := ⟨"供热企业", "建立用户室内温度抽测制度，按照有关标准规范设置用户室内温度检测点，使用符合标准并检定合格的计量器具，定期对用户室内温度进行检测", .require⟩
theorem cases_e4c0864c3966_32 : Cases norm_e4c0864c3966_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　供热企业应当实行标准化管理和规范化服务，向社会公开服务内容、服务标准、办事程序、收费标准和服务电话等事项。 -/
def norm_e4c0864c3966_37 : Norm := ⟨"供热企业", "实行标准化管理和规范化服务，向社会公开服务内容、服务标准、办事程序、收费标准和服务电话等事项", .require⟩
theorem cases_e4c0864c3966_37 : Cases norm_e4c0864c3966_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供热企业应当按照规定向集中供热行政主管部门或者开发区管理委员会报送供热情况统计表及其他相关资料。 -/
def norm_e4c0864c3966_39 : Norm := ⟨"供热企业", "按照规定向集中供热行政主管部门或者开发区管理委员会报送供热情况统计表及其他相关资料", .require⟩
theorem cases_e4c0864c3966_39 : Cases norm_e4c0864c3966_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　建设单位应当依法承担供热设施保修期内的维修、调试等保修责任。 -/
def norm_e4c0864c3966_52 : Norm := ⟨"建设单位", "依法承担供热设施保修期内的维修、调试等保修责任", .require⟩
theorem cases_e4c0864c3966_52 : Cases norm_e4c0864c3966_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　供热企业和供热设施管理单位应当建立供热设施巡检制度，按照国家有关工程建设标准和安全生产管理的规定，设置防腐、绝缘、防雷、高压等保护装置和安全警示标志，对其负责的供热设施定期进行巡查、检测、维修和养护。 -/
def norm_e4c0864c3966_54 : Norm := ⟨"供热企业和供热设施管理单位", "建立供热设施巡检制度，按照国家有关工程建设标准和安全生产管理的规定，设置防腐、绝缘、防雷、高压等保护装置和安全警示标志，对其负责的供热设施定期进行巡查、检测、维修和养护", .require⟩
theorem cases_e4c0864c3966_54 : Cases norm_e4c0864c3966_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　供热企业应当建立集中供热智能管理平台，在线监测和调节热源、供热管网、换热站等供热设施的相关参数，完善用户查询、预约、投诉、交费等操作系统，提高集中供热服务水平。 -/
def norm_e4c0864c3966_56 : Norm := ⟨"供热企业", "建立集中供热智能管理平台，在线监测和调节热源、供热管网、换热站等供热设施的相关参数，完善用户查询、预约、投诉、交费等操作系统，提高集中供热服务水平", .require⟩
theorem cases_e4c0864c3966_56 : Cases norm_e4c0864c3966_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市人民政府应当建立集中供热联席会议制度，研究、协调、解决涉及集中供热的重大事项及相关问题。 -/
def norm_e4c0864c3966_59 : Norm := ⟨"市人民政府", "建立集中供热联席会议制度，研究、协调、解决涉及集中供热的重大事项及相关问题", .require⟩
theorem cases_e4c0864c3966_59 : Cases norm_e4c0864c3966_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　集中供热行政主管部门和开发区管理委员会应当建立、健全集中供热督导、监管制度，对供热企业的运营活动进行定期检查、考核，并将考核情况向社会公布。 -/
def norm_e4c0864c3966_61 : Norm := ⟨"集中供热行政主管部门和开发区管理委员会", "建立、健全集中供热督导、监管制度，对供热企业的运营活动进行定期检查、考核，并将考核情况向社会公布", .require⟩
theorem cases_e4c0864c3966_61 : Cases norm_e4c0864c3966_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市集中供热行政主管部门应当建立集中供热信息监管平台，对集中供热项目的建设、供热企业运营情况、集中供热设施运行情况实行实时远程监测，实现供热信息共享和网络化监督管理。 -/
def norm_e4c0864c3966_62 : Norm := ⟨"市集中供热行政主管部门", "建立集中供热信息监管平台，对集中供热项目的建设、供热企业运营情况、集中供热设施运行情况实行实时远程监测，实现供热信息共享和网络化监督管理", .require⟩
theorem cases_e4c0864c3966_62 : Cases norm_e4c0864c3966_62 .aligned .opposed := obligation _ _

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
-/
/- 原文节选　第十九条　市人大财经委员会应当建立预算执行情况分析制度，检查、监督预算资金收支情况。 -/
def norm_e4794d8d1fb3_19 : Norm := ⟨"市人大财经委员会", "建立预算执行情况分析制度，检查、监督预算资金收支情况", .require⟩
theorem cases_e4794d8d1fb3_19 : Cases norm_e4794d8d1fb3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市政府应当在预算年度终了后，组织编制决算草案，提请市人大常委会审查批准。 -/
def norm_e4794d8d1fb3_25 : Norm := ⟨"市政府", "在预算年度终了后，组织编制决算草案，提请市人大常委会审查批准", .require⟩
theorem cases_e4794d8d1fb3_25 : Cases norm_e4794d8d1fb3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市政府审计部门应当按照真实、合法、效益的要求，对市级预算执行情况和部门决算依法进行审计。 -/
def norm_e4794d8d1fb3_26 : Norm := ⟨"市政府审计部门", "按照真实、合法、效益的要求，对市级预算执行情况和部门决算依法进行审计", .require⟩
theorem cases_e4794d8d1fb3_26 : Cases norm_e4794d8d1fb3_26 .aligned .opposed := obligation _ _

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
-/
/- 原文节选　第五条　市人民政府应当将黑河引水系统保护工作纳入国民经济和社会发展计划，并在年度财政预算中安排专项保护资金。 -/
def norm_f1c3fa3435d7_5 : Norm := ⟨"市人民政府", "将黑河引水系统保护工作纳入国民经济和社会发展计划，并在年度财政预算中安排专项保护资金", .require⟩
theorem cases_f1c3fa3435d7_5 : Cases norm_f1c3fa3435d7_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门应当加强黑河引水系统水污染的防治与监督检查，确保水源水质安全。 -/
def norm_f1c3fa3435d7_24 : Norm := ⟨"生态环境主管部门", "加强黑河引水系统水污染的防治与监督检查，确保水源水质安全", .require⟩
theorem cases_f1c3fa3435d7_24 : Cases norm_f1c3fa3435d7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当加强黑河引水系统的安全保卫，加强水源地和黑河引水管渠沿线的巡查，做好进入水源保护区的车辆安全检查工作。 -/
def norm_f1c3fa3435d7_25 : Norm := ⟨"公安机关", "加强黑河引水系统的安全保卫，加强水源地和黑河引水管渠沿线的巡查，做好进入水源保护区的车辆安全检查工作", .require⟩
theorem cases_f1c3fa3435d7_25 : Cases norm_f1c3fa3435d7_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
