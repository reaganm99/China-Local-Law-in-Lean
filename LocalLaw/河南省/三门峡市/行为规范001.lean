import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
-/
/- 原文节选　第十一条　市人民政府应当建立仰韶文化遗址名录制度。 -/
def norm_249386732b22_11 : Norm := ⟨"市人民政府", "建立仰韶文化遗址名录制度", .require⟩
theorem cases_249386732b22_11 : Cases norm_249386732b22_11 .aligned .opposed := obligation _ _

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
-/
/- 原文节选　第二十五条　县级以上古树名木主管部门应当与人民检察院、人民法院加强信息共享和工作配合。 -/
def norm_14725648f1b8_25 : Norm := ⟨"县级以上古树名木主管部门", "与人民检察院、人民法院加强信息共享和工作配合", .require⟩
theorem cases_14725648f1b8_25 : Cases norm_14725648f1b8_25 .aligned .opposed := obligation _ _

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
-/
/- 原文节选　第六条　环境卫生行政主管部门应当会同城乡规划主管部门，根据城市总体规划，编制本地区的环境卫生专项规划，报同级人民政府批准后实施。 -/
def norm_82213b7c4ea9_6 : Norm := ⟨"环境卫生行政主管部门", "会同城乡规划主管部门，根据城市总体规划，编制本地区的环境卫生专项规划，报同级人民政府批准后实施", .require⟩
theorem cases_82213b7c4ea9_6 : Cases norm_82213b7c4ea9_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　环境卫生行政主管部门应当根据环境卫生专项规划和环境卫生设施设置标准，编制年度环境卫生设施建设计划，纳入政府年度投资计划。 -/
def norm_82213b7c4ea9_15 : Norm := ⟨"环境卫生行政主管部门", "根据环境卫生专项规划和环境卫生设施设置标准，编制年度环境卫生设施建设计划，纳入政府年度投资计划", .require⟩
theorem cases_82213b7c4ea9_15 : Cases norm_82213b7c4ea9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　环境卫生行政主管部门应当按照城市规划要求，在城市道路、广场等地按照环境卫生设施设置标准设置公共厕所、封闭式垃圾收集容器、果皮箱等环境卫生设施。 -/
def norm_82213b7c4ea9_16 : Norm := ⟨"环境卫生行政主管部门", "按照城市规划要求，在城市道路、广场等地按照环境卫生设施设置标准设置公共厕所、封闭式垃圾收集容器、果皮箱等环境卫生设施", .require⟩
theorem cases_82213b7c4ea9_16 : Cases norm_82213b7c4ea9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。 -/
def norm_82213b7c4ea9_21 : Norm := ⟨"施工单位", "在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_82213b7c4ea9_21 : Cases norm_82213b7c4ea9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上地方人民政府应当加快建立健全分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖。 -/
def norm_82213b7c4ea9_26 : Norm := ⟨"县级以上地方人民政府", "加快建立健全分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖", .require⟩
theorem cases_82213b7c4ea9_26 : Cases norm_82213b7c4ea9_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　环境卫生行政主管部门应当会同有关部门建立城市生活垃圾应急处理机制，制定城市生活垃圾清扫、收集、运输和处置应急预案。 -/
def norm_82213b7c4ea9_33 : Norm := ⟨"环境卫生行政主管部门", "会同有关部门建立城市生活垃圾应急处理机制，制定城市生活垃圾清扫、收集、运输和处置应急预案", .require⟩
theorem cases_82213b7c4ea9_33 : Cases norm_82213b7c4ea9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　产生城市生活垃圾的单位和个人应当按照城市生活垃圾处理费收费标准和有关规定按时缴纳城市生活垃圾处理费。 -/
def norm_82213b7c4ea9_34 : Norm := ⟨"产生城市生活垃圾的单位和个人", "按照城市生活垃圾处理费收费标准和有关规定按时缴纳城市生活垃圾处理费", .require⟩
theorem cases_82213b7c4ea9_34 : Cases norm_82213b7c4ea9_34 .aligned .opposed := obligation _ _

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域内的大气环境质量负责。 -/
def norm_6706978b09b5_4 : Norm := ⟨"各级人民政府", "对本行政区域内的大气环境质量负责", .require⟩
theorem cases_6706978b09b5_4 : Cases norm_6706978b09b5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　排放大气污染物的企业事业单位和其他生产经营者应当按照法律、法规的规定，从源头防止和减少大气污染，如实公开环境信息，接受监督管理部门和社会的监督，对造成的损害依法承担责任。 -/
def norm_6706978b09b5_10 : Norm := ⟨"排放大气污染物的企业事业单位和其他生产经营者", "按照法律、法规的规定，从源头防止和减少大气污染，如实公开环境信息，接受监督管理部门和社会的监督，对造成的损害依法承担责任", .require⟩
theorem cases_6706978b09b5_10 : Cases norm_6706978b09b5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生态环境主管部门以及其他负有大气污染防治监督管理职责的部门应当加强与公安机关、人民检察院和人民法院的协调配合，建立大气污染防治相关的信息共享等机制。 -/
def norm_6706978b09b5_16 : Norm := ⟨"生态环境主管部门以及其他负有大气污染防治监督管理职责的部门", "加强与公安机关、人民检察院和人民法院的协调配合，建立大气污染防治相关的信息共享等机制", .require⟩
theorem cases_6706978b09b5_16 : Cases norm_6706978b09b5_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得无证（照）或者证照不齐建设经营加油站（点）。 -/
def norm_6706978b09b5_26 : Norm := ⟨"任何单位和个人", "无证（照）或者证照不齐建设经营加油站（点）", .forbid⟩
theorem cases_6706978b09b5_26 : Cases norm_6706978b09b5_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　建设单位应当将防治扬尘污染的费用列入工程造价，作为不可竞争费用纳入工程建设成本，并在招标文件中要求投标人制定施工现场扬尘污染防治措施，列入评审内容。 -/
def norm_6706978b09b5_27 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，作为不可竞争费用纳入工程建设成本，并在招标文件中要求投标人制定施工现场扬尘污染防治措施，列入评审内容", .require⟩
theorem cases_6706978b09b5_27 : Cases norm_6706978b09b5_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　住房城乡建设部门应当将建筑工程施工工地扬尘污染防治纳入文明施工管理范畴，建立扬尘控制责任制度。 -/
def norm_6706978b09b5_30 : Norm := ⟨"住房城乡建设部门", "将建筑工程施工工地扬尘污染防治纳入文明施工管理范畴，建立扬尘控制责任制度", .require⟩
theorem cases_6706978b09b5_30 : Cases norm_6706978b09b5_30 .aligned .opposed := obligation _ _

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
-/
/- 原文节选　第十条　市人民政府自然资源主管部门应当会同有关部门依据国土空间总体规划等，组织编制山体保护专项规划，报市人民政府批准，向社会公布。 -/
def norm_1f33dbecf7bf_10 : Norm := ⟨"市人民政府自然资源主管部门", "会同有关部门依据国土空间总体规划等，组织编制山体保护专项规划，报市人民政府批准，向社会公布", .require⟩
theorem cases_1f33dbecf7bf_10 : Cases norm_1f33dbecf7bf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人不得擅自改变经依法批准的山体保护专项规划。 -/
def norm_1f33dbecf7bf_12 : Norm := ⟨"任何单位和个人", "擅自改变经依法批准的山体保护专项规划", .forbid⟩
theorem cases_1f33dbecf7bf_12 : Cases norm_1f33dbecf7bf_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　市人民政府自然资源主管部门应当会同有关部门和县（市、区）人民政府根据山体区域位置、生态功能、水源保护、自然景观、人文景观等划分山体保护等级，建立山体保护名录，并向社会公布。 -/
def norm_1f33dbecf7bf_13 : Norm := ⟨"市人民政府自然资源主管部门", "会同有关部门和县（市、区）人民政府根据山体区域位置、生态功能、水源保护、自然景观、人文景观等划分山体保护等级，建立山体保护名录，并向社会公布", .require⟩
theorem cases_1f33dbecf7bf_13 : Cases norm_1f33dbecf7bf_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府自然资源主管部门应当建立山体保护工作信息平台，与相关县（市、区）人民政府和负有山体保护管理职责的有关部门共享山体保护信息。 -/
def norm_1f33dbecf7bf_16 : Norm := ⟨"市人民政府自然资源主管部门", "建立山体保护工作信息平台，与相关县（市、区）人民政府和负有山体保护管理职责的有关部门共享山体保护信息", .require⟩
theorem cases_1f33dbecf7bf_16 : Cases norm_1f33dbecf7bf_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　林业部门应当采取抚育间伐、植树造林、林分改造和病虫害防治等措施，保护山体生物多样性，促进林木更新，提高森林覆盖率和水源涵养能力，增强山体的生态功能。 -/
def norm_1f33dbecf7bf_20 : Norm := ⟨"林业部门", "采取抚育间伐、植树造林、林分改造和病虫害防治等措施，保护山体生物多样性，促进林木更新，提高森林覆盖率和水源涵养能力，增强山体的生态功能", .require⟩
theorem cases_1f33dbecf7bf_20 : Cases norm_1f33dbecf7bf_20 .aligned .opposed := obligation _ _

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进工作。 -/
def norm_dfe6c882ef56_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作", .require⟩
theorem cases_dfe6c882ef56_7 : Cases norm_dfe6c882ef56_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公民应当厉行勤俭节约、反对铺张浪费，珍惜粮食，自觉抵制餐饮浪费。 -/
def norm_dfe6c882ef56_19 : Norm := ⟨"公民", "厉行勤俭节约、反对铺张浪费，珍惜粮食，自觉抵制餐饮浪费", .require⟩
theorem cases_dfe6c882ef56_19 : Cases norm_dfe6c882ef56_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当遵循诚信原则，秉持诚实守信，恪守承诺，增强守信自律意识。 -/
def norm_dfe6c882ef56_21 : Norm := ⟨"公民", "遵循诚信原则，秉持诚实守信，恪守承诺，增强守信自律意识", .require⟩
theorem cases_dfe6c882ef56_21 : Cases norm_dfe6c882ef56_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市管理部门应当加强对流浪犬只的管理。 -/
def norm_dfe6c882ef56_29 : Norm := ⟨"城市管理部门", "加强对流浪犬只的管理", .require⟩
theorem cases_dfe6c882ef56_29 : Cases norm_dfe6c882ef56_29 .aligned .opposed := obligation _ _

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
-/
/- 原文节选　第六条　特种设备安全监督管理部门应当加强电梯安全和救援知识的宣传教育，增强社会公众安全意识和自我保护能力。 -/
def norm_15acfa3d6f96_6 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全和救援知识的宣传教育，增强社会公众安全意识和自我保护能力", .require⟩
theorem cases_15acfa3d6f96_6 : Cases norm_15acfa3d6f96_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，开展电梯维护保养行业信用评价，提供电梯安全培训、宣传教育、咨询等服务。 -/
def norm_15acfa3d6f96_7 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，开展电梯维护保养行业信用评价，提供电梯安全培训、宣传教育、咨询等服务", .require⟩
theorem cases_15acfa3d6f96_7 : Cases norm_15acfa3d6f96_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　特种设备安全监督管理部门应当利用大数据、物联网等信息技术，建立电梯安全公共信息服务和应急救援平台，完善电梯安全智慧监管系统，对电梯安装、改造、修理、使用、检验、检测和维护保养等工作进行智能化管理。 -/
def norm_15acfa3d6f96_9 : Norm := ⟨"特种设备安全监督管理部门", "利用大数据、物联网等信息技术，建立电梯安全公共信息服务和应急救援平台，完善电梯安全智慧监管系统，对电梯安装、改造、修理、使用、检验、检测和维护保养等工作进行智能化管理", .require⟩
theorem cases_15acfa3d6f96_9 : Cases norm_15acfa3d6f96_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　特种设备安全监督管理部门应当定期组织对电梯制造、安装、改造、修理、检验、检测、维护保养等单位开展质量安全信用评价并建立信用档案。 -/
def norm_15acfa3d6f96_23 : Norm := ⟨"特种设备安全监督管理部门", "定期组织对电梯制造、安装、改造、修理、检验、检测、维护保养等单位开展质量安全信用评价并建立信用档案", .require⟩
theorem cases_15acfa3d6f96_23 : Cases norm_15acfa3d6f96_23 .aligned .opposed := obligation _ _

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
-/
/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内白天鹅及其栖息地保护工作的领导。 -/
def norm_2667b19caf67_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内白天鹅及其栖息地保护工作的领导", .require⟩
theorem cases_2667b19caf67_5 : Cases norm_2667b19caf67_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当在保护区、重点保护区边界及重要地点设置分区界标和保护标牌。 -/
def norm_2667b19caf67_14 : Norm := ⟨"县级以上人民政府", "在保护区、重点保护区边界及重要地点设置分区界标和保护标牌", .require⟩
theorem cases_2667b19caf67_14 : Cases norm_2667b19caf67_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　白天鹅栖息地所在地的县级以上人民政府应当将白天鹅及其栖息地保护纳入本地区国民经济和社会发展规划，将保护经费纳入财政预算。 -/
def norm_2667b19caf67_19 : Norm := ⟨"白天鹅栖息地所在地的县级以上人民政府", "将白天鹅及其栖息地保护纳入本地区国民经济和社会发展规划，将保护经费纳入财政预算", .require⟩
theorem cases_2667b19caf67_19 : Cases norm_2667b19caf67_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当组织有关行政主管部门，建立健全联席会议制度，研究、协调、解决白天鹅及其栖息地保护重大问题。 -/
def norm_2667b19caf67_20 : Norm := ⟨"县级以上人民政府", "组织有关行政主管部门，建立健全联席会议制度，研究、协调、解决白天鹅及其栖息地保护重大问题", .require⟩
theorem cases_2667b19caf67_20 : Cases norm_2667b19caf67_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当制定白天鹅栖息地保护规划。 -/
def norm_2667b19caf67_21 : Norm := ⟨"县级以上人民政府", "制定白天鹅栖息地保护规划", .require⟩
theorem cases_2667b19caf67_21 : Cases norm_2667b19caf67_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　白天鹅栖息地所在地的县级以上人民政府应当严格执行白天鹅栖息地保护规划，督促相关部门采取环境营造、植被修复、水源补充、退耕（垦）还湿、污染治理、生物防控等措施保护白天鹅栖息地。 -/
def norm_2667b19caf67_22 : Norm := ⟨"白天鹅栖息地所在地的县级以上人民政府", "严格执行白天鹅栖息地保护规划，督促相关部门采取环境营造、植被修复、水源补充、退耕（垦）还湿、污染治理、生物防控等措施保护白天鹅栖息地", .require⟩
theorem cases_2667b19caf67_22 : Cases norm_2667b19caf67_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　白天鹅及其栖息地管理机构应当加强日常巡护、森林防火、有害生物防治、生态监测以及白天鹅疫情监测、疫病防控、科学救助等保护工作。 -/
def norm_2667b19caf67_24 : Norm := ⟨"白天鹅及其栖息地管理机构", "加强日常巡护、森林防火、有害生物防治、生态监测以及白天鹅疫情监测、疫病防控、科学救助等保护工作", .require⟩
theorem cases_2667b19caf67_24 : Cases norm_2667b19caf67_24 .aligned .opposed := obligation _ _

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
-/
/- 原文节选　第二十八条　文化广电和旅游部门应当指导开发红色旅游线路、经典景区，培育红色旅游品牌，深化红色旅游区域合作，促进红色旅游与都市旅游、乡村旅游等业态融合发展。 -/
def norm_481235dcac19_28 : Norm := ⟨"文化广电和旅游部门", "指导开发红色旅游线路、经典景区，培育红色旅游品牌，深化红色旅游区域合作，促进红色旅游与都市旅游、乡村旅游等业态融合发展", .require⟩
theorem cases_481235dcac19_28 : Cases norm_481235dcac19_28 .aligned .opposed := obligation _ _

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
-/
/- 原文节选　第五条　三门峡市人民政府应当将小秦岭保护区的发展规划纳入本地区国民经济和社会发展计划。 -/
def norm_c3e40b26f7a9_5 : Norm := ⟨"三门峡市人民政府", "将小秦岭保护区的发展规划纳入本地区国民经济和社会发展计划", .require⟩
theorem cases_c3e40b26f7a9_5 : Cases norm_c3e40b26f7a9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　小秦岭保护区所在地县级以上人民政府和有关部门应当按照职责，依法做好小秦岭保护区的相关保护工作。 -/
def norm_c3e40b26f7a9_7 : Norm := ⟨"小秦岭保护区所在地县级以上人民政府和有关部门", "按照职责，依法做好小秦岭保护区的相关保护工作", .require⟩
theorem cases_c3e40b26f7a9_7 : Cases norm_c3e40b26f7a9_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　小秦岭保护区所在地县级以上人民政府应当对在小秦岭保护区保护、建设、管理以及科学研究中做出显著成绩的单位和个人给予表彰和奖励。 -/
def norm_c3e40b26f7a9_9 : Norm := ⟨"小秦岭保护区所在地县级以上人民政府", "对在小秦岭保护区保护、建设、管理以及科学研究中做出显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_c3e40b26f7a9_9 : Cases norm_c3e40b26f7a9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得侵占、破坏小秦岭保护区的土地、河流等自然资源。 -/
def norm_c3e40b26f7a9_19 : Norm := ⟨"任何单位和个人", "侵占、破坏小秦岭保护区的土地、河流等自然资源", .forbid⟩
theorem cases_c3e40b26f7a9_19 : Cases norm_c3e40b26f7a9_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　小秦岭保护区所在地县级以上人民政府林业行政主管部门应当定期组织对小秦岭保护区内国家重点保护野生动植物和地方重点保护野生动植物资源进行调查，建立资源档案，并加强保护管理。 -/
def norm_c3e40b26f7a9_21 : Norm := ⟨"小秦岭保护区所在地县级以上人民政府林业行政主管部门", "定期组织对小秦岭保护区内国家重点保护野生动植物和地方重点保护野生动植物资源进行调查，建立资源档案，并加强保护管理", .require⟩
theorem cases_c3e40b26f7a9_21 : Cases norm_c3e40b26f7a9_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty
