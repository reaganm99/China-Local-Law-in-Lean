import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
-/
/- 原文节选　第九条　税务机关应当依法足额征收教育费附加。 -/
def norm_807c81afc841_9 : Norm := ⟨"税务机关", "依法足额征收教育费附加", .require⟩
theorem cases_807c81afc841_9 : Cases norm_807c81afc841_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　教育行政主管部门应当会同财政、统计行政主管部门建立地方教育经费执行情况统计公告制度，将执行情况向社会公布。 -/
def norm_807c81afc841_19 : Norm := ⟨"教育行政主管部门", "会同财政、统计行政主管部门建立地方教育经费执行情况统计公告制度，将执行情况向社会公布", .require⟩
theorem cases_807c81afc841_19 : Cases norm_807c81afc841_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　财政部门应当依法加强对基础教育预算支出的管理和监督。 -/
def norm_807c81afc841_21 : Norm := ⟨"财政部门", "依法加强对基础教育预算支出的管理和监督", .require⟩
theorem cases_807c81afc841_21 : Cases norm_807c81afc841_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　基础教育学校应当加强对基础教育经费的管理，提高资金使用效益，并接受有关部门的监督检查。 -/
def norm_807c81afc841_23 : Norm := ⟨"基础教育学校", "加强对基础教育经费的管理，提高资金使用效益，并接受有关部门的监督检查", .require⟩
theorem cases_807c81afc841_23 : Cases norm_807c81afc841_23 .aligned .opposed := obligation _ _

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
-/
/- 原文节选　第六条　市旅游行政主管部门应当根据城市总体规划、土地利用总体规划、环境保护规划、水环境功能区划、近岸海域环境功能区划和海洋功能区划，会同有关部门编制本市的旅游资源保护和开发规划，经上一级旅游行政主管部门审核后，报市人民政府批准组织实施。 -/
def norm_80080adb45c9_6 : Norm := ⟨"市旅游行政主管部门", "根据城市总体规划、土地利用总体规划、环境保护规划、水环境功能区划、近岸海域环境功能区划和海洋功能区划，会同有关部门编制本市的旅游资源保护和开发规划，经上一级旅游行政主管部门审核后，报市人民政府批准组织实施", .require⟩
theorem cases_80080adb45c9_6 : Cases norm_80080adb45c9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旅游景区（点）管理者应当设立专项资金，用于旅游景区（点）的环境保护、安全卫生保护和文物古迹保护等工作。 -/
def norm_80080adb45c9_12 : Norm := ⟨"旅游景区（点）管理者", "设立专项资金，用于旅游景区（点）的环境保护、安全卫生保护和文物古迹保护等工作", .require⟩
theorem cases_80080adb45c9_12 : Cases norm_80080adb45c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　旅游景区（点）管理者应当根据旅游资源的特点，改善交通、服务设施和游览条件，加强安全和环境卫生管理，提高旅游服务质量，制止扰乱旅游秩序、破坏景观景物的行为，保障旅游者的安全。 -/
def norm_80080adb45c9_16 : Norm := ⟨"旅游景区（点）管理者", "根据旅游资源的特点，改善交通、服务设施和游览条件，加强安全和环境卫生管理，提高旅游服务质量，制止扰乱旅游秩序、破坏景观景物的行为，保障旅游者的安全", .require⟩
theorem cases_80080adb45c9_16 : Cases norm_80080adb45c9_16 .aligned .opposed := obligation _ _

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
-/
/- 原文节选　第五条　各级人民政府及相关部门应当加强河湖治理管护宣传，提升全社会河湖保护的责任意识、参与意识、法治意识。 -/
def norm_41ed45dc8920_5 : Norm := ⟨"各级人民政府及相关部门", "加强河湖治理管护宣传，提升全社会河湖保护的责任意识、参与意识、法治意识", .require⟩
theorem cases_41ed45dc8920_5 : Cases norm_41ed45dc8920_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当建立健全河长制工作激励机制。 -/
def norm_41ed45dc8920_6 : Norm := ⟨"各级人民政府", "建立健全河长制工作激励机制", .require⟩
theorem cases_41ed45dc8920_6 : Cases norm_41ed45dc8920_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立河长制专家库，为河长制实施提供智力支持及技术支撑。 -/
def norm_41ed45dc8920_23 : Norm := ⟨"市人民政府", "建立河长制专家库，为河长制实施提供智力支持及技术支撑", .require⟩
theorem cases_41ed45dc8920_23 : Cases norm_41ed45dc8920_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及相关部门应当创新河湖管理模式，支持引导社会资本参与河湖保护和治理，通过政府购买服务、设置公益性岗位等方式，做好河湖日常保洁、环境治理等工作。 -/
def norm_41ed45dc8920_24 : Norm := ⟨"各级人民政府及相关部门", "创新河湖管理模式，支持引导社会资本参与河湖保护和治理，通过政府购买服务、设置公益性岗位等方式，做好河湖日常保洁、环境治理等工作", .require⟩
theorem cases_41ed45dc8920_24 : Cases norm_41ed45dc8920_24 .aligned .opposed := obligation _ _

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
-/
/- 原文节选　第五条　市人民政府应当加强专利保护和促进的交流与合作，推动专利保护跨境协作、纠纷解决、信息共享、学术研究、人才培养等工作。 -/
def norm_6ee21cddb671_5 : Norm := ⟨"市人民政府", "加强专利保护和促进的交流与合作，推动专利保护跨境协作、纠纷解决、信息共享、学术研究、人才培养等工作", .require⟩
theorem cases_6ee21cddb671_5 : Cases norm_6ee21cddb671_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府及其有关部门应当建立专利保护维权机制，支持专利维权机构、法律服务机构、专利服务机构、行业协会等通过多种方式依法开展专利保护和维权服务。 -/
def norm_6ee21cddb671_7 : Norm := ⟨"市人民政府及其有关部门", "建立专利保护维权机制，支持专利维权机构、法律服务机构、专利服务机构、行业协会等通过多种方式依法开展专利保护和维权服务", .require⟩
theorem cases_6ee21cddb671_7 : Cases norm_6ee21cddb671_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得侵犯他人专利权、假冒专利。 -/
def norm_6ee21cddb671_8 : Norm := ⟨"任何单位和个人", "侵犯他人专利权、假冒专利", .forbid⟩
theorem cases_6ee21cddb671_8 : Cases norm_6ee21cddb671_8 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　市人民政府及其有关部门应当加强专利信息服务平台建设，提供专利政策指导、技术咨询、信息传播与共享、市场开发等公共服务。 -/
def norm_6ee21cddb671_20 : Norm := ⟨"市人民政府及其有关部门", "加强专利信息服务平台建设，提供专利政策指导、技术咨询、信息传播与共享、市场开发等公共服务", .require⟩
theorem cases_6ee21cddb671_20 : Cases norm_6ee21cddb671_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　企业事业单位应当及时申请和实施专利，教育、督促员工树立专利保护意识，尊重他人专利权。 -/
def norm_6ee21cddb671_28 : Norm := ⟨"企业事业单位", "及时申请和实施专利，教育、督促员工树立专利保护意识，尊重他人专利权", .require⟩
theorem cases_6ee21cddb671_28 : Cases norm_6ee21cddb671_28 .aligned .opposed := obligation _ _

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
-/
/- 原文节选　第十条　听证机构应当从听证人中确定一名主持人。 -/
def norm_273e78f1c4f8_10 : Norm := ⟨"听证机构", "从听证人中确定一名主持人", .require⟩
theorem cases_273e78f1c4f8_10 : Cases norm_273e78f1c4f8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　听证机构应当根据本条例的规定，在举行听证前制定听证会的工作方案、听证程序、注意事项和会场纪律。 -/
def norm_273e78f1c4f8_11 : Norm := ⟨"听证机构", "根据本条例的规定，在举行听证前制定听证会的工作方案、听证程序、注意事项和会场纪律", .require⟩
theorem cases_273e78f1c4f8_11 : Cases norm_273e78f1c4f8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　听证机构应当在举行听证会十日前，将听证会的议程和陈述人名单在本市主要报纸上公布。 -/
def norm_273e78f1c4f8_15 : Norm := ⟨"听证机构", "在举行听证会十日前，将听证会的议程和陈述人名单在本市主要报纸上公布", .require⟩
theorem cases_273e78f1c4f8_15 : Cases norm_273e78f1c4f8_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　听证机构工作人员应当就听证会的全过程制作听证记录。 -/
def norm_273e78f1c4f8_32 : Norm := ⟨"听证机构工作人员", "就听证会的全过程制作听证记录", .require⟩
theorem cases_273e78f1c4f8_32 : Cases norm_273e78f1c4f8_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　听证机构应当在听证会结束后组织听证人研究听证意见，提出听证报告。 -/
def norm_273e78f1c4f8_33 : Norm := ⟨"听证机构", "在听证会结束后组织听证人研究听证意见，提出听证报告", .require⟩
theorem cases_273e78f1c4f8_33 : Cases norm_273e78f1c4f8_33 .aligned .opposed := obligation _ _

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
-/
/- 原文节选　第三十三条　常务委员会应当在每年六月至九月期间，审查和批准市人民政府提出的上一年度本级决算草案。 -/
def norm_bc010170df86_33 : Norm := ⟨"常务委员会", "在每年六月至九月期间，审查和批准市人民政府提出的上一年度本级决算草案", .require⟩
theorem cases_bc010170df86_33 : Cases norm_bc010170df86_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　常务委员会应当在每年六月至九月期间，听取和审议市人民政府关于本年度上一阶段国民经济和社会发展计划、预算执行情况的报告。 -/
def norm_bc010170df86_34 : Norm := ⟨"常务委员会", "在每年六月至九月期间，听取和审议市人民政府关于本年度上一阶段国民经济和社会发展计划、预算执行情况的报告", .require⟩
theorem cases_bc010170df86_34 : Cases norm_bc010170df86_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　调查委员会应当向常务委员会提出调查报告。 -/
def norm_bc010170df86_47 : Norm := ⟨"调查委员会", "向常务委员会提出调查报告", .require⟩
theorem cases_bc010170df86_47 : Cases norm_bc010170df86_47 .aligned .opposed := obligation _ _

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
-/
/- 原文节选　第四条　村（居）民委员会应当协助所在地镇人民政府（街道办事处）以及相关行政管理部门对影响居民住宅区的噪声实施监督管理，并可依法调解因噪声产生的纠纷。 -/
def norm_5c10fbd45c80_4 : Norm := ⟨"村（居）民委员会", "协助所在地镇人民政府（街道办事处）以及相关行政管理部门对影响居民住宅区的噪声实施监督管理，并可依法调解因噪声产生的纠纷", .require⟩
theorem cases_5c10fbd45c80_4 : Cases norm_5c10fbd45c80_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　生态环境主管部门应当会同有关部门拟定区域声环境质量标准适用区域和噪声敏感建筑物集中区域划分方案，报本级人民政府批准实施。 -/
def norm_5c10fbd45c80_6 : Norm := ⟨"生态环境主管部门", "会同有关部门拟定区域声环境质量标准适用区域和噪声敏感建筑物集中区域划分方案，报本级人民政府批准实施", .require⟩
theorem cases_5c10fbd45c80_6 : Cases norm_5c10fbd45c80_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　生态环境主管部门应当会同公安机关等有关部门在市区主要交通要道、商业区和人口集中区域依法设置噪声自动监测和显示设施，加强噪声监控。 -/
def norm_5c10fbd45c80_7 : Norm := ⟨"生态环境主管部门", "会同公安机关等有关部门在市区主要交通要道、商业区和人口集中区域依法设置噪声自动监测和显示设施，加强噪声监控", .require⟩
theorem cases_5c10fbd45c80_7 : Cases norm_5c10fbd45c80_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关交通管理部门应当根据城市声环境保护需要，划定并公布中心城区限制具体吨位载重货车的通行路线，并在相应路段设置禁行标志。 -/
def norm_5c10fbd45c80_15 : Norm := ⟨"公安机关交通管理部门", "根据城市声环境保护需要，划定并公布中心城区限制具体吨位载重货车的通行路线，并在相应路段设置禁行标志", .require⟩
theorem cases_5c10fbd45c80_15 : Cases norm_5c10fbd45c80_15 .aligned .opposed := obligation _ _

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
-/
/- 原文节选　第十四条　供水企业应当定期对其管理维护的供水设施进行检查、维修和更新改造，确保供水设施安全运行。 -/
def norm_1483ca679844_14 : Norm := ⟨"供水企业", "定期对其管理维护的供水设施进行检查、维修和更新改造，确保供水设施安全运行", .require⟩
theorem cases_1483ca679844_14 : Cases norm_1483ca679844_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　二次供水设施管理单位应当建立健全二次供水设施管理制度，配备专（兼）职管理人员，采取防污染措施，确保二次供水设施安全运行以及水质、水压合格。 -/
def norm_1483ca679844_17 : Norm := ⟨"二次供水设施管理单位", "建立健全二次供水设施管理制度，配备专（兼）职管理人员，采取防污染措施，确保二次供水设施安全运行以及水质、水压合格", .require⟩
theorem cases_1483ca679844_17 : Cases norm_1483ca679844_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府以及有关部门应当加强对供水企业的监督管理，积极引导供水企业实行规模化经营。 -/
def norm_1483ca679844_24 : Norm := ⟨"各级人民政府以及有关部门", "加强对供水企业的监督管理，积极引导供水企业实行规模化经营", .require⟩
theorem cases_1483ca679844_24 : Cases norm_1483ca679844_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供水企业应当为直接从事供水工作的人员建立健康档案，并定期组织体检。 -/
def norm_1483ca679844_27 : Norm := ⟨"供水企业", "为直接从事供水工作的人员建立健康档案，并定期组织体检", .require⟩
theorem cases_1483ca679844_27 : Cases norm_1483ca679844_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供水企业应当按照有关规定设置供水管网测压点，做好水压监测，保证城市供水管网的压力符合国家规定的标准。 -/
def norm_1483ca679844_28 : Norm := ⟨"供水企业", "按照有关规定设置供水管网测压点，做好水压监测，保证城市供水管网的压力符合国家规定的标准", .require⟩
theorem cases_1483ca679844_28 : Cases norm_1483ca679844_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供水企业应当保障不间断供水和正常供水水压。 -/
def norm_1483ca679844_30 : Norm := ⟨"供水企业", "保障不间断供水和正常供水水压", .require⟩
theorem cases_1483ca679844_30 : Cases norm_1483ca679844_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水企业应当履行普遍提供供水服务的义务。 -/
def norm_1483ca679844_33 : Norm := ⟨"供水企业", "履行普遍提供供水服务的义务", .require⟩
theorem cases_1483ca679844_33 : Cases norm_1483ca679844_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水企业应当为用户安装结算水表，并定期抄录水表读数计算用水量。 -/
def norm_1483ca679844_39 : Norm := ⟨"供水企业", "为用户安装结算水表，并定期抄录水表读数计算用水量", .require⟩
theorem cases_1483ca679844_39 : Cases norm_1483ca679844_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供水企业应当对其安装的结算水表进行管理维护和不定期检查，并按照规定的更换周期进行更换。 -/
def norm_1483ca679844_40 : Norm := ⟨"供水企业", "对其安装的结算水表进行管理维护和不定期检查，并按照规定的更换周期进行更换", .require⟩
theorem cases_1483ca679844_40 : Cases norm_1483ca679844_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　供水企业应当依法配备用水检查人员，并报城市供水行政主管部门备案。 -/
def norm_1483ca679844_47 : Norm := ⟨"供水企业", "依法配备用水检查人员，并报城市供水行政主管部门备案", .require⟩
theorem cases_1483ca679844_47 : Cases norm_1483ca679844_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府应当广泛开展节约用水的宣传教育，提高全民节约用水意识。 -/
def norm_1483ca679844_51 : Norm := ⟨"各级人民政府", "广泛开展节约用水的宣传教育，提高全民节约用水意识", .require⟩
theorem cases_1483ca679844_51 : Cases norm_1483ca679844_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　城市供水行政主管部门应当会同质量技术监督等有关行政管理部门编制节水型用水设备、器具名录，并定期向社会公布。 -/
def norm_1483ca679844_54 : Norm := ⟨"城市供水行政主管部门", "会同质量技术监督等有关行政管理部门编制节水型用水设备、器具名录，并定期向社会公布", .require⟩
theorem cases_1483ca679844_54 : Cases norm_1483ca679844_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　城市供水行政主管部门应当建立健全节水统计制度，加强节水统计工作。 -/
def norm_1483ca679844_55 : Norm := ⟨"城市供水行政主管部门", "建立健全节水统计制度，加强节水统计工作", .require⟩
theorem cases_1483ca679844_55 : Cases norm_1483ca679844_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府以及有关部门应当加强对城市供水水源的环境保护，切实保障城市供水安全。 -/
def norm_1483ca679844_57 : Norm := ⟨"各级人民政府以及有关部门", "加强对城市供水水源的环境保护，切实保障城市供水安全", .require⟩
theorem cases_1483ca679844_57 : Cases norm_1483ca679844_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　城市供水行政主管部门应当会同国有资产监督管理、卫生、水利、安全生产监督、环境保护、海事等部门以及供水行业协会，依法编制城市供水突发事件应急预案，经本级人民政府批准后实施。 -/
def norm_1483ca679844_61 : Norm := ⟨"城市供水行政主管部门", "会同国有资产监督管理、卫生、水利、安全生产监督、环境保护、海事等部门以及供水行业协会，依法编制城市供水突发事件应急预案，经本级人民政府批准后实施", .require⟩
theorem cases_1483ca679844_61 : Cases norm_1483ca679844_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　供水企业应当严格落实安全生产责任制，建立健全安全生产管理机构，配备专职安全生产管理人员，保证安全生产条件所必需的资金投入，保障供水安全。 -/
def norm_1483ca679844_62 : Norm := ⟨"供水企业", "严格落实安全生产责任制，建立健全安全生产管理机构，配备专职安全生产管理人员，保证安全生产条件所必需的资金投入，保障供水安全", .require⟩
theorem cases_1483ca679844_62 : Cases norm_1483ca679844_62 .aligned .opposed := obligation _ _

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
-/
/- 原文节选　第十五条　市和区（县）人民政府应当组织市容环境卫生、公安机关交通管理、市场监督管理、住房和城乡建设、交通运输、生态环境、消防救援等部门建立健全有关占道经营的综合整治、协调联动、信息共享、情况通报、联合查处、案件移送等工作机制，开展重点监管、联合执法。 -/
def norm_e05c9160648f_15 : Norm := ⟨"市和区（县）人民政府", "组织市容环境卫生、公安机关交通管理、市场监督管理、住房和城乡建设、交通运输、生态环境、消防救援等部门建立健全有关占道经营的综合整治、协调联动、信息共享、情况通报、联合查处、案件移送等工作机制，开展重点监管、联合执法", .require⟩
theorem cases_e05c9160648f_15 : Cases norm_e05c9160648f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿地管理养护单位应当保持绿地整洁，及时清除绿地内的垃圾杂物。 -/
def norm_e05c9160648f_26 : Norm := ⟨"城市绿地管理养护单位", "保持绿地整洁，及时清除绿地内的垃圾杂物", .require⟩
theorem cases_e05c9160648f_26 : Cases norm_e05c9160648f_26 .aligned .opposed := obligation _ _

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
-/
/- 原文节选　第二十条　任何单位和个人不得擅自占用或者挖掘城市道路。 -/
def norm_cd6c3d1270a5_20 : Norm := ⟨"任何单位和个人", "擅自占用或者挖掘城市道路", .forbid⟩
theorem cases_cd6c3d1270a5_20 : Cases norm_cd6c3d1270a5_20 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市政设施管理行政主管部门应当建立健全检查、考核制度，及时督促有关单位更换和修复破损的照明设施，使亮灯率不低于百分之九十五。 -/
def norm_cd6c3d1270a5_31 : Norm := ⟨"市政设施管理行政主管部门", "建立健全检查、考核制度，及时督促有关单位更换和修复破损的照明设施，使亮灯率不低于百分之九十五", .require⟩
theorem cases_cd6c3d1270a5_31 : Cases norm_cd6c3d1270a5_31 .aligned .opposed := obligation _ _

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
-/
/- 原文节选　第四条　各级人民政府应当加强对殡葬管理工作的领导，制定殡葬工作规划，把殡葬服务设施建设纳入城乡建设规划和基本建设计划，并合理安排用地和资金，适应殡葬改革工作的需要。 -/
def norm_f739e30f605d_4 : Norm := ⟨"各级人民政府", "加强对殡葬管理工作的领导，制定殡葬工作规划，把殡葬服务设施建设纳入城乡建设规划和基本建设计划，并合理安排用地和资金，适应殡葬改革工作的需要", .require⟩
theorem cases_f739e30f605d_4 : Cases norm_f739e30f605d_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公墓服务单位应当依法收费，使用规范的安葬（存放）凭证，并建立严格的销售、登记制度。 -/
def norm_f739e30f605d_26 : Norm := ⟨"公墓服务单位", "依法收费，使用规范的安葬（存放）凭证，并建立严格的销售、登记制度", .require⟩
theorem cases_f739e30f605d_26 : Cases norm_f739e30f605d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　殡仪服务单位应当公布办事制度，规范服务人员职业行为。 -/
def norm_f739e30f605d_30 : Norm := ⟨"殡仪服务单位", "公布办事制度，规范服务人员职业行为", .require⟩
theorem cases_f739e30f605d_30 : Cases norm_f739e30f605d_30 .aligned .opposed := obligation _ _

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
-/
/- 原文节选　第八条　市人民政府及有关部门应当加强对潮剧院团（演出团体）、艺术教育院校及潮剧博物馆等单位的潮剧保护传承责任认定和能力建设，明确各相关责任单位的权利义务，发挥广东潮剧院在潮剧保护传承和潮剧对外文化交流中的引领示范作用，提升其社会影响力和品牌价值。 -/
def norm_9eb90714e863_8 : Norm := ⟨"市人民政府及有关部门", "加强对潮剧院团（演出团体）、艺术教育院校及潮剧博物馆等单位的潮剧保护传承责任认定和能力建设，明确各相关责任单位的权利义务，发挥广东潮剧院在潮剧保护传承和潮剧对外文化交流中的引领示范作用，提升其社会影响力和品牌价值", .require⟩
theorem cases_9eb90714e863_8 : Cases norm_9eb90714e863_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当与戏曲艺术高等院校、艺术单位合作，开展潮剧高层次人才定向培养，建立潮剧培训基地，开展潮剧研究和学术交流。 -/
def norm_9eb90714e863_16 : Norm := ⟨"市人民政府", "与戏曲艺术高等院校、艺术单位合作，开展潮剧高层次人才定向培养，建立潮剧培训基地，开展潮剧研究和学术交流", .require⟩
theorem cases_9eb90714e863_16 : Cases norm_9eb90714e863_16 .aligned .opposed := obligation _ _

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
-/
/- 原文节选　第四条　潮汕菜行业协会应当配合有关部门开展行业监管，加强行业诚信建设，积极参与传递市场信息、组织维护经营秩序、支持潮汕菜特色品牌保护等工作。 -/
def norm_ec445cf7a004_4 : Norm := ⟨"潮汕菜行业协会", "配合有关部门开展行业监管，加强行业诚信建设，积极参与传递市场信息、组织维护经营秩序、支持潮汕菜特色品牌保护等工作", .require⟩
theorem cases_ec445cf7a004_4 : Cases norm_ec445cf7a004_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当组织有关部门建立潮汕菜特色品牌大数据平台，整合潮汕菜特色品牌全链条数字资源，建立潮汕菜特色品牌数字资源目录，实现潮汕菜特色品牌数据的统一归集，推动潮汕菜特色品牌数据资源开放、共享和开发应用。 -/
def norm_ec445cf7a004_12 : Norm := ⟨"市人民政府", "组织有关部门建立潮汕菜特色品牌大数据平台，整合潮汕菜特色品牌全链条数字资源，建立潮汕菜特色品牌数字资源目录，实现潮汕菜特色品牌数据的统一归集，推动潮汕菜特色品牌数据资源开放、共享和开发应用", .require⟩
theorem cases_ec445cf7a004_12 : Cases norm_ec445cf7a004_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　文化广电旅游体育等部门应当加强对潮汕菜的文化保护与传承，对涉及的烹饪技艺、饮食文化、民风民俗、故事传说等文化遗产进行搜集、研究和整理，并合理开发利用。 -/
def norm_ec445cf7a004_16 : Norm := ⟨"文化广电旅游体育等部门", "加强对潮汕菜的文化保护与传承，对涉及的烹饪技艺、饮食文化、民风民俗、故事传说等文化遗产进行搜集、研究和整理，并合理开发利用", .require⟩
theorem cases_ec445cf7a004_16 : Cases norm_ec445cf7a004_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　文化广电旅游体育等部门应当加强培育潮汕菜非物质文化遗产代表性项目，支持符合条件的潮汕菜烹饪技艺申报列入各级非物质文化遗产代表性项目名录，鼓励潮汕菜的非物质文化遗产代表性项目的代表性传承人和技能大师工作室注册经营性商标，发展潮汕菜特色品牌。 -/
def norm_ec445cf7a004_17 : Norm := ⟨"文化广电旅游体育等部门", "加强培育潮汕菜非物质文化遗产代表性项目，支持符合条件的潮汕菜烹饪技艺申报列入各级非物质文化遗产代表性项目名录，鼓励潮汕菜的非物质文化遗产代表性项目的代表性传承人和技能大师工作室注册经营性商标，发展潮汕菜特色品牌", .require⟩
theorem cases_ec445cf7a004_17 : Cases norm_ec445cf7a004_17 .aligned .opposed := obligation _ _

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
-/
/- 原文节选　第十一条　施工单位应当在施工工地设置硬质围挡，采取措施抑制扬尘，做好出入口硬化、进出车辆冲洗、建筑垃圾和生活垃圾分类收集处理等日常管理工作，对粪便和污水进行无害化处理，确保施工工地及其宿舍、厨房、厕所符合卫生要求。 -/
def norm_35bcfddca7e8_11 : Norm := ⟨"施工单位", "在施工工地设置硬质围挡，采取措施抑制扬尘，做好出入口硬化、进出车辆冲洗、建筑垃圾和生活垃圾分类收集处理等日常管理工作，对粪便和污水进行无害化处理，确保施工工地及其宿舍、厨房、厕所符合卫生要求", .require⟩
theorem cases_35bcfddca7e8_11 : Cases norm_35bcfddca7e8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　病媒生物预防控制相关行业组织应当加强行业自律，制定并实施相关行业规范，依法开展专业培训、服务质量评估和等级评定等工作。 -/
def norm_35bcfddca7e8_16 : Norm := ⟨"病媒生物预防控制相关行业组织", "加强行业自律，制定并实施相关行业规范，依法开展专业培训、服务质量评估和等级评定等工作", .require⟩
theorem cases_35bcfddca7e8_16 : Cases norm_35bcfddca7e8_16 .aligned .opposed := obligation _ _

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
-/
/- 原文节选　第四条　电力企业应当依法履行相应的电力普遍服务义务，增强电力服务能力，改进和完善电力服务。 -/
def norm_efe8b96558f0_4 : Norm := ⟨"电力企业", "依法履行相应的电力普遍服务义务，增强电力服务能力，改进和完善电力服务", .require⟩
theorem cases_efe8b96558f0_4 : Cases norm_efe8b96558f0_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当组织编制地下综合管廊建设规划，推动电力地下电缆线路与综合管廊建设相衔接，实现电力设施建设与地下综合管廊统一规划、建设、管理、维护和有偿使用。 -/
def norm_efe8b96558f0_13 : Norm := ⟨"市人民政府", "组织编制地下综合管廊建设规划，推动电力地下电缆线路与综合管廊建设相衔接，实现电力设施建设与地下综合管廊统一规划、建设、管理、维护和有偿使用", .require⟩
theorem cases_efe8b96558f0_13 : Cases norm_efe8b96558f0_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得故意阻碍电力设施所有人或者其委托的管理人对电力设施进行巡查、维护、抢修和更新。 -/
def norm_efe8b96558f0_35 : Norm := ⟨"任何单位和个人", "故意阻碍电力设施所有人或者其委托的管理人对电力设施进行巡查、维护、抢修和更新", .forbid⟩
theorem cases_efe8b96558f0_35 : Cases norm_efe8b96558f0_35 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　任何单位和个人不得毁损或者擅自涂改、移动、拆除电力设施保护标志、安全标志。 -/
def norm_efe8b96558f0_37 : Norm := ⟨"任何单位和个人", "毁损或者擅自涂改、移动、拆除电力设施保护标志、安全标志", .forbid⟩
theorem cases_efe8b96558f0_37 : Cases norm_efe8b96558f0_37 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　任何单位和个人不得在架空电力线路保护区内种植可能危及电力设施和供电安全的树木等高秆植物。 -/
def norm_efe8b96558f0_39 : Norm := ⟨"任何单位和个人", "在架空电力线路保护区内种植可能危及电力设施和供电安全的树木等高秆植物", .forbid⟩
theorem cases_efe8b96558f0_39 : Cases norm_efe8b96558f0_39 .opposed .aligned := prohibition _ _

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，健全立法工作机制，发挥在立法工作中的主导作用。 -/
def norm_93fd6904b1ab_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，健全立法工作机制，发挥在立法工作中的主导作用", .require⟩
theorem cases_93fd6904b1ab_4 : Cases norm_93fd6904b1ab_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当在每年的十月三十一日前，向常务委员会提交下一年度制定、修改、废止法规的立法项目建议。 -/
def norm_93fd6904b1ab_11 : Norm := ⟨"市人民政府", "在每年的十月三十一日前，向常务委员会提交下一年度制定、修改、废止法规的立法项目建议", .require⟩
theorem cases_93fd6904b1ab_11 : Cases norm_93fd6904b1ab_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民代表大会法制委员会（以下称法制委员会）和常务委员会工作机构应当提前参与法规起草的调研、论证，或者根据需要听取有关草案起草工作的情况汇报，指导和督促起草工作按期完成。 -/
def norm_93fd6904b1ab_19 : Norm := ⟨"市人民代表大会法制委员会（以下称法制委员会）和常务委员会工作机构", "提前参与法规起草的调研、论证，或者根据需要听取有关草案起草工作的情况汇报，指导和督促起草工作按期完成", .require⟩
theorem cases_93fd6904b1ab_19 : Cases norm_93fd6904b1ab_19 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　常务委员会应当在部分镇人民政府、街道办事处以及村（居）民委员会等基层单位设置立法联系点，直接听取人民群众对于法规案的意见和建议。 -/
def norm_93fd6904b1ab_67 : Norm := ⟨"常务委员会", "在部分镇人民政府、街道办事处以及村（居）民委员会等基层单位设置立法联系点，直接听取人民群众对于法规案的意见和建议", .require⟩
theorem cases_93fd6904b1ab_67 : Cases norm_93fd6904b1ab_67 .aligned .opposed := obligation _ _

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
-/
/- 原文节选　第四条　市人民政府应当加强对练江保护工作的组织领导，建立练江流域水污染防治联席会议制度，统筹协调涉及规划衔接、监测体系建设、信息共享、项目建设、联合执法、应急处置等方面的重大事项，推动建立练江流域水污染防治的区域协作机制。 -/
def norm_1a86ba00de2b_4 : Norm := ⟨"市人民政府", "加强对练江保护工作的组织领导，建立练江流域水污染防治联席会议制度，统筹协调涉及规划衔接、监测体系建设、信息共享、项目建设、联合执法、应急处置等方面的重大事项，推动建立练江流域水污染防治的区域协作机制", .require⟩
theorem cases_1a86ba00de2b_4 : Cases norm_1a86ba00de2b_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府和练江流域内的区人民政府应当建立完善水生态环境保护目标责任制和考核评价制度。 -/
def norm_1a86ba00de2b_7 : Norm := ⟨"市人民政府和练江流域内的区人民政府", "建立完善水生态环境保护目标责任制和考核评价制度", .require⟩
theorem cases_1a86ba00de2b_7 : Cases norm_1a86ba00de2b_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府和练江流域内的区人民政府应当将练江流域水污染防治作为生态环境状况和生态环境保护目标完成情况的重要内容，每年向同级人民代表大会常务委员会报告。 -/
def norm_1a86ba00de2b_9 : Norm := ⟨"市人民政府和练江流域内的区人民政府", "将练江流域水污染防治作为生态环境状况和生态环境保护目标完成情况的重要内容，每年向同级人民代表大会常务委员会报告", .require⟩
theorem cases_1a86ba00de2b_9 : Cases norm_1a86ba00de2b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府和练江流域内的区人民政府应当强化对练江流域综合治理的资金保障力度，统筹整合城乡建设、城市管理、农业农村、水利交通、生态环境等领域相关资源，形成常态化的财政投入机制。 -/
def norm_1a86ba00de2b_10 : Norm := ⟨"市人民政府和练江流域内的区人民政府", "强化对练江流域综合治理的资金保障力度，统筹整合城乡建设、城市管理、农业农村、水利交通、生态环境等领域相关资源，形成常态化的财政投入机制", .require⟩
theorem cases_1a86ba00de2b_10 : Cases norm_1a86ba00de2b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市生态环境主管部门应当牵头练江流域内的区人民政府编制练江流域综合治理专项规划，报市人民政府批准后实施。 -/
def norm_1a86ba00de2b_13 : Norm := ⟨"市生态环境主管部门", "牵头练江流域内的区人民政府编制练江流域综合治理专项规划，报市人民政府批准后实施", .require⟩
theorem cases_1a86ba00de2b_13 : Cases norm_1a86ba00de2b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市和练江流域内的区人民政府及其有关部门应当加强练江流域水污染防治信息化建设。 -/
def norm_1a86ba00de2b_16 : Norm := ⟨"市和练江流域内的区人民政府及其有关部门", "加强练江流域水污染防治信息化建设", .require⟩
theorem cases_1a86ba00de2b_16 : Cases norm_1a86ba00de2b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　练江流域内的区人民政府应当组织生态环境等相关部门开展练江流域排污口的全面排查、监测、溯源，建立问题排污口清单，落实监管责任，实施分类整治和规范化建设，推动排污口排放污染物减量。 -/
def norm_1a86ba00de2b_19 : Norm := ⟨"练江流域内的区人民政府", "组织生态环境等相关部门开展练江流域排污口的全面排查、监测、溯源，建立问题排污口清单，落实监管责任，实施分类整治和规范化建设，推动排污口排放污染物减量", .require⟩
theorem cases_1a86ba00de2b_19 : Cases norm_1a86ba00de2b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　练江流域内的区人民政府应当按照练江流域水污染防治要求依法科学划定禁养区，并向社会公布。 -/
def norm_1a86ba00de2b_23 : Norm := ⟨"练江流域内的区人民政府", "按照练江流域水污染防治要求依法科学划定禁养区，并向社会公布", .require⟩
theorem cases_1a86ba00de2b_23 : Cases norm_1a86ba00de2b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　练江流域内的区人民政府应当组织对辖区内黑臭水体的排查和识别，制定整治方案并向社会公布，采取控源截污、内源治理、生态修复、活水循环等措施进行综合治理。 -/
def norm_1a86ba00de2b_25 : Norm := ⟨"练江流域内的区人民政府", "组织对辖区内黑臭水体的排查和识别，制定整治方案并向社会公布，采取控源截污、内源治理、生态修复、活水循环等措施进行综合治理", .require⟩
theorem cases_1a86ba00de2b_25 : Cases norm_1a86ba00de2b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生态环境主管部门应当建立完善排污单位环保诚信档案，依法向社会公布环境违法信息。 -/
def norm_1a86ba00de2b_28 : Norm := ⟨"生态环境主管部门", "建立完善排污单位环保诚信档案，依法向社会公布环境违法信息", .require⟩
theorem cases_1a86ba00de2b_28 : Cases norm_1a86ba00de2b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　练江流域内的各级人民政府应当根据练江流域生态环境功能需要，采取有效措施开展练江水生态保护与修复，逐步提高练江环境资源承载能力。 -/
def norm_1a86ba00de2b_29 : Norm := ⟨"练江流域内的各级人民政府", "根据练江流域生态环境功能需要，采取有效措施开展练江水生态保护与修复，逐步提高练江环境资源承载能力", .require⟩
theorem cases_1a86ba00de2b_29 : Cases norm_1a86ba00de2b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　练江流域内的区人民政府应当制定并组织实施练江流域河湖岸线生态修复计划，严格控制岸线开发建设，适时实施清淤疏浚，开展自然岸线和生态护坡改造，恢复河湖岸线生态功能。 -/
def norm_1a86ba00de2b_30 : Norm := ⟨"练江流域内的区人民政府", "制定并组织实施练江流域河湖岸线生态修复计划，严格控制岸线开发建设，适时实施清淤疏浚，开展自然岸线和生态护坡改造，恢复河湖岸线生态功能", .require⟩
theorem cases_1a86ba00de2b_30 : Cases norm_1a86ba00de2b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府和练江流域内的区人民政府应当开展练江流域饮用水水源保护区规范化建设，推进练江流域饮用水源配套工程建设，加强应急水源、备用水源储备及其配套设施建设，保障练江流域饮用水供给。 -/
def norm_1a86ba00de2b_32 : Norm := ⟨"市人民政府和练江流域内的区人民政府", "开展练江流域饮用水水源保护区规范化建设，推进练江流域饮用水源配套工程建设，加强应急水源、备用水源储备及其配套设施建设，保障练江流域饮用水供给", .require⟩
theorem cases_1a86ba00de2b_32 : Cases norm_1a86ba00de2b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和练江流域内的区水务主管部门应当科学确定练江干流及主要支流生态流量管控指标，对生态流量泄放情况实时监控，加强水工程调度，保障枯水期和鱼类产卵期生态基流、生态流量和水位。 -/
def norm_1a86ba00de2b_33 : Norm := ⟨"市和练江流域内的区水务主管部门", "科学确定练江干流及主要支流生态流量管控指标，对生态流量泄放情况实时监控，加强水工程调度，保障枯水期和鱼类产卵期生态基流、生态流量和水位", .require⟩
theorem cases_1a86ba00de2b_33 : Cases norm_1a86ba00de2b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府和练江流域内的区人民政府及其有关部门应当引导和鼓励企业采用先进技术、工艺和设备，提高水的重复利用率，提升清洁生产和污染治理水平，逐步削减重点污染物排放量。 -/
def norm_1a86ba00de2b_35 : Norm := ⟨"市人民政府和练江流域内的区人民政府及其有关部门", "引导和鼓励企业采用先进技术、工艺和设备，提高水的重复利用率，提升清洁生产和污染治理水平，逐步削减重点污染物排放量", .require⟩
theorem cases_1a86ba00de2b_35 : Cases norm_1a86ba00de2b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府和练江流域内的区人民政府应当建立健全生态产品价值实现机制，探索将练江流域生态环境治理项目与相关资源、产业开发项目有效融合，采取产业链延伸、联合经营、组合开发等方式，调动市场主体参与生态环境治理的积极性，推动构建生态产业化、产业生态化的可持续发展的治理模式。 -/
def norm_1a86ba00de2b_36 : Norm := ⟨"市人民政府和练江流域内的区人民政府", "建立健全生态产品价值实现机制，探索将练江流域生态环境治理项目与相关资源、产业开发项目有效融合，采取产业链延伸、联合经营、组合开发等方式，调动市场主体参与生态环境治理的积极性，推动构建生态产业化、产业生态化的可持续发展的治理模式", .require⟩
theorem cases_1a86ba00de2b_36 : Cases norm_1a86ba00de2b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　练江流域内的区人民政府应当建立跨区信息共享、实时联动响应的练江流域水污染防治跨区协作机制，协同开展污染调查、专项执法等活动。 -/
def norm_1a86ba00de2b_37 : Norm := ⟨"练江流域内的区人民政府", "建立跨区信息共享、实时联动响应的练江流域水污染防治跨区协作机制，协同开展污染调查、专项执法等活动", .require⟩
theorem cases_1a86ba00de2b_37 : Cases norm_1a86ba00de2b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当与揭阳市人民政府建立健全水利工程协同调度机制，统筹兼顾上下游水生态保护目标达成，强化闸控河流水量科学管控，加强练江干流过水能力和下泄流量管理，实现练江流域水质、水量、水生态协同。 -/
def norm_1a86ba00de2b_41 : Norm := ⟨"市人民政府", "与揭阳市人民政府建立健全水利工程协同调度机制，统筹兼顾上下游水生态保护目标达成，强化闸控河流水量科学管控，加强练江干流过水能力和下泄流量管理，实现练江流域水质、水量、水生态协同", .require⟩
theorem cases_1a86ba00de2b_41 : Cases norm_1a86ba00de2b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当与揭阳市人民政府建立健全信息互通互享机制，实现水生态环境质量、突发水污染事件、自然灾害、行政执法等信息的及时、全面、有效共享。 -/
def norm_1a86ba00de2b_42 : Norm := ⟨"市人民政府", "与揭阳市人民政府建立健全信息互通互享机制，实现水生态环境质量、突发水污染事件、自然灾害、行政执法等信息的及时、全面、有效共享", .require⟩
theorem cases_1a86ba00de2b_42 : Cases norm_1a86ba00de2b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府有关部门应当与揭阳市人民政府有关部门加强练江流域保护行政执法协作，协商统一执法裁量基准和处罚标准，根据需要开展联合执法，并及时通报违法行为处理情况。 -/
def norm_1a86ba00de2b_43 : Norm := ⟨"市人民政府有关部门", "与揭阳市人民政府有关部门加强练江流域保护行政执法协作，协商统一执法裁量基准和处罚标准，根据需要开展联合执法，并及时通报违法行为处理情况", .require⟩
theorem cases_1a86ba00de2b_43 : Cases norm_1a86ba00de2b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当与揭阳市人民政府共同建立联防联控机制，健全练江流域水污染防治应急预案，实行水生态环境风险联合预防预警，开展突发水污染事件应急演练、联动处置、事后恢复等工作，通报可能或者已经发生的跨界突发水污染事件情况，协同预防和控制污染。 -/
def norm_1a86ba00de2b_44 : Norm := ⟨"市人民政府", "与揭阳市人民政府共同建立联防联控机制，健全练江流域水污染防治应急预案，实行水生态环境风险联合预防预警，开展突发水污染事件应急演练、联动处置、事后恢复等工作，通报可能或者已经发生的跨界突发水污染事件情况，协同预防和控制污染", .require⟩
theorem cases_1a86ba00de2b_44 : Cases norm_1a86ba00de2b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当与揭阳市人民政府建立健全练江流域治理成效协同展示机制，推动两市宣传展示工作的互联互动和互鉴互促，全面、完整展示练江流域协同治理成效，引导形成珍爱环境、保护生态的良好社会氛围。 -/
def norm_1a86ba00de2b_45 : Norm := ⟨"市人民政府", "与揭阳市人民政府建立健全练江流域治理成效协同展示机制，推动两市宣传展示工作的互联互动和互鉴互促，全面、完整展示练江流域协同治理成效，引导形成珍爱环境、保护生态的良好社会氛围", .require⟩
theorem cases_1a86ba00de2b_45 : Cases norm_1a86ba00de2b_45 .aligned .opposed := obligation _ _

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
-/
/- 原文节选　第十条　行政执法机关应当将执法主体的名称、执法依据、执法权限、执法程序、执法责任、办事条件、办事时限等内容，通过政府公报、政府网站、政务公开栏等便于公众知晓的形式向社会公开，并报送本级人民政府行政执法监督机构备案。 -/
def norm_b08768e9fe3f_10 : Norm := ⟨"行政执法机关", "将执法主体的名称、执法依据、执法权限、执法程序、执法责任、办事条件、办事时限等内容，通过政府公报、政府网站、政务公开栏等便于公众知晓的形式向社会公开，并报送本级人民政府行政执法监督机构备案", .require⟩
theorem cases_b08768e9fe3f_10 : Cases norm_b08768e9fe3f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　行政执法监督机构应当依法受理行政执法投诉，查处违法或者不当行政执法行为，作出行政执法督察建议或者提请行政执法监督机关作出行政执法督察决定。 -/
def norm_b08768e9fe3f_15 : Norm := ⟨"行政执法监督机构", "依法受理行政执法投诉，查处违法或者不当行政执法行为，作出行政执法督察建议或者提请行政执法监督机关作出行政执法督察决定", .require⟩
theorem cases_b08768e9fe3f_15 : Cases norm_b08768e9fe3f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政执法机关应当按规定将行政执法情况的统计结果和分析材料报送上一级行政执法监督机构。 -/
def norm_b08768e9fe3f_18 : Norm := ⟨"行政执法机关", "按规定将行政执法情况的统计结果和分析材料报送上一级行政执法监督机构", .require⟩
theorem cases_b08768e9fe3f_18 : Cases norm_b08768e9fe3f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　行政执法监督机关应当根据本行政区域、本系统的行政执法现状，组织开展专项行政执法监督检查活动。 -/
def norm_b08768e9fe3f_19 : Norm := ⟨"行政执法监督机关", "根据本行政区域、本系统的行政执法现状，组织开展专项行政执法监督检查活动", .require⟩
theorem cases_b08768e9fe3f_19 : Cases norm_b08768e9fe3f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　行政执法监督机关应当加强对行政执法机关行政不作为情况的监督检查。 -/
def norm_b08768e9fe3f_21 : Norm := ⟨"行政执法监督机关", "加强对行政执法机关行政不作为情况的监督检查", .require⟩
theorem cases_b08768e9fe3f_21 : Cases norm_b08768e9fe3f_21 .aligned .opposed := obligation _ _

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
-/
/- 原文节选　第四条　各级人民政府应当加强对雷电灾害防御工作的领导，将雷电灾害防御工作纳入公共安全监督管理，建立健全组织协调机制，提高雷电灾害防御能力，保障公共安全。 -/
def norm_07793d49dbc8_4 : Norm := ⟨"各级人民政府", "加强对雷电灾害防御工作的领导，将雷电灾害防御工作纳入公共安全监督管理，建立健全组织协调机制，提高雷电灾害防御能力，保障公共安全", .require⟩
theorem cases_07793d49dbc8_4 : Cases norm_07793d49dbc8_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市气象主管机构应当按照国家、省有关规定，组织本行政区域内的雷电监测网建设，建立完善雷电实时监测和短时临近预警业务系统。 -/
def norm_07793d49dbc8_8 : Norm := ⟨"市气象主管机构", "按照国家、省有关规定，组织本行政区域内的雷电监测网建设，建立完善雷电实时监测和短时临近预警业务系统", .require⟩
theorem cases_07793d49dbc8_8 : Cases norm_07793d49dbc8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各相关部门应当按照谁审批、谁负责、谁监管的原则履行建设工程防雷监管职责。 -/
def norm_07793d49dbc8_16 : Norm := ⟨"各相关部门", "按照谁审批、谁负责、谁监管的原则履行建设工程防雷监管职责", .require⟩
theorem cases_07793d49dbc8_16 : Cases norm_07793d49dbc8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　气象主管机构应当会同住房城乡建设、应急管理等部门建立多部门联合执法协作机制，提高执法信息共享水平，增强防雷安全行政执法有效性，依法纠正和查处影响防雷安全的违法行为。 -/
def norm_07793d49dbc8_21 : Norm := ⟨"气象主管机构", "会同住房城乡建设、应急管理等部门建立多部门联合执法协作机制，提高执法信息共享水平，增强防雷安全行政执法有效性，依法纠正和查处影响防雷安全的违法行为", .require⟩
theorem cases_07793d49dbc8_21 : Cases norm_07793d49dbc8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　气象主管机构应当加强与应急管理等部门的沟通协调和工作联动，深化气象为安全生产服务保障工作，督促相关行业和部门将防雷安全工作纳入安全生产责任制，预防气象生产安全事故和气象因素直接造成的相关重特大生产安全事故发生。 -/
def norm_07793d49dbc8_22 : Norm := ⟨"气象主管机构", "加强与应急管理等部门的沟通协调和工作联动，深化气象为安全生产服务保障工作，督促相关行业和部门将防雷安全工作纳入安全生产责任制，预防气象生产安全事故和气象因素直接造成的相关重特大生产安全事故发生", .require⟩
theorem cases_07793d49dbc8_22 : Cases norm_07793d49dbc8_22 .aligned .opposed := obligation _ _

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
-/
/- 原文节选　第八条　青年志愿服务组织应当向社会公开组织的服务范围和项目、人员构成和主要负责人以及财务使用状况等情况。 -/
def norm_5c67d4ab7ea2_8 : Norm := ⟨"青年志愿服务组织", "向社会公开组织的服务范围和项目、人员构成和主要负责人以及财务使用状况等情况", .require⟩
theorem cases_5c67d4ab7ea2_8 : Cases norm_5c67d4ab7ea2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　青年志愿服务组织应当在开展青年志愿服务活动前，对青年志愿者进行专业知识和安全技能等相关内容的专项培训。 -/
def norm_5c67d4ab7ea2_12 : Norm := ⟨"青年志愿服务组织", "在开展青年志愿服务活动前，对青年志愿者进行专业知识和安全技能等相关内容的专项培训", .require⟩
theorem cases_5c67d4ab7ea2_12 : Cases norm_5c67d4ab7ea2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　青年志愿服务组织应当加强相互之间的联系和协调，发布有关志愿服务的信息，组织开展咨询、宣传、交流等活动。 -/
def norm_5c67d4ab7ea2_13 : Norm := ⟨"青年志愿服务组织", "加强相互之间的联系和协调，发布有关志愿服务的信息，组织开展咨询、宣传、交流等活动", .require⟩
theorem cases_5c67d4ab7ea2_13 : Cases norm_5c67d4ab7ea2_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　青年志愿服务组织应当对青年志愿者进行安全教育，提供必要的物质和安全保障，并为在志愿服务活动中合法权益受到损害的青年志愿者提供必要的帮助。 -/
def norm_5c67d4ab7ea2_23 : Norm := ⟨"青年志愿服务组织", "对青年志愿者进行安全教育，提供必要的物质和安全保障，并为在志愿服务活动中合法权益受到损害的青年志愿者提供必要的帮助", .require⟩
theorem cases_5c67d4ab7ea2_23 : Cases norm_5c67d4ab7ea2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何组织和个人不得通过强迫、摊派或者变相摊派等方式组织或者要求他人从事青年志愿服务活动。 -/
def norm_5c67d4ab7ea2_26 : Norm := ⟨"任何组织和个人", "通过强迫、摊派或者变相摊派等方式组织或者要求他人从事青年志愿服务活动", .forbid⟩
theorem cases_5c67d4ab7ea2_26 : Cases norm_5c67d4ab7ea2_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　各级人民政府和有关单位应当对有突出贡献的青年志愿服务组织、青年志愿者以及支持青年志愿服务事业的组织和个人，进行表彰和奖励。 -/
def norm_5c67d4ab7ea2_34 : Norm := ⟨"各级人民政府和有关单位", "对有突出贡献的青年志愿服务组织、青年志愿者以及支持青年志愿服务事业的组织和个人，进行表彰和奖励", .require⟩
theorem cases_5c67d4ab7ea2_34 : Cases norm_5c67d4ab7ea2_34 .aligned .opposed := obligation _ _

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
-/
/- 原文节选　第十条　供电企业应当加强防范窃电技术的研究开发，采用和推广先进的防范窃电的技术和装备，提高预防窃电能力。 -/
def norm_a2babab9d3f5_10 : Norm := ⟨"供电企业", "加强防范窃电技术的研究开发，采用和推广先进的防范窃电的技术和装备，提高预防窃电能力", .require⟩
theorem cases_a2babab9d3f5_10 : Cases norm_a2babab9d3f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供电企业应当依法配备用电检查人员，并报电力行政主管部门备案。 -/
def norm_a2babab9d3f5_14 : Norm := ⟨"供电企业", "依法配备用电检查人员，并报电力行政主管部门备案", .require⟩
theorem cases_a2babab9d3f5_14 : Cases norm_a2babab9d3f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　电力行政主管部门的电力监督检查人员应当公正廉洁，秉公执法，熟悉电力法律、法规，掌握有关电力专业技术。 -/
def norm_a2babab9d3f5_23 : Norm := ⟨"电力行政主管部门的电力监督检查人员", "公正廉洁，秉公执法，熟悉电力法律、法规，掌握有关电力专业技术", .require⟩
theorem cases_a2babab9d3f5_23 : Cases norm_a2babab9d3f5_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
