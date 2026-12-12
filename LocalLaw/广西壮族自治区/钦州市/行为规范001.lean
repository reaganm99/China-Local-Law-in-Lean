import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
-/
/- 原文节选　第七条　市绿化主管部门应当会同市自然资源主管部门，根据国土空间规划，共同组织编制城市绿地系统规划，报市人民政府批准。 -/
def norm_e36e2f459f74_7 : Norm := ⟨"市绿化主管部门", "会同市自然资源主管部门，根据国土空间规划，共同组织编制城市绿地系统规划，报市人民政府批准", .require⟩
theorem cases_e36e2f459f74_7 : Cases norm_e36e2f459f74_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当有序建设公园绿地，优化补充综合公园、社区公园、专类公园，建设各类口袋公园、微景点等游园，同时构建形成公园绿地、江湖干渠水系和历史人文空间相互串联的绿道网络系统，突出生态人文保护、休闲游憩、运动健身功能。 -/
def norm_e36e2f459f74_12 : Norm := ⟨"市人民政府", "有序建设公园绿地，优化补充综合公园、社区公园、专类公园，建设各类口袋公园、微景点等游园，同时构建形成公园绿地、江湖干渠水系和历史人文空间相互串联的绿道网络系统，突出生态人文保护、休闲游憩、运动健身功能", .require⟩
theorem cases_e36e2f459f74_12 : Cases norm_e36e2f459f74_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市自然资源主管部门应当将绿地率纳入工程建设项目用地规划条件。 -/
def norm_e36e2f459f74_16 : Norm := ⟨"市自然资源主管部门", "将绿地率纳入工程建设项目用地规划条件", .require⟩
theorem cases_e36e2f459f74_16 : Cases norm_e36e2f459f74_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自砍伐、移植树木。 -/
def norm_e36e2f459f74_25 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植树木", .forbid⟩
theorem cases_e36e2f459f74_25 : Cases norm_e36e2f459f74_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_e36e2f459f74_26 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_e36e2f459f74_26 : Cases norm_e36e2f459f74_26 .opposed .aligned := prohibition _ _

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
-/
/- 原文节选　第十五条　市人民政府应当建立钦州传统村落名录。 -/
def norm_7e4f1afb9755_15 : Norm := ⟨"市人民政府", "建立钦州传统村落名录", .require⟩
theorem cases_7e4f1afb9755_15 : Cases norm_7e4f1afb9755_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府应当在传统村落主要出入口设立统一的传统村落保护标志，在传统建筑的旁边设置统一的传统建筑保护标志。 -/
def norm_7e4f1afb9755_20 : Norm := ⟨"县（区）人民政府", "在传统村落主要出入口设立统一的传统村落保护标志，在传统建筑的旁边设置统一的传统建筑保护标志", .require⟩
theorem cases_7e4f1afb9755_20 : Cases norm_7e4f1afb9755_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县（区）人民政府应当按照传统村落保护发展规划的要求，完善传统村落的基础设施和公共服务设施，改善人居环境，提升乡村风貌，促进乡村振兴。 -/
def norm_7e4f1afb9755_28 : Norm := ⟨"县（区）人民政府", "按照传统村落保护发展规划的要求，完善传统村落的基础设施和公共服务设施，改善人居环境，提升乡村风貌，促进乡村振兴", .require⟩
theorem cases_7e4f1afb9755_28 : Cases norm_7e4f1afb9755_28 .aligned .opposed := obligation _ _

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
-/
/- 原文节选　第六条　本市各级人民政府应当结合实际情况，制定相关政策，鼓励、支持、促进农贸市场的建设和升级改造。 -/
def norm_9e8259f8f749_6 : Norm := ⟨"本市各级人民政府", "结合实际情况，制定相关政策，鼓励、支持、促进农贸市场的建设和升级改造", .require⟩
theorem cases_9e8259f8f749_6 : Cases norm_9e8259f8f749_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市市场监督管理部门应当会同商务、自然资源等相关部门制定农贸市场建设标准，报市人民政府批准后公布实施。 -/
def norm_9e8259f8f749_8 : Norm := ⟨"市市场监督管理部门", "会同商务、自然资源等相关部门制定农贸市场建设标准，报市人民政府批准后公布实施", .require⟩
theorem cases_9e8259f8f749_8 : Cases norm_9e8259f8f749_8 .aligned .opposed := obligation _ _

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
-/
/- 原文节选　第十一条　市住房和城乡建设主管部门应当依法编制历史文化街区保护规划，报市人民政府批准后向社会公布。 -/
def norm_c2d1111a3d47_11 : Norm := ⟨"市住房和城乡建设主管部门", "依法编制历史文化街区保护规划，报市人民政府批准后向社会公布", .require⟩
theorem cases_c2d1111a3d47_11 : Cases norm_c2d1111a3d47_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市住房和城乡建设主管部门应当在本条例施行之日起两年内编制完成历史文化街区内建筑的保护图则，并向社会公布。 -/
def norm_c2d1111a3d47_17 : Norm := ⟨"市住房和城乡建设主管部门", "在本条例施行之日起两年内编制完成历史文化街区内建筑的保护图则，并向社会公布", .require⟩
theorem cases_c2d1111a3d47_17 : Cases norm_c2d1111a3d47_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当组织编制历史文化街区的年度保护修缮计划。 -/
def norm_c2d1111a3d47_18 : Norm := ⟨"市人民政府", "组织编制历史文化街区的年度保护修缮计划", .require⟩
theorem cases_c2d1111a3d47_18 : Cases norm_c2d1111a3d47_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当在历史文化街区核心保护范围的主要出入口设置标志牌，在历史建筑主入口一侧设置保护标志。 -/
def norm_c2d1111a3d47_23 : Norm := ⟨"市人民政府", "在历史文化街区核心保护范围的主要出入口设置标志牌，在历史建筑主入口一侧设置保护标志", .require⟩
theorem cases_c2d1111a3d47_23 : Cases norm_c2d1111a3d47_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市文化广电体育旅游主管部门应当组织对历史文化街区的刘永福、冯子材民族英雄文化，骑楼建筑文化，民俗文化以及其他文化元素进行挖掘、整理。 -/
def norm_c2d1111a3d47_29 : Norm := ⟨"市文化广电体育旅游主管部门", "组织对历史文化街区的刘永福、冯子材民族英雄文化，骑楼建筑文化，民俗文化以及其他文化元素进行挖掘、整理", .require⟩
theorem cases_c2d1111a3d47_29 : Cases norm_c2d1111a3d47_29 .aligned .opposed := obligation _ _

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
-/
/- 原文节选　第十一条　市人民政府应当根据坭兴陶土资源的储量、分布情况等划定坭兴陶土资源保护区范围，设置保护标志，并向社会公布。 -/
def norm_5dae1cc927b7_11 : Norm := ⟨"市人民政府", "根据坭兴陶土资源的储量、分布情况等划定坭兴陶土资源保护区范围，设置保护标志，并向社会公布", .require⟩
theorem cases_5dae1cc927b7_11 : Cases norm_5dae1cc927b7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府国土资源主管部门应当根据本市矿产资源总体规划和坭兴陶土资源保护专项规划，结合坭兴陶产业发展需求，会同有关部门制定坭兴陶土资源开采计划，经市人民政府批准后实施。 -/
def norm_5dae1cc927b7_13 : Norm := ⟨"市人民政府国土资源主管部门", "根据本市矿产资源总体规划和坭兴陶土资源保护专项规划，结合坭兴陶产业发展需求，会同有关部门制定坭兴陶土资源开采计划，经市人民政府批准后实施", .require⟩
theorem cases_5dae1cc927b7_13 : Cases norm_5dae1cc927b7_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府质量技术监督主管部门应当制定坭兴陶原料地方标准，引导坭兴陶土资源开采者、销售者建立健全内部质量管理制度。 -/
def norm_5dae1cc927b7_25 : Norm := ⟨"市人民政府质量技术监督主管部门", "制定坭兴陶原料地方标准，引导坭兴陶土资源开采者、销售者建立健全内部质量管理制度", .require⟩
theorem cases_5dae1cc927b7_25 : Cases norm_5dae1cc927b7_25 .aligned .opposed := obligation _ _

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
-/
/- 原文节选　第十二条　任何单位和个人不得擅自在城市道路路缘、隔离带以及人行道上修建固定的斜坡、路阶。 -/
def norm_b837ab368e97_12 : Norm := ⟨"任何单位和个人", "擅自在城市道路路缘、隔离带以及人行道上修建固定的斜坡、路阶", .forbid⟩
theorem cases_b837ab368e97_12 : Cases norm_b837ab368e97_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　任何单位和个人不得擅自占用城市道路、桥梁、广场以及其他公共场所从事摆卖、加工、修配、餐饮、表演、促销、废旧物品回收以及车辆清洗、维修、出租、销售等经营活动。 -/
def norm_b837ab368e97_15 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、桥梁、广场以及其他公共场所从事摆卖、加工、修配、餐饮、表演、促销、废旧物品回收以及车辆清洗、维修、出租、销售等经营活动", .forbid⟩
theorem cases_b837ab368e97_15 : Cases norm_b837ab368e97_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自移动或者损坏垃圾收集容器等公共环境卫生设施。 -/
def norm_b837ab368e97_26 : Norm := ⟨"任何单位和个人", "擅自移动或者损坏垃圾收集容器等公共环境卫生设施", .forbid⟩
theorem cases_b837ab368e97_26 : Cases norm_b837ab368e97_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　市容和环境卫生行政主管部门应当根据大件垃圾产生量、收集频率合理规划和设置大件垃圾收集场所。 -/
def norm_b837ab368e97_27 : Norm := ⟨"市容和环境卫生行政主管部门", "根据大件垃圾产生量、收集频率合理规划和设置大件垃圾收集场所", .require⟩
theorem cases_b837ab368e97_27 : Cases norm_b837ab368e97_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　产生大件垃圾的单位和个人应当将大件垃圾投放至大件垃圾收集场所，或者通过电话、网络预约环境卫生专业单位或者从事城市生活垃圾经营性清扫、收集、运输服务的企业上门清运或者回收。 -/
def norm_b837ab368e97_28 : Norm := ⟨"产生大件垃圾的单位和个人", "将大件垃圾投放至大件垃圾收集场所，或者通过电话、网络预约环境卫生专业单位或者从事城市生活垃圾经营性清扫、收集、运输服务的企业上门清运或者回收", .require⟩
theorem cases_b837ab368e97_28 : Cases norm_b837ab368e97_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得向城市水域、干渠倾倒、乱扔垃圾，丢弃动物尸体、树木枝叶或者其他废弃物。 -/
def norm_b837ab368e97_34 : Norm := ⟨"任何单位和个人", "向城市水域、干渠倾倒、乱扔垃圾，丢弃动物尸体、树木枝叶或者其他废弃物", .forbid⟩
theorem cases_b837ab368e97_34 : Cases norm_b837ab368e97_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　市容和环境卫生行政主管部门应当根据潮汐和水位特点，合理安排保洁人员及时清理海面、江河水面及沿岸的垃圾、枯枝、水葫芦等漂浮废物。 -/
def norm_b837ab368e97_35 : Norm := ⟨"市容和环境卫生行政主管部门", "根据潮汐和水位特点，合理安排保洁人员及时清理海面、江河水面及沿岸的垃圾、枯枝、水葫芦等漂浮废物", .require⟩
theorem cases_b837ab368e97_35 : Cases norm_b837ab368e97_35 .aligned .opposed := obligation _ _

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
-/
/- 原文节选　第十一条　常务委员会法制工作机构应当在每年第三季度向市人民政府及其有关部门、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会、市人民代表大会代表和社会公开征集下一年度的立法项目的建议。 -/
def norm_43791976b6d3_11 : Norm := ⟨"常务委员会法制工作机构", "在每年第三季度向市人民政府及其有关部门、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会、市人民代表大会代表和社会公开征集下一年度的立法项目的建议", .require⟩
theorem cases_43791976b6d3_11 : Cases norm_43791976b6d3_11 .aligned .opposed := obligation _ _

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
-/
/- 原文节选　第七条　绩效管理工作机构应当会同考评单位、责任单位就目标制定、过程管理、考核评价、改进提升等建立协同会商机制。 -/
def norm_92d9d18e5196_7 : Norm := ⟨"绩效管理工作机构", "会同考评单位、责任单位就目标制定、过程管理、考核评价、改进提升等建立协同会商机制", .require⟩
theorem cases_92d9d18e5196_7 : Cases norm_92d9d18e5196_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　绩效管理工作机构应当运用现代信息技术推进绩效工作全过程数据管理。 -/
def norm_92d9d18e5196_9 : Norm := ⟨"绩效管理工作机构", "运用现代信息技术推进绩效工作全过程数据管理", .require⟩
theorem cases_92d9d18e5196_9 : Cases norm_92d9d18e5196_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　责任单位应当及时将年度绩效目标进行分解，定期将年度绩效目标进展情况报送同级绩效管理工作机构、考评单位。 -/
def norm_92d9d18e5196_14 : Norm := ⟨"责任单位", "及时将年度绩效目标进行分解，定期将年度绩效目标进展情况报送同级绩效管理工作机构、考评单位", .require⟩
theorem cases_92d9d18e5196_14 : Cases norm_92d9d18e5196_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　责任单位应当根据评分标准，对年度绩效目标完成情况进行自查自评，并将自评情况报送同级绩效管理工作机构以及考评单位。 -/
def norm_92d9d18e5196_17 : Norm := ⟨"责任单位", "根据评分标准，对年度绩效目标完成情况进行自查自评，并将自评情况报送同级绩效管理工作机构以及考评单位", .require⟩
theorem cases_92d9d18e5196_17 : Cases norm_92d9d18e5196_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　绩效管理工作机构应当组织考评单位对责任单位年度绩效目标的完成情况以及实际效果进行考核评分。 -/
def norm_92d9d18e5196_18 : Norm := ⟨"绩效管理工作机构", "组织考评单位对责任单位年度绩效目标的完成情况以及实际效果进行考核评分", .require⟩
theorem cases_92d9d18e5196_18 : Cases norm_92d9d18e5196_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　绩效管理工作机构应当采取问卷调查、访谈等方式，组织社会公众、管理服务对象等，对责任单位工作落实、发展成效、服务质量等情况进行满意度评价，并建立满意度评价意见反馈机制。 -/
def norm_92d9d18e5196_19 : Norm := ⟨"绩效管理工作机构", "采取问卷调查、访谈等方式，组织社会公众、管理服务对象等，对责任单位工作落实、发展成效、服务质量等情况进行满意度评价，并建立满意度评价意见反馈机制", .require⟩
theorem cases_92d9d18e5196_19 : Cases norm_92d9d18e5196_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　绩效管理工作机构应当按照程序报请批准后确定考评结果。 -/
def norm_92d9d18e5196_24 : Norm := ⟨"绩效管理工作机构", "按照程序报请批准后确定考评结果", .require⟩
theorem cases_92d9d18e5196_24 : Cases norm_92d9d18e5196_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　责任单位应当根据绩效管理工作机构反馈的问题，制定和落实整改措施。 -/
def norm_92d9d18e5196_28 : Norm := ⟨"责任单位", "根据绩效管理工作机构反馈的问题，制定和落实整改措施", .require⟩
theorem cases_92d9d18e5196_28 : Cases norm_92d9d18e5196_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　绩效管理工作机构应当加强对责任单位整改情况的跟踪督促，并将重点整改目标交由考评单位、责任单位列入下一年度绩效目标。 -/
def norm_92d9d18e5196_29 : Norm := ⟨"绩效管理工作机构", "加强对责任单位整改情况的跟踪督促，并将重点整改目标交由考评单位、责任单位列入下一年度绩效目标", .require⟩
theorem cases_92d9d18e5196_29 : Cases norm_92d9d18e5196_29 .aligned .opposed := obligation _ _

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
-/
/- 原文节选　第七条　市水行政主管部门应当会同市自然资源、住房城乡建设、城市管理等主管部门,在本条例施行之日起三个月内依法完成青年水闸东西干渠管理范围、保护范围划定，报市人民政府批准后公布实施。 -/
def norm_47ceeebc13d5_7 : Norm := ⟨"市水行政主管部门", "会同市自然资源、住房城乡建设、城市管理等主管部门,在本条例施行之日起三个月内依法完成青年水闸东西干渠管理范围、保护范围划定，报市人民政府批准后公布实施", .require⟩
theorem cases_47ceeebc13d5_7 : Cases norm_47ceeebc13d5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市自然资源主管部门应当会同市生态环境、住房城乡建设、水行政、城市管理等主管部门，在本条例施行之日起三个月内依法完成青年水闸东西干渠管理利用专项规划编制，报市人民政府批准后公布实施。 -/
def norm_47ceeebc13d5_9 : Norm := ⟨"市自然资源主管部门", "会同市生态环境、住房城乡建设、水行政、城市管理等主管部门，在本条例施行之日起三个月内依法完成青年水闸东西干渠管理利用专项规划编制，报市人民政府批准后公布实施", .require⟩
theorem cases_47ceeebc13d5_9 : Cases norm_47ceeebc13d5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当组织相关主管部门，在青年水闸东西干渠渠首、终点、闸口等地点设置公告牌。 -/
def norm_47ceeebc13d5_12 : Norm := ⟨"市人民政府", "组织相关主管部门，在青年水闸东西干渠渠首、终点、闸口等地点设置公告牌", .require⟩
theorem cases_47ceeebc13d5_12 : Cases norm_47ceeebc13d5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当按照青年水闸东西干渠管理利用专项规划确定的整治目标，制订青年水闸东西干渠整治年度计划并组织实施。 -/
def norm_47ceeebc13d5_18 : Norm := ⟨"市人民政府", "按照青年水闸东西干渠管理利用专项规划确定的整治目标，制订青年水闸东西干渠整治年度计划并组织实施", .require⟩
theorem cases_47ceeebc13d5_18 : Cases norm_47ceeebc13d5_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府相关主管部门应当对青年水闸东西干渠两岸的公用设施进行维护管理和定期检查维修，保证公用设施安全使用。 -/
def norm_47ceeebc13d5_19 : Norm := ⟨"市人民政府相关主管部门", "对青年水闸东西干渠两岸的公用设施进行维护管理和定期检查维修，保证公用设施安全使用", .require⟩
theorem cases_47ceeebc13d5_19 : Cases norm_47ceeebc13d5_19 .aligned .opposed := obligation _ _

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
-/
/- 原文节选　第二十五条　饮用水水源调水工程管护机构以及经营企业应当加强调水取水口水质监测工作，建立健全调水水质监测体系，实时监测。 -/
def norm_6f5d7de4f754_25 : Norm := ⟨"饮用水水源调水工程管护机构以及经营企业", "加强调水取水口水质监测工作，建立健全调水水质监测体系，实时监测", .require⟩
theorem cases_6f5d7de4f754_25 : Cases norm_6f5d7de4f754_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
