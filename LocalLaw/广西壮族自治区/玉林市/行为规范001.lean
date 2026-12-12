import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
-/
/- 原文节选　第七条　县级人民政府应当将九洲江流域水质保护工作所需经费列入本级财政预算。 -/
def norm_5958eb69a7e1_7 : Norm := ⟨"县级人民政府", "将九洲江流域水质保护工作所需经费列入本级财政预算", .require⟩
theorem cases_5958eb69a7e1_7 : Cases norm_5958eb69a7e1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立九洲江流域水质保护跨县行政区域联合防治机制，定期开展联合应急演练，建立跨县数据共享机制，定期互通监督管理情况。 -/
def norm_5958eb69a7e1_8 : Norm := ⟨"市人民政府", "建立九洲江流域水质保护跨县行政区域联合防治机制，定期开展联合应急演练，建立跨县数据共享机制，定期互通监督管理情况", .require⟩
theorem cases_5958eb69a7e1_8 : Cases norm_5958eb69a7e1_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当制定九洲江流域水污染防治工作方案，确定九洲江流域各类水体水质保护目标，并向社会公布。 -/
def norm_5958eb69a7e1_20 : Norm := ⟨"市人民政府", "制定九洲江流域水污染防治工作方案，确定九洲江流域各类水体水质保护目标，并向社会公布", .require⟩
theorem cases_5958eb69a7e1_20 : Cases norm_5958eb69a7e1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市环境保护行政主管部门应当开展九洲江流域跨界交接断面水质监测工作，建立断面水质监测档案。 -/
def norm_5958eb69a7e1_21 : Norm := ⟨"市环境保护行政主管部门", "开展九洲江流域跨界交接断面水质监测工作，建立断面水质监测档案", .require⟩
theorem cases_5958eb69a7e1_21 : Cases norm_5958eb69a7e1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市环境保护行政主管部门应当会同水行政等部门定期监测九洲江水质，由市环境保护行政主管部门及时向社会公布水质状况、水污染防治情况等信息，接受社会监督。 -/
def norm_5958eb69a7e1_22 : Norm := ⟨"市环境保护行政主管部门", "会同水行政等部门定期监测九洲江水质，由市环境保护行政主管部门及时向社会公布水质状况、水污染防治情况等信息，接受社会监督", .require⟩
theorem cases_5958eb69a7e1_22 : Cases norm_5958eb69a7e1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市水行政主管部门应当按照水功能区的水质目标要求和河流水体承载能力，核定水域的纳污能力，向市环境保护行政主管部门提出九洲江流域限制排污总量意见。 -/
def norm_5958eb69a7e1_23 : Norm := ⟨"市水行政主管部门", "按照水功能区的水质目标要求和河流水体承载能力，核定水域的纳污能力，向市环境保护行政主管部门提出九洲江流域限制排污总量意见", .require⟩
theorem cases_5958eb69a7e1_23 : Cases norm_5958eb69a7e1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市环境保护行政主管部门应当每年确定九洲江流域重点排污单位名录，并向社会公布。 -/
def norm_5958eb69a7e1_24 : Norm := ⟨"市环境保护行政主管部门", "每年确定九洲江流域重点排污单位名录，并向社会公布", .require⟩
theorem cases_5958eb69a7e1_24 : Cases norm_5958eb69a7e1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府应当组织住房城乡建设、环境保护、水行政等部门编制本行政区域的城镇污水集中处理设施建设规划。 -/
def norm_5958eb69a7e1_25 : Norm := ⟨"县级人民政府", "组织住房城乡建设、环境保护、水行政等部门编制本行政区域的城镇污水集中处理设施建设规划", .require⟩
theorem cases_5958eb69a7e1_25 : Cases norm_5958eb69a7e1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市水行政主管部门应当组织编制九洲江流域水资源调配方案，报市人民政府批准，由县级人民政府组织实施。 -/
def norm_5958eb69a7e1_29 : Norm := ⟨"市水行政主管部门", "组织编制九洲江流域水资源调配方案，报市人民政府批准，由县级人民政府组织实施", .require⟩
theorem cases_5958eb69a7e1_29 : Cases norm_5958eb69a7e1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府水行政主管部门应当加强对九洲江流域河道采砂活动的监督管理，及时查处违法采砂行为，维护河道采砂秩序。 -/
def norm_5958eb69a7e1_34 : Norm := ⟨"县级以上人民政府水行政主管部门", "加强对九洲江流域河道采砂活动的监督管理，及时查处违法采砂行为，维护河道采砂秩序", .require⟩
theorem cases_5958eb69a7e1_34 : Cases norm_5958eb69a7e1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级人民政府应当按照管理权限划定九洲江流域河道管理范围，设立界桩、管理和保护标志，明确闸坝、生态堤岸等水利设施保护范围的用地界限。 -/
def norm_5958eb69a7e1_35 : Norm := ⟨"县级人民政府", "按照管理权限划定九洲江流域河道管理范围，设立界桩、管理和保护标志，明确闸坝、生态堤岸等水利设施保护范围的用地界限", .require⟩
theorem cases_5958eb69a7e1_35 : Cases norm_5958eb69a7e1_35 .aligned .opposed := obligation _ _

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
-/
/- 原文节选　第七条　市人民政府应当与海关等口岸管理部门建立协调机制，协调解决口岸通关相关问题，优化通关监管模式和作业流程，提高通关效率，降低市场主体通关成本。 -/
def norm_5098b20a3cfb_7 : Norm := ⟨"市人民政府", "与海关等口岸管理部门建立协调机制，协调解决口岸通关相关问题，优化通关监管模式和作业流程，提高通关效率，降低市场主体通关成本", .require⟩
theorem cases_5098b20a3cfb_7 : Cases norm_5098b20a3cfb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政执法部门应当优化监管方式，依法审慎、柔性执法。 -/
def norm_5098b20a3cfb_13 : Norm := ⟨"行政执法部门", "优化监管方式，依法审慎、柔性执法", .require⟩
theorem cases_5098b20a3cfb_13 : Cases norm_5098b20a3cfb_13 .aligned .opposed := obligation _ _

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
-/
/- 原文节选　第二十九条　市应急管理主管部门应当会同住房和城乡建设、文化等主管部门，自本条例公布后制定传统村落消防安全管理规定。 -/
def norm_654e8fc2e62e_29 : Norm := ⟨"市应急管理主管部门", "会同住房和城乡建设、文化等主管部门，自本条例公布后制定传统村落消防安全管理规定", .require⟩
theorem cases_654e8fc2e62e_29 : Cases norm_654e8fc2e62e_29 .aligned .opposed := obligation _ _

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
-/
/- 原文节选　第十一条　市人民政府应当制定北流河流域岸线修复规范，确定岸线修复指标。 -/
def norm_2494185dbe1c_11 : Norm := ⟨"市人民政府", "制定北流河流域岸线修复规范，确定岸线修复指标", .require⟩
theorem cases_2494185dbe1c_11 : Cases norm_2494185dbe1c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市生态环境主管部门应当每年度确定北流河流域重点排污单位名录，并向社会公布。 -/
def norm_2494185dbe1c_17 : Norm := ⟨"市生态环境主管部门", "每年度确定北流河流域重点排污单位名录，并向社会公布", .require⟩
theorem cases_2494185dbe1c_17 : Cases norm_2494185dbe1c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（市）人民政府应当在北流河流域内畜禽散养密集区域建设污染物集中处理设施。 -/
def norm_2494185dbe1c_21 : Norm := ⟨"县（市）人民政府", "在北流河流域内畜禽散养密集区域建设污染物集中处理设施", .require⟩
theorem cases_2494185dbe1c_21 : Cases norm_2494185dbe1c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县（市）人民政府应当合理规划北流河干流和一级、二级支流沿岸餐饮项目布局，划定重点保护河段、河堤、河滩，并向社会公布。 -/
def norm_2494185dbe1c_23 : Norm := ⟨"县（市）人民政府", "合理规划北流河干流和一级、二级支流沿岸餐饮项目布局，划定重点保护河段、河堤、河滩，并向社会公布", .require⟩
theorem cases_2494185dbe1c_23 : Cases norm_2494185dbe1c_23 .aligned .opposed := obligation _ _

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
-/
/- 原文节选　第十二条　生态环境主管部门应当建立企业事业单位和其他生产经营者社会诚信档案，记录排污企业事业单位和其他生产经营者遵守水环境保护法律法规和承担水环境保护责任的情况，并向社会公布违法者名单。 -/
def norm_1a77aa2fed82_12 : Norm := ⟨"生态环境主管部门", "建立企业事业单位和其他生产经营者社会诚信档案，记录排污企业事业单位和其他生产经营者遵守水环境保护法律法规和承担水环境保护责任的情况，并向社会公布违法者名单", .require⟩
theorem cases_1a77aa2fed82_12 : Cases norm_1a77aa2fed82_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生态环境主管部门应当依法实施排污口管理，对排污口以及相应排污单位、排放污染物的种类、数量等情况进行登记建档，明确排污口的责任者。 -/
def norm_1a77aa2fed82_16 : Norm := ⟨"生态环境主管部门", "依法实施排污口管理，对排污口以及相应排污单位、排放污染物的种类、数量等情况进行登记建档，明确排污口的责任者", .require⟩
theorem cases_1a77aa2fed82_16 : Cases norm_1a77aa2fed82_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市生态环境主管部门应当每年度确定南流江流域重点排污单位名录，并向社会公布。 -/
def norm_1a77aa2fed82_17 : Norm := ⟨"市生态环境主管部门", "每年度确定南流江流域重点排污单位名录，并向社会公布", .require⟩
theorem cases_1a77aa2fed82_17 : Cases norm_1a77aa2fed82_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市生态环境主管部门应当会同有关部门划定南流江干流和主要支流的行政区域交接断面，并提出交接断面水质的控制目标，组织实施流域水环境质量监测和水污染物排放监测。 -/
def norm_1a77aa2fed82_18 : Norm := ⟨"市生态环境主管部门", "会同有关部门划定南流江干流和主要支流的行政区域交接断面，并提出交接断面水质的控制目标，组织实施流域水环境质量监测和水污染物排放监测", .require⟩
theorem cases_1a77aa2fed82_18 : Cases norm_1a77aa2fed82_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　南流江流域内排放工业废水的企业应当采取有效措施，分类收集和处理产生的全部废水，防止污染水环境。 -/
def norm_1a77aa2fed82_34 : Norm := ⟨"南流江流域内排放工业废水的企业", "采取有效措施，分类收集和处理产生的全部废水，防止污染水环境", .require⟩
theorem cases_1a77aa2fed82_34 : Cases norm_1a77aa2fed82_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　南流江流域内的单位和个人应当使用无磷洗涤用品。 -/
def norm_1a77aa2fed82_36 : Norm := ⟨"南流江流域内的单位和个人", "使用无磷洗涤用品", .require⟩
theorem cases_1a77aa2fed82_36 : Cases norm_1a77aa2fed82_36 .aligned .opposed := obligation _ _

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
-/
/- 原文节选　第五条　城市市容和环境卫生行政主管部门应当会同发展改革、环境保护、住房城乡建设、卫生计生、食品药品监督等部门，制定辖区内城市市容和环境卫生专项规划。 -/
def norm_cd9587d1fa35_5 : Norm := ⟨"城市市容和环境卫生行政主管部门", "会同发展改革、环境保护、住房城乡建设、卫生计生、食品药品监督等部门，制定辖区内城市市容和环境卫生专项规划", .require⟩
theorem cases_cd9587d1fa35_5 : Cases norm_cd9587d1fa35_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　城市市容和环境卫生行政主管部门应当会同有关部门，根据国家和自治区规定的城市容貌和环境卫生标准，结合实际，制定城市容貌和环境卫生标准。 -/
def norm_cd9587d1fa35_6 : Norm := ⟨"城市市容和环境卫生行政主管部门", "会同有关部门，根据国家和自治区规定的城市容貌和环境卫生标准，结合实际，制定城市容貌和环境卫生标准", .require⟩
theorem cases_cd9587d1fa35_6 : Cases norm_cd9587d1fa35_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市市容和环境卫生行政主管部门应当加强市容环境卫生管理法律法规和市容环境卫生知识的宣传教育。 -/
def norm_cd9587d1fa35_8 : Norm := ⟨"城市市容和环境卫生行政主管部门", "加强市容环境卫生管理法律法规和市容环境卫生知识的宣传教育", .require⟩
theorem cases_cd9587d1fa35_8 : Cases norm_cd9587d1fa35_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得占用城市道路、人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事摆摊、沿街叫卖等经营活动。 -/
def norm_cd9587d1fa35_26 : Norm := ⟨"任何单位和个人", "占用城市道路、人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事摆摊、沿街叫卖等经营活动", .forbid⟩
theorem cases_cd9587d1fa35_26 : Cases norm_cd9587d1fa35_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得在城市道路、绿地、树木和公共场所的护栏、路牌、电杆、路灯杆等设施晾晒物品。 -/
def norm_cd9587d1fa35_28 : Norm := ⟨"任何单位和个人", "在城市道路、绿地、树木和公共场所的护栏、路牌、电杆、路灯杆等设施晾晒物品", .forbid⟩
theorem cases_cd9587d1fa35_28 : Cases norm_cd9587d1fa35_28 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　城市市容和环境卫生行政主管部门应当规划设置公共信息栏，满足公众发布信息需要，并负责日常管理和保洁。 -/
def norm_cd9587d1fa35_29 : Norm := ⟨"城市市容和环境卫生行政主管部门", "规划设置公共信息栏，满足公众发布信息需要，并负责日常管理和保洁", .require⟩
theorem cases_cd9587d1fa35_29 : Cases norm_cd9587d1fa35_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市市容和环境卫生行政主管部门应当会同有关部门制定在突发事件情况下城市生活垃圾处理应急预案，确保城市生活垃圾的正常清扫、收集、运输和处置。 -/
def norm_cd9587d1fa35_34 : Norm := ⟨"城市市容和环境卫生行政主管部门", "会同有关部门制定在突发事件情况下城市生活垃圾处理应急预案，确保城市生活垃圾的正常清扫、收集、运输和处置", .require⟩
theorem cases_cd9587d1fa35_34 : Cases norm_cd9587d1fa35_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市市容和环境卫生行政主管部门应当根据国家和自治区有关标准，制定道路清扫、保洁以及生活垃圾的收集、运输和处置等环境卫生作业规范，并实施监督管理。 -/
def norm_cd9587d1fa35_35 : Norm := ⟨"城市市容和环境卫生行政主管部门", "根据国家和自治区有关标准，制定道路清扫、保洁以及生活垃圾的收集、运输和处置等环境卫生作业规范，并实施监督管理", .require⟩
theorem cases_cd9587d1fa35_35 : Cases norm_cd9587d1fa35_35 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　城市市容和环境卫生行政主管部门应当根据城市居住人口密度和流动人口数量以及公共场所等特定区域的需要，制定公共厕所建设规划，并按照规定的标准建设、改造或者支持有关单位建设、改造公共厕所。 -/
def norm_cd9587d1fa35_50 : Norm := ⟨"城市市容和环境卫生行政主管部门", "根据城市居住人口密度和流动人口数量以及公共场所等特定区域的需要，制定公共厕所建设规划，并按照规定的标准建设、改造或者支持有关单位建设、改造公共厕所", .require⟩
theorem cases_cd9587d1fa35_50 : Cases norm_cd9587d1fa35_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　环境卫生设施管理部门和使用单位应当做好环境卫生设施的维护工作，保持设施整洁、完好。 -/
def norm_cd9587d1fa35_51 : Norm := ⟨"环境卫生设施管理部门和使用单位", "做好环境卫生设施的维护工作，保持设施整洁、完好", .require⟩
theorem cases_cd9587d1fa35_51 : Cases norm_cd9587d1fa35_51 .aligned .opposed := obligation _ _

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
-/
/- 原文节选　第七条　市城市绿化行政主管部门应当会同市规划行政主管部门根据国土空间规划共同编制城市绿地系统规划，经市人民政府批准后实施。 -/
def norm_0b0dd09056fd_7 : Norm := ⟨"市城市绿化行政主管部门", "会同市规划行政主管部门根据国土空间规划共同编制城市绿地系统规划，经市人民政府批准后实施", .require⟩
theorem cases_0b0dd09056fd_7 : Cases norm_0b0dd09056fd_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当按照批准的绿化工程设计方案组织施工。 -/
def norm_0b0dd09056fd_11 : Norm := ⟨"建设单位", "按照批准的绿化工程设计方案组织施工", .require⟩
theorem cases_0b0dd09056fd_11 : Cases norm_0b0dd09056fd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自改变城市绿化用地性质。 -/
def norm_0b0dd09056fd_14 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化用地性质", .forbid⟩
theorem cases_0b0dd09056fd_14 : Cases norm_0b0dd09056fd_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_0b0dd09056fd_15 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_0b0dd09056fd_15 : Cases norm_0b0dd09056fd_15 .opposed .aligned := prohibition _ _

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
-/
/- 原文节选　第七条　文化和旅游行业组织应当加强行业自律，发挥服务、引导、协调和监督作用，开展职业道德教育和业务培训，提高从业人员素质，建立和完善服务评价机制。 -/
def norm_7fd1e2458ee1_7 : Norm := ⟨"文化和旅游行业组织", "加强行业自律，发挥服务、引导、协调和监督作用，开展职业道德教育和业务培训，提高从业人员素质，建立和完善服务评价机制", .require⟩
theorem cases_7fd1e2458ee1_7 : Cases norm_7fd1e2458ee1_7 .aligned .opposed := obligation _ _

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
-/
/- 原文节选　第六条　村民委员会应当组织村民参与法治乡村建设，组织实施村民自治章程、村规民约，依法开展民主选举、民主协商、民主决策、民主管理、民主监督等工作。 -/
def norm_64aa5dbb1016_6 : Norm := ⟨"村民委员会", "组织村民参与法治乡村建设，组织实施村民自治章程、村规民约，依法开展民主选举、民主协商、民主决策、民主管理、民主监督等工作", .require⟩
theorem cases_64aa5dbb1016_6 : Cases norm_64aa5dbb1016_6 .aligned .opposed := obligation _ _

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
-/
/- 原文节选　第七条　各级人民政府及有关部门应当开展秸秆露天禁烧和综合利用宣传教育。 -/
def norm_3d3bfb6d609e_7 : Norm := ⟨"各级人民政府及有关部门", "开展秸秆露天禁烧和综合利用宣传教育", .require⟩
theorem cases_3d3bfb6d609e_7 : Cases norm_3d3bfb6d609e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当组织建立市、县（市、区）、镇（街道）、村（社区）、村民小组（自然村、屯）五级网格化秸秆露天禁烧监管体系，制定、落实秸秆露天禁烧网格化监管方案，建立秸秆露天禁烧值班制度，开展秸秆露天禁烧巡查督查。 -/
def norm_3d3bfb6d609e_12 : Norm := ⟨"市人民政府", "组织建立市、县（市、区）、镇（街道）、村（社区）、村民小组（自然村、屯）五级网格化秸秆露天禁烧监管体系，制定、落实秸秆露天禁烧网格化监管方案，建立秸秆露天禁烧值班制度，开展秸秆露天禁烧巡查督查", .require⟩
theorem cases_3d3bfb6d609e_12 : Cases norm_3d3bfb6d609e_12 .aligned .opposed := obligation _ _

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
-/
/- 原文节选　第十五条　市人民代表大会常务委员会法制工作机构应当在每年十月向市人民政府、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会、市人民代表大会代表、政协委员和社会公开征集下一年度的立法计划项目建议。 -/
def norm_ff8c0b74d175_15 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "在每年十月向市人民政府、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会、市人民代表大会代表、政协委员和社会公开征集下一年度的立法计划项目建议", .require⟩
theorem cases_ff8c0b74d175_15 : Cases norm_ff8c0b74d175_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　常务委员会法制工作机构应当会同有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门，对各方面提出的立法计划项目建议进行研究、论证、评估，并征求常务委员会组成人员及县（市、区）人民代表大会常务委员会、人民政府意见后，于每年十二月前拟订下一年度的立法计划草案。 -/
def norm_ff8c0b74d175_16 : Norm := ⟨"常务委员会法制工作机构", "会同有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门，对各方面提出的立法计划项目建议进行研究、论证、评估，并征求常务委员会组成人员及县（市、区）人民代表大会常务委员会、人民政府意见后，于每年十二月前拟订下一年度的立法计划草案", .require⟩
theorem cases_ff8c0b74d175_16 : Cases norm_ff8c0b74d175_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当就立法规划和立法计划与市人民代表大会及其常务委员会做好衔接工作，统筹协调立法项目建议的征集、立法规划和立法计划的执行。 -/
def norm_ff8c0b74d175_17 : Norm := ⟨"市人民政府", "就立法规划和立法计划与市人民代表大会及其常务委员会做好衔接工作，统筹协调立法项目建议的征集、立法规划和立法计划的执行", .require⟩
theorem cases_ff8c0b74d175_17 : Cases norm_ff8c0b74d175_17 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会法制工作机构应当及时将自治区人民代表大会常务委员会审议本市地方性法规的结果向常务委员会报告。 -/
def norm_ff8c0b74d175_57 : Norm := ⟨"常务委员会法制工作机构", "及时将自治区人民代表大会常务委员会审议本市地方性法规的结果向常务委员会报告", .require⟩
theorem cases_ff8c0b74d175_57 : Cases norm_ff8c0b74d175_57 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_ff8c0b74d175_79 : Norm := ⟨"市人民代表大会及其常务委员会", "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_ff8c0b74d175_79 : Cases norm_ff8c0b74d175_79 .aligned .opposed := obligation _ _

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
-/
/- 原文节选　第七条　绩效管理工作机构应当运用现代信息技术推进绩效工作全过程数据管理。 -/
def norm_9e157b928472_7 : Norm := ⟨"绩效管理工作机构", "运用现代信息技术推进绩效工作全过程数据管理", .require⟩
theorem cases_9e157b928472_7 : Cases norm_9e157b928472_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　绩效责任单位应当将年度绩效目标逐级分解，落实到具体部门和岗位，有序推进工作，并将阶段性进展情况报送同级绩效管理工作机构。 -/
def norm_9e157b928472_13 : Norm := ⟨"绩效责任单位", "将年度绩效目标逐级分解，落实到具体部门和岗位，有序推进工作，并将阶段性进展情况报送同级绩效管理工作机构", .require⟩
theorem cases_9e157b928472_13 : Cases norm_9e157b928472_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　绩效责任单位应当根据评分标准，对考评指标完成情况进行自查自评，并将自评情况报送绩效管理考评单位和同级绩效管理工作机构。 -/
def norm_9e157b928472_16 : Norm := ⟨"绩效责任单位", "根据评分标准，对考评指标完成情况进行自查自评，并将自评情况报送绩效管理考评单位和同级绩效管理工作机构", .require⟩
theorem cases_9e157b928472_16 : Cases norm_9e157b928472_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　绩效管理工作机构应当组织绩效管理考评单位对绩效责任单位年度绩效目标的完成情况以及实际效果进行考核评分。 -/
def norm_9e157b928472_17 : Norm := ⟨"绩效管理工作机构", "组织绩效管理考评单位对绩效责任单位年度绩效目标的完成情况以及实际效果进行考核评分", .require⟩
theorem cases_9e157b928472_17 : Cases norm_9e157b928472_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　绩效管理工作机构应当对绩效责任单位考评情况进行综合分析，形成年度绩效考评报告并反馈绩效责任单位。 -/
def norm_9e157b928472_24 : Norm := ⟨"绩效管理工作机构", "对绩效责任单位考评情况进行综合分析，形成年度绩效考评报告并反馈绩效责任单位", .require⟩
theorem cases_9e157b928472_24 : Cases norm_9e157b928472_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　绩效责任单位应当根据绩效管理工作机构反馈的年度绩效考评报告提出的问题制定和落实整改措施。 -/
def norm_9e157b928472_25 : Norm := ⟨"绩效责任单位", "根据绩效管理工作机构反馈的年度绩效考评报告提出的问题制定和落实整改措施", .require⟩
theorem cases_9e157b928472_25 : Cases norm_9e157b928472_25 .aligned .opposed := obligation _ _

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
-/
/- 原文节选　第四条　市人民政府应当加强对苏烟水库饮用水水源保护工作的组织领导，将保护工作纳入国民经济和社会发展规划，建立保护目标管理责任制、联合协调机制和考核评价制度。 -/
def norm_f9cf6eaa915d_4 : Norm := ⟨"市人民政府", "加强对苏烟水库饮用水水源保护工作的组织领导，将保护工作纳入国民经济和社会发展规划，建立保护目标管理责任制、联合协调机制和考核评价制度", .require⟩
theorem cases_f9cf6eaa915d_4 : Cases norm_f9cf6eaa915d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农业农村主管部门应当推广测土配方施肥、生物防治技术，指导农业生产者施用有机肥料，做好农用薄膜等农业生产废弃物回收，防止农业面源污染。 -/
def norm_f9cf6eaa915d_15 : Norm := ⟨"农业农村主管部门", "推广测土配方施肥、生物防治技术，指导农业生产者施用有机肥料，做好农用薄膜等农业生产废弃物回收，防止农业面源污染", .require⟩
theorem cases_f9cf6eaa915d_15 : Cases norm_f9cf6eaa915d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　苏烟水库饮用水水源保护区范围内各级人民政府应当加强农村生活污水处理设施建设，采取控源截污等措施，对未纳入城镇污水集中处理设施的农村生活污水进行就近净化处理。 -/
def norm_f9cf6eaa915d_17 : Norm := ⟨"苏烟水库饮用水水源保护区范围内各级人民政府", "加强农村生活污水处理设施建设，采取控源截污等措施，对未纳入城镇污水集中处理设施的农村生活污水进行就近净化处理", .require⟩
theorem cases_f9cf6eaa915d_17 : Cases norm_f9cf6eaa915d_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
