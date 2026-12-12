import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
-/
/- 原文节选　第五条　市人民政府应当加强对停车场规划、建设和管理的统一领导，建立综合协调机制，统筹解决停车场规划、建设和管理中的重大问题。 -/
def norm_a13915b9f595_5 : Norm := ⟨"市人民政府", "加强对停车场规划、建设和管理的统一领导，建立综合协调机制，统筹解决停车场规划、建设和管理中的重大问题", .require⟩
theorem cases_a13915b9f595_5 : Cases norm_a13915b9f595_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市建设主管部门应当根据国土空间总体规划和机动车停放需求，编制停车场专项规划，报市人民政府批准后实施。 -/
def norm_a13915b9f595_8 : Norm := ⟨"市建设主管部门", "根据国土空间总体规划和机动车停放需求，编制停车场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_a13915b9f595_8 : Cases norm_a13915b9f595_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市建设主管部门应当根据停车场专项规划，组织编制停车场的年度建设计划。 -/
def norm_a13915b9f595_10 : Norm := ⟨"市建设主管部门", "根据停车场专项规划，组织编制停车场的年度建设计划", .require⟩
theorem cases_a13915b9f595_10 : Cases norm_a13915b9f595_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当按照停车场配建标准和设计规范建设停车场，配建照明、通讯、排水、通风、消防和安全防护等设施，并按照标准设置残疾人专用停车泊位。 -/
def norm_a13915b9f595_11 : Norm := ⟨"建设单位", "按照停车场配建标准和设计规范建设停车场，配建照明、通讯、排水、通风、消防和安全防护等设施，并按照标准设置残疾人专用停车泊位", .require⟩
theorem cases_a13915b9f595_11 : Cases norm_a13915b9f595_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关交通管理部门应当在道路停车泊位投入使用十日前，将施划地点、停车时段、停车种类以及其他规定事项向社会公告，并在该路段以显著标志公示。 -/
def norm_a13915b9f595_27 : Norm := ⟨"公安机关交通管理部门", "在道路停车泊位投入使用十日前，将施划地点、停车时段、停车种类以及其他规定事项向社会公告，并在该路段以显著标志公示", .require⟩
theorem cases_a13915b9f595_27 : Cases norm_a13915b9f595_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得在道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放。 -/
def norm_a13915b9f595_34 : Norm := ⟨"任何单位和个人", "在道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放", .forbid⟩
theorem cases_a13915b9f595_34 : Cases norm_a13915b9f595_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　市建设主管部门应当建设全市停车场信息综合管理服务平台，整合停车场数据信息，实时公布向公众提供服务的停车场分布、泊位数量、使用状况等信息，提供信息查询、车位预约、停车引导、电子支付等服务。 -/
def norm_a13915b9f595_36 : Norm := ⟨"市建设主管部门", "建设全市停车场信息综合管理服务平台，整合停车场数据信息，实时公布向公众提供服务的停车场分布、泊位数量、使用状况等信息，提供信息查询、车位预约、停车引导、电子支付等服务", .require⟩
theorem cases_a13915b9f595_36 : Cases norm_a13915b9f595_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　建设主管部门应当会同发展和改革、规划和自然资源、市场监督管理、公安机关交通管理、城市管理等部门建立停车信息互通共享机制，定期通报停车场规划、建设、使用、管理等信息。 -/
def norm_a13915b9f595_38 : Norm := ⟨"建设主管部门", "会同发展和改革、规划和自然资源、市场监督管理、公安机关交通管理、城市管理等部门建立停车信息互通共享机制，定期通报停车场规划、建设、使用、管理等信息", .require⟩
theorem cases_a13915b9f595_38 : Cases norm_a13915b9f595_38 .aligned .opposed := obligation _ _

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
-/
/- 原文节选　第十条　档案管理人员应当掌握档案安全保护知识，认真履行职责，依法做好档案安全保护工作。 -/
def norm_9ee2f44c6a15_10 : Norm := ⟨"档案管理人员", "掌握档案安全保护知识，认真履行职责，依法做好档案安全保护工作", .require⟩
theorem cases_9ee2f44c6a15_10 : Cases norm_9ee2f44c6a15_10 .aligned .opposed := obligation _ _

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
-/
/- 原文节选　第七条　各级人民政府应当建立地方林业发展基金制度。 -/
def norm_08b28a7c83e7_7 : Norm := ⟨"各级人民政府", "建立地方林业发展基金制度", .require⟩
theorem cases_08b28a7c83e7_7 : Cases norm_08b28a7c83e7_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当制定植树造林规划。 -/
def norm_08b28a7c83e7_9 : Norm := ⟨"各级人民政府", "制定植树造林规划", .require⟩
theorem cases_08b28a7c83e7_9 : Cases norm_08b28a7c83e7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当组织各行各业和城乡居民完成植树造林规划确定的任务。 -/
def norm_08b28a7c83e7_10 : Norm := ⟨"各级人民政府", "组织各行各业和城乡居民完成植树造林规划确定的任务", .require⟩
theorem cases_08b28a7c83e7_10 : Cases norm_08b28a7c83e7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当组织有关部门建立护林组织，负责护林工作。 -/
def norm_08b28a7c83e7_13 : Norm := ⟨"各级人民政府", "组织有关部门建立护林组织，负责护林工作", .require⟩
theorem cases_08b28a7c83e7_13 : Cases norm_08b28a7c83e7_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当保护林区内野生动植物。 -/
def norm_08b28a7c83e7_22 : Norm := ⟨"各级人民政府", "保护林区内野生动植物", .require⟩
theorem cases_08b28a7c83e7_22 : Cases norm_08b28a7c83e7_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　使用林地单位必须按照批准的数量、范围和用途使用林地。 -/
def norm_08b28a7c83e7_30 : Norm := ⟨"使用林地单位", "按照批准的数量、范围和用途使用林地", .require⟩
theorem cases_08b28a7c83e7_30 : Cases norm_08b28a7c83e7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级林业行政主管部门应当组织森林资源清查，健全资源档案。 -/
def norm_08b28a7c83e7_34 : Norm := ⟨"各级林业行政主管部门", "组织森林资源清查，健全资源档案", .require⟩
theorem cases_08b28a7c83e7_34 : Cases norm_08b28a7c83e7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　采伐林木的单位必须遵守森林采伐有关规定。 -/
def norm_08b28a7c83e7_37 : Norm := ⟨"采伐林木的单位", "遵守森林采伐有关规定", .require⟩
theorem cases_08b28a7c83e7_37 : Cases norm_08b28a7c83e7_37 .aligned .opposed := obligation _ _

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
-/
/- 原文节选　第二十条　任何组织和个人不得侵占、损毁或者擅自移动气象灾害防御设施。 -/
def norm_496f77c7568f_20 : Norm := ⟨"任何组织和个人", "侵占、损毁或者擅自移动气象灾害防御设施", .forbid⟩
theorem cases_496f77c7568f_20 : Cases norm_496f77c7568f_20 .opposed .aligned := prohibition _ _

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
-/
/- 原文节选　第十一条　水行政主管部门应当根据水体用途划分水功能区，报同级人民政府批准，并报上一级水行政主管部门备案。 -/
def norm_16ca5008cc00_11 : Norm := ⟨"水行政主管部门", "根据水体用途划分水功能区，报同级人民政府批准，并报上一级水行政主管部门备案", .require⟩
theorem cases_16ca5008cc00_11 : Cases norm_16ca5008cc00_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水行政主管部门应当加强对疏干降水施工的监督。 -/
def norm_16ca5008cc00_18 : Norm := ⟨"水行政主管部门", "加强对疏干降水施工的监督", .require⟩
theorem cases_16ca5008cc00_18 : Cases norm_16ca5008cc00_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市水行政主管部门应当根据水中长期供求计划、下一年度水源供需预测、节约用水规划，确定全市下一年度的取水控制总量，并下达各地区年度取水计划。 -/
def norm_16ca5008cc00_19 : Norm := ⟨"市水行政主管部门", "根据水中长期供求计划、下一年度水源供需预测、节约用水规划，确定全市下一年度的取水控制总量，并下达各地区年度取水计划", .require⟩
theorem cases_16ca5008cc00_19 : Cases norm_16ca5008cc00_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　水行政主管部门应当定期对本行政区域内水资源开发利用和保护规划、节约用水规划等执行情况进行检查和监督。 -/
def norm_16ca5008cc00_30 : Norm := ⟨"水行政主管部门", "定期对本行政区域内水资源开发利用和保护规划、节约用水规划等执行情况进行检查和监督", .require⟩
theorem cases_16ca5008cc00_30 : Cases norm_16ca5008cc00_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　水行政主管部门应当在水资源调查基础上，对本地区水资源进行可持续发展影响评价，并发布水资源公报。 -/
def norm_16ca5008cc00_32 : Norm := ⟨"水行政主管部门", "在水资源调查基础上，对本地区水资源进行可持续发展影响评价，并发布水资源公报", .require⟩
theorem cases_16ca5008cc00_32 : Cases norm_16ca5008cc00_32 .aligned .opposed := obligation _ _

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
-/
/- 原文节选　第六条　各级人民政府应当将永久基本农田保护工作纳入国民经济和社会发展计划，作为政府领导任期目标责任制的重要内容，由上一级人民政府监督实施。 -/
def norm_ed6aa9107147_6 : Norm := ⟨"各级人民政府", "将永久基本农田保护工作纳入国民经济和社会发展计划，作为政府领导任期目标责任制的重要内容，由上一级人民政府监督实施", .require⟩
theorem cases_ed6aa9107147_6 : Cases norm_ed6aa9107147_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　利用永久基本农田从事农业生产的单位和个人应当保持和培肥地力。 -/
def norm_ed6aa9107147_21 : Norm := ⟨"利用永久基本农田从事农业生产的单位和个人", "保持和培肥地力", .require⟩
theorem cases_ed6aa9107147_21 : Cases norm_ed6aa9107147_21 .aligned .opposed := obligation _ _

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
-/
/- 原文节选　第八条　建设主管部门应当会同规划和自然资源、交通运输、水务、林业和园林等主管部门编制海绵城市中长期发展规划、专项规划、年度建设计划，按照规定程序经批准后实施。 -/
def norm_8538a111b5d9_8 : Norm := ⟨"建设主管部门", "会同规划和自然资源、交通运输、水务、林业和园林等主管部门编制海绵城市中长期发展规划、专项规划、年度建设计划，按照规定程序经批准后实施", .require⟩
theorem cases_8538a111b5d9_8 : Cases norm_8538a111b5d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当在设计、施工、监理等招标文件及合同中载明海绵城市建设工程的具体内容、技术标准，并组织设计、施工、监理等参与方予以落实。 -/
def norm_8538a111b5d9_13 : Norm := ⟨"建设单位", "在设计、施工、监理等招标文件及合同中载明海绵城市建设工程的具体内容、技术标准，并组织设计、施工、监理等参与方予以落实", .require⟩
theorem cases_8538a111b5d9_13 : Cases norm_8538a111b5d9_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得非法侵占、损毁海绵城市设施。 -/
def norm_8538a111b5d9_20 : Norm := ⟨"任何单位和个人", "非法侵占、损毁海绵城市设施", .forbid⟩
theorem cases_8538a111b5d9_20 : Cases norm_8538a111b5d9_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　市人民政府应当建立海绵城市建设管理信息共享制度，实现信息共享。 -/
def norm_8538a111b5d9_24 : Norm := ⟨"市人民政府", "建立海绵城市建设管理信息共享制度，实现信息共享", .require⟩
theorem cases_8538a111b5d9_24 : Cases norm_8538a111b5d9_24 .aligned .opposed := obligation _ _

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
-/
/- 原文节选　第七条　燃气主管部门应当建立健全燃气安全监督管理制度，加强对燃气法律、法规和燃气安全使用知识的宣传与普及，增强社会公众燃气安全意识，提高燃气安全使用技能。 -/
def norm_efdbfeede6b7_7 : Norm := ⟨"燃气主管部门", "建立健全燃气安全监督管理制度，加强对燃气法律、法规和燃气安全使用知识的宣传与普及，增强社会公众燃气安全意识，提高燃气安全使用技能", .require⟩
theorem cases_efdbfeede6b7_7 : Cases norm_efdbfeede6b7_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市燃气主管部门应当会同市规划和自然资源主管部门，按照城市总体规划组织编制燃气专项规划，报市人民政府批准后组织实施。 -/
def norm_efdbfeede6b7_8 : Norm := ⟨"市燃气主管部门", "会同市规划和自然资源主管部门，按照城市总体规划组织编制燃气专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_efdbfeede6b7_8 : Cases norm_efdbfeede6b7_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　管道燃气经营企业应当与燃气用户签订供用气合同。 -/
def norm_efdbfeede6b7_27 : Norm := ⟨"管道燃气经营企业", "与燃气用户签订供用气合同", .require⟩
theorem cases_efdbfeede6b7_27 : Cases norm_efdbfeede6b7_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气经营企业应当设置并向社会公布服务电话和抢险抢修电话，设专人二十四小时值班。 -/
def norm_efdbfeede6b7_32 : Norm := ⟨"燃气经营企业", "设置并向社会公布服务电话和抢险抢修电话，设专人二十四小时值班", .require⟩
theorem cases_efdbfeede6b7_32 : Cases norm_efdbfeede6b7_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营企业应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、防冻、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_efdbfeede6b7_36 : Norm := ⟨"燃气经营企业", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、防冻、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_efdbfeede6b7_36 : Cases norm_efdbfeede6b7_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　燃气主管部门应当会同有关部门制定燃气安全事故应急预案，建立健全燃气安全事故应急救援体系。 -/
def norm_efdbfeede6b7_53 : Norm := ⟨"燃气主管部门", "会同有关部门制定燃气安全事故应急预案，建立健全燃气安全事故应急救援体系", .require⟩
theorem cases_efdbfeede6b7_53 : Cases norm_efdbfeede6b7_53 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　燃气主管部门应当建立健全燃气经营服务、质量、安全监督管理制度，并对燃气经营企业的经营活动进行监督检查，将监督检查结果向社会公布。 -/
def norm_efdbfeede6b7_60 : Norm := ⟨"燃气主管部门", "建立健全燃气经营服务、质量、安全监督管理制度，并对燃气经营企业的经营活动进行监督检查，将监督检查结果向社会公布", .require⟩
theorem cases_efdbfeede6b7_60 : Cases norm_efdbfeede6b7_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　燃气主管部门应当制定燃气安全年度检查计划并按照规定组织实施。 -/
def norm_efdbfeede6b7_61 : Norm := ⟨"燃气主管部门", "制定燃气安全年度检查计划并按照规定组织实施", .require⟩
theorem cases_efdbfeede6b7_61 : Cases norm_efdbfeede6b7_61 .aligned .opposed := obligation _ _

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
-/
/- 原文节选　第九条　市城市管理主管部门应当依托生活垃圾处理相关设施、场所建立生活垃圾源头减量和分类宣传教育基地，并向社会公众开放，采取多种形式宣传生活垃圾源头减量和分类的知识及政策措施，培育公众生活垃圾分类的文明意识和养成生活垃圾分类的文明习惯。 -/
def norm_37a5d2476fb6_9 : Norm := ⟨"市城市管理主管部门", "依托生活垃圾处理相关设施、场所建立生活垃圾源头减量和分类宣传教育基地，并向社会公众开放，采取多种形式宣传生活垃圾源头减量和分类的知识及政策措施，培育公众生活垃圾分类的文明意识和养成生活垃圾分类的文明习惯", .require⟩
theorem cases_37a5d2476fb6_9 : Cases norm_37a5d2476fb6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　单位和个人应当遵守生活垃圾源头减量和分类的规定，减少生活垃圾产生，分类投放生活垃圾，承担生活垃圾产生者的责任。 -/
def norm_37a5d2476fb6_10 : Norm := ⟨"单位和个人", "遵守生活垃圾源头减量和分类的规定，减少生活垃圾产生，分类投放生活垃圾，承担生活垃圾产生者的责任", .require⟩
theorem cases_37a5d2476fb6_10 : Cases norm_37a5d2476fb6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县（市）区人民政府应当结合经济社会发展实际情况和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处置分类管理模式，按照有关标准科学合理地规划、建设和配置相关设施设备，推进农村生活垃圾就地分类减量和资源回收利用。 -/
def norm_37a5d2476fb6_11 : Norm := ⟨"县（市）区人民政府", "结合经济社会发展实际情况和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处置分类管理模式，按照有关标准科学合理地规划、建设和配置相关设施设备，推进农村生活垃圾就地分类减量和资源回收利用", .require⟩
theorem cases_37a5d2476fb6_11 : Cases norm_37a5d2476fb6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市城市管理主管部门应当组织编制可回收物回收网点布局规划，编制可回收物目录，合理布局可回收物分拣中心以及流动回收点，实现生活垃圾分类体系与再生资源回收体系在规划、建设、运营等方面的融合。 -/
def norm_37a5d2476fb6_15 : Norm := ⟨"市城市管理主管部门", "组织编制可回收物回收网点布局规划，编制可回收物目录，合理布局可回收物分拣中心以及流动回收点，实现生活垃圾分类体系与再生资源回收体系在规划、建设、运营等方面的融合", .require⟩
theorem cases_37a5d2476fb6_15 : Cases norm_37a5d2476fb6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城市管理主管部门应当制定本市生活垃圾分类标准及规范，明确生活垃圾分类的标识、投放规则等内容，并向社会公布。 -/
def norm_37a5d2476fb6_21 : Norm := ⟨"市城市管理主管部门", "制定本市生活垃圾分类标准及规范，明确生活垃圾分类的标识、投放规则等内容，并向社会公布", .require⟩
theorem cases_37a5d2476fb6_21 : Cases norm_37a5d2476fb6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县（市）区城市管理主管部门应当建设有害垃圾集中点临时存放有害垃圾。 -/
def norm_37a5d2476fb6_27 : Norm := ⟨"县（市）区城市管理主管部门", "建设有害垃圾集中点临时存放有害垃圾", .require⟩
theorem cases_37a5d2476fb6_27 : Cases norm_37a5d2476fb6_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市城市管理主管部门应当对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估。 -/
def norm_37a5d2476fb6_45 : Norm := ⟨"市城市管理主管部门", "对生活垃圾的组成、性质、产量等进行常规性调查，并对生活垃圾分类情况进行定期评估", .require⟩
theorem cases_37a5d2476fb6_45 : Cases norm_37a5d2476fb6_45 .aligned .opposed := obligation _ _

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
-/
/- 原文节选　第八条　电梯相关行业协会应当加强行业自律，推进行业诚信体系建设，开展行业信息分析研究，组织教育培训和咨询，参与相关标准制定，按照行业标准、行规、行约等实施行业惩戒措施，提高行业服务水平和电梯安全管理水平。 -/
def norm_e17ad2032e30_8 : Norm := ⟨"电梯相关行业协会", "加强行业自律，推进行业诚信体系建设，开展行业信息分析研究，组织教育培训和咨询，参与相关标准制定，按照行业标准、行规、行约等实施行业惩戒措施，提高行业服务水平和电梯安全管理水平", .require⟩
theorem cases_e17ad2032e30_8 : Cases norm_e17ad2032e30_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　电梯生产单位应当依法取得特种设备生产许可，按照国家相关标准和安全技术规范开展生产活动，对生产的电梯质量负责。 -/
def norm_e17ad2032e30_9 : Norm := ⟨"电梯生产单位", "依法取得特种设备生产许可，按照国家相关标准和安全技术规范开展生产活动，对生产的电梯质量负责", .require⟩
theorem cases_e17ad2032e30_9 : Cases norm_e17ad2032e30_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　电梯制造单位应当在公众聚集场所和住宅小区新装乘客电梯中配备具有运行参数采集和网络远程传输功能的监测装置，并向电梯使用管理单位免费开放电梯运行故障监测信号接口，以方便对电梯进行故障监测分析和应急救援。 -/
def norm_e17ad2032e30_11 : Norm := ⟨"电梯制造单位", "在公众聚集场所和住宅小区新装乘客电梯中配备具有运行参数采集和网络远程传输功能的监测装置，并向电梯使用管理单位免费开放电梯运行故障监测信号接口，以方便对电梯进行故障监测分析和应急救援", .require⟩
theorem cases_e17ad2032e30_11 : Cases norm_e17ad2032e30_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电梯使用管理单位应当履行电梯安全管理责任。 -/
def norm_e17ad2032e30_18 : Norm := ⟨"电梯使用管理单位", "履行电梯安全管理责任", .require⟩
theorem cases_e17ad2032e30_18 : Cases norm_e17ad2032e30_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　电梯使用管理单位应当在电梯安全检验合格有效期届满前一个月，向检验、检测机构申请定期检验。 -/
def norm_e17ad2032e30_23 : Norm := ⟨"电梯使用管理单位", "在电梯安全检验合格有效期届满前一个月，向检验、检测机构申请定期检验", .require⟩
theorem cases_e17ad2032e30_23 : Cases norm_e17ad2032e30_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　特种设备监管部门应当制定电梯安全监督检查计划，并报同级人民政府及上级特种设备监管部门备案。 -/
def norm_e17ad2032e30_37 : Norm := ⟨"特种设备监管部门", "制定电梯安全监督检查计划，并报同级人民政府及上级特种设备监管部门备案", .require⟩
theorem cases_e17ad2032e30_37 : Cases norm_e17ad2032e30_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市特种设备监管部门应当建立电梯综合监管平台，运用信息化手段加强电梯安全监管。 -/
def norm_e17ad2032e30_40 : Norm := ⟨"市特种设备监管部门", "建立电梯综合监管平台，运用信息化手段加强电梯安全监管", .require⟩
theorem cases_e17ad2032e30_40 : Cases norm_e17ad2032e30_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市特种设备监管部门应当建立电梯维护保养单位监督管理与信用评价制度，将有关信息纳入企业信用监管平台，并向社会公布。 -/
def norm_e17ad2032e30_41 : Norm := ⟨"市特种设备监管部门", "建立电梯维护保养单位监督管理与信用评价制度，将有关信息纳入企业信用监管平台，并向社会公布", .require⟩
theorem cases_e17ad2032e30_41 : Cases norm_e17ad2032e30_41 .aligned .opposed := obligation _ _

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
-/
/- 原文节选　第十条　市市场监督管理（知识产权）部门应当鼓励和支持知识产权快速协同保护机构发挥专业技术支撑作用，开展专利快速预审、快速确权、快速维权、知识产权协同保护以及专利导航等工作。 -/
def norm_1aab154be14b_10 : Norm := ⟨"市市场监督管理（知识产权）部门", "鼓励和支持知识产权快速协同保护机构发挥专业技术支撑作用，开展专利快速预审、快速确权、快速维权、知识产权协同保护以及专利导航等工作", .require⟩
theorem cases_1aab154be14b_10 : Cases norm_1aab154be14b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　知识产权管理部门和有关部门应当建立知识产权执法协作机制，加强对知识产权侵权集中领域和易发风险区域的联合监督检查，及时发现、查处重复侵权、恶意侵权、群体侵权等知识产权违法行为。 -/
def norm_1aab154be14b_11 : Norm := ⟨"知识产权管理部门和有关部门", "建立知识产权执法协作机制，加强对知识产权侵权集中领域和易发风险区域的联合监督检查，及时发现、查处重复侵权、恶意侵权、群体侵权等知识产权违法行为", .require⟩
theorem cases_1aab154be14b_11 : Cases norm_1aab154be14b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市场监督管理（知识产权）部门应当加强商标管理，规范注册商标使用行为，对侵犯注册商标专用权、恶意申请商标注册、违法从事商标代理业务等行为依法予以查处。 -/
def norm_1aab154be14b_12 : Norm := ⟨"市场监督管理（知识产权）部门", "加强商标管理，规范注册商标使用行为，对侵犯注册商标专用权、恶意申请商标注册、违法从事商标代理业务等行为依法予以查处", .require⟩
theorem cases_1aab154be14b_12 : Cases norm_1aab154be14b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　知识产权管理部门应当建立健全知识产权纠纷多元化解决机制，推动调解、行政裁决、仲裁以及诉讼等纠纷解决途径有效衔接，保护当事人合法权益，维护公平竞争的市场秩序。 -/
def norm_1aab154be14b_13 : Norm := ⟨"知识产权管理部门", "建立健全知识产权纠纷多元化解决机制，推动调解、行政裁决、仲裁以及诉讼等纠纷解决途径有效衔接，保护当事人合法权益，维护公平竞争的市场秩序", .require⟩
theorem cases_1aab154be14b_13 : Cases norm_1aab154be14b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　知识产权管理部门应当按照国家有关规定，开展知识产权侵权纠纷行政裁决。 -/
def norm_1aab154be14b_15 : Norm := ⟨"知识产权管理部门", "按照国家有关规定，开展知识产权侵权纠纷行政裁决", .require⟩
theorem cases_1aab154be14b_15 : Cases norm_1aab154be14b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　知识产权管理部门应当与人民法院、人民检察院、公安机关建立健全知识产权行政保护和司法保护衔接机制，完善案件移送、信息通报等制度。 -/
def norm_1aab154be14b_17 : Norm := ⟨"知识产权管理部门", "与人民法院、人民检察院、公安机关建立健全知识产权行政保护和司法保护衔接机制，完善案件移送、信息通报等制度", .require⟩
theorem cases_1aab154be14b_17 : Cases norm_1aab154be14b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　知识产权管理部门应当建立健全知识产权投诉、举报处理机制，公开投诉、举报的方式和渠道，依法及时处理投诉、举报。 -/
def norm_1aab154be14b_19 : Norm := ⟨"知识产权管理部门", "建立健全知识产权投诉、举报处理机制，公开投诉、举报的方式和渠道，依法及时处理投诉、举报", .require⟩
theorem cases_1aab154be14b_19 : Cases norm_1aab154be14b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　知识产权管理部门和有关部门应当加强对知识产权发展现状、趋势和竞争态势的监测、研究，为有关产业和企业及时提供预警和引导服务。 -/
def norm_1aab154be14b_20 : Norm := ⟨"知识产权管理部门和有关部门", "加强对知识产权发展现状、趋势和竞争态势的监测、研究，为有关产业和企业及时提供预警和引导服务", .require⟩
theorem cases_1aab154be14b_20 : Cases norm_1aab154be14b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　知识产权管理部门应当会同有关部门加强重点产业和新兴产业海外知识产权风险防控能力建设，发布海外知识产权重点信息，及时提供海外知识产权风险防控与纠纷应对指导服务。 -/
def norm_1aab154be14b_21 : Norm := ⟨"知识产权管理部门", "会同有关部门加强重点产业和新兴产业海外知识产权风险防控能力建设，发布海外知识产权重点信息，及时提供海外知识产权风险防控与纠纷应对指导服务", .require⟩
theorem cases_1aab154be14b_21 : Cases norm_1aab154be14b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　知识产权管理部门和有关部门应当指导知识产权鉴定机构加强知识产权鉴定专业化、规范化建设，为知识产权保护提供专业技术支撑。 -/
def norm_1aab154be14b_22 : Norm := ⟨"知识产权管理部门和有关部门", "指导知识产权鉴定机构加强知识产权鉴定专业化、规范化建设，为知识产权保护提供专业技术支撑", .require⟩
theorem cases_1aab154be14b_22 : Cases norm_1aab154be14b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市市场监督管理（知识产权）部门应当通过宣传培训、规范引导、创新试点、案例警示等方式，推动经营主体建立健全商业秘密保护制度。 -/
def norm_1aab154be14b_23 : Norm := ⟨"市市场监督管理（知识产权）部门", "通过宣传培训、规范引导、创新试点、案例警示等方式，推动经营主体建立健全商业秘密保护制度", .require⟩
theorem cases_1aab154be14b_23 : Cases norm_1aab154be14b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　知识产权管理部门和有关部门应当推动知识产权保护智能化建设，探索利用大数据、人工智能、区块链等技术保护知识产权。 -/
def norm_1aab154be14b_24 : Norm := ⟨"知识产权管理部门和有关部门", "推动知识产权保护智能化建设，探索利用大数据、人工智能、区块链等技术保护知识产权", .require⟩
theorem cases_1aab154be14b_24 : Cases norm_1aab154be14b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当设立与本市发展水平相适应的知识产权发展专项资金，用于支持知识产权保护与促进相关活动。 -/
def norm_1aab154be14b_26 : Norm := ⟨"市人民政府", "设立与本市发展水平相适应的知识产权发展专项资金，用于支持知识产权保护与促进相关活动", .require⟩
theorem cases_1aab154be14b_26 : Cases norm_1aab154be14b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　知识产权管理部门应当会同有关部门依据本市重点产业集群发展需求开展专利导航服务，推动专利导航成果应用和共享，推进关键技术、原创性技术以及引领性技术的知识产权前瞻性布局，提升产业竞争力。 -/
def norm_1aab154be14b_27 : Norm := ⟨"知识产权管理部门", "会同有关部门依据本市重点产业集群发展需求开展专利导航服务，推动专利导航成果应用和共享，推进关键技术、原创性技术以及引领性技术的知识产权前瞻性布局，提升产业竞争力", .require⟩
theorem cases_1aab154be14b_27 : Cases norm_1aab154be14b_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　知识产权管理部门应当会同有关部门探索数据知识产权转化机制，推动数据知识产权的交易、许可、质押融资等多元化转化运用。 -/
def norm_1aab154be14b_34 : Norm := ⟨"知识产权管理部门", "会同有关部门探索数据知识产权转化机制，推动数据知识产权的交易、许可、质押融资等多元化转化运用", .require⟩
theorem cases_1aab154be14b_34 : Cases norm_1aab154be14b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　知识产权管理部门应当加强知识产权公共服务标准化建设，鼓励和支持知识产权权利人将具有自主知识产权的创新成果转化为技术标准，实现知识产权与技术标准的有效融合。 -/
def norm_1aab154be14b_35 : Norm := ⟨"知识产权管理部门", "加强知识产权公共服务标准化建设，鼓励和支持知识产权权利人将具有自主知识产权的创新成果转化为技术标准，实现知识产权与技术标准的有效融合", .require⟩
theorem cases_1aab154be14b_35 : Cases norm_1aab154be14b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市知识产权管理部门应当会同市人力资源和社会保障部门完善知识产权人才考核评价机制，将在知识产权保护与促进工作中的业绩成果作为相关专业技术职称评审和岗位聘用的重要条件。 -/
def norm_1aab154be14b_38 : Norm := ⟨"市知识产权管理部门", "会同市人力资源和社会保障部门完善知识产权人才考核评价机制，将在知识产权保护与促进工作中的业绩成果作为相关专业技术职称评审和岗位聘用的重要条件", .require⟩
theorem cases_1aab154be14b_38 : Cases norm_1aab154be14b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　知识产权管理部门应当完善标准化、智能化、便利化的知识产权公共服务体系，加强市级知识产权运营服务平台建设，为社会公众提供知识产权政策指引、检索查询、价值评估、风险分析、供需对接等公共服务。 -/
def norm_1aab154be14b_40 : Norm := ⟨"知识产权管理部门", "完善标准化、智能化、便利化的知识产权公共服务体系，加强市级知识产权运营服务平台建设，为社会公众提供知识产权政策指引、检索查询、价值评估、风险分析、供需对接等公共服务", .require⟩
theorem cases_1aab154be14b_40 : Cases norm_1aab154be14b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市知识产权管理部门应当会同有关部门建立健全知识产权维权援助制度，提供知识产权法律事务咨询、纠纷解决方案和调解等公共服务。 -/
def norm_1aab154be14b_41 : Norm := ⟨"市知识产权管理部门", "会同有关部门建立健全知识产权维权援助制度，提供知识产权法律事务咨询、纠纷解决方案和调解等公共服务", .require⟩
theorem cases_1aab154be14b_41 : Cases norm_1aab154be14b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　知识产权管理部门和有关部门应当加强对新技术、新产业、新业态、新模式等领域知识产权保护的研究，针对其发展特点与保护需求，及时提供指导和服务。 -/
def norm_1aab154be14b_42 : Norm := ⟨"知识产权管理部门和有关部门", "加强对新技术、新产业、新业态、新模式等领域知识产权保护的研究，针对其发展特点与保护需求，及时提供指导和服务", .require⟩
theorem cases_1aab154be14b_42 : Cases norm_1aab154be14b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　知识产权服务机构应当诚实守信，依法开展知识产权代理、运营、评估、咨询等服务活动，维护委托人的合法权益。 -/
def norm_1aab154be14b_44 : Norm := ⟨"知识产权服务机构", "诚实守信，依法开展知识产权代理、运营、评估、咨询等服务活动，维护委托人的合法权益", .require⟩
theorem cases_1aab154be14b_44 : Cases norm_1aab154be14b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　电子商务平台经营者应当建立知识产权保护规则，提供便捷、有效的投诉、举报渠道。 -/
def norm_1aab154be14b_46 : Norm := ⟨"电子商务平台经营者", "建立知识产权保护规则，提供便捷、有效的投诉、举报渠道", .require⟩
theorem cases_1aab154be14b_46 : Cases norm_1aab154be14b_46 .aligned .opposed := obligation _ _

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
-/
/- 原文节选　第二十一条　院前医疗急救机构应当在接收完整急救呼叫信息后，快速调度急救资源，立即发出调度指令。 -/
def norm_ce4d30c74586_21 : Norm := ⟨"院前医疗急救机构", "在接收完整急救呼叫信息后，快速调度急救资源，立即发出调度指令", .require⟩
theorem cases_ce4d30c74586_21 : Cases norm_ce4d30c74586_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　院前医疗急救人员应当在接到调度指令后三分钟内出车，并尽快到达急救现场，按照院前医疗急救操作规范实施急救措施。 -/
def norm_ce4d30c74586_22 : Norm := ⟨"院前医疗急救人员", "在接到调度指令后三分钟内出车，并尽快到达急救现场，按照院前医疗急救操作规范实施急救措施", .require⟩
theorem cases_ce4d30c74586_22 : Cases norm_ce4d30c74586_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　院前医疗急救人员应当与接诊医疗机构的接诊医师、护士交接患者病情、救治措施等信息，并按照规定填写病情交接单。 -/
def norm_ce4d30c74586_28 : Norm := ⟨"院前医疗急救人员", "与接诊医疗机构的接诊医师、护士交接患者病情、救治措施等信息，并按照规定填写病情交接单", .require⟩
theorem cases_ce4d30c74586_28 : Cases norm_ce4d30c74586_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市卫生健康主管部门应当建立社会公众急救培训管理体系，制定社会公众急救培训计划，统一培训内容和考核标准。 -/
def norm_ce4d30c74586_32 : Norm := ⟨"市卫生健康主管部门", "建立社会公众急救培训管理体系，制定社会公众急救培训计划，统一培训内容和考核标准", .require⟩
theorem cases_ce4d30c74586_32 : Cases norm_ce4d30c74586_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　电信运营企业应当保障“120”通讯网络畅通。 -/
def norm_ce4d30c74586_39 : Norm := ⟨"电信运营企业", "保障“120”通讯网络畅通", .require⟩
theorem cases_ce4d30c74586_39 : Cases norm_ce4d30c74586_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人力资源和社会保障主管部门应当会同财政、卫生健康等部门，完善院前医疗急救人员薪酬待遇等激励保障机制。 -/
def norm_ce4d30c74586_41 : Norm := ⟨"市人力资源和社会保障主管部门", "会同财政、卫生健康等部门，完善院前医疗急救人员薪酬待遇等激励保障机制", .require⟩
theorem cases_ce4d30c74586_41 : Cases norm_ce4d30c74586_41 .aligned .opposed := obligation _ _

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
-/
/- 原文节选　第二十条　新闻媒体和有关社会组织应当开展精神卫生的公益性宣传，普及精神卫生知识，引导公众关注心理健康，预防精神障碍的发生。 -/
def norm_8107e6000256_20 : Norm := ⟨"新闻媒体和有关社会组织", "开展精神卫生的公益性宣传，普及精神卫生知识，引导公众关注心理健康，预防精神障碍的发生", .require⟩
theorem cases_8107e6000256_20 : Cases norm_8107e6000256_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　心理咨询人员应当提高业务素质，遵守执业规范，为社会公众提供专业的心理咨询服务。 -/
def norm_8107e6000256_22 : Norm := ⟨"心理咨询人员", "提高业务素质，遵守执业规范，为社会公众提供专业的心理咨询服务", .require⟩
theorem cases_8107e6000256_22 : Cases norm_8107e6000256_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市卫生计生部门应当会同公安、民政等有关部门建立精神卫生工作信息共享机制，并按照各自职责，负责相关信息的录入和更新，实现信息互联互通、交流共享。 -/
def norm_8107e6000256_28 : Norm := ⟨"市卫生计生部门", "会同公安、民政等有关部门建立精神卫生工作信息共享机制，并按照各自职责，负责相关信息的录入和更新，实现信息互联互通、交流共享", .require⟩
theorem cases_8107e6000256_28 : Cases norm_8107e6000256_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　医疗机构及其医务人员应当遵循精神障碍诊断标准和治疗规范，制定治疗方案，并向精神障碍患者或者其监护人告知治疗方案和治疗方法、目的以及可能产生的后果。 -/
def norm_8107e6000256_31 : Norm := ⟨"医疗机构及其医务人员", "遵循精神障碍诊断标准和治疗规范，制定治疗方案，并向精神障碍患者或者其监护人告知治疗方案和治疗方法、目的以及可能产生的后果", .require⟩
theorem cases_8107e6000256_31 : Cases norm_8107e6000256_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　医疗机构不得因就诊者是精神障碍患者，推诿或者拒绝为其治疗属于本医疗机构诊疗范围的其他疾病。 -/
def norm_8107e6000256_33 : Norm := ⟨"医疗机构", "因就诊者是精神障碍患者，推诿或者拒绝为其治疗属于本医疗机构诊疗范围的其他疾病", .forbid⟩
theorem cases_8107e6000256_33 : Cases norm_8107e6000256_33 .opposed .aligned := prohibition _ _

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
-/
/- 原文节选　第十一条　市人民政府统计机构应当加强统计信息化建设，通过统计信息网络系统与市人民政府有关部门、县(市)区人民政府及其统计机构和乡（镇）人民政府、街道办事处互联互通和信息共享。 -/
def norm_b878de13e74a_11 : Norm := ⟨"市人民政府统计机构", "加强统计信息化建设，通过统计信息网络系统与市人民政府有关部门、县(市)区人民政府及其统计机构和乡（镇）人民政府、街道办事处互联互通和信息共享", .require⟩
theorem cases_b878de13e74a_11 : Cases norm_b878de13e74a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　地方统计调查项目的制定机关应当就项目的必要性、可行性、科学性进行论证，征求有关部门、专家和统计调查对象的意见，并按照会议制度集体讨论决定。 -/
def norm_b878de13e74a_19 : Norm := ⟨"地方统计调查项目的制定机关", "就项目的必要性、可行性、科学性进行论证，征求有关部门、专家和统计调查对象的意见，并按照会议制度集体讨论决定", .require⟩
theorem cases_b878de13e74a_19 : Cases norm_b878de13e74a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府统计机构应当建立健全统计数据质量监管制度，加强对数据采集、处理、汇总、报送等各环节的监管。 -/
def norm_b878de13e74a_29 : Norm := ⟨"市人民政府统计机构", "建立健全统计数据质量监管制度，加强对数据采集、处理、汇总、报送等各环节的监管", .require⟩
theorem cases_b878de13e74a_29 : Cases norm_b878de13e74a_29 .aligned .opposed := obligation _ _

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
-/
/- 原文节选　第十二条　畜禽屠宰厂（场）以及其他组织和个人不得对畜禽及其肉品注水或者注入其他物质。 -/
def norm_d77b6c85b624_12 : Norm := ⟨"畜禽屠宰厂（场）以及其他组织和个人", "对畜禽及其肉品注水或者注入其他物质", .forbid⟩
theorem cases_d77b6c85b624_12 : Cases norm_d77b6c85b624_12 .opposed .aligned := prohibition _ _

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
-/
/- 原文节选　第十三条　水行政主管部门和城市节约用水主管部门应当根据用水定额、计划用水户的用水记录和生产经营计划，按照统筹协调、综合平衡、留有余地的原则，核定计划用水户年度用水计划。 -/
def norm_3cc866b87cd9_13 : Norm := ⟨"水行政主管部门和城市节约用水主管部门", "根据用水定额、计划用水户的用水记录和生产经营计划，按照统筹协调、综合平衡、留有余地的原则，核定计划用水户年度用水计划", .require⟩
theorem cases_3cc866b87cd9_13 : Cases norm_3cc866b87cd9_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　工业企业应当加强内部用水管理，建立节约用水管理制度，使用先进节水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，实施节水技术改造，降低用水消耗，提高工业用水重复利用率，建设节水型企业。 -/
def norm_3cc866b87cd9_28 : Norm := ⟨"工业企业", "加强内部用水管理，建立节约用水管理制度，使用先进节水技术、工艺和设备，采取循环用水、综合利用及废水处理回用等措施，实施节水技术改造，降低用水消耗，提高工业用水重复利用率，建设节水型企业", .require⟩
theorem cases_3cc866b87cd9_28 : Cases norm_3cc866b87cd9_28 .aligned .opposed := obligation _ _

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
-/
/- 原文节选　第十二条　县（市）区人民政府应当制定并向社会公布基本公共服务规划、服务标准和采购目录，为街道办事处开展公共服务提供依据。 -/
def norm_f05c7bb461dc_12 : Norm := ⟨"县（市）区人民政府", "制定并向社会公布基本公共服务规划、服务标准和采购目录，为街道办事处开展公共服务提供依据", .require⟩
theorem cases_f05c7bb461dc_12 : Cases norm_f05c7bb461dc_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县（市）区人民政府应当推进行政执法、服务资源力量向街道延伸下沉。 -/
def norm_f05c7bb461dc_31 : Norm := ⟨"县（市）区人民政府", "推进行政执法、服务资源力量向街道延伸下沉", .require⟩
theorem cases_f05c7bb461dc_31 : Cases norm_f05c7bb461dc_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县（市）区人民政府应当提供与街道办事处工作相适应的办公用房和设施设备，保障街道办事处工作经费。 -/
def norm_f05c7bb461dc_41 : Norm := ⟨"县（市）区人民政府", "提供与街道办事处工作相适应的办公用房和设施设备，保障街道办事处工作经费", .require⟩
theorem cases_f05c7bb461dc_41 : Cases norm_f05c7bb461dc_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县（市）区人民政府应当将社区工作者队伍建设纳入本级人才发展规划，建立社区工作者岗位等级序列以及与岗位等级、绩效考核相衔接的薪酬制度。 -/
def norm_f05c7bb461dc_43 : Norm := ⟨"县（市）区人民政府", "将社区工作者队伍建设纳入本级人才发展规划，建立社区工作者岗位等级序列以及与岗位等级、绩效考核相衔接的薪酬制度", .require⟩
theorem cases_f05c7bb461dc_43 : Cases norm_f05c7bb461dc_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县（市）区人民政府应当对街道办事处依法履行职责情况进行监督检查，将检查结果纳入目标责任制考核指标体系。 -/
def norm_f05c7bb461dc_45 : Norm := ⟨"县（市）区人民政府", "对街道办事处依法履行职责情况进行监督检查，将检查结果纳入目标责任制考核指标体系", .require⟩
theorem cases_f05c7bb461dc_45 : Cases norm_f05c7bb461dc_45 .aligned .opposed := obligation _ _

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
-/
/- 原文节选　第四条　市人民政府应当加强对轨道交通工作的领导，统筹协调轨道交通规划、建设、运营及其相关管理活动涉及的重大事项。 -/
def norm_2ed894ca30c5_4 : Norm := ⟨"市人民政府", "加强对轨道交通工作的领导，统筹协调轨道交通规划、建设、运营及其相关管理活动涉及的重大事项", .require⟩
theorem cases_2ed894ca30c5_4 : Cases norm_2ed894ca30c5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　轨道交通建设单位应当保证轨道交通安全设施设备及消防设施、无障碍设施等与轨道交通主体工程同步设计、同步施工、同步验收、同步投入使用。 -/
def norm_2ed894ca30c5_17 : Norm := ⟨"轨道交通建设单位", "保证轨道交通安全设施设备及消防设施、无障碍设施等与轨道交通主体工程同步设计、同步施工、同步验收、同步投入使用", .require⟩
theorem cases_2ed894ca30c5_17 : Cases norm_2ed894ca30c5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市交通运输主管部门应当制定并公布轨道交通运营服务规范和轨道交通乘客守则，合理规划轨道交通沿线公交线路资源，监督和管理轨道交通运营活动。 -/
def norm_2ed894ca30c5_23 : Norm := ⟨"市交通运输主管部门", "制定并公布轨道交通运营服务规范和轨道交通乘客守则，合理规划轨道交通沿线公交线路资源，监督和管理轨道交通运营活动", .require⟩
theorem cases_2ed894ca30c5_23 : Cases norm_2ed894ca30c5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　轨道交通运营单位应当按照轨道交通运营服务规范的要求，安全、正点运送乘客。 -/
def norm_2ed894ca30c5_24 : Norm := ⟨"轨道交通运营单位", "按照轨道交通运营服务规范的要求，安全、正点运送乘客", .require⟩
theorem cases_2ed894ca30c5_24 : Cases norm_2ed894ca30c5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　轨道交通运营单位应当根据国家有关标准和要求，统一设置安全、消防、疏散等各类导向标识。 -/
def norm_2ed894ca30c5_26 : Norm := ⟨"轨道交通运营单位", "根据国家有关标准和要求，统一设置安全、消防、疏散等各类导向标识", .require⟩
theorem cases_2ed894ca30c5_26 : Cases norm_2ed894ca30c5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　轨道交通运营单位应当按照国家和省、市有关轨道交通设施的安全标准和技术规范，设置安全器材和设备，定期检查、维护，按期更新，并保持完好。 -/
def norm_2ed894ca30c5_27 : Norm := ⟨"轨道交通运营单位", "按照国家和省、市有关轨道交通设施的安全标准和技术规范，设置安全器材和设备，定期检查、维护，按期更新，并保持完好", .require⟩
theorem cases_2ed894ca30c5_27 : Cases norm_2ed894ca30c5_27 .aligned .opposed := obligation _ _

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
-/
/- 原文节选　第三条　市人民政府应当加强流域保护工作的组织领导，建立综合协调机制，统筹解决流域保护的重大问题。 -/
def norm_a5f58f2ad871_3 : Norm := ⟨"市人民政府", "加强流域保护工作的组织领导，建立综合协调机制，统筹解决流域保护的重大问题", .require⟩
theorem cases_a5f58f2ad871_3 : Cases norm_a5f58f2ad871_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当推动与四平市、辽源市人民政府定期开展河道联动清理工作，协商确定清理时间、范围、标准等事项，对流域内的漂浮物、垃圾、有害藻类等进行打捞。 -/
def norm_a5f58f2ad871_9 : Norm := ⟨"市人民政府", "推动与四平市、辽源市人民政府定期开展河道联动清理工作，协商确定清理时间、范围、标准等事项，对流域内的漂浮物、垃圾、有害藻类等进行打捞", .require⟩
theorem cases_a5f58f2ad871_9 : Cases norm_a5f58f2ad871_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当与四平市、辽源市人民政府协同开展流域保护宣传，普及保护知识，增强环保意识、生态意识和法治意识，营造协同保护的良好社会氛围。 -/
def norm_a5f58f2ad871_10 : Norm := ⟨"市人民政府", "与四平市、辽源市人民政府协同开展流域保护宣传，普及保护知识，增强环保意识、生态意识和法治意识，营造协同保护的良好社会氛围", .require⟩
theorem cases_a5f58f2ad871_10 : Cases norm_a5f58f2ad871_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市生态环境主管部门应当确定流域重点排污单位名录，实行动态管理，并向社会公布。 -/
def norm_a5f58f2ad871_13 : Norm := ⟨"市生态环境主管部门", "确定流域重点排污单位名录，实行动态管理，并向社会公布", .require⟩
theorem cases_a5f58f2ad871_13 : Cases norm_a5f58f2ad871_13 .aligned .opposed := obligation _ _

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
-/
/- 原文节选　第九条　乡（镇）人民政府应当组织村民委员会设置村邮站或者其他接收邮件的场所，承担本辖区内的邮件接收和投递。 -/
def norm_ecc38452e79c_9 : Norm := ⟨"乡（镇）人民政府", "组织村民委员会设置村邮站或者其他接收邮件的场所，承担本辖区内的邮件接收和投递", .require⟩
theorem cases_ecc38452e79c_9 : Cases norm_ecc38452e79c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　邮政企业应当按照国家规定的业务范围、邮政普遍服务标准和资费标准，为所有用户持续提供邮政服务。 -/
def norm_ecc38452e79c_15 : Norm := ⟨"邮政企业", "按照国家规定的业务范围、邮政普遍服务标准和资费标准，为所有用户持续提供邮政服务", .require⟩
theorem cases_ecc38452e79c_15 : Cases norm_ecc38452e79c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　邮政企业和快递企业应当依法建立并执行邮件、快件收寄验视制度。 -/
def norm_ecc38452e79c_17 : Norm := ⟨"邮政企业和快递企业", "依法建立并执行邮件、快件收寄验视制度", .require⟩
theorem cases_ecc38452e79c_17 : Cases norm_ecc38452e79c_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　邮政企业应当按照国家规定，采取按址投递、用户领取或者与用户协商等方式投递邮件。 -/
def norm_ecc38452e79c_18 : Norm := ⟨"邮政企业", "按照国家规定，采取按址投递、用户领取或者与用户协商等方式投递邮件", .require⟩
theorem cases_ecc38452e79c_18 : Cases norm_ecc38452e79c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市邮政管理部门应当按照国家规定对邮政企业使用各级人民政府提供的邮政普遍服务、特殊服务补贴资金情况进行监督。 -/
def norm_ecc38452e79c_23 : Norm := ⟨"市邮政管理部门", "按照国家规定对邮政企业使用各级人民政府提供的邮政普遍服务、特殊服务补贴资金情况进行监督", .require⟩
theorem cases_ecc38452e79c_23 : Cases norm_ecc38452e79c_23 .aligned .opposed := obligation _ _

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
-/
/- 原文节选　第二十七条　人工繁育野生动物的单位和个人应当加强对野生动物的管理，建立、健全野生动物档案，定期检查、维护人工繁育场所，防止野生动物逃逸。 -/
def norm_0c94c44f86b9_27 : Norm := ⟨"人工繁育野生动物的单位和个人", "加强对野生动物的管理，建立、健全野生动物档案，定期检查、维护人工繁育场所，防止野生动物逃逸", .require⟩
theorem cases_0c94c44f86b9_27 : Cases norm_0c94c44f86b9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市野生动物保护主管部门应当建立野生动物保护信息系统，与市场监督管理、畜牧业管理等主管部门以及县(市)区野生动物保护主管部门实现信息共享。 -/
def norm_0c94c44f86b9_34 : Norm := ⟨"市野生动物保护主管部门", "建立野生动物保护信息系统，与市场监督管理、畜牧业管理等主管部门以及县(市)区野生动物保护主管部门实现信息共享", .require⟩
theorem cases_0c94c44f86b9_34 : Cases norm_0c94c44f86b9_34 .aligned .opposed := obligation _ _

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
-/
/- 原文节选　第六条　市财政部门应当按照规定编制预算，并在预算编制过程中及时向市人大财经委员会通报编制情况。 -/
def norm_977e3322a93b_6 : Norm := ⟨"市财政部门", "按照规定编制预算，并在预算编制过程中及时向市人大财经委员会通报编制情况", .require⟩
theorem cases_977e3322a93b_6 : Cases norm_977e3322a93b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市财政部门应当对初步审查意见进行研究，并将意见的采纳情况在市人民代表大会举行会议前向市人大财经委员会报告。 -/
def norm_977e3322a93b_11 : Norm := ⟨"市财政部门", "对初步审查意见进行研究，并将意见的采纳情况在市人民代表大会举行会议前向市人大财经委员会报告", .require⟩
theorem cases_977e3322a93b_11 : Cases norm_977e3322a93b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当将下一级人民政府报送备案的预算汇总后，报市人大常委会备案。 -/
def norm_977e3322a93b_13 : Norm := ⟨"市人民政府", "将下一级人民政府报送备案的预算汇总后，报市人大常委会备案", .require⟩
theorem cases_977e3322a93b_13 : Cases norm_977e3322a93b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市财政部门应当向市人大财经委员会通报预算执行中的超收收入情况。 -/
def norm_977e3322a93b_15 : Norm := ⟨"市财政部门", "向市人大财经委员会通报预算执行中的超收收入情况", .require⟩
theorem cases_977e3322a93b_15 : Cases norm_977e3322a93b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当于每年第三季度向市人大常委会报告上半年预算执行情况。 -/
def norm_977e3322a93b_16 : Norm := ⟨"市人民政府", "于每年第三季度向市人大常委会报告上半年预算执行情况", .require⟩
theorem cases_977e3322a93b_16 : Cases norm_977e3322a93b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市审计部门应当按照真实、合法和效益的原则，依法对市本级预算执行和其他财政收支情况以及市级各部门预算执行情况进行审计。 -/
def norm_977e3322a93b_19 : Norm := ⟨"市审计部门", "按照真实、合法和效益的原则，依法对市本级预算执行和其他财政收支情况以及市级各部门预算执行情况进行审计", .require⟩
theorem cases_977e3322a93b_19 : Cases norm_977e3322a93b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市财政部门应当在市人大常委会举行会议15日前，将市本级决算草案和市级各部门决算草案，提交市人大财经委员会进行初步审查。 -/
def norm_977e3322a93b_25 : Norm := ⟨"市财政部门", "在市人大常委会举行会议15日前，将市本级决算草案和市级各部门决算草案，提交市人大财经委员会进行初步审查", .require⟩
theorem cases_977e3322a93b_25 : Cases norm_977e3322a93b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市财政部门应当将上级财政部门批复的决算表、上级审计机关下达的审计意见书和审计决定，抄送市人大财经委员会。 -/
def norm_977e3322a93b_27 : Norm := ⟨"市财政部门", "将上级财政部门批复的决算表、上级审计机关下达的审计意见书和审计决定，抄送市人大财经委员会", .require⟩
theorem cases_977e3322a93b_27 : Cases norm_977e3322a93b_27 .aligned .opposed := obligation _ _

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
-/
/- 原文节选　第十二条　用人单位应当做好本单位人员家庭矛盾的调解、化解工作，预防和减少本单位人员实施家庭暴力。 -/
def norm_b285b05dbf89_12 : Norm := ⟨"用人单位", "做好本单位人员家庭矛盾的调解、化解工作，预防和减少本单位人员实施家庭暴力", .require⟩
theorem cases_b285b05dbf89_12 : Cases norm_b285b05dbf89_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当将家庭暴力报警纳入“110”出警工作范围，对家庭暴力报案及时出警处理，制止家庭暴力。 -/
def norm_b285b05dbf89_17 : Norm := ⟨"公安机关", "将家庭暴力报警纳入“110”出警工作范围，对家庭暴力报案及时出警处理，制止家庭暴力", .require⟩
theorem cases_b285b05dbf89_17 : Cases norm_b285b05dbf89_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关应当将家庭暴力告诫书送交加害人、受害人，由加害人、受害人签收。 -/
def norm_b285b05dbf89_21 : Norm := ⟨"公安机关", "将家庭暴力告诫书送交加害人、受害人，由加害人、受害人签收", .require⟩
theorem cases_b285b05dbf89_21 : Cases norm_b285b05dbf89_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　法律援助机构应当为符合条件的家庭暴力受害人提供法律援助，对经济困难又达不到法律援助条件的家庭暴力受害人，按照有关规定酌情减收或者免收法律服务费用。 -/
def norm_b285b05dbf89_26 : Norm := ⟨"法律援助机构", "为符合条件的家庭暴力受害人提供法律援助，对经济困难又达不到法律援助条件的家庭暴力受害人，按照有关规定酌情减收或者免收法律服务费用", .require⟩
theorem cases_b285b05dbf89_26 : Cases norm_b285b05dbf89_26 .aligned .opposed := obligation _ _

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
-/
/- 原文节选　第二十六条　饮用水供水单位应当做好取水口和出水口的水质检测工作。 -/
def norm_5c11ad1a5271_26 : Norm := ⟨"饮用水供水单位", "做好取水口和出水口的水质检测工作", .require⟩
theorem cases_5c11ad1a5271_26 : Cases norm_5c11ad1a5271_26 .aligned .opposed := obligation _ _

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
-/
/- 原文节选　第十三条　市人民政府应当根据度假区建设和发展需要，优先保障度假区建设与发展用地。 -/
def norm_1be11c7ab170_13 : Norm := ⟨"市人民政府", "根据度假区建设和发展需要，优先保障度假区建设与发展用地", .require⟩
theorem cases_1be11c7ab170_13 : Cases norm_1be11c7ab170_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立度假区生态环境保护补偿制度，支持和保障度假区生态环境保护，具体办法由市人民政府制定。 -/
def norm_1be11c7ab170_23 : Norm := ⟨"市人民政府", "建立度假区生态环境保护补偿制度，支持和保障度假区生态环境保护，具体办法由市人民政府制定", .require⟩
theorem cases_1be11c7ab170_23 : Cases norm_1be11c7ab170_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府及其有关部门应当积极推动和支持度假区发展建设，在公共基础设施建设、新农村建设、新型城镇化及节能环保、生态保护与修复、退耕还林还湿地、矿山（坑）复绿、小流域治理、城乡饮用水水源地保护等专项投资和财政转移支付方面，给予度假区优先安排、重点保障。 -/
def norm_1be11c7ab170_24 : Norm := ⟨"市人民政府及其有关部门", "积极推动和支持度假区发展建设，在公共基础设施建设、新农村建设、新型城镇化及节能环保、生态保护与修复、退耕还林还湿地、矿山（坑）复绿、小流域治理、城乡饮用水水源地保护等专项投资和财政转移支付方面，给予度假区优先安排、重点保障", .require⟩
theorem cases_1be11c7ab170_24 : Cases norm_1be11c7ab170_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
