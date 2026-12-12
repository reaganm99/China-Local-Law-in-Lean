import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
-/
/- 原文节选　第二十四条　市人民政府应当组织设立犬只收容救助场所，负责收容、免疫和依法处置流浪犬只、没收犬只。 -/
def norm_87a1d7fc743c_24 : Norm := ⟨"市人民政府", "组织设立犬只收容救助场所，负责收容、免疫和依法处置流浪犬只、没收犬只", .require⟩
theorem cases_87a1d7fc743c_24 : Cases norm_87a1d7fc743c_24 .aligned .opposed := obligation _ _

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
-/
/- 原文节选　第五条　市人民政府应当加强对合浦汉墓群保护工作的领导，建立合浦汉墓群保护协调机制，统筹解决合浦汉墓群保护的政策制定、展示利用、环境整治、资金投入等重大事项。 -/
def norm_8db319d20e08_5 : Norm := ⟨"市人民政府", "加强对合浦汉墓群保护工作的领导，建立合浦汉墓群保护协调机制，统筹解决合浦汉墓群保护的政策制定、展示利用、环境整治、资金投入等重大事项", .require⟩
theorem cases_8db319d20e08_5 : Cases norm_8db319d20e08_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　合浦县人民政府应当根据合浦汉墓群保护总体规划对合浦汉墓群的保护范围和建设控制地带进行边界核定。 -/
def norm_8db319d20e08_15 : Norm := ⟨"合浦县人民政府", "根据合浦汉墓群保护总体规划对合浦汉墓群的保护范围和建设控制地带进行边界核定", .require⟩
theorem cases_8db319d20e08_15 : Cases norm_8db319d20e08_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　合浦县人民政府应当建立健全合浦汉墓群文物安全责任制，制定实施合浦汉墓群文物安全事故防范方案，制定落实合浦汉墓群保护突发事件应急预案，定期组织检查，及时发现并消除文物安全隐患。 -/
def norm_8db319d20e08_16 : Norm := ⟨"合浦县人民政府", "建立健全合浦汉墓群文物安全责任制，制定实施合浦汉墓群文物安全事故防范方案，制定落实合浦汉墓群保护突发事件应急预案，定期组织检查，及时发现并消除文物安全隐患", .require⟩
theorem cases_8db319d20e08_16 : Cases norm_8db319d20e08_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　合浦县人民政府应当在合浦汉墓群的保护范围边界设置保护标志及其说明、界标、标志碑和其他保护设施，在建设控制地带边界设置界标和标志碑。 -/
def norm_8db319d20e08_18 : Norm := ⟨"合浦县人民政府", "在合浦汉墓群的保护范围边界设置保护标志及其说明、界标、标志碑和其他保护设施，在建设控制地带边界设置界标和标志碑", .require⟩
theorem cases_8db319d20e08_18 : Cases norm_8db319d20e08_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　合浦县人民政府文物行政部门及合浦汉墓群管理机构应当运用新技术、新材料、新方法提升展示水平，利用合浦汉墓群文物资源开展教育教学、社会实践活动，发挥社会服务功能。 -/
def norm_8db319d20e08_27 : Norm := ⟨"合浦县人民政府文物行政部门及合浦汉墓群管理机构", "运用新技术、新材料、新方法提升展示水平，利用合浦汉墓群文物资源开展教育教学、社会实践活动，发挥社会服务功能", .require⟩
theorem cases_8db319d20e08_27 : Cases norm_8db319d20e08_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　合浦县人民政府文物行政部门及合浦汉墓群管理机构应当利用合浦汉墓群文物资源开展相关专业领域的理论及应用研究，提高业务水平，促进专业人才的成长，并为高等学校、科研机构和专家学者等开展科学研究提供支持和帮助。 -/
def norm_8db319d20e08_28 : Norm := ⟨"合浦县人民政府文物行政部门及合浦汉墓群管理机构", "利用合浦汉墓群文物资源开展相关专业领域的理论及应用研究，提高业务水平，促进专业人才的成长，并为高等学校、科研机构和专家学者等开展科学研究提供支持和帮助", .require⟩
theorem cases_8db319d20e08_28 : Cases norm_8db319d20e08_28 .aligned .opposed := obligation _ _

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
-/
/- 原文节选　第七条　市容环境卫生行政主管部门应当会同有关部门，结合实际制定严于国家和自治区规定的城市容貌和环境卫生作业标准，编制城市市容和环境卫生设施、城市照明设施和户外广告设施等专项规划，报市人民政府批准后公布实施。 -/
def norm_1a2c3b94b74e_7 : Norm := ⟨"市容环境卫生行政主管部门", "会同有关部门，结合实际制定严于国家和自治区规定的城市容貌和环境卫生作业标准，编制城市市容和环境卫生设施、城市照明设施和户外广告设施等专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_1a2c3b94b74e_7 : Cases norm_1a2c3b94b74e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施。 -/
def norm_1a2c3b94b74e_14 : Norm := ⟨"任何单位和个人", "在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_1a2c3b94b74e_14 : Cases norm_1a2c3b94b74e_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路、桥梁、广场等公共区域或者在道路规划红线、现状道路边线与建筑物外缘之间的开放式场地从事摆卖、加工、修配、餐饮、表演、促销等经营活动。 -/
def norm_1a2c3b94b74e_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、桥梁、广场等公共区域或者在道路规划红线、现状道路边线与建筑物外缘之间的开放式场地从事摆卖、加工、修配、餐饮、表演、促销等经营活动", .forbid⟩
theorem cases_1a2c3b94b74e_18 : Cases norm_1a2c3b94b74e_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　主要街道两侧的店铺经营者不得在店铺门（窗）垂直投影线以外和骑楼公共通道从事经营活动，摆放广告牌、灯箱或者展示商品、堆放货物。 -/
def norm_1a2c3b94b74e_19 : Norm := ⟨"主要街道两侧的店铺经营者", "在店铺门（窗）垂直投影线以外和骑楼公共通道从事经营活动，摆放广告牌、灯箱或者展示商品、堆放货物", .forbid⟩
theorem cases_1a2c3b94b74e_19 : Cases norm_1a2c3b94b74e_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得擅自挖掘城市道路。 -/
def norm_1a2c3b94b74e_20 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路", .forbid⟩
theorem cases_1a2c3b94b74e_20 : Cases norm_1a2c3b94b74e_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　市容环境卫生行政主管部门应当选择适当地点设置公共信息栏，方便公众发布信息，并负责管理和保洁。 -/
def norm_1a2c3b94b74e_25 : Norm := ⟨"市容环境卫生行政主管部门", "选择适当地点设置公共信息栏，方便公众发布信息，并负责管理和保洁", .require⟩
theorem cases_1a2c3b94b74e_25 : Cases norm_1a2c3b94b74e_25 .aligned .opposed := obligation _ _

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
-/
/- 原文节选　第七条　市城市绿化行政主管部门应当会同市规划行政主管部门，共同组织编制城市绿地系统规划，报市人民政府批准，纳入国土空间总体规划。 -/
def norm_5beb8b9688e2_7 : Norm := ⟨"市城市绿化行政主管部门", "会同市规划行政主管部门，共同组织编制城市绿地系统规划，报市人民政府批准，纳入国土空间总体规划", .require⟩
theorem cases_5beb8b9688e2_7 : Cases norm_5beb8b9688e2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位必须按照批准的设计方案进行施工。 -/
def norm_5beb8b9688e2_13 : Norm := ⟨"建设单位", "按照批准的设计方案进行施工", .require⟩
theorem cases_5beb8b9688e2_13 : Cases norm_5beb8b9688e2_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_5beb8b9688e2_21 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_5beb8b9688e2_21 : Cases norm_5beb8b9688e2_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自改变城市绿地的用途，修建通行道路、铺设硬化地面或者设置停车场。 -/
def norm_5beb8b9688e2_25 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地的用途，修建通行道路、铺设硬化地面或者设置停车场", .forbid⟩
theorem cases_5beb8b9688e2_25 : Cases norm_5beb8b9688e2_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　市人民政府应当加强对城市绿地系统规划、城市绿线划定、五年城市绿化规划、年度城市绿化建设计划及实施情况的监督检查。 -/
def norm_5beb8b9688e2_27 : Norm := ⟨"市人民政府", "加强对城市绿地系统规划、城市绿线划定、五年城市绿化规划、年度城市绿化建设计划及实施情况的监督检查", .require⟩
theorem cases_5beb8b9688e2_27 : Cases norm_5beb8b9688e2_27 .aligned .opposed := obligation _ _

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
-/
/- 原文节选　第十七条　民宿经营者应当承担安全生产和消防安全的主体责任，制定安全管理制度和应急预案，设置应急疏散、防火警示等安全图示，配备设备设施的安全使用说明，定期检验、监测和评估用水、用电、用气安全，采取必要措施防止危害发生。 -/
def norm_81b656b923e3_17 : Norm := ⟨"民宿经营者", "承担安全生产和消防安全的主体责任，制定安全管理制度和应急预案，设置应急疏散、防火警示等安全图示，配备设备设施的安全使用说明，定期检验、监测和评估用水、用电、用气安全，采取必要措施防止危害发生", .require⟩
theorem cases_81b656b923e3_17 : Cases norm_81b656b923e3_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化和旅游部门应当指导、引导民宿经营者参加等级评定工作，及时向社会公开民宿名录。 -/
def norm_81b656b923e3_24 : Norm := ⟨"文化和旅游部门", "指导、引导民宿经营者参加等级评定工作，及时向社会公开民宿名录", .require⟩
theorem cases_81b656b923e3_24 : Cases norm_81b656b923e3_24 .aligned .opposed := obligation _ _

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
-/
/- 原文节选　第十二条　市文物行政部门应当组织编制海丝史迹保护名录，对拟纳入保护名录的海丝史迹进行论证，公开征求意见。 -/
def norm_cdb6d0aa831b_12 : Norm := ⟨"市文物行政部门", "组织编制海丝史迹保护名录，对拟纳入保护名录的海丝史迹进行论证，公开征求意见", .require⟩
theorem cases_cdb6d0aa831b_12 : Cases norm_cdb6d0aa831b_12 .aligned .opposed := obligation _ _

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
-/
/- 原文节选　第六条　市人民政府应当建立涠洲岛生态环境保护补偿机制，实行涠洲岛生态资源开发有偿使用和资源补偿制度。 -/
def norm_f3bf2095b7ad_6 : Norm := ⟨"市人民政府", "建立涠洲岛生态环境保护补偿机制，实行涠洲岛生态资源开发有偿使用和资源补偿制度", .require⟩
theorem cases_f3bf2095b7ad_6 : Cases norm_f3bf2095b7ad_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　涠洲岛保护管理机构和市人民政府有关行政主管部门应当加强涠洲岛生态环境保护的宣传教育,普及生态环境保护知识,增强公众生态环境保护意识。 -/
def norm_f3bf2095b7ad_7 : Norm := ⟨"涠洲岛保护管理机构和市人民政府有关行政主管部门", "加强涠洲岛生态环境保护的宣传教育,普及生态环境保护知识,增强公众生态环境保护意识", .require⟩
theorem cases_f3bf2095b7ad_7 : Cases norm_f3bf2095b7ad_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　涠洲岛保护管理机构应当组织采取工程措施或者建造湿地、水源涵养林等生态保护措施，保护涠洲岛饮用水水源，防止污染物排入饮用水水体，保障饮用水安全。 -/
def norm_f3bf2095b7ad_10 : Norm := ⟨"涠洲岛保护管理机构", "组织采取工程措施或者建造湿地、水源涵养林等生态保护措施，保护涠洲岛饮用水水源，防止污染物排入饮用水水体，保障饮用水安全", .require⟩
theorem cases_f3bf2095b7ad_10 : Cases norm_f3bf2095b7ad_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　涠洲岛保护管理机构应当组织完善公共供水管网建设。 -/
def norm_f3bf2095b7ad_11 : Norm := ⟨"涠洲岛保护管理机构", "组织完善公共供水管网建设", .require⟩
theorem cases_f3bf2095b7ad_11 : Cases norm_f3bf2095b7ad_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当鼓励对雨水的收集、利用和对海水的淡化、利用。 -/
def norm_f3bf2095b7ad_12 : Norm := ⟨"市人民政府", "鼓励对雨水的收集、利用和对海水的淡化、利用", .require⟩
theorem cases_f3bf2095b7ad_12 : Cases norm_f3bf2095b7ad_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　涠洲岛保护管理机构应当组织完善污水接收和排放管网建设，对污水集中处理，实现污水达标排放。 -/
def norm_f3bf2095b7ad_13 : Norm := ⟨"涠洲岛保护管理机构", "组织完善污水接收和排放管网建设，对污水集中处理，实现污水达标排放", .require⟩
theorem cases_f3bf2095b7ad_13 : Cases norm_f3bf2095b7ad_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　涠洲岛保护管理机构应当统筹规划，合理设置生产、生活、建筑垃圾、报废车辆及废旧电池的回收、堆放网点，推行垃圾分类收集、统一处理，促进垃圾回收利用。 -/
def norm_f3bf2095b7ad_17 : Norm := ⟨"涠洲岛保护管理机构", "统筹规划，合理设置生产、生活、建筑垃圾、报废车辆及废旧电池的回收、堆放网点，推行垃圾分类收集、统一处理，促进垃圾回收利用", .require⟩
theorem cases_f3bf2095b7ad_17 : Cases norm_f3bf2095b7ad_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　涠洲岛保护管理机构应当根据涠洲岛农业资源和农业生态环境状况，合理安排和调整农业产业结构，鼓励发展生态农业和观光农业，防止农业面源污染，保护和改善农业生态环境。 -/
def norm_f3bf2095b7ad_21 : Norm := ⟨"涠洲岛保护管理机构", "根据涠洲岛农业资源和农业生态环境状况，合理安排和调整农业产业结构，鼓励发展生态农业和观光农业，防止农业面源污染，保护和改善农业生态环境", .require⟩
theorem cases_f3bf2095b7ad_21 : Cases norm_f3bf2095b7ad_21 .aligned .opposed := obligation _ _

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
-/
/- 原文节选　第十一条　市人民政府应当加强与市人民代表大会及其常务委员会立法规划和年度立法计划的衔接工作，统筹协调立法建议项目的征集、立法规划和年度立法计划的执行。 -/
def norm_321b9ca12ad7_11 : Norm := ⟨"市人民政府", "加强与市人民代表大会及其常务委员会立法规划和年度立法计划的衔接工作，统筹协调立法建议项目的征集、立法规划和年度立法计划的执行", .require⟩
theorem cases_321b9ca12ad7_11 : Cases norm_321b9ca12ad7_11 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_321b9ca12ad7_75 : Norm := ⟨"市人民代表大会及其常务委员会", "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_321b9ca12ad7_75 : Cases norm_321b9ca12ad7_75 .aligned .opposed := obligation _ _

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
-/
/- 原文节选　第八条　县（区）网格化服务管理机构应当建立完善领导干部联系指导网格化服务管理工作机制，确定对应片区网格挂点领导和网格指导员，统筹指导协调本片区网格化服务管理工作。 -/
def norm_bd1c3c02e585_8 : Norm := ⟨"县（区）网格化服务管理机构", "建立完善领导干部联系指导网格化服务管理工作机制，确定对应片区网格挂点领导和网格指导员，统筹指导协调本片区网格化服务管理工作", .require⟩
theorem cases_bd1c3c02e585_8 : Cases norm_bd1c3c02e585_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　网格工作人员应当在日常工作中收集单位和个人的诉求。 -/
def norm_bd1c3c02e585_16 : Norm := ⟨"网格工作人员", "在日常工作中收集单位和个人的诉求", .require⟩
theorem cases_bd1c3c02e585_16 : Cases norm_bd1c3c02e585_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网格化服务管理机构应当及时接收诉求，根据职权法定、行业主管、属地管理、分级负责的原则将诉求分派至网格化服务管理联动部门承办。 -/
def norm_bd1c3c02e585_17 : Norm := ⟨"网格化服务管理机构", "及时接收诉求，根据职权法定、行业主管、属地管理、分级负责的原则将诉求分派至网格化服务管理联动部门承办", .require⟩
theorem cases_bd1c3c02e585_17 : Cases norm_bd1c3c02e585_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　网格化服务管理机构应当建立督办和回访机制，督促承办单位限时办结，跟踪网格化服务管理事项办理情况，对未解决的诉求进行重点督办。 -/
def norm_bd1c3c02e585_20 : Norm := ⟨"网格化服务管理机构", "建立督办和回访机制，督促承办单位限时办结，跟踪网格化服务管理事项办理情况，对未解决的诉求进行重点督办", .require⟩
theorem cases_bd1c3c02e585_20 : Cases norm_bd1c3c02e585_20 .aligned .opposed := obligation _ _

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
-/
/- 原文节选　第二十五条　园林主管部门应当对重点历史文化街区保护范围内的树木加强管理，对具有保护价值和纪念意义的树木建立档案，设置标识，增加绿化和环境小品。 -/
def norm_8ac48433caf4_25 : Norm := ⟨"园林主管部门", "对重点历史文化街区保护范围内的树木加强管理，对具有保护价值和纪念意义的树木建立档案，设置标识，增加绿化和环境小品", .require⟩
theorem cases_8ac48433caf4_25 : Cases norm_8ac48433caf4_25 .aligned .opposed := obligation _ _

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
-/
/- 原文节选　第十条　文化和旅游主管部门应当组织认定本级非物质文化遗产代表性项目的保护单位、代表性传承人，并向社会公布。 -/
def norm_167d3175d0d2_10 : Norm := ⟨"文化和旅游主管部门", "组织认定本级非物质文化遗产代表性项目的保护单位、代表性传承人，并向社会公布", .require⟩
theorem cases_167d3175d0d2_10 : Cases norm_167d3175d0d2_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化和旅游主管部门应当建立评估制度，定期对本级非物质文化遗产代表性项目的保护情况及保护单位和代表性传承人履行职责情况进行评估。 -/
def norm_167d3175d0d2_24 : Norm := ⟨"文化和旅游主管部门", "建立评估制度，定期对本级非物质文化遗产代表性项目的保护情况及保护单位和代表性传承人履行职责情况进行评估", .require⟩
theorem cases_167d3175d0d2_24 : Cases norm_167d3175d0d2_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
