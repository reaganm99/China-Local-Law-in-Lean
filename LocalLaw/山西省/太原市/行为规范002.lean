import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
-/
/- 原文节选　第十五条　物业服务企业应当将服务区域内的流动人口基本情况定期报告所在地公安派出所。 -/
def norm_66864027d765_15 : Norm := ⟨"物业服务企业", "将服务区域内的流动人口基本情况定期报告所在地公安派出所", .require⟩
theorem cases_66864027d765_15 : Cases norm_66864027d765_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　卫生健康部门应当组织有关单位在流动人口中开展妇女儿童健康教育和艾滋病、结核病等重大传染病防治工作，向流动人口提供与常住人口同等待遇的基本公共卫生和预防接种服务。 -/
def norm_66864027d765_30 : Norm := ⟨"卫生健康部门", "组织有关单位在流动人口中开展妇女儿童健康教育和艾滋病、结核病等重大传染病防治工作，向流动人口提供与常住人口同等待遇的基本公共卫生和预防接种服务", .require⟩
theorem cases_66864027d765_30 : Cases norm_66864027d765_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　卫生健康部门应当向流动人口中的育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。 -/
def norm_66864027d765_31 : Norm := ⟨"卫生健康部门", "向流动人口中的育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗", .require⟩
theorem cases_66864027d765_31 : Cases norm_66864027d765_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　教育部门应当将流动人口子女的教育纳入当地教育事业发展规划，指导和督促中小学校做好流动人口子女的教育工作，保障符合条件的流动人口子女在公办学校接受义务教育，符合条件的流动人口子女接受高中阶段教育享受与市民同等的待遇。 -/
def norm_66864027d765_32 : Norm := ⟨"教育部门", "将流动人口子女的教育纳入当地教育事业发展规划，指导和督促中小学校做好流动人口子女的教育工作，保障符合条件的流动人口子女在公办学校接受义务教育，符合条件的流动人口子女接受高中阶段教育享受与市民同等的待遇", .require⟩
theorem cases_66864027d765_32 : Cases norm_66864027d765_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　司法行政部门应当组织开展对流动人口的法制宣传教育和纠纷的人民调解工作，引导流动人口依法维护合法权益。 -/
def norm_66864027d765_33 : Norm := ⟨"司法行政部门", "组织开展对流动人口的法制宣传教育和纠纷的人民调解工作，引导流动人口依法维护合法权益", .require⟩
theorem cases_66864027d765_33 : Cases norm_66864027d765_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　民政部门应当依法做好城市生活无着的流浪乞讨人员救助管理和流浪未成年人的救助保护工作。 -/
def norm_66864027d765_34 : Norm := ⟨"民政部门", "依法做好城市生活无着的流浪乞讨人员救助管理和流浪未成年人的救助保护工作", .require⟩
theorem cases_66864027d765_34 : Cases norm_66864027d765_34 .aligned .opposed := obligation _ _

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
-/
/- 原文节选　第四条　市人民政府应当加强海绵城市建设管理，统筹海绵城市建设，建立健全海绵城市建设管理体制，协调解决海绵城市建设管理工作中的重大问题，将海绵城市建设管理工作纳入市政府对各县（市、区）人民政府和相关部门考核内容。 -/
def norm_1364724a2e98_4 : Norm := ⟨"市人民政府", "加强海绵城市建设管理，统筹海绵城市建设，建立健全海绵城市建设管理体制，协调解决海绵城市建设管理工作中的重大问题，将海绵城市建设管理工作纳入市政府对各县（市、区）人民政府和相关部门考核内容", .require⟩
theorem cases_1364724a2e98_4 : Cases norm_1364724a2e98_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市住房和城乡建设部门应当会同市规划和自然资源、城乡管理、水务等部门编制海绵城市专项规划、海绵城市建设规划，报市人民政府批准后实施。 -/
def norm_1364724a2e98_9 : Norm := ⟨"市住房和城乡建设部门", "会同市规划和自然资源、城乡管理、水务等部门编制海绵城市专项规划、海绵城市建设规划，报市人民政府批准后实施", .require⟩
theorem cases_1364724a2e98_9 : Cases norm_1364724a2e98_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市住房和城乡建设部门应当制定海绵城市年度建设计划，报市人民政府批准后实施。 -/
def norm_1364724a2e98_10 : Norm := ⟨"市住房和城乡建设部门", "制定海绵城市年度建设计划，报市人民政府批准后实施", .require⟩
theorem cases_1364724a2e98_10 : Cases norm_1364724a2e98_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当组织对建设工程项目中海绵城市建设内容进行专项验收。 -/
def norm_1364724a2e98_14 : Norm := ⟨"建设单位", "组织对建设工程项目中海绵城市建设内容进行专项验收", .require⟩
theorem cases_1364724a2e98_14 : Cases norm_1364724a2e98_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城乡管理部门应当将海绵城市数据库和信息系统纳入太原数字城市管理信息平台。 -/
def norm_1364724a2e98_19 : Norm := ⟨"城乡管理部门", "将海绵城市数据库和信息系统纳入太原数字城市管理信息平台", .require⟩
theorem cases_1364724a2e98_19 : Cases norm_1364724a2e98_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　海绵城市设施维护管理单位应当建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对设施进行监测评估，利用数字化信息技术、监测手段，确保设施正常运行。 -/
def norm_1364724a2e98_21 : Norm := ⟨"海绵城市设施维护管理单位", "建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对设施进行监测评估，利用数字化信息技术、监测手段，确保设施正常运行", .require⟩
theorem cases_1364724a2e98_21 : Cases norm_1364724a2e98_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得非法侵占、损毁海绵城市设施以及配套监测设施。 -/
def norm_1364724a2e98_23 : Norm := ⟨"任何单位和个人", "非法侵占、损毁海绵城市设施以及配套监测设施", .forbid⟩
theorem cases_1364724a2e98_23 : Cases norm_1364724a2e98_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　市住房和城乡建设部门应当按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，定期向社会公布。 -/
def norm_1364724a2e98_26 : Norm := ⟨"市住房和城乡建设部门", "按照国家规定，将具有先进、适用、可行的新工艺、新材料、新技术纳入海绵城市建设先进适用技术与产品目录，定期向社会公布", .require⟩
theorem cases_1364724a2e98_26 : Cases norm_1364724a2e98_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市住房和城乡建设部门应当组织建立海绵城市建设专家库，通过购买社会服务方式，开展海绵城市技术规范制定、相关技术研究、技术指导、行业交流培训以及有关技术评审、论证等工作。 -/
def norm_1364724a2e98_27 : Norm := ⟨"市住房和城乡建设部门", "组织建立海绵城市建设专家库，通过购买社会服务方式，开展海绵城市技术规范制定、相关技术研究、技术指导、行业交流培训以及有关技术评审、论证等工作", .require⟩
theorem cases_1364724a2e98_27 : Cases norm_1364724a2e98_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当制定海绵城市评价考核办法，定期对海绵城市建设进行评价考核。 -/
def norm_1364724a2e98_29 : Norm := ⟨"市人民政府", "制定海绵城市评价考核办法，定期对海绵城市建设进行评价考核", .require⟩
theorem cases_1364724a2e98_29 : Cases norm_1364724a2e98_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当组织对现行建设工程项目的行政审批事项、流程、条件、内容进行整合，将海绵城市建设管理内容纳入建设工程项目管理全过程。 -/
def norm_1364724a2e98_30 : Norm := ⟨"市人民政府", "组织对现行建设工程项目的行政审批事项、流程、条件、内容进行整合，将海绵城市建设管理内容纳入建设工程项目管理全过程", .require⟩
theorem cases_1364724a2e98_30 : Cases norm_1364724a2e98_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立海绵城市建设管理信息共享制度，制定信息共享管理办法，实现信息共享。 -/
def norm_1364724a2e98_31 : Norm := ⟨"市人民政府", "建立海绵城市建设管理信息共享制度，制定信息共享管理办法，实现信息共享", .require⟩
theorem cases_1364724a2e98_31 : Cases norm_1364724a2e98_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立海绵城市建设管理工作通报制度，定期通报海绵城市建设管理工作情况。 -/
def norm_1364724a2e98_32 : Norm := ⟨"市人民政府", "建立海绵城市建设管理工作通报制度，定期通报海绵城市建设管理工作情况", .require⟩
theorem cases_1364724a2e98_32 : Cases norm_1364724a2e98_32 .aligned .opposed := obligation _ _

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
-/
/- 原文节选　第七条　物业服务行业组织应当加强行业自律，协助有关部门调解处理物业管理纠纷，促进物业服务行业科学、规范、和谐发展。 -/
def norm_a9475638fdb3_7 : Norm := ⟨"物业服务行业组织", "加强行业自律，协助有关部门调解处理物业管理纠纷，促进物业服务行业科学、规范、和谐发展", .require⟩
theorem cases_a9475638fdb3_7 : Cases norm_a9475638fdb3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　开发建设单位应当在物业管理区域内按照规定配置建设物业管理用房（包括业主委员会工作用房），满足物业管理的使用。 -/
def norm_a9475638fdb3_11 : Norm := ⟨"开发建设单位", "在物业管理区域内按照规定配置建设物业管理用房（包括业主委员会工作用房），满足物业管理的使用", .require⟩
theorem cases_a9475638fdb3_11 : Cases norm_a9475638fdb3_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　业主应当按照物业服务合同的约定按时足额交纳物业服务费用。 -/
def norm_a9475638fdb3_37 : Norm := ⟨"业主", "按照物业服务合同的约定按时足额交纳物业服务费用", .require⟩
theorem cases_a9475638fdb3_37 : Cases norm_a9475638fdb3_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　开发建设单位应当按照国家和省有关规定的保修期限和范围，承担物业的保修责任。 -/
def norm_a9475638fdb3_44 : Norm := ⟨"开发建设单位", "按照国家和省有关规定的保修期限和范围，承担物业的保修责任", .require⟩
theorem cases_a9475638fdb3_44 : Cases norm_a9475638fdb3_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　开发建设单位应当在房屋合同备案或者交房前，按照物业总建筑面积以及交存标准向市、县（市）房产主管部门统一交存维修资金。 -/
def norm_a9475638fdb3_45 : Norm := ⟨"开发建设单位", "在房屋合同备案或者交房前，按照物业总建筑面积以及交存标准向市、县（市）房产主管部门统一交存维修资金", .require⟩
theorem cases_a9475638fdb3_45 : Cases norm_a9475638fdb3_45 .aligned .opposed := obligation _ _

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
-/
/- 原文节选　第十四条　市卫生行政部门应当分析本市血液供需情况，制定年度献血计划。 -/
def norm_0d1e46b165a9_14 : Norm := ⟨"市卫生行政部门", "分析本市血液供需情况，制定年度献血计划", .require⟩
theorem cases_0d1e46b165a9_14 : Cases norm_0d1e46b165a9_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗机构应当严格执行临床用血管理规定，遵守国家、省有关技术标准和操作规程，保障临床用血安全。 -/
def norm_0d1e46b165a9_25 : Norm := ⟨"医疗机构", "严格执行临床用血管理规定，遵守国家、省有关技术标准和操作规程，保障临床用血安全", .require⟩
theorem cases_0d1e46b165a9_25 : Cases norm_0d1e46b165a9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　医疗机构应当建立血液使用、报废认定、废物处置等管理制度，确保血液有据追溯。 -/
def norm_0d1e46b165a9_30 : Norm := ⟨"医疗机构", "建立血液使用、报废认定、废物处置等管理制度，确保血液有据追溯", .require⟩
theorem cases_0d1e46b165a9_30 : Cases norm_0d1e46b165a9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市卫生行政部门应当建立血液管理信息系统，适时向社会公布献血、采血、供血、用血等相关信息。 -/
def norm_0d1e46b165a9_39 : Norm := ⟨"市卫生行政部门", "建立血液管理信息系统，适时向社会公布献血、采血、供血、用血等相关信息", .require⟩
theorem cases_0d1e46b165a9_39 : Cases norm_0d1e46b165a9_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当设立献血关爱公益性专项资金，用于对献血者的关爱和无过错用血感染人员的救助。 -/
def norm_0d1e46b165a9_40 : Norm := ⟨"市人民政府", "设立献血关爱公益性专项资金，用于对献血者的关爱和无过错用血感染人员的救助", .require⟩
theorem cases_0d1e46b165a9_40 : Cases norm_0d1e46b165a9_40 .aligned .opposed := obligation _ _

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
-/
/- 原文节选　第五条　市人民政府应当将生活垃圾分类管理工作纳入本市国民经济和社会发展规划，确定生活垃圾分类管理目标，建立生活垃圾分类协调机制，统筹生活垃圾的减量与分类投放、收集、运输、处置设施的规划和建设，保障生活垃圾分类管理的资金投入与人员配置。 -/
def norm_785c70d9d9af_5 : Norm := ⟨"市人民政府", "将生活垃圾分类管理工作纳入本市国民经济和社会发展规划，确定生活垃圾分类管理目标，建立生活垃圾分类协调机制，统筹生活垃圾的减量与分类投放、收集、运输、处置设施的规划和建设，保障生活垃圾分类管理的资金投入与人员配置", .require⟩
theorem cases_785c70d9d9af_5 : Cases norm_785c70d9d9af_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市市容环境卫生管理机构应当会同有关部门组织编制生活垃圾分类专项规划，经市人民政府批准后实施。 -/
def norm_785c70d9d9af_11 : Norm := ⟨"市市容环境卫生管理机构", "会同有关部门组织编制生活垃圾分类专项规划，经市人民政府批准后实施", .require⟩
theorem cases_785c70d9d9af_11 : Cases norm_785c70d9d9af_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市容环境卫生管理机构应当根据生活垃圾分类专项规划，合理布局生活垃圾分类转运站和分拣中心。 -/
def norm_785c70d9d9af_14 : Norm := ⟨"市容环境卫生管理机构", "根据生活垃圾分类专项规划，合理布局生活垃圾分类转运站和分拣中心", .require⟩
theorem cases_785c70d9d9af_14 : Cases norm_785c70d9d9af_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市市容环境卫生管理机构应当会同有关部门，根据国家和省有关规定，按照便民、环保、经济、高效等原则，组织制定建设工程配套生活垃圾分类设施建设规范。 -/
def norm_785c70d9d9af_15 : Norm := ⟨"市市容环境卫生管理机构", "会同有关部门，根据国家和省有关规定，按照便民、环保、经济、高效等原则，组织制定建设工程配套生活垃圾分类设施建设规范", .require⟩
theorem cases_785c70d9d9af_15 : Cases norm_785c70d9d9af_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市市容环境卫生管理机构应当制定生活垃圾分类指南，明确生活垃圾分类的标准、标识、投放规则等内容。 -/
def norm_785c70d9d9af_24 : Norm := ⟨"市市容环境卫生管理机构", "制定生活垃圾分类指南，明确生活垃圾分类的标准、标识、投放规则等内容", .require⟩
theorem cases_785c70d9d9af_24 : Cases norm_785c70d9d9af_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　单位和个人应当按照规定的时间、地点，使用符合要求的垃圾袋或者容器分类投放生活垃圾。 -/
def norm_785c70d9d9af_25 : Norm := ⟨"单位和个人", "按照规定的时间、地点，使用符合要求的垃圾袋或者容器分类投放生活垃圾", .require⟩
theorem cases_785c70d9d9af_25 : Cases norm_785c70d9d9af_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市容环境卫生管理机构应当建立生活垃圾分类全流程监管制度，建立生活垃圾分类投放、收集、运输、处置作业全流程监管信息系统，并与其他有关部门的管理信息系统实现互联互通。 -/
def norm_785c70d9d9af_36 : Norm := ⟨"市容环境卫生管理机构", "建立生活垃圾分类全流程监管制度，建立生活垃圾分类投放、收集、运输、处置作业全流程监管信息系统，并与其他有关部门的管理信息系统实现互联互通", .require⟩
theorem cases_785c70d9d9af_36 : Cases norm_785c70d9d9af_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市容环境卫生管理机构应当会同有关部门制定生活垃圾分类管理应急预案，建立生活垃圾应急处置机制。 -/
def norm_785c70d9d9af_39 : Norm := ⟨"市容环境卫生管理机构", "会同有关部门制定生活垃圾分类管理应急预案，建立生活垃圾应急处置机制", .require⟩
theorem cases_785c70d9d9af_39 : Cases norm_785c70d9d9af_39 .aligned .opposed := obligation _ _

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
-/
/- 原文节选　第六条　电动自行车行业协会应当建立健全行业自律制度，积极开展对电动自行车生产、销售的指导、服务工作，引导行业健康发展，协助政府有关部门做好电动自行车的管理工作。 -/
def norm_034014c7c57e_6 : Norm := ⟨"电动自行车行业协会", "建立健全行业自律制度，积极开展对电动自行车生产、销售的指导、服务工作，引导行业健康发展，协助政府有关部门做好电动自行车的管理工作", .require⟩
theorem cases_034014c7c57e_6 : Cases norm_034014c7c57e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市经济和信息化管理部门应当会同市工商行政管理、质量技术监督管理、公安机关交通管理等部门根据有关法律、法规和国家标准编制电动自行车产品服务目录，并向社会公布列入服务目录中的生产企业、产品种类、品牌、型号等。 -/
def norm_034014c7c57e_10 : Norm := ⟨"市经济和信息化管理部门", "会同市工商行政管理、质量技术监督管理、公安机关交通管理等部门根据有关法律、法规和国家标准编制电动自行车产品服务目录，并向社会公布列入服务目录中的生产企业、产品种类、品牌、型号等", .require⟩
theorem cases_034014c7c57e_10 : Cases norm_034014c7c57e_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关交通管理部门应当建立电动自行车登记管理信息平台，对登记的电动自行车进行信息采集，实行档案管理。 -/
def norm_034014c7c57e_22 : Norm := ⟨"公安机关交通管理部门", "建立电动自行车登记管理信息平台，对登记的电动自行车进行信息采集，实行档案管理", .require⟩
theorem cases_034014c7c57e_22 : Cases norm_034014c7c57e_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关交通管理部门应当将电动自行车驾驶人的严重交通违法行为予以记录，并由负责诚信管理的部门纳入个人诚信档案管理体系。 -/
def norm_034014c7c57e_32 : Norm := ⟨"公安机关交通管理部门", "将电动自行车驾驶人的严重交通违法行为予以记录，并由负责诚信管理的部门纳入个人诚信档案管理体系", .require⟩
theorem cases_034014c7c57e_32 : Cases norm_034014c7c57e_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安机关交通管理部门应当通过设立交通违法教育室（点）、组织观看交通安全宣传片、发放交通安全宣传资料等方式，加强对电动自行车驾驶员的安全教育培训。 -/
def norm_034014c7c57e_33 : Norm := ⟨"公安机关交通管理部门", "通过设立交通违法教育室（点）、组织观看交通安全宣传片、发放交通安全宣传资料等方式，加强对电动自行车驾驶员的安全教育培训", .require⟩
theorem cases_034014c7c57e_33 : Cases norm_034014c7c57e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　工商行政管理部门应当加强电动自行车销售活动的日常监督管理，督促销售者建立并执行进货检查验收制度，验明电动自行车合格证明和其他标识，核查整车技术参数，确保所销售的电动自行车符合国家标准。 -/
def norm_034014c7c57e_34 : Norm := ⟨"工商行政管理部门", "加强电动自行车销售活动的日常监督管理，督促销售者建立并执行进货检查验收制度，验明电动自行车合格证明和其他标识，核查整车技术参数，确保所销售的电动自行车符合国家标准", .require⟩
theorem cases_034014c7c57e_34 : Cases norm_034014c7c57e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　质量技术监督管理部门应当加强对本市电动自行车生产企业的监督管理，督促企业严格按照国家标准及质量要求生产电动自行车。 -/
def norm_034014c7c57e_35 : Norm := ⟨"质量技术监督管理部门", "加强对本市电动自行车生产企业的监督管理，督促企业严格按照国家标准及质量要求生产电动自行车", .require⟩
theorem cases_034014c7c57e_35 : Cases norm_034014c7c57e_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安机关交通管理部门应当设置和施划电动自行车停放标志、标线。 -/
def norm_034014c7c57e_36 : Norm := ⟨"公安机关交通管理部门", "设置和施划电动自行车停放标志、标线", .require⟩
theorem cases_034014c7c57e_36 : Cases norm_034014c7c57e_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当根据本条例规定制定实施细则。 -/
def norm_034014c7c57e_45 : Norm := ⟨"市人民政府", "根据本条例规定制定实施细则", .require⟩
theorem cases_034014c7c57e_45 : Cases norm_034014c7c57e_45 .aligned .opposed := obligation _ _

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
-/
/- 原文节选　第五条　市人民政府市场监督管理部门应当加强电梯信息化管理和服务平台建设，汇集电梯安装、使用、修理、改造、维护保养、检验、检测等数据，提升电梯安全管理数字化、智能化水平。 -/
def norm_efcbc5125ba5_5 : Norm := ⟨"市人民政府市场监督管理部门", "加强电梯信息化管理和服务平台建设，汇集电梯安装、使用、修理、改造、维护保养、检验、检测等数据，提升电梯安全管理数字化、智能化水平", .require⟩
theorem cases_efcbc5125ba5_5 : Cases norm_efcbc5125ba5_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及其有关部门应当加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识。 -/
def norm_efcbc5125ba5_6 : Norm := ⟨"各级人民政府及其有关部门", "加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识", .require⟩
theorem cases_efcbc5125ba5_6 : Cases norm_efcbc5125ba5_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电梯行业协会应当加强行业自律，建立行业自律机制，推进行业诚信体系建设，促进行业有序竞争和规范运作，并协助、配合市场监督管理部门开展考核评定、职业技能竞赛等工作。 -/
def norm_efcbc5125ba5_7 : Norm := ⟨"电梯行业协会", "加强行业自律，建立行业自律机制，推进行业诚信体系建设，促进行业有序竞争和规范运作，并协助、配合市场监督管理部门开展考核评定、职业技能竞赛等工作", .require⟩
theorem cases_efcbc5125ba5_7 : Cases norm_efcbc5125ba5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当按照有关规定和标准配置电梯，保证电梯规格、数量与建筑物的结构特征、实际使用需求相适应，并满足安全运行、应急救援、消防等要求。 -/
def norm_efcbc5125ba5_9 : Norm := ⟨"建设单位", "按照有关规定和标准配置电梯，保证电梯规格、数量与建筑物的结构特征、实际使用需求相适应，并满足安全运行、应急救援、消防等要求", .require⟩
theorem cases_efcbc5125ba5_9 : Cases norm_efcbc5125ba5_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　电梯维护保养单位应当指派本单位取得相应资格的人员进行作业。 -/
def norm_efcbc5125ba5_29 : Norm := ⟨"电梯维护保养单位", "指派本单位取得相应资格的人员进行作业", .require⟩
theorem cases_efcbc5125ba5_29 : Cases norm_efcbc5125ba5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　电梯使用单位应当按照安全技术规范的定期检验要求，在安全检验合格有效期届满前一个月向电梯检验、检测机构提出定期检验要求。 -/
def norm_efcbc5125ba5_32 : Norm := ⟨"电梯使用单位", "按照安全技术规范的定期检验要求，在安全检验合格有效期届满前一个月向电梯检验、检测机构提出定期检验要求", .require⟩
theorem cases_efcbc5125ba5_32 : Cases norm_efcbc5125ba5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府市场监督管理部门应当健全完善全市统一的电梯应急处置服务平台，保持专用应急救助电话二十四小时畅通，运用电梯应急处置服务平台组织、指挥、协调本市电梯应急处置工作。 -/
def norm_efcbc5125ba5_39 : Norm := ⟨"市人民政府市场监督管理部门", "健全完善全市统一的电梯应急处置服务平台，保持专用应急救助电话二十四小时畅通，运用电梯应急处置服务平台组织、指挥、协调本市电梯应急处置工作", .require⟩
theorem cases_efcbc5125ba5_39 : Cases norm_efcbc5125ba5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府市场监督管理部门和消防救援机构应当加强协作，建立信息共享、协同救援、培训演练等联动机制，推动电梯救援资源整合、效率提升。 -/
def norm_efcbc5125ba5_40 : Norm := ⟨"市人民政府市场监督管理部门和消防救援机构", "加强协作，建立信息共享、协同救援、培训演练等联动机制，推动电梯救援资源整合、效率提升", .require⟩
theorem cases_efcbc5125ba5_40 : Cases norm_efcbc5125ba5_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府市场监督管理部门应当按照有关规定建立电梯安全服务信用评价体系，定期对电梯维护保养单位和检验、检测机构进行评价。 -/
def norm_efcbc5125ba5_45 : Norm := ⟨"市人民政府市场监督管理部门", "按照有关规定建立电梯安全服务信用评价体系，定期对电梯维护保养单位和检验、检测机构进行评价", .require⟩
theorem cases_efcbc5125ba5_45 : Cases norm_efcbc5125ba5_45 .aligned .opposed := obligation _ _

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_ed9f88aacf0d_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_ed9f88aacf0d_10 : Cases norm_ed9f88aacf0d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当将立法经费列入本级财政预算，并予以保障。 -/
def norm_ed9f88aacf0d_13 : Norm := ⟨"市人民政府", "将立法经费列入本级财政预算，并予以保障", .require⟩
theorem cases_ed9f88aacf0d_13 : Cases norm_ed9f88aacf0d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民代表大会常务委员会应当通过编制立法规划和年度立法计划等形式，加强对立法工作的统筹安排。 -/
def norm_ed9f88aacf0d_14 : Norm := ⟨"市人民代表大会常务委员会", "通过编制立法规划和年度立法计划等形式，加强对立法工作的统筹安排", .require⟩
theorem cases_ed9f88aacf0d_14 : Cases norm_ed9f88aacf0d_14 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民代表大会及其常务委员会应当适时修改或者废止法规。 -/
def norm_ed9f88aacf0d_57 : Norm := ⟨"市人民代表大会及其常务委员会", "适时修改或者废止法规", .require⟩
theorem cases_ed9f88aacf0d_57 : Cases norm_ed9f88aacf0d_57 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　市人民代表大会常务委员会应当根据法律、行政法规和山西省地方性法规的制定或者修改情况，以及本市地方性法规实施的具体情况，及时对本市地方性法规进行清理。 -/
def norm_ed9f88aacf0d_74 : Norm := ⟨"市人民代表大会常务委员会", "根据法律、行政法规和山西省地方性法规的制定或者修改情况，以及本市地方性法规实施的具体情况，及时对本市地方性法规进行清理", .require⟩
theorem cases_ed9f88aacf0d_74 : Cases norm_ed9f88aacf0d_74 .aligned .opposed := obligation _ _

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
-/
/- 原文节选　第二条　本市行政区域内的单位和个人应当遵守本条例。 -/
def norm_85861e3d6f3a_2 : Norm := ⟨"本市行政区域内的单位和个人", "遵守本条例", .require⟩
theorem cases_85861e3d6f3a_2 : Cases norm_85861e3d6f3a_2 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当定期发布空气、噪声、水质等信息，定期公布重点排污企业污染物排放总量情况。 -/
def norm_85861e3d6f3a_12 : Norm := ⟨"市人民政府", "定期发布空气、噪声、水质等信息，定期公布重点排污企业污染物排放总量情况", .require⟩
theorem cases_85861e3d6f3a_12 : Cases norm_85861e3d6f3a_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　企业应当对生产和服务过程中的资源消耗以及废物的产生情况进行监测，并根据需要对生产和服务实施清洁生产审核。 -/
def norm_85861e3d6f3a_30 : Norm := ⟨"企业", "对生产和服务过程中的资源消耗以及废物的产生情况进行监测，并根据需要对生产和服务实施清洁生产审核", .require⟩
theorem cases_85861e3d6f3a_30 : Cases norm_85861e3d6f3a_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　政府应当优先采购并鼓励公民、法人或者其他组织优先购买和使用符合绿色标准的产品和服务。 -/
def norm_85861e3d6f3a_47 : Norm := ⟨"政府", "优先采购并鼓励公民、法人或者其他组织优先购买和使用符合绿色标准的产品和服务", .require⟩
theorem cases_85861e3d6f3a_47 : Cases norm_85861e3d6f3a_47 .aligned .opposed := obligation _ _

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
-/
/- 原文节选　第十条　教育部门应当将预防艾滋病、性病和青春期性健康知识纳入初级中学、普通高级中学和中等职业学校、高等学校的健康教育计划。 -/
def norm_dad72953b103_10 : Norm := ⟨"教育部门", "将预防艾滋病、性病和青春期性健康知识纳入初级中学、普通高级中学和中等职业学校、高等学校的健康教育计划", .require⟩
theorem cases_dad72953b103_10 : Cases norm_dad72953b103_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　社区居民委员会和村民委员会应当在卫生等部门的指导下开展艾滋病、性病预防宣传工作。 -/
def norm_dad72953b103_13 : Norm := ⟨"社区居民委员会和村民委员会", "在卫生等部门的指导下开展艾滋病、性病预防宣传工作", .require⟩
theorem cases_dad72953b103_13 : Cases norm_dad72953b103_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　性病诊疗机构应当按照国家、省卫生计生行政部门规定的性病诊断标准和治疗方案对性病病人进行诊断和治疗。 -/
def norm_dad72953b103_27 : Norm := ⟨"性病诊疗机构", "按照国家、省卫生计生行政部门规定的性病诊断标准和治疗方案对性病病人进行诊断和治疗", .require⟩
theorem cases_dad72953b103_27 : Cases norm_dad72953b103_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　医疗卫生机构及其工作人员应当对诊治的艾滋病、性病病人的姓名、住址、工作单位和病史保密。 -/
def norm_dad72953b103_28 : Norm := ⟨"医疗卫生机构及其工作人员", "对诊治的艾滋病、性病病人的姓名、住址、工作单位和病史保密", .require⟩
theorem cases_dad72953b103_28 : Cases norm_dad72953b103_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得发布或者变相发布性病诊疗广告。 -/
def norm_dad72953b103_29 : Norm := ⟨"任何单位和个人", "发布或者变相发布性病诊疗广告", .forbid⟩
theorem cases_dad72953b103_29 : Cases norm_dad72953b103_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　任何单位和个人不得瞒报、谎报、迟报艾滋病、性病疫情。 -/
def norm_dad72953b103_33 : Norm := ⟨"任何单位和个人", "瞒报、谎报、迟报艾滋病、性病疫情", .forbid⟩
theorem cases_dad72953b103_33 : Cases norm_dad72953b103_33 .opposed .aligned := prohibition _ _

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
-/
/- 原文节选　第三十七条　市人民政府应当组织城乡规划、城乡管理、住房和城乡建设、公安机关交通管理等部门建立城市停车场和道路停车泊位的信息平台，建立工作联动机制，加强工作协调，实现城市停车场规划、建设、管理、运营等信息共享。 -/
def norm_58a46af76686_37 : Norm := ⟨"市人民政府", "组织城乡规划、城乡管理、住房和城乡建设、公安机关交通管理等部门建立城市停车场和道路停车泊位的信息平台，建立工作联动机制，加强工作协调，实现城市停车场规划、建设、管理、运营等信息共享", .require⟩
theorem cases_58a46af76686_37 : Cases norm_58a46af76686_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城乡规划部门应当会同城乡管理、公安机关交通管理、交通运输管理等部门对公共停车场规划设计方案和交通影响评价进行审查。 -/
def norm_58a46af76686_38 : Norm := ⟨"城乡规划部门", "会同城乡管理、公安机关交通管理、交通运输管理等部门对公共停车场规划设计方案和交通影响评价进行审查", .require⟩
theorem cases_58a46af76686_38 : Cases norm_58a46af76686_38 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市人民政府交通安全议事协调机构应当根据城市建设规模、道路交通发展状况和交通需求，组织协调政府相关职能部门，通过专家论证、风险评估、合法性审查、集体讨论决定等程序，对本市道路交通综合治理重大事项进行组织协调、指导和监督。 -/
def norm_58a46af76686_55 : Norm := ⟨"市人民政府交通安全议事协调机构", "根据城市建设规模、道路交通发展状况和交通需求，组织协调政府相关职能部门，通过专家论证、风险评估、合法性审查、集体讨论决定等程序，对本市道路交通综合治理重大事项进行组织协调、指导和监督", .require⟩
theorem cases_58a46af76686_55 : Cases norm_58a46af76686_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当制定交通安全诚信管理制度以及配套的交通失信联合惩戒制度，将交通违法行为信息纳入个人信用记录。 -/
def norm_58a46af76686_56 : Norm := ⟨"市人民政府", "制定交通安全诚信管理制度以及配套的交通失信联合惩戒制度，将交通违法行为信息纳入个人信用记录", .require⟩
theorem cases_58a46af76686_56 : Cases norm_58a46af76686_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　公安机关交通管理部门应当对车辆所有人、管理人、驾驶人进行道路交通安全法律法规的教育。 -/
def norm_58a46af76686_60 : Norm := ⟨"公安机关交通管理部门", "对车辆所有人、管理人、驾驶人进行道路交通安全法律法规的教育", .require⟩
theorem cases_58a46af76686_60 : Cases norm_58a46af76686_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　公安机关交通管理部门应当通过互联网、新闻媒体等途径向社会公告道路交通安全管理措施，提供道路交通安全咨询，发布相关道路交通安全信息。 -/
def norm_58a46af76686_63 : Norm := ⟨"公安机关交通管理部门", "通过互联网、新闻媒体等途径向社会公告道路交通安全管理措施，提供道路交通安全咨询，发布相关道路交通安全信息", .require⟩
theorem cases_58a46af76686_63 : Cases norm_58a46af76686_63 .aligned .opposed := obligation _ _

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
-/
/- 原文节选　第十条　单位和个人应当保持和保护雷电监测和预警设施的正常运行和安全，维护雷电监测的探测环境。 -/
def norm_16545f4b3045_10 : Norm := ⟨"单位和个人", "保持和保护雷电监测和预警设施的正常运行和安全，维护雷电监测的探测环境", .require⟩
theorem cases_16545f4b3045_10 : Cases norm_16545f4b3045_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市气象主管机构应当根据本行政区域内雷电灾害发生的频次，划分风险等级区域，并加强对风险等级较高区域的防御工作的指导。 -/
def norm_16545f4b3045_11 : Norm := ⟨"市气象主管机构", "根据本行政区域内雷电灾害发生的频次，划分风险等级区域，并加强对风险等级较高区域的防御工作的指导", .require⟩
theorem cases_16545f4b3045_11 : Cases norm_16545f4b3045_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　防雷工程专业设计单位应当按照国家或者行业规定的防雷技术标准和技术规范进行设计。 -/
def norm_16545f4b3045_14 : Norm := ⟨"防雷工程专业设计单位", "按照国家或者行业规定的防雷技术标准和技术规范进行设计", .require⟩
theorem cases_16545f4b3045_14 : Cases norm_16545f4b3045_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　防雷装置的使用单位应当制定雷电灾害防御安全管理制度，指定专人负责防雷装置的日常维护，及时消除安全隐患。 -/
def norm_16545f4b3045_22 : Norm := ⟨"防雷装置的使用单位", "制定雷电灾害防御安全管理制度，指定专人负责防雷装置的日常维护，及时消除安全隐患", .require⟩
theorem cases_16545f4b3045_22 : Cases norm_16545f4b3045_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
