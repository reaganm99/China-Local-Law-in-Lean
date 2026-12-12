import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
-/
/- 原文节选　第四条　市人民政府应当加强对本市自动驾驶汽车相关工作的领导，将推动自动驾驶汽车发展纳入国民经济和社会发展规划、年度计划，建立健全协调机制，统筹区域发展布局，优化发展环境。 -/
def norm_ef82b6b0f7fb_4 : Norm := ⟨"市人民政府", "加强对本市自动驾驶汽车相关工作的领导，将推动自动驾驶汽车发展纳入国民经济和社会发展规划、年度计划，建立健全协调机制，统筹区域发展布局，优化发展环境", .require⟩
theorem cases_ef82b6b0f7fb_4 : Cases norm_ef82b6b0f7fb_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　区人民政府应当加强对本行政区域内自动驾驶汽车相关工作的领导，完善工作机制，结合实际落实产业支持措施，督促、指导、协调本区有关部门做好相关管理工作。 -/
def norm_ef82b6b0f7fb_6 : Norm := ⟨"区人民政府", "加强对本行政区域内自动驾驶汽车相关工作的领导，完善工作机制，结合实际落实产业支持措施，督促、指导、协调本区有关部门做好相关管理工作", .require⟩
theorem cases_ef82b6b0f7fb_6 : Cases norm_ef82b6b0f7fb_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　自动驾驶汽车相关企业应当真实、准确宣传自动驾驶汽车产品、技术和服务，提示自动驾驶汽车使用安全注意事项。 -/
def norm_ef82b6b0f7fb_7 : Norm := ⟨"自动驾驶汽车相关企业", "真实、准确宣传自动驾驶汽车产品、技术和服务，提示自动驾驶汽车使用安全注意事项", .require⟩
theorem cases_ef82b6b0f7fb_7 : Cases norm_ef82b6b0f7fb_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　自动驾驶汽车产品生产企业应当具备相应的功能安全保障、预期功能安全保障、网络安全保障、数据安全保障、软件升级管理、风险与突发事件管理等能力，加强产品测试和安全评估，建立用户告知机制，承担自动驾驶汽车产品质量和生产一致性主体责任，严格履行自动驾驶功能变更、软件升级管理和备案承诺要求。 -/
def norm_ef82b6b0f7fb_35 : Norm := ⟨"自动驾驶汽车产品生产企业", "具备相应的功能安全保障、预期功能安全保障、网络安全保障、数据安全保障、软件升级管理、风险与突发事件管理等能力，加强产品测试和安全评估，建立用户告知机制，承担自动驾驶汽车产品质量和生产一致性主体责任，严格履行自动驾驶功能变更、软件升级管理和备案承诺要求", .require⟩
theorem cases_ef82b6b0f7fb_35 : Cases norm_ef82b6b0f7fb_35 .aligned .opposed := obligation _ _

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
-/
/- 原文节选　第六条　各级人民政府及有关部门应当加强水情、节水法律法规、节水知识的宣传教育，组织节水实践活动，开展世界水日、中国水周等主题宣传，增强全社会节水意识，营造人人参与节水的良好氛围。 -/
def norm_a06122e15e49_6 : Norm := ⟨"各级人民政府及有关部门", "加强水情、节水法律法规、节水知识的宣传教育，组织节水实践活动，开展世界水日、中国水周等主题宣传，增强全社会节水意识，营造人人参与节水的良好氛围", .require⟩
theorem cases_a06122e15e49_6 : Cases norm_a06122e15e49_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市水务部门应当会同发展改革部门依据国家水资源配置方案和北京城市总体规划、国民经济和社会发展规划、水资源规划等，每五年组织制定全市水资源利用总量控制指标，明确水资源配置总量、水源构成、生产生活用水总量和河湖生态用水配置量等指标，报市人民政府批准后组织实施。 -/
def norm_a06122e15e49_8 : Norm := ⟨"市水务部门", "会同发展改革部门依据国家水资源配置方案和北京城市总体规划、国民经济和社会发展规划、水资源规划等，每五年组织制定全市水资源利用总量控制指标，明确水资源配置总量、水源构成、生产生活用水总量和河湖生态用水配置量等指标，报市人民政府批准后组织实施", .require⟩
theorem cases_a06122e15e49_8 : Cases norm_a06122e15e49_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市水务部门应当会同经济和信息化、商务等部门依照首都城市战略定位及水资源状况，制定本市高耗水工业和服务业行业目录。 -/
def norm_a06122e15e49_14 : Norm := ⟨"市水务部门", "会同经济和信息化、商务等部门依照首都城市战略定位及水资源状况，制定本市高耗水工业和服务业行业目录", .require⟩
theorem cases_a06122e15e49_14 : Cases norm_a06122e15e49_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供水单位应当按照本市水资源调配工作要求，开展地下水水源置换，扩大地表水供水范围，限制开采地下水。 -/
def norm_a06122e15e49_20 : Norm := ⟨"供水单位", "按照本市水资源调配工作要求，开展地下水水源置换，扩大地表水供水范围，限制开采地下水", .require⟩
theorem cases_a06122e15e49_20 : Cases norm_a06122e15e49_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水务部门应当会同有关部门建立健全供水单位节水工作考核制度，将制水损耗、公共供水管网漏损率、信息共享与公开等纳入考核内容，考核结果作为节水工作奖励的参考。 -/
def norm_a06122e15e49_24 : Norm := ⟨"水务部门", "会同有关部门建立健全供水单位节水工作考核制度，将制水损耗、公共供水管网漏损率、信息共享与公开等纳入考核内容，考核结果作为节水工作奖励的参考", .require⟩
theorem cases_a06122e15e49_24 : Cases norm_a06122e15e49_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市发展改革部门应当会同财政、经济和信息化、城市管理、水务、园林绿化、农业农村、税务等部门根据经济社会发展状况、水资源条件、用水定额标准、供水成本、用水户承受能力等因素，建立健全有利于促进节水的差异化水价制度，完善水价形成机制，引导和促进全社会节水。 -/
def norm_a06122e15e49_27 : Norm := ⟨"市发展改革部门", "会同财政、经济和信息化、城市管理、水务、园林绿化、农业农村、税务等部门根据经济社会发展状况、水资源条件、用水定额标准、供水成本、用水户承受能力等因素，建立健全有利于促进节水的差异化水价制度，完善水价形成机制，引导和促进全社会节水", .require⟩
theorem cases_a06122e15e49_27 : Cases norm_a06122e15e49_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　园林绿化部门应当选择节水耐旱植物品种，优先使用雨水、再生水等非常规水源，逐步减少使用地下水、自来水。 -/
def norm_a06122e15e49_35 : Norm := ⟨"园林绿化部门", "选择节水耐旱植物品种，优先使用雨水、再生水等非常规水源，逐步减少使用地下水、自来水", .require⟩
theorem cases_a06122e15e49_35 : Cases norm_a06122e15e49_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　服务业用水单位应当制定并落实节水措施，按照规定安装、使用循环用水设施。 -/
def norm_a06122e15e49_37 : Norm := ⟨"服务业用水单位", "制定并落实节水措施，按照规定安装、使用循环用水设施", .require⟩
theorem cases_a06122e15e49_37 : Cases norm_a06122e15e49_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　任何单位和个人不得从园林绿化、环境卫生、消防等公共用水设施非法用水。 -/
def norm_a06122e15e49_39 : Norm := ⟨"任何单位和个人", "从园林绿化、环境卫生、消防等公共用水设施非法用水", .forbid⟩
theorem cases_a06122e15e49_39 : Cases norm_a06122e15e49_39 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　水务部门应当组织再生水供水单位依据北京城市总体规划及相关专项规划，加快再生水管网建设，扩大再生水利用。 -/
def norm_a06122e15e49_42 : Norm := ⟨"水务部门", "组织再生水供水单位依据北京城市总体规划及相关专项规划，加快再生水管网建设，扩大再生水利用", .require⟩
theorem cases_a06122e15e49_42 : Cases norm_a06122e15e49_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　水务部门应当会同有关部门组织编制分类节水指南、制作宣传片等节水宣传材料，开展节水型社会、节水型城市建设，推广节水典型经验，普及科学的节水理念和方法。 -/
def norm_a06122e15e49_50 : Norm := ⟨"水务部门", "会同有关部门组织编制分类节水指南、制作宣传片等节水宣传材料，开展节水型社会、节水型城市建设，推广节水典型经验，普及科学的节水理念和方法", .require⟩
theorem cases_a06122e15e49_50 : Cases norm_a06122e15e49_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　水务部门应当会同有关部门加强节水工作信息化建设，提升节水信息收集、传输、处理和利用的技术水平。 -/
def norm_a06122e15e49_53 : Norm := ⟨"水务部门", "会同有关部门加强节水工作信息化建设，提升节水信息收集、传输、处理和利用的技术水平", .require⟩
theorem cases_a06122e15e49_53 : Cases norm_a06122e15e49_53 .aligned .opposed := obligation _ _

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
-/
/- 原文节选　第四十条　区人民政府应当完善街道办事处财力保障机制，加大财力向街道办事处倾斜力度，增强街道办事处统筹发展能力，促进基本公共服务均等化。 -/
def norm_bb64a57ec8c1_40 : Norm := ⟨"区人民政府", "完善街道办事处财力保障机制，加大财力向街道办事处倾斜力度，增强街道办事处统筹发展能力，促进基本公共服务均等化", .require⟩
theorem cases_bb64a57ec8c1_40 : Cases norm_bb64a57ec8c1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　区人民政府应当对街道办事处依法履行职责情况进行监督检查，将检查结果纳入法治政府建设考评指标体系和年度绩效考评体系。 -/
def norm_bb64a57ec8c1_46 : Norm := ⟨"区人民政府", "对街道办事处依法履行职责情况进行监督检查，将检查结果纳入法治政府建设考评指标体系和年度绩效考评体系", .require⟩
theorem cases_bb64a57ec8c1_46 : Cases norm_bb64a57ec8c1_46 .aligned .opposed := obligation _ _

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
-/
/- 原文节选　第五条　新闻宣传部门应当及时宣传见义勇为事迹，报道奖励和保护见义勇为人员的活动。 -/
def norm_3a47361a5cba_5 : Norm := ⟨"新闻宣传部门", "及时宣传见义勇为事迹，报道奖励和保护见义勇为人员的活动", .require⟩
theorem cases_3a47361a5cba_5 : Cases norm_3a47361a5cba_5 .aligned .opposed := obligation _ _

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
-/
/- 原文节选　第三条　市人民政府应当加强对轨道交通运营安全工作的领导。 -/
def norm_74c873796ae2_3 : Norm := ⟨"市人民政府", "加强对轨道交通运营安全工作的领导", .require⟩
theorem cases_74c873796ae2_3 : Cases norm_74c873796ae2_3 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　轨道交通产权单位和运营单位应当建立巡查管理制度，对轨道交通设备设施安全和安全保护区进行安全巡查。 -/
def norm_74c873796ae2_21 : Norm := ⟨"轨道交通产权单位和运营单位", "建立巡查管理制度，对轨道交通设备设施安全和安全保护区进行安全巡查", .require⟩
theorem cases_74c873796ae2_21 : Cases norm_74c873796ae2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市交通行政主管部门应当制定本市轨道交通运营安全服务标准。 -/
def norm_74c873796ae2_28 : Norm := ⟨"市交通行政主管部门", "制定本市轨道交通运营安全服务标准", .require⟩
theorem cases_74c873796ae2_28 : Cases norm_74c873796ae2_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　运营单位应当建立、健全轨道交通运营安全责任体系，设置专门安全管理机构，配备专职管理人员。 -/
def norm_74c873796ae2_29 : Norm := ⟨"运营单位", "建立、健全轨道交通运营安全责任体系，设置专门安全管理机构，配备专职管理人员", .require⟩
theorem cases_74c873796ae2_29 : Cases norm_74c873796ae2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　运营单位应当对从业人员进行运营安全教育，保证从业人员具备必要的安全运营知识，熟悉安全生产管理制度和操作规程，掌握本岗位安全操作技能。 -/
def norm_74c873796ae2_31 : Norm := ⟨"运营单位", "对从业人员进行运营安全教育，保证从业人员具备必要的安全运营知识，熟悉安全生产管理制度和操作规程，掌握本岗位安全操作技能", .require⟩
theorem cases_74c873796ae2_31 : Cases norm_74c873796ae2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市交通行政主管部门设立的轨道交通网络管理机构应当统筹协调轨道交通网络化运营的组织工作。 -/
def norm_74c873796ae2_32 : Norm := ⟨"市交通行政主管部门设立的轨道交通网络管理机构", "统筹协调轨道交通网络化运营的组织工作", .require⟩
theorem cases_74c873796ae2_32 : Cases norm_74c873796ae2_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　运营单位应当每年开展一次运营安全综合评价，查找安全隐患，提出整改措施。 -/
def norm_74c873796ae2_35 : Norm := ⟨"运营单位", "每年开展一次运营安全综合评价，查找安全隐患，提出整改措施", .require⟩
theorem cases_74c873796ae2_35 : Cases norm_74c873796ae2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　运营单位应当通过乘客满意度调查等形式对轨道交通运营安全服务情况进行公众评价，对评价中发现的问题及时改进。 -/
def norm_74c873796ae2_36 : Norm := ⟨"运营单位", "通过乘客满意度调查等形式对轨道交通运营安全服务情况进行公众评价，对评价中发现的问题及时改进", .require⟩
theorem cases_74c873796ae2_36 : Cases norm_74c873796ae2_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市交通行政主管部门应当制定本市《轨道交通乘客守则》，对乘客安全乘车行为作出规范。 -/
def norm_74c873796ae2_37 : Norm := ⟨"市交通行政主管部门", "制定本市《轨道交通乘客守则》，对乘客安全乘车行为作出规范", .require⟩
theorem cases_74c873796ae2_37 : Cases norm_74c873796ae2_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　安全检查人员应当具备轨道交通运营安全基础知识，熟悉安全检查规章制度和安全检查设备设施操作规程，掌握相应的安全检查技能，经公安机关考核合格后方可上岗作业。 -/
def norm_74c873796ae2_40 : Norm := ⟨"安全检查人员", "具备轨道交通运营安全基础知识，熟悉安全检查规章制度和安全检查设备设施操作规程，掌握相应的安全检查技能，经公安机关考核合格后方可上岗作业", .require⟩
theorem cases_74c873796ae2_40 : Cases norm_74c873796ae2_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　进入轨道交通车站的乘车人员应当接受并配合安全检查。 -/
def norm_74c873796ae2_42 : Norm := ⟨"进入轨道交通车站的乘车人员", "接受并配合安全检查", .require⟩
theorem cases_74c873796ae2_42 : Cases norm_74c873796ae2_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市交通行政主管部门应当会同政府有关部门及相关单位制定轨道交通运营突发事件专项应急预案，报市人民政府批准后实施。 -/
def norm_74c873796ae2_45 : Norm := ⟨"市交通行政主管部门", "会同政府有关部门及相关单位制定轨道交通运营突发事件专项应急预案，报市人民政府批准后实施", .require⟩
theorem cases_74c873796ae2_45 : Cases norm_74c873796ae2_45 .aligned .opposed := obligation _ _

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
-/
/- 原文节选　第十一条　市交通主管部门所属的道路运输管理机构应当定期收集、分析、整理、更新道路运输管理和服务信息，并通过道路运输信息化系统和共享平台向社会发布。 -/
def norm_80728dd05c7f_11 : Norm := ⟨"市交通主管部门所属的道路运输管理机构", "定期收集、分析、整理、更新道路运输管理和服务信息，并通过道路运输信息化系统和共享平台向社会发布", .require⟩
theorem cases_80728dd05c7f_11 : Cases norm_80728dd05c7f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　道路运输经营者应当对道路客货运输驾驶员、道路危险货物运输的驾驶员、押运人员、装卸管理人员等专业人员进行岗前和在职专业技能培训。 -/
def norm_80728dd05c7f_16 : Norm := ⟨"道路运输经营者", "对道路客货运输驾驶员、道路危险货物运输的驾驶员、押运人员、装卸管理人员等专业人员进行岗前和在职专业技能培训", .require⟩
theorem cases_80728dd05c7f_16 : Cases norm_80728dd05c7f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　郊区的区人民政府应当按照本市交通发展规划的要求，制定本行政区域内班线客运的保障措施以及边远乡村班线客运的扶持政策。 -/
def norm_80728dd05c7f_20 : Norm := ⟨"郊区的区人民政府", "按照本市交通发展规划的要求，制定本行政区域内班线客运的保障措施以及边远乡村班线客运的扶持政策", .require⟩
theorem cases_80728dd05c7f_20 : Cases norm_80728dd05c7f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市交通主管部门所属的道路运输管理机构应当根据道路通行条件、客流分布、场站容量和公众出行需求，合理设置、调整班线线路的起止站和跨省市班线线路的中途停靠站，并在设置、调整之日前七日向社会发布公告。 -/
def norm_80728dd05c7f_21 : Norm := ⟨"市交通主管部门所属的道路运输管理机构", "根据道路通行条件、客流分布、场站容量和公众出行需求，合理设置、调整班线线路的起止站和跨省市班线线路的中途停靠站，并在设置、调整之日前七日向社会发布公告", .require⟩
theorem cases_80728dd05c7f_21 : Cases norm_80728dd05c7f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　货运经营者应当按照货物运输规则和作业规程受理、承运货物，遵守国家和本市有关禁运、限运、检疫控制进出境货物的管理规定，并采取必要措施防止运输中货物的脱落、扬撒或者泄漏。 -/
def norm_80728dd05c7f_26 : Norm := ⟨"货运经营者", "按照货物运输规则和作业规程受理、承运货物，遵守国家和本市有关禁运、限运、检疫控制进出境货物的管理规定，并采取必要措施防止运输中货物的脱落、扬撒或者泄漏", .require⟩
theorem cases_80728dd05c7f_26 : Cases norm_80728dd05c7f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　客运场站经营者应当按照规定制定客流高峰期间的备班运力储备计划和加班运营计划。 -/
def norm_80728dd05c7f_33 : Norm := ⟨"客运场站经营者", "按照规定制定客流高峰期间的备班运力储备计划和加班运营计划", .require⟩
theorem cases_80728dd05c7f_33 : Cases norm_80728dd05c7f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市场监督管理等部门应当对生产、销售的机动车配件质量进行监督检查，依法查处生产、销售假冒伪劣配件的行为。 -/
def norm_80728dd05c7f_39 : Norm := ⟨"市场监督管理等部门", "对生产、销售的机动车配件质量进行监督检查，依法查处生产、销售假冒伪劣配件的行为", .require⟩
theorem cases_80728dd05c7f_39 : Cases norm_80728dd05c7f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　道路运输经营者应当依法制定生产安全事故应急处置预案。 -/
def norm_80728dd05c7f_41 : Norm := ⟨"道路运输经营者", "依法制定生产安全事故应急处置预案", .require⟩
theorem cases_80728dd05c7f_41 : Cases norm_80728dd05c7f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　道路运输管理机构应当组织编制和完善突发公共事件的应急运输保障预案，并定期组织演练。 -/
def norm_80728dd05c7f_42 : Norm := ⟨"道路运输管理机构", "组织编制和完善突发公共事件的应急运输保障预案，并定期组织演练", .require⟩
theorem cases_80728dd05c7f_42 : Cases norm_80728dd05c7f_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　客运场站经营者应当建立行包安全检查制度。 -/
def norm_80728dd05c7f_47 : Norm := ⟨"客运场站经营者", "建立行包安全检查制度", .require⟩
theorem cases_80728dd05c7f_47 : Cases norm_80728dd05c7f_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　机动车维修经营者应当对废弃的机油、润滑油、制动液、维修油液以及其他危险废物进行归集、贮存，并交由有危险废物经营许可证的单位集中处置。 -/
def norm_80728dd05c7f_48 : Norm := ⟨"机动车维修经营者", "对废弃的机油、润滑油、制动液、维修油液以及其他危险废物进行归集、贮存，并交由有危险废物经营许可证的单位集中处置", .require⟩
theorem cases_80728dd05c7f_48 : Cases norm_80728dd05c7f_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　道路运输管理机构应当依法履行对行政许可事项的监管职责，定期核对行政许可登记事项。 -/
def norm_80728dd05c7f_52 : Norm := ⟨"道路运输管理机构", "依法履行对行政许可事项的监管职责，定期核对行政许可登记事项", .require⟩
theorem cases_80728dd05c7f_52 : Cases norm_80728dd05c7f_52 .aligned .opposed := obligation _ _

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
-/
/- 原文节选　第八条　市野生动物主管部门应当加强与毗邻省市的协作，联合开展野生动物及其栖息地调查、名录制定、收容救护、疫源疫病监测、监督执法等野生动物保护管理工作。 -/
def norm_57c160480a31_8 : Norm := ⟨"市野生动物主管部门", "加强与毗邻省市的协作，联合开展野生动物及其栖息地调查、名录制定、收容救护、疫源疫病监测、监督执法等野生动物保护管理工作", .require⟩
theorem cases_57c160480a31_8 : Cases norm_57c160480a31_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市野生动物主管部门应当会同发展改革、生态环境、水务等有关部门编制全市野生动物及其栖息地保护规划，经市规划和自然资源部门审查后，报市人民政府批准后向社会公布。 -/
def norm_57c160480a31_11 : Norm := ⟨"市野生动物主管部门", "会同发展改革、生态环境、水务等有关部门编制全市野生动物及其栖息地保护规划，经市规划和自然资源部门审查后，报市人民政府批准后向社会公布", .require⟩
theorem cases_57c160480a31_11 : Cases norm_57c160480a31_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　野生动物主管部门应当根据实际需要，在野生动物集中分布区域、迁徙洄游通道、人工繁育场所、收容救护场所，以及其他野生动物疫病传播风险较大的场所，设立野生动物疫源疫病监测站点，组织开展野生动物疫源疫病监测、预测和预报等工作。 -/
def norm_57c160480a31_18 : Norm := ⟨"野生动物主管部门", "根据实际需要，在野生动物集中分布区域、迁徙洄游通道、人工繁育场所、收容救护场所，以及其他野生动物疫病传播风险较大的场所，设立野生动物疫源疫病监测站点，组织开展野生动物疫源疫病监测、预测和预报等工作", .require⟩
theorem cases_57c160480a31_18 : Cases norm_57c160480a31_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　野生动物主管部门和卫生健康部门应当及时互相通报人畜共患传染病疫情风险以及相关信息。 -/
def norm_57c160480a31_19 : Norm := ⟨"野生动物主管部门和卫生健康部门", "及时互相通报人畜共患传染病疫情风险以及相关信息", .require⟩
theorem cases_57c160480a31_19 : Cases norm_57c160480a31_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　单位和个人应当采取适当的防控措施，防止野生动物造成人身伤亡和财产损失。 -/
def norm_57c160480a31_21 : Norm := ⟨"单位和个人", "采取适当的防控措施，防止野生动物造成人身伤亡和财产损失", .require⟩
theorem cases_57c160480a31_21 : Cases norm_57c160480a31_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　野生动物主管部门和其他有关政府部门应当设立举报电话、电子信箱等，及时受理举报并依法查处。 -/
def norm_57c160480a31_33 : Norm := ⟨"野生动物主管部门和其他有关政府部门", "设立举报电话、电子信箱等，及时受理举报并依法查处", .require⟩
theorem cases_57c160480a31_33 : Cases norm_57c160480a31_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　野生动物主管部门和市场监督管理等部门应当将单位或者个人受到行政处罚的信息，共享到本市公共信用信息平台。 -/
def norm_57c160480a31_45 : Norm := ⟨"野生动物主管部门和市场监督管理等部门", "将单位或者个人受到行政处罚的信息，共享到本市公共信用信息平台", .require⟩
theorem cases_57c160480a31_45 : Cases norm_57c160480a31_45 .aligned .opposed := obligation _ _

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
-/
/- 原文节选　第十条　市人民政府应当结合文物普查和专项调查，组织开展本市长城资源调查，并建立长城档案。 -/
def norm_d89de885c8e2_10 : Norm := ⟨"市人民政府", "结合文物普查和专项调查，组织开展本市长城资源调查，并建立长城档案", .require⟩
theorem cases_d89de885c8e2_10 : Cases norm_d89de885c8e2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当按照国家有关规定在长城沿线设立保护标志。 -/
def norm_d89de885c8e2_11 : Norm := ⟨"市人民政府", "按照国家有关规定在长城沿线设立保护标志", .require⟩
theorem cases_d89de885c8e2_11 : Cases norm_d89de885c8e2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当按照国家长城保护总体规划组织制定市域长城保护规划。 -/
def norm_d89de885c8e2_12 : Norm := ⟨"市人民政府", "按照国家长城保护总体规划组织制定市域长城保护规划", .require⟩
theorem cases_d89de885c8e2_12 : Cases norm_d89de885c8e2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当按照长城保护总体规划和本市长城保护规划要求划定长城保护范围和建设控制地带，并向社会公布。 -/
def norm_d89de885c8e2_13 : Norm := ⟨"市人民政府", "按照长城保护总体规划和本市长城保护规划要求划定长城保护范围和建设控制地带，并向社会公布", .require⟩
theorem cases_d89de885c8e2_13 : Cases norm_d89de885c8e2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市文物部门应当会同相关部门组织开展长城保护规划执行情况监测评估，对规划实施效果作出综合评价。 -/
def norm_d89de885c8e2_17 : Norm := ⟨"市文物部门", "会同相关部门组织开展长城保护规划执行情况监测评估，对规划实施效果作出综合评价", .require⟩
theorem cases_d89de885c8e2_17 : Cases norm_d89de885c8e2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当确定各长城点段保护机构。 -/
def norm_d89de885c8e2_18 : Norm := ⟨"市人民政府", "确定各长城点段保护机构", .require⟩
theorem cases_d89de885c8e2_18 : Cases norm_d89de885c8e2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市文物部门应当建立长城信息化管理平台，汇总、整理、分析本市长城资源和长城保护、监测等信息，推动长城数字化管理。 -/
def norm_d89de885c8e2_24 : Norm := ⟨"市文物部门", "建立长城信息化管理平台，汇总、整理、分析本市长城资源和长城保护、监测等信息，推动长城数字化管理", .require⟩
theorem cases_d89de885c8e2_24 : Cases norm_d89de885c8e2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市文物部门应当建立长城参观游览区名录并实施动态管理。 -/
def norm_d89de885c8e2_29 : Norm := ⟨"市文物部门", "建立长城参观游览区名录并实施动态管理", .require⟩
theorem cases_d89de885c8e2_29 : Cases norm_d89de885c8e2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　有关区文物部门应当规范对非参观游览区长城点段的管理，在其周边道路设置明显的警示标志。 -/
def norm_d89de885c8e2_31 : Norm := ⟨"有关区文物部门", "规范对非参观游览区长城点段的管理，在其周边道路设置明显的警示标志", .require⟩
theorem cases_d89de885c8e2_31 : Cases norm_d89de885c8e2_31 .aligned .opposed := obligation _ _

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
-/
/- 原文节选　第四条　市人民政府应当加强对院前医疗急救服务工作的领导，对全市院前医疗急救机构实施统一规划布局、统一指挥调度、统一服务规范、统一监督管理。 -/
def norm_07bdbb0617bb_4 : Norm := ⟨"市人民政府", "加强对院前医疗急救服务工作的领导，对全市院前医疗急救机构实施统一规划布局、统一指挥调度、统一服务规范、统一监督管理", .require⟩
theorem cases_07bdbb0617bb_4 : Cases norm_07bdbb0617bb_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　院前医疗急救机构应当按照国家和本市规定的执业范围、服务规范和收费标准，持续提供院前医疗急救服务。 -/
def norm_07bdbb0617bb_7 : Norm := ⟨"院前医疗急救机构", "按照国家和本市规定的执业范围、服务规范和收费标准，持续提供院前医疗急救服务", .require⟩
theorem cases_07bdbb0617bb_7 : Cases norm_07bdbb0617bb_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　单位和个人应当尊重、配合院前医疗急救机构开展院前医疗急救服务，自觉维护院前医疗急救服务秩序。 -/
def norm_07bdbb0617bb_8 : Norm := ⟨"单位和个人", "尊重、配合院前医疗急救机构开展院前医疗急救服务，自觉维护院前医疗急救服务秩序", .require⟩
theorem cases_07bdbb0617bb_8 : Cases norm_07bdbb0617bb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市卫生健康部门和市规划自然资源部门应当根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况和院内医疗急救机构分布情况、接诊能力等因素，编制本市院前医疗急救机构设置规划，统筹院前医疗急救机构及其急救工作站的布局，并向社会公布。 -/
def norm_07bdbb0617bb_12 : Norm := ⟨"市卫生健康部门和市规划自然资源部门", "根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况和院内医疗急救机构分布情况、接诊能力等因素，编制本市院前医疗急救机构设置规划，统筹院前医疗急救机构及其急救工作站的布局，并向社会公布", .require⟩
theorem cases_07bdbb0617bb_12 : Cases norm_07bdbb0617bb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　调度机构应当与110、119、122等城市公共服务平台建立联动机制，共同做好突发事件和其他公共安全应急处置工作。 -/
def norm_07bdbb0617bb_17 : Norm := ⟨"调度机构", "与110、119、122等城市公共服务平台建立联动机制，共同做好突发事件和其他公共安全应急处置工作", .require⟩
theorem cases_07bdbb0617bb_17 : Cases norm_07bdbb0617bb_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　调度机构应当根据人口规模、急救呼叫业务量，设置相应数量的专线电话线路，保证急救呼叫电话畅通，并配置专门的调度人员二十四小时接听急救呼叫电话。 -/
def norm_07bdbb0617bb_20 : Norm := ⟨"调度机构", "根据人口规模、急救呼叫业务量，设置相应数量的专线电话线路，保证急救呼叫电话畅通，并配置专门的调度人员二十四小时接听急救呼叫电话", .require⟩
theorem cases_07bdbb0617bb_20 : Cases norm_07bdbb0617bb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　院前医疗急救机构应当根据患者情况，遵循就近、就急、满足专业需要、兼顾患者及其家属意愿的原则，将患者及时转运至具有相应急诊抢救能力的院内医疗急救机构。 -/
def norm_07bdbb0617bb_22 : Norm := ⟨"院前医疗急救机构", "根据患者情况，遵循就近、就急、满足专业需要、兼顾患者及其家属意愿的原则，将患者及时转运至具有相应急诊抢救能力的院内医疗急救机构", .require⟩
theorem cases_07bdbb0617bb_22 : Cases norm_07bdbb0617bb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　院前医疗急救机构不得擅自停业、中断提供院前医疗急救服务。 -/
def norm_07bdbb0617bb_25 : Norm := ⟨"院前医疗急救机构", "擅自停业、中断提供院前医疗急救服务", .forbid⟩
theorem cases_07bdbb0617bb_25 : Cases norm_07bdbb0617bb_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　市卫生健康部门应当会同市公安机关交通管理部门，根据区域人口状况、交通状况和院前、院内医疗急救机构分布情况，合理确定院前救护车配备数量，报市人民政府批准。 -/
def norm_07bdbb0617bb_27 : Norm := ⟨"市卫生健康部门", "会同市公安机关交通管理部门，根据区域人口状况、交通状况和院前、院内医疗急救机构分布情况，合理确定院前救护车配备数量，报市人民政府批准", .require⟩
theorem cases_07bdbb0617bb_27 : Cases norm_07bdbb0617bb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　院前医疗急救机构应当按照规定对院前救护车进行清洁和消毒，保证公共卫生安全。 -/
def norm_07bdbb0617bb_31 : Norm := ⟨"院前医疗急救机构", "按照规定对院前救护车进行清洁和消毒，保证公共卫生安全", .require⟩
theorem cases_07bdbb0617bb_31 : Cases norm_07bdbb0617bb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市医保部门应当会同相关部门，根据院前医疗急救服务成本和居民收入水平等因素确定院前医疗急救服务收费项目和标准，根据经济社会发展水平适时调整，并向社会公布。 -/
def norm_07bdbb0617bb_34 : Norm := ⟨"市医保部门", "会同相关部门，根据院前医疗急救服务成本和居民收入水平等因素确定院前医疗急救服务收费项目和标准，根据经济社会发展水平适时调整，并向社会公布", .require⟩
theorem cases_07bdbb0617bb_34 : Cases norm_07bdbb0617bb_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市卫生健康部门应当根据医疗急救规范和社会急救能力建设要求，编制统一的社会医疗急救培训大纲和教学、考核标准，并向社会公布。 -/
def norm_07bdbb0617bb_43 : Norm := ⟨"市卫生健康部门", "根据医疗急救规范和社会急救能力建设要求，编制统一的社会医疗急救培训大纲和教学、考核标准，并向社会公布", .require⟩
theorem cases_07bdbb0617bb_43 : Cases norm_07bdbb0617bb_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当根据社会医疗急救需要，制定自动体外除颤器等医疗急救设备设施配置规划，并组织实施。 -/
def norm_07bdbb0617bb_49 : Norm := ⟨"市人民政府", "根据社会医疗急救需要，制定自动体外除颤器等医疗急救设备设施配置规划，并组织实施", .require⟩
theorem cases_07bdbb0617bb_49 : Cases norm_07bdbb0617bb_49 .aligned .opposed := obligation _ _

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
-/
/- 原文节选　第十六条　用人单位应当保障协商代表履行职责所必需的工作条件和工作时间。 -/
def norm_6c4a53bd9021_16 : Norm := ⟨"用人单位", "保障协商代表履行职责所必需的工作条件和工作时间", .require⟩
theorem cases_6c4a53bd9021_16 : Cases norm_6c4a53bd9021_16 .aligned .opposed := obligation _ _

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
-/
/- 原文节选　第十条　电子商务平台经营者应当按照消费者权益保护、电子商务等法律法规的规定，对申请进入平台销售非机动车的销售经营主体身份进行核验和登记，明确销售者在平台进入和退出、商品和服务质量安全保障、消费者权益保护等方面的权利和义务。 -/
def norm_3b6d4c5db074_10 : Norm := ⟨"电子商务平台经营者", "按照消费者权益保护、电子商务等法律法规的规定，对申请进入平台销售非机动车的销售经营主体身份进行核验和登记，明确销售者在平台进入和退出、商品和服务质量安全保障、消费者权益保护等方面的权利和义务", .require⟩
theorem cases_3b6d4c5db074_10 : Cases norm_3b6d4c5db074_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公安机关交通管理部门应当完善车辆登记信息系统，推进电动自行车行驶证电子化以及数字电子识别等信息技术的应用。 -/
def norm_3b6d4c5db074_19 : Norm := ⟨"公安机关交通管理部门", "完善车辆登记信息系统，推进电动自行车行驶证电子化以及数字电子识别等信息技术的应用", .require⟩
theorem cases_3b6d4c5db074_19 : Cases norm_3b6d4c5db074_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市公安机关交通管理部门应当采取增设登记办理点、简化办理程序、推行带牌销售、网上办理等方式，为市民办理登记提供便利。 -/
def norm_3b6d4c5db074_20 : Norm := ⟨"市公安机关交通管理部门", "采取增设登记办理点、简化办理程序、推行带牌销售、网上办理等方式，为市民办理登记提供便利", .require⟩
theorem cases_3b6d4c5db074_20 : Cases norm_3b6d4c5db074_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市交通部门应当会同规划和自然资源部门组织编制非机动车停车设施专项规划，并依法纳入控制性详细规划。 -/
def norm_3b6d4c5db074_29 : Norm := ⟨"市交通部门", "会同规划和自然资源部门组织编制非机动车停车设施专项规划，并依法纳入控制性详细规划", .require⟩
theorem cases_3b6d4c5db074_29 : Cases norm_3b6d4c5db074_29 .aligned .opposed := obligation _ _

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
-/
/- 原文节选　第四十五条　学校和其他教育机构应当按照教育主管部门的有关规定，将非物质文化遗产纳入相关教育教学活动。 -/
def norm_b5d83e6244aa_45 : Norm := ⟨"学校和其他教育机构", "按照教育主管部门的有关规定，将非物质文化遗产纳入相关教育教学活动", .require⟩
theorem cases_b5d83e6244aa_45 : Cases norm_b5d83e6244aa_45 .aligned .opposed := obligation _ _

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
-/
/- 原文节选　第十五条　开发区的企业应当设立完整的会计账簿，并依照规定向开发区有关部门报送会计报表和企业年检报告，接受财政、税务和工商行政管理等部门的监督。 -/
def norm_a4db9d566f2a_15 : Norm := ⟨"开发区的企业", "设立完整的会计账簿，并依照规定向开发区有关部门报送会计报表和企业年检报告，接受财政、税务和工商行政管理等部门的监督", .require⟩
theorem cases_a4db9d566f2a_15 : Cases norm_a4db9d566f2a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　开发区的企业应当依照国家和本市环境保护和劳动保护的规定，采取切实有效措施，防止环境污染，改善劳动条件，保证劳动者在安全、卫生的条件下工作。 -/
def norm_a4db9d566f2a_16 : Norm := ⟨"开发区的企业", "依照国家和本市环境保护和劳动保护的规定，采取切实有效措施，防止环境污染，改善劳动条件，保证劳动者在安全、卫生的条件下工作", .require⟩
theorem cases_a4db9d566f2a_16 : Cases norm_a4db9d566f2a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　开发区的用人单位和劳动者应当依照法律、法规和本市的有关规定参加社会保险。 -/
def norm_a4db9d566f2a_17 : Norm := ⟨"开发区的用人单位和劳动者", "依照法律、法规和本市的有关规定参加社会保险", .require⟩
theorem cases_a4db9d566f2a_17 : Cases norm_a4db9d566f2a_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
