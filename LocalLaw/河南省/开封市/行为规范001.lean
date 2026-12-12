import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
-/
/- 原文节选　第七条　市人民政府应当组织编制开封古城保护与修缮规划、历史文化街区保护规划。 -/
def norm_fdace2a45291_7 : Norm := ⟨"市人民政府", "组织编制开封古城保护与修缮规划、历史文化街区保护规划", .require⟩
theorem cases_fdace2a45291_7 : Cases norm_fdace2a45291_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当控制开封古城开发总量、空间尺度、建筑体量、建筑高度、建筑色彩，划定开封古城外围区域建设控制地带和环境协调区，分别制定建设控制要求。 -/
def norm_fdace2a45291_14 : Norm := ⟨"市人民政府", "控制开封古城开发总量、空间尺度、建筑体量、建筑高度、建筑色彩，划定开封古城外围区域建设控制地带和环境协调区，分别制定建设控制要求", .require⟩
theorem cases_fdace2a45291_14 : Cases norm_fdace2a45291_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市住房和城乡建设主管部门应当会同市文物行政主管部门、市自然资源和规划等部门，制定历史建筑保护导则。 -/
def norm_fdace2a45291_24 : Norm := ⟨"市住房和城乡建设主管部门", "会同市文物行政主管部门、市自然资源和规划等部门，制定历史建筑保护导则", .require⟩
theorem cases_fdace2a45291_24 : Cases norm_fdace2a45291_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当制定开封古城保护范围内的非物质文化遗产保护传承扶持政策，安排财政专项资金用于非物质文化遗产的普查、征集、抢救、研究、传播、宣传教育等工作。 -/
def norm_fdace2a45291_31 : Norm := ⟨"市人民政府", "制定开封古城保护范围内的非物质文化遗产保护传承扶持政策，安排财政专项资金用于非物质文化遗产的普查、征集、抢救、研究、传播、宣传教育等工作", .require⟩
theorem cases_fdace2a45291_31 : Cases norm_fdace2a45291_31 .aligned .opposed := obligation _ _

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
-/
/- 原文节选　第二十一条　市人民政府应当组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费、服务性收费和政府性基金清单，并向社会公布。 -/
def norm_07ae270b0e0c_21 : Norm := ⟨"市人民政府", "组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费、服务性收费和政府性基金清单，并向社会公布", .require⟩
theorem cases_07ae270b0e0c_21 : Cases norm_07ae270b0e0c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当在住宅建设项目施工现场和房屋销售现场，公示配建中小学校、幼儿园的办学性质、规模和标准、计划开工和计划竣工日期等信息。 -/
def norm_07ae270b0e0c_25 : Norm := ⟨"建设单位", "在住宅建设项目施工现场和房屋销售现场，公示配建中小学校、幼儿园的办学性质、规模和标准、计划开工和计划竣工日期等信息", .require⟩
theorem cases_07ae270b0e0c_25 : Cases norm_07ae270b0e0c_25 .aligned .opposed := obligation _ _

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
-/
/- 原文节选　第八条　市人民政府应当建立统一的公共资源交易管理制度，实施目录清单管理，建立健全公共资源交易公共服务统一平台，全面推行公共资源交易全流程电子化。 -/
def norm_d65569935e14_8 : Norm := ⟨"市人民政府", "建立统一的公共资源交易管理制度，实施目录清单管理，建立健全公共资源交易公共服务统一平台，全面推行公共资源交易全流程电子化", .require⟩
theorem cases_d65569935e14_8 : Cases norm_d65569935e14_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府政务信息管理部门应当建立全市统一的政务数据平台，会同市场监管部门推进政务数据的标准化建设。 -/
def norm_d65569935e14_15 : Norm := ⟨"市人民政府政务信息管理部门", "建立全市统一的政务数据平台，会同市场监管部门推进政务数据的标准化建设", .require⟩
theorem cases_d65569935e14_15 : Cases norm_d65569935e14_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府政务信息管理部门应当会同相关行政管理部门编制全市统一的经营主体监管事项目录清单，明确监管的主体、对象、内容、范围、措施、处理方式和监管责任等。 -/
def norm_d65569935e14_27 : Norm := ⟨"市人民政府政务信息管理部门", "会同相关行政管理部门编制全市统一的经营主体监管事项目录清单，明确监管的主体、对象、内容、范围、措施、处理方式和监管责任等", .require⟩
theorem cases_d65569935e14_27 : Cases norm_d65569935e14_27 .aligned .opposed := obligation _ _

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
-/
/- 原文节选　第五条　市人民政府应当加强停车管理工作的组织领导，建立工作协调机制，统筹解决停车管理中的重大问题。 -/
def norm_222aa06450e5_5 : Norm := ⟨"市人民政府", "加强停车管理工作的组织领导，建立工作协调机制，统筹解决停车管理中的重大问题", .require⟩
theorem cases_222aa06450e5_5 : Cases norm_222aa06450e5_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　互联网租赁非机动车经营者应当规范用户的停车行为，及时清理、回收违法停放车辆和故障、破损车辆。 -/
def norm_222aa06450e5_38 : Norm := ⟨"互联网租赁非机动车经营者", "规范用户的停车行为，及时清理、回收违法停放车辆和故障、破损车辆", .require⟩
theorem cases_222aa06450e5_38 : Cases norm_222aa06450e5_38 .aligned .opposed := obligation _ _

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
-/
/- 原文节选　第八条　城市供水行政主管部门应当加强对城市供水工程建设的监管。 -/
def norm_d585e90fe0a9_8 : Norm := ⟨"城市供水行政主管部门", "加强对城市供水工程建设的监管", .require⟩
theorem cases_d585e90fe0a9_8 : Cases norm_d585e90fe0a9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市供水行政主管部门应当按照国家、省有关规定，对新建住宅小区内供水设施设备的建设提出技术要求。 -/
def norm_d585e90fe0a9_11 : Norm := ⟨"城市供水行政主管部门", "按照国家、省有关规定，对新建住宅小区内供水设施设备的建设提出技术要求", .require⟩
theorem cases_d585e90fe0a9_11 : Cases norm_d585e90fe0a9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城市供水行政主管部门应当按照国家技术规范划定城市公共供水设施安全保护范围。 -/
def norm_d585e90fe0a9_16 : Norm := ⟨"城市供水行政主管部门", "按照国家技术规范划定城市公共供水设施安全保护范围", .require⟩
theorem cases_d585e90fe0a9_16 : Cases norm_d585e90fe0a9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市公共供水单位应当提供安全便捷、公开透明、持续稳定、价格合理、计量准确的供水服务，建立线上线下等多种渠道，为用户报装申请、维修、缴费等提供便利服务。 -/
def norm_d585e90fe0a9_25 : Norm := ⟨"城市公共供水单位", "提供安全便捷、公开透明、持续稳定、价格合理、计量准确的供水服务，建立线上线下等多种渠道，为用户报装申请、维修、缴费等提供便利服务", .require⟩
theorem cases_d585e90fe0a9_25 : Cases norm_d585e90fe0a9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　住宅小区二次供水设施运行管理单位应当每半年至少对储水等相关设施进行一次清洗消毒，并建立清洗消毒档案。 -/
def norm_d585e90fe0a9_36 : Norm := ⟨"住宅小区二次供水设施运行管理单位", "每半年至少对储水等相关设施进行一次清洗消毒，并建立清洗消毒档案", .require⟩
theorem cases_d585e90fe0a9_36 : Cases norm_d585e90fe0a9_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市供水行政主管部门和卫生健康部门应当依据各自职责建立相应的管理制度和管理档案，定期对二次供水设施的水质、水压以及管理维护等情况进行监督管理。 -/
def norm_d585e90fe0a9_37 : Norm := ⟨"城市供水行政主管部门和卫生健康部门", "依据各自职责建立相应的管理制度和管理档案，定期对二次供水设施的水质、水压以及管理维护等情况进行监督管理", .require⟩
theorem cases_d585e90fe0a9_37 : Cases norm_d585e90fe0a9_37 .aligned .opposed := obligation _ _

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
-/
/- 原文节选　第十四条　任何单位和个人不得擅自占用城市道路、桥梁、地下通道、广场等公共场所从事经营活动。 -/
def norm_9c5f62fb3172_14 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、桥梁、地下通道、广场等公共场所从事经营活动", .forbid⟩
theorem cases_9c5f62fb3172_14 : Cases norm_9c5f62fb3172_14 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　城市环境卫生专业单位应当根据季节变化及时对城市主次干道实施机械化清扫作业和洒水降尘，并按照作业规范和环境卫生标准要求，对道路及其他公共场所定时清扫，及时保洁。 -/
def norm_9c5f62fb3172_30 : Norm := ⟨"城市环境卫生专业单位", "根据季节变化及时对城市主次干道实施机械化清扫作业和洒水降尘，并按照作业规范和环境卫生标准要求，对道路及其他公共场所定时清扫，及时保洁", .require⟩
theorem cases_9c5f62fb3172_30 : Cases norm_9c5f62fb3172_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　产生城市生活垃圾的单位和个人应当按照城市生活垃圾处理费收费标准和有关规定缴纳城市生活垃圾处理费。 -/
def norm_9c5f62fb3172_32 : Norm := ⟨"产生城市生活垃圾的单位和个人", "按照城市生活垃圾处理费收费标准和有关规定缴纳城市生活垃圾处理费", .require⟩
theorem cases_9c5f62fb3172_32 : Cases norm_9c5f62fb3172_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。 -/
def norm_9c5f62fb3172_33 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", .forbid⟩
theorem cases_9c5f62fb3172_33 : Cases norm_9c5f62fb3172_33 .opposed .aligned := prohibition _ _

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
-/
/- 原文节选　第二十四条　城市绿地养护管理单位应当按照国家、省城市绿地养护标准实施养护管理。 -/
def norm_025ff1eca78b_24 : Norm := ⟨"城市绿地养护管理单位", "按照国家、省城市绿地养护标准实施养护管理", .require⟩
theorem cases_025ff1eca78b_24 : Cases norm_025ff1eca78b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市绿化行政主管部门应当会同农林等相关部门建立植物疫情监测预报网络，健全有害生物预警预防控制体系，加强有害生物防治。 -/
def norm_025ff1eca78b_25 : Norm := ⟨"城市绿化行政主管部门", "会同农林等相关部门建立植物疫情监测预报网络，健全有害生物预警预防控制体系，加强有害生物防治", .require⟩
theorem cases_025ff1eca78b_25 : Cases norm_025ff1eca78b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿化行政主管部门应当建立绿化资源普查制度，会同有关部门对绿地种类、分布、权属、养护情况开展普查，建立绿化资源档案，完善绿化管理信息系统。 -/
def norm_025ff1eca78b_26 : Norm := ⟨"城市绿化行政主管部门", "建立绿化资源普查制度，会同有关部门对绿地种类、分布、权属、养护情况开展普查，建立绿化资源档案，完善绿化管理信息系统", .require⟩
theorem cases_025ff1eca78b_26 : Cases norm_025ff1eca78b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_025ff1eca78b_29 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_025ff1eca78b_29 : Cases norm_025ff1eca78b_29 .opposed .aligned := prohibition _ _

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
-/
/- 原文节选　第六条　市人民政府应当建立城市饮用水水源生态保护补偿制度。 -/
def norm_bf13622f74fc_6 : Norm := ⟨"市人民政府", "建立城市饮用水水源生态保护补偿制度", .require⟩
theorem cases_bf13622f74fc_6 : Cases norm_bf13622f74fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当加强宣传教育，增强公众城市饮用水水源保护意识。 -/
def norm_bf13622f74fc_8 : Norm := ⟨"各级人民政府及其有关部门", "加强宣传教育，增强公众城市饮用水水源保护意识", .require⟩
theorem cases_bf13622f74fc_8 : Cases norm_bf13622f74fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市（区）人民政府应当对在城市饮用水水源保护工作中做出显著成绩的单位和个人按照有关规定给予表彰和奖励。 -/
def norm_bf13622f74fc_10 : Norm := ⟨"市（区）人民政府", "对在城市饮用水水源保护工作中做出显著成绩的单位和个人按照有关规定给予表彰和奖励", .require⟩
theorem cases_bf13622f74fc_10 : Cases norm_bf13622f74fc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当公布城市饮用水水源保护区的具体范围、地理界线，并在城市饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。 -/
def norm_bf13622f74fc_13 : Norm := ⟨"市人民政府", "公布城市饮用水水源保护区的具体范围、地理界线，并在城市饮用水水源保护区的边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_bf13622f74fc_13 : Cases norm_bf13622f74fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当制定并组织实施城市饮用水水源保护规划，将城市饮用水水源保护工作纳入国民经济与社会发展规划和国土空间总体规划。 -/
def norm_bf13622f74fc_14 : Norm := ⟨"市人民政府", "制定并组织实施城市饮用水水源保护规划，将城市饮用水水源保护工作纳入国民经济与社会发展规划和国土空间总体规划", .require⟩
theorem cases_bf13622f74fc_14 : Cases norm_bf13622f74fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当在城市饮用水水源一级保护区内营造生态公益林，保护自然植被、湿地，鼓励和支持在城市饮用水地表水源二级保护区内发展用材林，控制面源污染，改善生态环境。 -/
def norm_bf13622f74fc_17 : Norm := ⟨"市人民政府", "在城市饮用水水源一级保护区内营造生态公益林，保护自然植被、湿地，鼓励和支持在城市饮用水地表水源二级保护区内发展用材林，控制面源污染，改善生态环境", .require⟩
theorem cases_bf13622f74fc_17 : Cases norm_bf13622f74fc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当根据保护城市饮用水水源的实际需要，在城市饮用水水源保护区和与其相邻的道路，采取必要的防护措施，防止运输危险化学物品、危险废物及其他威胁饮用水安全物料的车辆发生事故污染城市饮用水水源。 -/
def norm_bf13622f74fc_18 : Norm := ⟨"市人民政府", "根据保护城市饮用水水源的实际需要，在城市饮用水水源保护区和与其相邻的道路，采取必要的防护措施，防止运输危险化学物品、危险废物及其他威胁饮用水安全物料的车辆发生事故污染城市饮用水水源", .require⟩
theorem cases_bf13622f74fc_18 : Cases norm_bf13622f74fc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当在城市饮用水地表水源一级、二级保护区内建设排水系统，确保城市饮用水水源不受污染。 -/
def norm_bf13622f74fc_20 : Norm := ⟨"市人民政府", "在城市饮用水地表水源一级、二级保护区内建设排水系统，确保城市饮用水水源不受污染", .require⟩
theorem cases_bf13622f74fc_20 : Cases norm_bf13622f74fc_20 .aligned .opposed := obligation _ _

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
-/
/- 原文节选　第十四条　市人民政府应当丰富“开心养”养老服务品牌内涵，完善品牌指标体系，统一品牌标识、服务标准和考评标准，引领各级养老服务设施完善服务功能，提高服务水平。 -/
def norm_31f37b2dcf2a_14 : Norm := ⟨"市人民政府", "丰富“开心养”养老服务品牌内涵，完善品牌指标体系，统一品牌标识、服务标准和考评标准，引领各级养老服务设施完善服务功能，提高服务水平", .require⟩
theorem cases_31f37b2dcf2a_14 : Cases norm_31f37b2dcf2a_14 .aligned .opposed := obligation _ _

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
-/
/- 原文节选　第七条　市人民政府应当编制大气污染防治规划，加强对扬尘等大气污染的综合防治。 -/
def norm_c89daa6b24a1_7 : Norm := ⟨"市人民政府", "编制大气污染防治规划，加强对扬尘等大气污染的综合防治", .require⟩
theorem cases_c89daa6b24a1_7 : Cases norm_c89daa6b24a1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强扬尘污染防治宣传，对在防治扬尘污染方面取得工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。 -/
def norm_c89daa6b24a1_10 : Norm := ⟨"各级人民政府", "加强扬尘污染防治宣传，对在防治扬尘污染方面取得工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_c89daa6b24a1_10 : Cases norm_c89daa6b24a1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　施工单位应当编制扬尘污染防治实施方案和扬尘污染防治费用使用计划。 -/
def norm_c89daa6b24a1_13 : Norm := ⟨"施工单位", "编制扬尘污染防治实施方案和扬尘污染防治费用使用计划", .require⟩
theorem cases_c89daa6b24a1_13 : Cases norm_c89daa6b24a1_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　预拌混凝土和预拌砂浆生产企业应当按照规定安装视频监控和在线监测设备，并与生态环境主管部门联网，确保设备正常运行和数据实时传输、真实有效。 -/
def norm_c89daa6b24a1_26 : Norm := ⟨"预拌混凝土和预拌砂浆生产企业", "按照规定安装视频监控和在线监测设备，并与生态环境主管部门联网，确保设备正常运行和数据实时传输、真实有效", .require⟩
theorem cases_c89daa6b24a1_26 : Cases norm_c89daa6b24a1_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府和黄河滩区所在地县（区）人民政府应当组织同级生态环境、黄河河务、自然资源和规划、林业等有关部门建立黄河滩区扬尘污染防治联席会议制度，研究、协调、处置涉及黄河滩区扬尘污染防治重大事项及相关工作。 -/
def norm_c89daa6b24a1_31 : Norm := ⟨"市人民政府和黄河滩区所在地县（区）人民政府", "组织同级生态环境、黄河河务、自然资源和规划、林业等有关部门建立黄河滩区扬尘污染防治联席会议制度，研究、协调、处置涉及黄河滩区扬尘污染防治重大事项及相关工作", .require⟩
theorem cases_c89daa6b24a1_31 : Cases norm_c89daa6b24a1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　生态环境主管部门和其他有关部门应当加强扬尘污染防治信息化建设，逐步完善环境监测、污染源监控、监督管理信息系统，实现扬尘污染防治监督和管理的信息共享。 -/
def norm_c89daa6b24a1_32 : Norm := ⟨"生态环境主管部门和其他有关部门", "加强扬尘污染防治信息化建设，逐步完善环境监测、污染源监控、监督管理信息系统，实现扬尘污染防治监督和管理的信息共享", .require⟩
theorem cases_c89daa6b24a1_32 : Cases norm_c89daa6b24a1_32 .aligned .opposed := obligation _ _

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
-/
/- 原文节选　第十八条　市水行政主管部门应当根据河道建设技术规范，综合考虑河湖防汛排涝、蓄水调水、生态环境、水体水质、工业生产、农业灌溉、城乡绿化、湿地保护、文化景观、通航等因素，分别制定城乡河道建设标准，经市人民政府批准后实施。 -/
def norm_f8defeea56dd_18 : Norm := ⟨"市水行政主管部门", "根据河道建设技术规范，综合考虑河湖防汛排涝、蓄水调水、生态环境、水体水质、工业生产、农业灌溉、城乡绿化、湿地保护、文化景观、通航等因素，分别制定城乡河道建设标准，经市人民政府批准后实施", .require⟩
theorem cases_f8defeea56dd_18 : Cases norm_f8defeea56dd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市水行政主管部门应当以维护河湖生态系统功能为目标，根据流域水资源条件和生态保护需求，统筹城乡生活、生产和生态用水配置，建立河湖生态流量、生态水位确定和保障体系，科学合理确定生态流量目标和生态水位，实施严格的生态流量、生态水位管理和监测预警。 -/
def norm_f8defeea56dd_28 : Norm := ⟨"市水行政主管部门", "以维护河湖生态系统功能为目标，根据流域水资源条件和生态保护需求，统筹城乡生活、生产和生态用水配置，建立河湖生态流量、生态水位确定和保障体系，科学合理确定生态流量目标和生态水位，实施严格的生态流量、生态水位管理和监测预警", .require⟩
theorem cases_f8defeea56dd_28 : Cases norm_f8defeea56dd_28 .aligned .opposed := obligation _ _

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
-/
/- 原文节选　第十条　市人民政府应当组织城市管理、自然资源和规划、住房城乡建设、水利、交通运输等有关部门依法制定海绵城市建设、运营、维护的标准规范和技术导则。 -/
def norm_572b128e372c_10 : Norm := ⟨"市人民政府", "组织城市管理、自然资源和规划、住房城乡建设、水利、交通运输等有关部门依法制定海绵城市建设、运营、维护的标准规范和技术导则", .require⟩
theorem cases_572b128e372c_10 : Cases norm_572b128e372c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　施工单位应当按照施工图设计文件、海绵城市建设标准规范和技术导则组织施工，对海绵城市设施建筑材料、建筑构配件和设备进行检验，确保工程质量。 -/
def norm_572b128e372c_16 : Norm := ⟨"施工单位", "按照施工图设计文件、海绵城市建设标准规范和技术导则组织施工，对海绵城市设施建筑材料、建筑构配件和设备进行检验，确保工程质量", .require⟩
theorem cases_572b128e372c_16 : Cases norm_572b128e372c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　运营维护单位应当按照海绵城市设施运营与维护规范定期对海绵城市设施开展巡查、养护和维修，保障海绵城市设施正常运行。 -/
def norm_572b128e372c_19 : Norm := ⟨"运营维护单位", "按照海绵城市设施运营与维护规范定期对海绵城市设施开展巡查、养护和维修，保障海绵城市设施正常运行", .require⟩
theorem cases_572b128e372c_19 : Cases norm_572b128e372c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得侵占、毁坏或者擅自挖掘、拆除、改动、占用海绵城市设施及其配套、监测设施。 -/
def norm_572b128e372c_21 : Norm := ⟨"任何单位和个人", "侵占、毁坏或者擅自挖掘、拆除、改动、占用海绵城市设施及其配套、监测设施", .forbid⟩
theorem cases_572b128e372c_21 : Cases norm_572b128e372c_21 .opposed .aligned := prohibition _ _

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
-/
/- 原文节选　第七条　市人民政府应当建立贾鲁河保护管理数字系统平台，在水量调度、水质水情、防洪排涝等方面实行动态监测与信息共享，推行精细化、智能化管理。 -/
def norm_f66a9407ccef_7 : Norm := ⟨"市人民政府", "建立贾鲁河保护管理数字系统平台，在水量调度、水质水情、防洪排涝等方面实行动态监测与信息共享，推行精细化、智能化管理", .require⟩
theorem cases_f66a9407ccef_7 : Cases norm_f66a9407ccef_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当与郑州市、许昌市、周口市人民政府建立健全贾鲁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系，实现信息共享。 -/
def norm_f66a9407ccef_11 : Norm := ⟨"市人民政府", "与郑州市、许昌市、周口市人民政府建立健全贾鲁河流域生态环境、资源、水文、气象、自然灾害等监测网络体系，实现信息共享", .require⟩
theorem cases_f66a9407ccef_11 : Cases norm_f66a9407ccef_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当与郑州市、许昌市、周口市人民政府协同推进贾鲁河流域堤防工程、防洪排涝、水质保护、港航设施、应急救援等基础设施建设，提升贾鲁河流域综合承载能力。 -/
def norm_f66a9407ccef_12 : Norm := ⟨"市人民政府", "与郑州市、许昌市、周口市人民政府协同推进贾鲁河流域堤防工程、防洪排涝、水质保护、港航设施、应急救援等基础设施建设，提升贾鲁河流域综合承载能力", .require⟩
theorem cases_f66a9407ccef_12 : Cases norm_f66a9407ccef_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加强与淮河流域管理机构、省人民政府有关部门的沟通，与郑州市、许昌市、周口市人民政府共同建设贾鲁河流域防洪减灾体系，建立洪涝灾害联合预报、预判、预警、预演、预案机制，推动贾鲁河上下游防洪减灾联动，提升贾鲁河流域防御洪涝灾害的能力。 -/
def norm_f66a9407ccef_13 : Norm := ⟨"市人民政府", "加强与淮河流域管理机构、省人民政府有关部门的沟通，与郑州市、许昌市、周口市人民政府共同建设贾鲁河流域防洪减灾体系，建立洪涝灾害联合预报、预判、预警、预演、预案机制，推动贾鲁河上下游防洪减灾联动，提升贾鲁河流域防御洪涝灾害的能力", .require⟩
theorem cases_f66a9407ccef_13 : Cases norm_f66a9407ccef_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当与郑州市、许昌市、周口市人民政府建立联动清淤疏浚工作机制，定期监测河道淤积情况，科学制定清淤疏浚计划，联动实施清淤疏浚，提高河道行洪能力。 -/
def norm_f66a9407ccef_15 : Norm := ⟨"市人民政府", "与郑州市、许昌市、周口市人民政府建立联动清淤疏浚工作机制，定期监测河道淤积情况，科学制定清淤疏浚计划，联动实施清淤疏浚，提高河道行洪能力", .require⟩
theorem cases_f66a9407ccef_15 : Cases norm_f66a9407ccef_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当与郑州市、许昌市、周口市人民政府共同加强贾鲁河保护的行政执法，对破坏自然资源、侵占河道水域岸线、污染生态环境、破坏工程设施等违法行为开展协同执法。 -/
def norm_f66a9407ccef_17 : Norm := ⟨"市人民政府", "与郑州市、许昌市、周口市人民政府共同加强贾鲁河保护的行政执法，对破坏自然资源、侵占河道水域岸线、污染生态环境、破坏工程设施等违法行为开展协同执法", .require⟩
theorem cases_f66a9407ccef_17 : Cases norm_f66a9407ccef_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当依法落实淮河流域综合规划，根据贾鲁河总体规划组织有关部门编制贾鲁河综合规划并向社会公布，建立与市国土空间规划、市防洪规划等相协调的，以贾鲁河综合规划为支撑的贾鲁河流域规划体系。 -/
def norm_f66a9407ccef_18 : Norm := ⟨"市人民政府", "依法落实淮河流域综合规划，根据贾鲁河总体规划组织有关部门编制贾鲁河综合规划并向社会公布，建立与市国土空间规划、市防洪规划等相协调的，以贾鲁河综合规划为支撑的贾鲁河流域规划体系", .require⟩
theorem cases_f66a9407ccef_18 : Cases norm_f66a9407ccef_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府水行政主管部门应当会同生态环境主管部门，按照省、市确定的生态流量目标，通过闸坝联合调度，保持贾鲁河河道生态流量。 -/
def norm_f66a9407ccef_29 : Norm := ⟨"市人民政府水行政主管部门", "会同生态环境主管部门，按照省、市确定的生态流量目标，通过闸坝联合调度，保持贾鲁河河道生态流量", .require⟩
theorem cases_f66a9407ccef_29 : Cases norm_f66a9407ccef_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当根据流域生态环境保护和经济社会发展需要，确定贾鲁河各河段的水质控制目标，向社会公布，并将目标完成情况纳入考核。 -/
def norm_f66a9407ccef_30 : Norm := ⟨"市人民政府", "根据流域生态环境保护和经济社会发展需要，确定贾鲁河各河段的水质控制目标，向社会公布，并将目标完成情况纳入考核", .require⟩
theorem cases_f66a9407ccef_30 : Cases norm_f66a9407ccef_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市防汛指挥机构应当与郑州市、许昌市、周口市防汛指挥机构在省防汛指挥机构领导下，实现汛期水库、河道枢纽、通航工程等的联合调度。 -/
def norm_f66a9407ccef_42 : Norm := ⟨"市防汛指挥机构", "与郑州市、许昌市、周口市防汛指挥机构在省防汛指挥机构领导下，实现汛期水库、河道枢纽、通航工程等的联合调度", .require⟩
theorem cases_f66a9407ccef_42 : Cases norm_f66a9407ccef_42 .aligned .opposed := obligation _ _

end LocalLaw.Duty
