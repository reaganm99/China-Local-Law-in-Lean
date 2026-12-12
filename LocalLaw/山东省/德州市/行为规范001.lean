import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
-/
/- 原文节选　第四条　市人民政府应当加强对乐陵金丝小枣保护与发展的领导，将乐陵金丝小枣保护与发展纳入国民经济和社会发展规划，在政策、资金、项目、用地等方面给予支持，统筹解决保护与发展中的重大问题。 -/
def norm_44f21b9e8bee_4 : Norm := ⟨"市人民政府", "加强对乐陵金丝小枣保护与发展的领导，将乐陵金丝小枣保护与发展纳入国民经济和社会发展规划，在政策、资金、项目、用地等方面给予支持，统筹解决保护与发展中的重大问题", .require⟩
theorem cases_44f21b9e8bee_4 : Cases norm_44f21b9e8bee_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　乐陵市人民政府应当结合当地实际划定乐陵金丝小枣核心保护区，制定相关指导意见，采取激励引导措施稳定种植面积，因地制宜扩大种植规模。 -/
def norm_44f21b9e8bee_8 : Norm := ⟨"乐陵市人民政府", "结合当地实际划定乐陵金丝小枣核心保护区，制定相关指导意见，采取激励引导措施稳定种植面积，因地制宜扩大种植规模", .require⟩
theorem cases_44f21b9e8bee_8 : Cases norm_44f21b9e8bee_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　乐陵市人民政府林业主管部门应当结合实际制定乐陵金丝小枣栽培、管理技术规程，采取示范带动、技术服务、培训指导等措施，引导生产者标准化种植。 -/
def norm_44f21b9e8bee_12 : Norm := ⟨"乐陵市人民政府林业主管部门", "结合实际制定乐陵金丝小枣栽培、管理技术规程，采取示范带动、技术服务、培训指导等措施，引导生产者标准化种植", .require⟩
theorem cases_44f21b9e8bee_12 : Cases norm_44f21b9e8bee_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　乐陵市人民政府林业主管部门应当规范和指导乐陵金丝小枣林下经济发展，在不破坏枣林生态环境和影响枣树正常生长的前提下，结合土壤、气候、生态环境等实际，因地制宜发展林下经济，推广林禽、林药、林菌、林花、林蜂等复合型种植、养殖经营方式，逐步扩大经营规模，增加乐陵金丝小枣种植者收益。 -/
def norm_44f21b9e8bee_13 : Norm := ⟨"乐陵市人民政府林业主管部门", "规范和指导乐陵金丝小枣林下经济发展，在不破坏枣林生态环境和影响枣树正常生长的前提下，结合土壤、气候、生态环境等实际，因地制宜发展林下经济，推广林禽、林药、林菌、林花、林蜂等复合型种植、养殖经营方式，逐步扩大经营规模，增加乐陵金丝小枣种植者收益", .require⟩
theorem cases_44f21b9e8bee_13 : Cases norm_44f21b9e8bee_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府林业主管部门应当会同市场监管等有关部门，推动乐陵金丝小枣种植、管理、储存、加工等标准体系建设，加强对乐陵金丝小枣品质的保护与管理，指导生产经营者按照标准开展生产经营。 -/
def norm_44f21b9e8bee_17 : Norm := ⟨"市人民政府林业主管部门", "会同市场监管等有关部门，推动乐陵金丝小枣种植、管理、储存、加工等标准体系建设，加强对乐陵金丝小枣品质的保护与管理，指导生产经营者按照标准开展生产经营", .require⟩
theorem cases_44f21b9e8bee_17 : Cases norm_44f21b9e8bee_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当支持乐陵市人民政府加强乐陵金丝小枣市场体系建设，推动完善冷链保鲜、仓储物流、电子商务和质量检测等配套服务功能。 -/
def norm_44f21b9e8bee_20 : Norm := ⟨"市人民政府", "支持乐陵市人民政府加强乐陵金丝小枣市场体系建设，推动完善冷链保鲜、仓储物流、电子商务和质量检测等配套服务功能", .require⟩
theorem cases_44f21b9e8bee_20 : Cases norm_44f21b9e8bee_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　乐陵市人民政府应当推动乐陵金丝小枣品牌建设，建立健全品牌发展、保护、利用和推介运行机制，培育具有地域优势和特色的企业品牌和产品品牌。 -/
def norm_44f21b9e8bee_21 : Norm := ⟨"乐陵市人民政府", "推动乐陵金丝小枣品牌建设，建立健全品牌发展、保护、利用和推介运行机制，培育具有地域优势和特色的企业品牌和产品品牌", .require⟩
theorem cases_44f21b9e8bee_21 : Cases norm_44f21b9e8bee_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　乐陵市人民政府应当将乐陵金丝小枣保护与发展等资金纳入财政预算，统筹相关涉农资金，并综合运用财税政策、引导基金等措施，促进乐陵金丝小枣保护与发展提质增效。 -/
def norm_44f21b9e8bee_27 : Norm := ⟨"乐陵市人民政府", "将乐陵金丝小枣保护与发展等资金纳入财政预算，统筹相关涉农资金，并综合运用财税政策、引导基金等措施，促进乐陵金丝小枣保护与发展提质增效", .require⟩
theorem cases_44f21b9e8bee_27 : Cases norm_44f21b9e8bee_27 .aligned .opposed := obligation _ _

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
-/
/- 原文节选　第四条　各级人民政府应当加强对优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立统筹推进、督促落实优化营商环境工作的相关机制，及时协调、解决优化营商环境工作中的重大问题。 -/
def norm_8c5dca763ec2_4 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立统筹推进、督促落实优化营商环境工作的相关机制，及时协调、解决优化营商环境工作中的重大问题", .require⟩
theorem cases_8c5dca763ec2_4 : Cases norm_8c5dca763ec2_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　中介机构主管部门应当会同相关行业主管部门编制并公布法定行政审批中介服务事项清单，并实行动态调整。 -/
def norm_8c5dca763ec2_17 : Norm := ⟨"中介机构主管部门", "会同相关行业主管部门编制并公布法定行政审批中介服务事项清单，并实行动态调整", .require⟩
theorem cases_8c5dca763ec2_17 : Cases norm_8c5dca763ec2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　不动产登记机构应当按照国家有关规定，实行不动产登记、交易和缴税一窗受理、并行办理，不动产转移登记与水、电、气、暖过户协同办理，提供不动产登记信息网上查询和现场自助查询服务。 -/
def norm_8c5dca763ec2_27 : Norm := ⟨"不动产登记机构", "按照国家有关规定，实行不动产登记、交易和缴税一窗受理、并行办理，不动产转移登记与水、电、气、暖过户协同办理，提供不动产登记信息网上查询和现场自助查询服务", .require⟩
theorem cases_8c5dca763ec2_27 : Cases norm_8c5dca763ec2_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府大数据管理部门应当组织完善全市统一的大数据共享交换平台和信息共享机制，实现政务数据和公共服务数据的整合共享。 -/
def norm_8c5dca763ec2_32 : Norm := ⟨"市人民政府大数据管理部门", "组织完善全市统一的大数据共享交换平台和信息共享机制，实现政务数据和公共服务数据的整合共享", .require⟩
theorem cases_8c5dca763ec2_32 : Cases norm_8c5dca763ec2_32 .aligned .opposed := obligation _ _

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
-/
/- 原文节选　第十六条　供热企业应当在依法取得供热经营许可证后，方可从事供热经营活动。 -/
def norm_43aa2e61ea56_16 : Norm := ⟨"供热企业", "在依法取得供热经营许可证后，方可从事供热经营活动", .require⟩
theorem cases_43aa2e61ea56_16 : Cases norm_43aa2e61ea56_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热企业应当在预供热前完成供热系统充水试压，并提前七日将充水试压时间通知热用户。 -/
def norm_43aa2e61ea56_24 : Norm := ⟨"供热企业", "在预供热前完成供热系统充水试压，并提前七日将充水试压时间通知热用户", .require⟩
theorem cases_43aa2e61ea56_24 : Cases norm_43aa2e61ea56_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热企业应当在每年采暖供热期前进行预供热，做好供热设施的调试、排气、滤网清洗等工作。 -/
def norm_43aa2e61ea56_25 : Norm := ⟨"供热企业", "在每年采暖供热期前进行预供热，做好供热设施的调试、排气、滤网清洗等工作", .require⟩
theorem cases_43aa2e61ea56_25 : Cases norm_43aa2e61ea56_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热企业应当建立维护档案，对供热设施进行定期维修、养护，确保供热设施安全运行。 -/
def norm_43aa2e61ea56_33 : Norm := ⟨"供热企业", "建立维护档案，对供热设施进行定期维修、养护，确保供热设施安全运行", .require⟩
theorem cases_43aa2e61ea56_33 : Cases norm_43aa2e61ea56_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热企业应当制定供热事故抢险抢修应急预案，并定期进行演练。 -/
def norm_43aa2e61ea56_35 : Norm := ⟨"供热企业", "制定供热事故抢险抢修应急预案，并定期进行演练", .require⟩
theorem cases_43aa2e61ea56_35 : Cases norm_43aa2e61ea56_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　供热企业应当制定和落实标准化管理和规范化服务制度，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班。 -/
def norm_43aa2e61ea56_38 : Norm := ⟨"供热企业", "制定和落实标准化管理和规范化服务制度，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班", .require⟩
theorem cases_43aa2e61ea56_38 : Cases norm_43aa2e61ea56_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供热企业应当建设远程监控调节平台，设置热用户室温监测点，实现室内温度实时监测和供热参数智能化调控，保障供热效果。 -/
def norm_43aa2e61ea56_40 : Norm := ⟨"供热企业", "建设远程监控调节平台，设置热用户室温监测点，实现室内温度实时监测和供热参数智能化调控，保障供热效果", .require⟩
theorem cases_43aa2e61ea56_40 : Cases norm_43aa2e61ea56_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供热主管部门应当建立健全供热监督管理制度，加强对供热企业经营活动、供热质量、服务情况以及设施安全的监督检查和年度考核评价。 -/
def norm_43aa2e61ea56_46 : Norm := ⟨"供热主管部门", "建立健全供热监督管理制度，加强对供热企业经营活动、供热质量、服务情况以及设施安全的监督检查和年度考核评价", .require⟩
theorem cases_43aa2e61ea56_46 : Cases norm_43aa2e61ea56_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　供热主管部门应当指导供热企业制定年度工作计划，对工程建设、设施改造、用户发展和供热保障情况进行监督。 -/
def norm_43aa2e61ea56_47 : Norm := ⟨"供热主管部门", "指导供热企业制定年度工作计划，对工程建设、设施改造、用户发展和供热保障情况进行监督", .require⟩
theorem cases_43aa2e61ea56_47 : Cases norm_43aa2e61ea56_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　供热主管部门应当加强供热信息化监管，运用智慧供热信息化监管平台，实现供热信息综合应用。 -/
def norm_43aa2e61ea56_48 : Norm := ⟨"供热主管部门", "加强供热信息化监管，运用智慧供热信息化监管平台，实现供热信息综合应用", .require⟩
theorem cases_43aa2e61ea56_48 : Cases norm_43aa2e61ea56_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　供热主管部门应当对供热报装服务进行监管，督促供热企业履行报装服务责任。 -/
def norm_43aa2e61ea56_49 : Norm := ⟨"供热主管部门", "对供热报装服务进行监管，督促供热企业履行报装服务责任", .require⟩
theorem cases_43aa2e61ea56_49 : Cases norm_43aa2e61ea56_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　供热主管部门应当加强对供热企业供热质量的监督检查。 -/
def norm_43aa2e61ea56_53 : Norm := ⟨"供热主管部门", "加强对供热企业供热质量的监督检查", .require⟩
theorem cases_43aa2e61ea56_53 : Cases norm_43aa2e61ea56_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　供热企业应当制定信息公开制度，依法公开在供热过程中与人民群众利益密切相关的信息。 -/
def norm_43aa2e61ea56_54 : Norm := ⟨"供热企业", "制定信息公开制度，依法公开在供热过程中与人民群众利益密切相关的信息", .require⟩
theorem cases_43aa2e61ea56_54 : Cases norm_43aa2e61ea56_54 .aligned .opposed := obligation _ _

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
-/
/- 原文节选　第十条　体育主管部门应当会同发展改革、自然资源等部门，组织编制公共体育设施布局规划，报本级人民政府批准后实施。 -/
def norm_01a8c92a13f5_10 : Norm := ⟨"体育主管部门", "会同发展改革、自然资源等部门，组织编制公共体育设施布局规划，报本级人民政府批准后实施", .require⟩
theorem cases_01a8c92a13f5_10 : Cases norm_01a8c92a13f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和有关部门应当利用公园、绿地、广场、河湖沿岸、城市道路周边等区域，因地制宜建设和配置球类场地、健身广场、健身步道、自行车道、绿道等全民健身场地设施。 -/
def norm_01a8c92a13f5_13 : Norm := ⟨"各级人民政府和有关部门", "利用公园、绿地、广场、河湖沿岸、城市道路周边等区域，因地制宜建设和配置球类场地、健身广场、健身步道、自行车道、绿道等全民健身场地设施", .require⟩
theorem cases_01a8c92a13f5_13 : Cases norm_01a8c92a13f5_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当在公休日、国家法定节假日、寒暑假以及非教学时间向学生开放体育场地设施，鼓励和支持在上述时段向公众开放。 -/
def norm_01a8c92a13f5_22 : Norm := ⟨"学校", "在公休日、国家法定节假日、寒暑假以及非教学时间向学生开放体育场地设施，鼓励和支持在上述时段向公众开放", .require⟩
theorem cases_01a8c92a13f5_22 : Cases norm_01a8c92a13f5_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　体育主管部门应当按照国家、省有关规定建立社会体育指导员制度，并会同有关部门加强全民健身志愿服务队伍建设，健全指导、培训、评价和激励机制，推进全民健身志愿服务工作发展。 -/
def norm_01a8c92a13f5_36 : Norm := ⟨"体育主管部门", "按照国家、省有关规定建立社会体育指导员制度，并会同有关部门加强全民健身志愿服务队伍建设，健全指导、培训、评价和激励机制，推进全民健身志愿服务工作发展", .require⟩
theorem cases_01a8c92a13f5_36 : Cases norm_01a8c92a13f5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　教育部门和学校应当将体育纳入学生综合素质评价范围，提升学生体育素养，培养体育锻炼习惯。 -/
def norm_01a8c92a13f5_38 : Norm := ⟨"教育部门和学校", "将体育纳入学生综合素质评价范围，提升学生体育素养，培养体育锻炼习惯", .require⟩
theorem cases_01a8c92a13f5_38 : Cases norm_01a8c92a13f5_38 .aligned .opposed := obligation _ _

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
-/
/- 原文节选　第二十一条　公安机关应当建立养犬管理信息系统，实现养犬免疫、登记、监督、管理信息互联共享。 -/
def norm_8d0b85326c95_21 : Norm := ⟨"公安机关", "建立养犬管理信息系统，实现养犬免疫、登记、监督、管理信息互联共享", .require⟩
theorem cases_8d0b85326c95_21 : Cases norm_8d0b85326c95_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　农业农村部门应当加强对狂犬病等疫情监测和防控。 -/
def norm_8d0b85326c95_36 : Norm := ⟨"农业农村部门", "加强对狂犬病等疫情监测和防控", .require⟩
theorem cases_8d0b85326c95_36 : Cases norm_8d0b85326c95_36 .aligned .opposed := obligation _ _

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
-/
/- 原文节选　第二十三条　民政部门应当会同财政等相关部门，根据养老服务需求，完善基本养老服务清单，明确服务对象、内容和标准。 -/
def norm_ea2533851d58_23 : Norm := ⟨"民政部门", "会同财政等相关部门，根据养老服务需求，完善基本养老服务清单，明确服务对象、内容和标准", .require⟩
theorem cases_ea2533851d58_23 : Cases norm_ea2533851d58_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　政府设立的养老机构应当在优先保障特困人员集中供养需求的前提下，重点为经济困难失能老年人、计划生育特殊家庭老年人提供无偿或者低偿托养服务。 -/
def norm_ea2533851d58_28 : Norm := ⟨"政府设立的养老机构", "在优先保障特困人员集中供养需求的前提下，重点为经济困难失能老年人、计划生育特殊家庭老年人提供无偿或者低偿托养服务", .require⟩
theorem cases_ea2533851d58_28 : Cases norm_ea2533851d58_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当建立入院评估制度，根据老年人能力评估标准，对入住老年人的健康状况进行评估，实施分级分类服务。 -/
def norm_ea2533851d58_29 : Norm := ⟨"养老机构", "建立入院评估制度，根据老年人能力评估标准，对入住老年人的健康状况进行评估，实施分级分类服务", .require⟩
theorem cases_ea2533851d58_29 : Cases norm_ea2533851d58_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当按照养老机构服务质量基本规范加强内部管理，配齐与服务、运营相适应的管理人员和专业技术人员，并按照不同护理等级配备相应的护理人员。 -/
def norm_ea2533851d58_30 : Norm := ⟨"养老机构", "按照养老机构服务质量基本规范加强内部管理，配齐与服务、运营相适应的管理人员和专业技术人员，并按照不同护理等级配备相应的护理人员", .require⟩
theorem cases_ea2533851d58_30 : Cases norm_ea2533851d58_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当依照其登记类型、经营性质、设施设备条件、管理水平、服务质量、护理等级等因素合理确定服务项目和收费标准，并遵守国家和地方政府价格管理有关规定。 -/
def norm_ea2533851d58_31 : Norm := ⟨"养老机构", "依照其登记类型、经营性质、设施设备条件、管理水平、服务质量、护理等级等因素合理确定服务项目和收费标准，并遵守国家和地方政府价格管理有关规定", .require⟩
theorem cases_ea2533851d58_31 : Cases norm_ea2533851d58_31 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　民政部门应当建立养老机构服务质量评估制度、等级划分与评定制度，定期组织有关方面专家或者委托相关社会组织、第三方专业机构等，按照养老服务相关标准对养老机构的环境、设施设备、运营管理和服务等进行综合评估。 -/
def norm_ea2533851d58_63 : Norm := ⟨"民政部门", "建立养老机构服务质量评估制度、等级划分与评定制度，定期组织有关方面专家或者委托相关社会组织、第三方专业机构等，按照养老服务相关标准对养老机构的环境、设施设备、运营管理和服务等进行综合评估", .require⟩
theorem cases_ea2533851d58_63 : Cases norm_ea2533851d58_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　民政等有关部门应当建立养老服务举报投诉制度，公布举报投诉电话、电子邮箱等，设置举报投诉信箱，依法受理并处理有关举报和投诉。 -/
def norm_ea2533851d58_65 : Norm := ⟨"民政等有关部门", "建立养老服务举报投诉制度，公布举报投诉电话、电子邮箱等，设置举报投诉信箱，依法受理并处理有关举报和投诉", .require⟩
theorem cases_ea2533851d58_65 : Cases norm_ea2533851d58_65 .aligned .opposed := obligation _ _

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
-/
/- 原文节选　第十七条　市人民代表大会及其常务委员会应当完善立法工作机制，采取立法工作专班等形式，确定起草工作负责人，落实起草工作人员，并根据年度立法计划的要求安排起草进度，加强对法规项目立法进程的统筹协调和起草内容的审核把关，提升地方立法质效。 -/
def norm_36473c9b213a_17 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法工作机制，采取立法工作专班等形式，确定起草工作负责人，落实起草工作人员，并根据年度立法计划的要求安排起草进度，加强对法规项目立法进程的统筹协调和起草内容的审核把关，提升地方立法质效", .require⟩
theorem cases_36473c9b213a_17 : Cases norm_36473c9b213a_17 .aligned .opposed := obligation _ _

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
-/
/- 原文节选　第五条　精神文明建设委员会工作机构应当将反餐饮浪费工作纳入文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建内容。 -/
def norm_7762918f51a3_5 : Norm := ⟨"精神文明建设委员会工作机构", "将反餐饮浪费工作纳入文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建内容", .require⟩
theorem cases_7762918f51a3_5 : Cases norm_7762918f51a3_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　餐饮行业协会应当依法制定厉行节约、反对浪费的行业自律公约，开展反餐饮浪费的培训和指导工作，引导餐饮企业发展健康、科学、节约型餐饮。 -/
def norm_7762918f51a3_6 : Norm := ⟨"餐饮行业协会", "依法制定厉行节约、反对浪费的行业自律公约，开展反餐饮浪费的培训和指导工作，引导餐饮企业发展健康、科学、节约型餐饮", .require⟩
theorem cases_7762918f51a3_6 : Cases norm_7762918f51a3_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　设有食堂的单位应当建立健全食堂用餐管理制度，加强精细化管理和反餐饮浪费宣传教育，对本单位餐饮浪费行为进行监督检查并及时纠正。 -/
def norm_7762918f51a3_11 : Norm := ⟨"设有食堂的单位", "建立健全食堂用餐管理制度，加强精细化管理和反餐饮浪费宣传教育，对本单位餐饮浪费行为进行监督检查并及时纠正", .require⟩
theorem cases_7762918f51a3_11 : Cases norm_7762918f51a3_11 .aligned .opposed := obligation _ _

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
-/
/- 原文节选　第十条　城乡供水主管部门应当依据国土空间规划、水资源综合规划等组织编制城乡供水专项规划，经法定程序批准后组织实施。 -/
def norm_85f4f6db0340_10 : Norm := ⟨"城乡供水主管部门", "依据国土空间规划、水资源综合规划等组织编制城乡供水专项规划，经法定程序批准后组织实施", .require⟩
theorem cases_85f4f6db0340_10 : Cases norm_85f4f6db0340_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水单位应当建立健全水质检测制度，按照国家、省规定的水质检测项目、频次、方法等，对原水、出厂水、管网末梢水等进行水质检测，建立检测档案，定期向所在地城乡供水主管部门和卫生健康部门报送检测结果。 -/
def norm_85f4f6db0340_21 : Norm := ⟨"供水单位", "建立健全水质检测制度，按照国家、省规定的水质检测项目、频次、方法等，对原水、出厂水、管网末梢水等进行水质检测，建立检测档案，定期向所在地城乡供水主管部门和卫生健康部门报送检测结果", .require⟩
theorem cases_85f4f6db0340_21 : Cases norm_85f4f6db0340_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　二次供水管理单位应当定期对水质进行检测，每半年至少对二次供水储水设施进行一次清洗、消毒，确保二次供水水质符合国家规定的生活饮用水卫生标准。 -/
def norm_85f4f6db0340_22 : Norm := ⟨"二次供水管理单位", "定期对水质进行检测，每半年至少对二次供水储水设施进行一次清洗、消毒，确保二次供水水质符合国家规定的生活饮用水卫生标准", .require⟩
theorem cases_85f4f6db0340_22 : Cases norm_85f4f6db0340_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城乡供水主管部门应当建立健全供水水质监测制度，加强水质监测，并对供水单位执行国家供水水质标准和技术规范、公开水质自检信息等情况进行监督。 -/
def norm_85f4f6db0340_23 : Norm := ⟨"城乡供水主管部门", "建立健全供水水质监测制度，加强水质监测，并对供水单位执行国家供水水质标准和技术规范、公开水质自检信息等情况进行监督", .require⟩
theorem cases_85f4f6db0340_23 : Cases norm_85f4f6db0340_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供水单位应当按照有关规定组织对计量水表进行检定。 -/
def norm_85f4f6db0340_29 : Norm := ⟨"供水单位", "按照有关规定组织对计量水表进行检定", .require⟩
theorem cases_85f4f6db0340_29 : Cases norm_85f4f6db0340_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供水单位应当建立健全城乡供水设施管理、维护制度，按照相关技术标准和规程要求进行维护、巡查、清洗消毒，组织抢险演练，确保供水设施安全运行。 -/
def norm_85f4f6db0340_35 : Norm := ⟨"供水单位", "建立健全城乡供水设施管理、维护制度，按照相关技术标准和规程要求进行维护、巡查、清洗消毒，组织抢险演练，确保供水设施安全运行", .require⟩
theorem cases_85f4f6db0340_35 : Cases norm_85f4f6db0340_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供水单位应当建立供水管线信息系统，实行动态管理，并将新建、改建、扩建、废弃的供水管线信息及时报送城建档案管理机构。 -/
def norm_85f4f6db0340_36 : Norm := ⟨"供水单位", "建立供水管线信息系统，实行动态管理，并将新建、改建、扩建、废弃的供水管线信息及时报送城建档案管理机构", .require⟩
theorem cases_85f4f6db0340_36 : Cases norm_85f4f6db0340_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　供水单位应当根据城乡供水管道及其附属设施的安全保护范围和保护要求，设置明显警示标志、采取防护措施。 -/
def norm_85f4f6db0340_37 : Norm := ⟨"供水单位", "根据城乡供水管道及其附属设施的安全保护范围和保护要求，设置明显警示标志、采取防护措施", .require⟩
theorem cases_85f4f6db0340_37 : Cases norm_85f4f6db0340_37 .aligned .opposed := obligation _ _

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
-/
/- 原文节选　第十七条　任何单位和个人不得擅自占用居住区共有绿地，改变绿地用途。 -/
def norm_fc2b1d646032_17 : Norm := ⟨"任何单位和个人", "擅自占用居住区共有绿地，改变绿地用途", .forbid⟩
theorem cases_fc2b1d646032_17 : Cases norm_fc2b1d646032_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　城市绿化行政主管部门应当落实主体责任，强化联防联治，加强工作督查，做好杨柳飞絮等植源性污染的监测和治理。 -/
def norm_fc2b1d646032_21 : Norm := ⟨"城市绿化行政主管部门", "落实主体责任，强化联防联治，加强工作督查，做好杨柳飞絮等植源性污染的监测和治理", .require⟩
theorem cases_fc2b1d646032_21 : Cases norm_fc2b1d646032_21 .aligned .opposed := obligation _ _

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
-/
/- 原文节选　第十条　市人民政府应当组织有关部门根据国家和省相关规划，制定大运河文化保护传承利用实施方案，明确文化遗产保护传承利用、河道水系治理管护、生态环境保护修复、文化和旅游融合发展、城乡区域统筹协调等内容。 -/
def norm_c277aa3a10cc_10 : Norm := ⟨"市人民政府", "组织有关部门根据国家和省相关规划，制定大运河文化保护传承利用实施方案，明确文化遗产保护传承利用、河道水系治理管护、生态环境保护修复、文化和旅游融合发展、城乡区域统筹协调等内容", .require⟩
theorem cases_c277aa3a10cc_10 : Cases norm_c277aa3a10cc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市文化和旅游主管部门应当会同有关部门根据国家和省相关规划，编制大运河文化遗产保护规划，报经市人民政府批准后公布实施，并报省文化和旅游主管部门备案。 -/
def norm_c277aa3a10cc_11 : Norm := ⟨"市文化和旅游主管部门", "会同有关部门根据国家和省相关规划，编制大运河文化遗产保护规划，报经市人民政府批准后公布实施，并报省文化和旅游主管部门备案", .require⟩
theorem cases_c277aa3a10cc_11 : Cases norm_c277aa3a10cc_11 .aligned .opposed := obligation _ _

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
-/
/- 原文节选　第六条　干渠管理机构应当加强干渠数字基础设施建设，提升信息化水平，推进干渠现代化管理。 -/
def norm_84f50167c1c4_6 : Norm := ⟨"干渠管理机构", "加强干渠数字基础设施建设，提升信息化水平，推进干渠现代化管理", .require⟩
theorem cases_84f50167c1c4_6 : Cases norm_84f50167c1c4_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　引黄干渠管理机构应当做好渠堤绿化，合理配置树种，保护水质和干渠安全，改善生态环境。 -/
def norm_84f50167c1c4_12 : Norm := ⟨"引黄干渠管理机构", "做好渠堤绿化，合理配置树种，保护水质和干渠安全，改善生态环境", .require⟩
theorem cases_84f50167c1c4_12 : Cases norm_84f50167c1c4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　引黄干渠沿线各级人民政府及其水行政主管部门应当组织开展引黄干渠工程设施保护相关法律、法规的宣传，增强公众对引黄干渠工程设施的保护意识。 -/
def norm_84f50167c1c4_16 : Norm := ⟨"引黄干渠沿线各级人民政府及其水行政主管部门", "组织开展引黄干渠工程设施保护相关法律、法规的宣传，增强公众对引黄干渠工程设施的保护意识", .require⟩
theorem cases_84f50167c1c4_16 : Cases norm_84f50167c1c4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　引黄干渠管理机构应当健全日常巡查机制，发现违法行为或者可能影响干渠安全的，依法采取措施，根据情形分别报告水行政主管部门或者公安、生态环境、农业农村等有关部门进行处置。 -/
def norm_84f50167c1c4_19 : Norm := ⟨"引黄干渠管理机构", "健全日常巡查机制，发现违法行为或者可能影响干渠安全的，依法采取措施，根据情形分别报告水行政主管部门或者公安、生态环境、农业农村等有关部门进行处置", .require⟩
theorem cases_84f50167c1c4_19 : Cases norm_84f50167c1c4_19 .aligned .opposed := obligation _ _

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
-/
/- 原文节选　第六条　扒鸡生产经营者应当依照法律、法规，按照食品安全标准从事生产经营活动，对社会和消费者负责，并接受监督。 -/
def norm_5203a01d21d4_6 : Norm := ⟨"扒鸡生产经营者", "依照法律、法规，按照食品安全标准从事生产经营活动，对社会和消费者负责，并接受监督", .require⟩
theorem cases_5203a01d21d4_6 : Cases norm_5203a01d21d4_6 .aligned .opposed := obligation _ _

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
-/
/- 原文节选　第五条　任何单位和个人应当履行环境保护义务，采取有效措施，防治和减少扬尘污染。 -/
def norm_0470e0d492b7_5 : Norm := ⟨"任何单位和个人", "履行环境保护义务，采取有效措施，防治和减少扬尘污染", .require⟩
theorem cases_0470e0d492b7_5 : Cases norm_0470e0d492b7_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　企业事业单位和其他生产经营者应当承担扬尘污染防治主体责任，防止、减少扬尘污染对大气环境的破坏，对所造成的损害依法承担责任。 -/
def norm_0470e0d492b7_11 : Norm := ⟨"企业事业单位和其他生产经营者", "承担扬尘污染防治主体责任，防止、减少扬尘污染对大气环境的破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_0470e0d492b7_11 : Cases norm_0470e0d492b7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　施工单位应当承担工程施工期间的扬尘污染防治责任，制定具体的施工扬尘污染防治实施方案，报负责监督管理扬尘污染防治的主管部门备案。 -/
def norm_0470e0d492b7_13 : Norm := ⟨"施工单位", "承担工程施工期间的扬尘污染防治责任，制定具体的施工扬尘污染防治实施方案，报负责监督管理扬尘污染防治的主管部门备案", .require⟩
theorem cases_0470e0d492b7_13 : Cases norm_0470e0d492b7_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　生态环境主管部门应当建立扬尘污染环境监测网络，加强对扬尘污染的监控，定期发布扬尘污染信息。 -/
def norm_0470e0d492b7_32 : Norm := ⟨"生态环境主管部门", "建立扬尘污染环境监测网络，加强对扬尘污染的监控，定期发布扬尘污染信息", .require⟩
theorem cases_0470e0d492b7_32 : Cases norm_0470e0d492b7_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　负有扬尘污染防治监督管理职责的部门应当将处置产生扬尘污染的单位和个人的违法信息纳入公共信用平台，记入信用档案，并及时向社会公布。 -/
def norm_0470e0d492b7_33 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "将处置产生扬尘污染的单位和个人的违法信息纳入公共信用平台，记入信用档案，并及时向社会公布", .require⟩
theorem cases_0470e0d492b7_33 : Cases norm_0470e0d492b7_33 .aligned .opposed := obligation _ _

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
-/
/- 原文节选　第七条　公民应当遵纪守法、明礼尚德，遵循社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，做到爱国、敬业、诚信、友善。 -/
def norm_ca88c5c4a100_7 : Norm := ⟨"公民", "遵纪守法、明礼尚德，遵循社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，做到爱国、敬业、诚信、友善", .require⟩
theorem cases_ca88c5c4a100_7 : Cases norm_ca88c5c4a100_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　医疗卫生机构应当加强医务人员职业道德建设，优化工作流程，落实便民措施，加强医患沟通，提升服务质量。 -/
def norm_ca88c5c4a100_18 : Norm := ⟨"医疗卫生机构", "加强医务人员职业道德建设，优化工作流程，落实便民措施，加强医患沟通，提升服务质量", .require⟩
theorem cases_ca88c5c4a100_18 : Cases norm_ca88c5c4a100_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　行政机关应当依法行政，实施简政放权、放管结合、优化服务，提高行政效能，在文明行为促进工作中发挥引领示范作用。 -/
def norm_ca88c5c4a100_20 : Norm := ⟨"行政机关", "依法行政，实施简政放权、放管结合、优化服务，提高行政效能，在文明行为促进工作中发挥引领示范作用", .require⟩
theorem cases_ca88c5c4a100_20 : Cases norm_ca88c5c4a100_20 .aligned .opposed := obligation _ _

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
-/
/- 原文节选　第八条　文物行政部门应当会同教育等相关部门以及新闻媒体，加强对文物法律、法规和文物保护知识的宣传、普及，提高全社会文物保护意识。 -/
def norm_493a620375db_8 : Norm := ⟨"文物行政部门", "会同教育等相关部门以及新闻媒体，加强对文物法律、法规和文物保护知识的宣传、普及，提高全社会文物保护意识", .require⟩
theorem cases_493a620375db_8 : Cases norm_493a620375db_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文物行政部门应当根据国民经济和社会发展规划以及文物普查资料，组织编制本行政区域文物保护专项规划，报本级人民政府批准后公布。 -/
def norm_493a620375db_11 : Norm := ⟨"文物行政部门", "根据国民经济和社会发展规划以及文物普查资料，组织编制本行政区域文物保护专项规划，报本级人民政府批准后公布", .require⟩
theorem cases_493a620375db_11 : Cases norm_493a620375db_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　文物行政部门和相关部门应当建立信息共享、联合执法等工作机制，依法查处文物违法行为。 -/
def norm_493a620375db_34 : Norm := ⟨"文物行政部门和相关部门", "建立信息共享、联合执法等工作机制，依法查处文物违法行为", .require⟩
theorem cases_493a620375db_34 : Cases norm_493a620375db_34 .aligned .opposed := obligation _ _

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
-/
/- 原文节选　第五条　燃气管理部门应当加强燃气行业信息化建设，建立统一的燃气信息化监督管理平台，运用智能技术对燃气经营使用实行动态监管，提高安全管理数字化、信息化水平。 -/
def norm_02cc5790fb53_5 : Norm := ⟨"燃气管理部门", "加强燃气行业信息化建设，建立统一的燃气信息化监督管理平台，运用智能技术对燃气经营使用实行动态监管，提高安全管理数字化、信息化水平", .require⟩
theorem cases_02cc5790fb53_5 : Cases norm_02cc5790fb53_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　燃气管理部门应当会同自然资源等有关部门编制燃气专项规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。 -/
def norm_02cc5790fb53_7 : Norm := ⟨"燃气管理部门", "会同自然资源等有关部门编制燃气专项规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案", .require⟩
theorem cases_02cc5790fb53_7 : Cases norm_02cc5790fb53_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得无故阻挠依法进行的燃气工程施工。 -/
def norm_02cc5790fb53_10 : Norm := ⟨"任何单位和个人", "无故阻挠依法进行的燃气工程施工", .forbid⟩
theorem cases_02cc5790fb53_10 : Cases norm_02cc5790fb53_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　管道燃气经营企业应当为燃气用户安装符合国家标准的燃气计量装置，并依法进行检定。 -/
def norm_02cc5790fb53_19 : Norm := ⟨"管道燃气经营企业", "为燃气用户安装符合国家标准的燃气计量装置，并依法进行检定", .require⟩
theorem cases_02cc5790fb53_19 : Cases norm_02cc5790fb53_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　燃气经营企业应当在用户开通燃气前进行安全检查，符合安全使用条件的，方可开通。 -/
def norm_02cc5790fb53_21 : Norm := ⟨"燃气经营企业", "在用户开通燃气前进行安全检查，符合安全使用条件的，方可开通", .require⟩
theorem cases_02cc5790fb53_21 : Cases norm_02cc5790fb53_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营企业应当定期对用户燃气设施以及用气情况进行安全检查，建立用户安全检查档案，档案保存时间不少于两年。 -/
def norm_02cc5790fb53_23 : Norm := ⟨"燃气经营企业", "定期对用户燃气设施以及用气情况进行安全检查，建立用户安全检查档案，档案保存时间不少于两年", .require⟩
theorem cases_02cc5790fb53_23 : Cases norm_02cc5790fb53_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　燃气经营企业应当将入户安全检查的时间提前告知燃气用户。 -/
def norm_02cc5790fb53_24 : Norm := ⟨"燃气经营企业", "将入户安全检查的时间提前告知燃气用户", .require⟩
theorem cases_02cc5790fb53_24 : Cases norm_02cc5790fb53_24 .aligned .opposed := obligation _ _

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
-/
/- 原文节选　第九条　各级人民政府和有关部门应当采取多种形式，加强粮食生产相关法律、法规和政策的宣传，提高全社会粮食安全意识。 -/
def norm_26e356267ebd_9 : Norm := ⟨"各级人民政府和有关部门", "采取多种形式，加强粮食生产相关法律、法规和政策的宣传，提高全社会粮食安全意识", .require⟩
theorem cases_26e356267ebd_9 : Cases norm_26e356267ebd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当依法开展土壤污染和土地盐渍化、贫瘠化以及水土流失的预防和综合治理，改善耕地种植环境。 -/
def norm_26e356267ebd_13 : Norm := ⟨"各级人民政府", "依法开展土壤污染和土地盐渍化、贫瘠化以及水土流失的预防和综合治理，改善耕地种植环境", .require⟩
theorem cases_26e356267ebd_13 : Cases norm_26e356267ebd_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得闲置、荒芜耕地。 -/
def norm_26e356267ebd_14 : Norm := ⟨"任何单位和个人", "闲置、荒芜耕地", .forbid⟩
theorem cases_26e356267ebd_14 : Cases norm_26e356267ebd_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　农业农村主管部门应当按照国家有关规定组织开展小麦、玉米等种质资源普查、收集与保护工作，保障种质资源安全。 -/
def norm_26e356267ebd_21 : Norm := ⟨"农业农村主管部门", "按照国家有关规定组织开展小麦、玉米等种质资源普查、收集与保护工作，保障种质资源安全", .require⟩
theorem cases_26e356267ebd_21 : Cases norm_26e356267ebd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农业农村主管部门应当会同有关部门加强小麦、玉米等良种繁育基地建设，通过实施高标准农田建设、制种大县等农业项目，改善基地基础设施和装备条件，增强良种保障能力。 -/
def norm_26e356267ebd_23 : Norm := ⟨"农业农村主管部门", "会同有关部门加强小麦、玉米等良种繁育基地建设，通过实施高标准农田建设、制种大县等农业项目，改善基地基础设施和装备条件，增强良种保障能力", .require⟩
theorem cases_26e356267ebd_23 : Cases norm_26e356267ebd_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农业农村主管部门应当加强小麦、玉米等高产多抗品种展示评价基地建设，开展新品种展示示范、跟踪评价和参观推介，促进新优品种推广应用。 -/
def norm_26e356267ebd_24 : Norm := ⟨"农业农村主管部门", "加强小麦、玉米等高产多抗品种展示评价基地建设，开展新品种展示示范、跟踪评价和参观推介，促进新优品种推广应用", .require⟩
theorem cases_26e356267ebd_24 : Cases norm_26e356267ebd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　农业农村主管部门应当对农业机械跨行政区域作业实施组织、协调、指导和监督管理。 -/
def norm_26e356267ebd_27 : Norm := ⟨"农业农村主管部门", "对农业机械跨行政区域作业实施组织、协调、指导和监督管理", .require⟩
theorem cases_26e356267ebd_27 : Cases norm_26e356267ebd_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　农业农村主管部门应当根据农业机械使用情况和农业生产的实际需要，组织对在用特定种类的农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，并公布调查结果。 -/
def norm_26e356267ebd_28 : Norm := ⟨"农业农村主管部门", "根据农业机械使用情况和农业生产的实际需要，组织对在用特定种类的农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，并公布调查结果", .require⟩
theorem cases_26e356267ebd_28 : Cases norm_26e356267ebd_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　农业农村主管部门应当指导农业社会化服务组织开展粮食生产托管等服务，在粮食耕、种、管、收等方面提供专业化服务。 -/
def norm_26e356267ebd_35 : Norm := ⟨"农业农村主管部门", "指导农业社会化服务组织开展粮食生产托管等服务，在粮食耕、种、管、收等方面提供专业化服务", .require⟩
theorem cases_26e356267ebd_35 : Cases norm_26e356267ebd_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　农业农村主管部门和有关部门应当加强执法保障和监督管理，健全投诉举报制度，持续推进种子、化肥、农药等农资打假专项治理，严格整治不合格产品，严厉打击假冒伪劣行为，净化农资市场，维护农民权益。 -/
def norm_26e356267ebd_40 : Norm := ⟨"农业农村主管部门和有关部门", "加强执法保障和监督管理，健全投诉举报制度，持续推进种子、化肥、农药等农资打假专项治理，严格整治不合格产品，严厉打击假冒伪劣行为，净化农资市场，维护农民权益", .require⟩
theorem cases_26e356267ebd_40 : Cases norm_26e356267ebd_40 .aligned .opposed := obligation _ _

end LocalLaw.Duty
