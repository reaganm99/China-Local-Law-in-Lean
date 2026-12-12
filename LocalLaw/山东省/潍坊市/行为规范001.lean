import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
-/
/- 原文节选　第十三条　市人民政府自然资源和规划主管部门应当会同海洋发展和渔业、生态环境、农业农村、发展改革委、住房城乡建设、交通运输、水行政、海事管理机构等部门单位，组织编制本市海岸带保护专项规划，按照程序报经市人民政府批准，并向社会公开。 -/
def norm_52b38420a9d9_13 : Norm := ⟨"市人民政府自然资源和规划主管部门", "会同海洋发展和渔业、生态环境、农业农村、发展改革委、住房城乡建设、交通运输、水行政、海事管理机构等部门单位，组织编制本市海岸带保护专项规划，按照程序报经市人民政府批准，并向社会公开", .require⟩
theorem cases_52b38420a9d9_13 : Cases norm_52b38420a9d9_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　沿海县级市人民政府应当对海岸带陆域范围内畜禽养殖布局进行整体规划，科学划定禁养区和限养区。 -/
def norm_52b38420a9d9_34 : Norm := ⟨"沿海县级市人民政府", "对海岸带陆域范围内畜禽养殖布局进行整体规划，科学划定禁养区和限养区", .require⟩
theorem cases_52b38420a9d9_34 : Cases norm_52b38420a9d9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当建立船舶污染物接收、转运及处置联单制度。 -/
def norm_52b38420a9d9_37 : Norm := ⟨"市人民政府", "建立船舶污染物接收、转运及处置联单制度", .require⟩
theorem cases_52b38420a9d9_37 : Cases norm_52b38420a9d9_37 .aligned .opposed := obligation _ _

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
-/
/- 原文节选　第四条　市人民政府应当编制12345热线工作发展规划，推进12345热线工作标准化、规范化、智慧化建设。 -/
def norm_fd39b590c43e_4 : Norm := ⟨"市人民政府", "编制12345热线工作发展规划，推进12345热线工作标准化、规范化、智慧化建设", .require⟩
theorem cases_fd39b590c43e_4 : Cases norm_fd39b590c43e_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当将12345热线工作所需经费列入本级财政预算。 -/
def norm_fd39b590c43e_5 : Norm := ⟨"各级人民政府", "将12345热线工作所需经费列入本级财政预算", .require⟩
theorem cases_fd39b590c43e_5 : Cases norm_fd39b590c43e_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当向市人民代表大会常务委员会报告12345热线工作。 -/
def norm_fd39b590c43e_6 : Norm := ⟨"市人民政府", "向市人民代表大会常务委员会报告12345热线工作", .require⟩
theorem cases_fd39b590c43e_6 : Cases norm_fd39b590c43e_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当建立12345热线工作考核评价制度，考核结果纳入全市经济社会发展综合考核。 -/
def norm_fd39b590c43e_27 : Norm := ⟨"市人民政府", "建立12345热线工作考核评价制度，考核结果纳入全市经济社会发展综合考核", .require⟩
theorem cases_fd39b590c43e_27 : Cases norm_fd39b590c43e_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立热线信息共享机制，实现市12345热线服务平台与县（市、区）人民政府、市人民政府工作部门业务系统数据共建共享。 -/
def norm_fd39b590c43e_30 : Norm := ⟨"市人民政府", "建立热线信息共享机制，实现市12345热线服务平台与县（市、区）人民政府、市人民政府工作部门业务系统数据共建共享", .require⟩
theorem cases_fd39b590c43e_30 : Cases norm_fd39b590c43e_30 .aligned .opposed := obligation _ _

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
-/
/- 原文节选　第四条　市人民政府应当通过听取市场主体和社会公众意见等方式，对营商环境开展常态化分析评价。 -/
def norm_a219ed69cdee_4 : Norm := ⟨"市人民政府", "通过听取市场主体和社会公众意见等方式，对营商环境开展常态化分析评价", .require⟩
theorem cases_a219ed69cdee_4 : Cases norm_a219ed69cdee_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市公共资源交易主管部门应当会同相关部门，完善公共资源交易平台的交易、服务、监管等功能，依法公开公共资源交易全过程信息，实行全领域、全流程电子化，推广远程异地评标，保障各类市场主体及时获取相关信息并平等参与交易活动。 -/
def norm_a219ed69cdee_9 : Norm := ⟨"市公共资源交易主管部门", "会同相关部门，完善公共资源交易平台的交易、服务、监管等功能，依法公开公共资源交易全过程信息，实行全领域、全流程电子化，推广远程异地评标，保障各类市场主体及时获取相关信息并平等参与交易活动", .require⟩
theorem cases_a219ed69cdee_9 : Cases norm_a219ed69cdee_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府有关部门应当及时清理规范行政审批过程中的中介服务行为，编制行政审批中介服务事项目录。 -/
def norm_a219ed69cdee_15 : Norm := ⟨"县级以上人民政府有关部门", "及时清理规范行政审批过程中的中介服务行为，编制行政审批中介服务事项目录", .require⟩
theorem cases_a219ed69cdee_15 : Cases norm_a219ed69cdee_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　不动产登记主管部门应当加强与住房城乡建设、税务等部门的协作，实行不动产登记、交易和缴税一窗受理、并行办理。 -/
def norm_a219ed69cdee_25 : Norm := ⟨"不动产登记主管部门", "加强与住房城乡建设、税务等部门的协作，实行不动产登记、交易和缴税一窗受理、并行办理", .require⟩
theorem cases_a219ed69cdee_25 : Cases norm_a219ed69cdee_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　监察机关应当依法对优化营商环境工作中有关公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查。 -/
def norm_a219ed69cdee_37 : Norm := ⟨"监察机关", "依法对优化营商环境工作中有关公职人员依法履职、秉公用权、廉洁从政从业以及道德操守情况进行监督检查", .require⟩
theorem cases_a219ed69cdee_37 : Cases norm_a219ed69cdee_37 .aligned .opposed := obligation _ _

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
-/
/- 原文节选　第五条　市人民政府应当将会展业发展纳入国民经济和社会发展规划，制定市会展业发展规划和扶持、鼓励政策，推动会展业与城市建设、科技经贸、旅游休闲、文化体育、国际交流等方面的融合，促进会展业国际化、品牌化、专业化、智慧化、生态化发展。 -/
def norm_f2fc287c1390_5 : Norm := ⟨"市人民政府", "将会展业发展纳入国民经济和社会发展规划，制定市会展业发展规划和扶持、鼓励政策，推动会展业与城市建设、科技经贸、旅游休闲、文化体育、国际交流等方面的融合，促进会展业国际化、品牌化、专业化、智慧化、生态化发展", .require⟩
theorem cases_f2fc287c1390_5 : Cases norm_f2fc287c1390_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市会展行业协会应当加强行业自律，制定行业服务规范，引导会员规范经营，建立会展业信用体系，维护会员合法权益。 -/
def norm_f2fc287c1390_8 : Norm := ⟨"市会展行业协会", "加强行业自律，制定行业服务规范，引导会员规范经营，建立会展业信用体系，维护会员合法权益", .require⟩
theorem cases_f2fc287c1390_8 : Cases norm_f2fc287c1390_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当安排会展业发展扶持资金，列入年度财政预算，并根据需要适当调整。 -/
def norm_f2fc287c1390_9 : Norm := ⟨"市人民政府", "安排会展业发展扶持资金，列入年度财政预算，并根据需要适当调整", .require⟩
theorem cases_f2fc287c1390_9 : Cases norm_f2fc287c1390_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当依托本市现代产业体系，加大力度支持国际性、全国性、区域性大型特色品牌展会发展。 -/
def norm_f2fc287c1390_12 : Norm := ⟨"市人民政府", "依托本市现代产业体系，加大力度支持国际性、全国性、区域性大型特色品牌展会发展", .require⟩
theorem cases_f2fc287c1390_12 : Cases norm_f2fc287c1390_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加快培育和引进品牌会展企业，鼓励企业通过收购、兼并、控股、参股、联营等形式组建会展企业集团，吸引境内外知名会展企业在本市设立总部或者办事机构。 -/
def norm_f2fc287c1390_13 : Norm := ⟨"市人民政府", "加快培育和引进品牌会展企业，鼓励企业通过收购、兼并、控股、参股、联营等形式组建会展企业集团，吸引境内外知名会展企业在本市设立总部或者办事机构", .require⟩
theorem cases_f2fc287c1390_13 : Cases norm_f2fc287c1390_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当推动建立国际会展引进和申办联动机制，引进国际知名会议、展览、展销、节庆等活动。 -/
def norm_f2fc287c1390_14 : Norm := ⟨"市人民政府", "推动建立国际会展引进和申办联动机制，引进国际知名会议、展览、展销、节庆等活动", .require⟩
theorem cases_f2fc287c1390_14 : Cases norm_f2fc287c1390_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立会展业人才培养和引进机制。 -/
def norm_f2fc287c1390_17 : Norm := ⟨"市人民政府", "建立会展业人才培养和引进机制", .require⟩
theorem cases_f2fc287c1390_17 : Cases norm_f2fc287c1390_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　会展业主管部门应当建立会展业统计监测体系和数据分析发布平台，定期发布重大会展活动指导目录。 -/
def norm_f2fc287c1390_21 : Norm := ⟨"会展业主管部门", "建立会展业统计监测体系和数据分析发布平台，定期发布重大会展活动指导目录", .require⟩
theorem cases_f2fc287c1390_21 : Cases norm_f2fc287c1390_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当将会展业纳入国民经济统计体系，研究编制本市会展业经济指标体系并定期向社会公布。 -/
def norm_f2fc287c1390_22 : Norm := ⟨"市人民政府", "将会展业纳入国民经济统计体系，研究编制本市会展业经济指标体系并定期向社会公布", .require⟩
theorem cases_f2fc287c1390_22 : Cases norm_f2fc287c1390_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　举办单位应当全面落实安全生产主体责任，制定安保方案和应急预案，加强对布展、展览、撤展、用火、用电、用气、机械使用、展品仓储、易燃易爆危险物品等的安全检查和管理，拟定因天气等自然因素导致的安全隐患的应对措施。 -/
def norm_f2fc287c1390_25 : Norm := ⟨"举办单位", "全面落实安全生产主体责任，制定安保方案和应急预案，加强对布展、展览、撤展、用火、用电、用气、机械使用、展品仓储、易燃易爆危险物品等的安全检查和管理，拟定因天气等自然因素导致的安全隐患的应对措施", .require⟩
theorem cases_f2fc287c1390_25 : Cases norm_f2fc287c1390_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　举办单位应当在会展现场设置投诉受理点，妥善处理会展活动中发生的投诉、纠纷。 -/
def norm_f2fc287c1390_29 : Norm := ⟨"举办单位", "在会展现场设置投诉受理点，妥善处理会展活动中发生的投诉、纠纷", .require⟩
theorem cases_f2fc287c1390_29 : Cases norm_f2fc287c1390_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　会展业主管部门应当建立会展评价制度，对重大会展活动进行评估。 -/
def norm_f2fc287c1390_34 : Norm := ⟨"会展业主管部门", "建立会展评价制度，对重大会展活动进行评估", .require⟩
theorem cases_f2fc287c1390_34 : Cases norm_f2fc287c1390_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　会展业主管部门应当建立投诉处理机制，及时与相关部门处理涉及会展活动的投诉。 -/
def norm_f2fc287c1390_36 : Norm := ⟨"会展业主管部门", "建立投诉处理机制，及时与相关部门处理涉及会展活动的投诉", .require⟩
theorem cases_f2fc287c1390_36 : Cases norm_f2fc287c1390_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当依据本条例制定实施细则。 -/
def norm_f2fc287c1390_41 : Norm := ⟨"市人民政府", "依据本条例制定实施细则", .require⟩
theorem cases_f2fc287c1390_41 : Cases norm_f2fc287c1390_41 .aligned .opposed := obligation _ _

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
-/
/- 原文节选　第八条　供热主管部门应当根据供热专项规划确定供热范围和供热方式。 -/
def norm_b895a1a5951d_8 : Norm := ⟨"供热主管部门", "根据供热专项规划确定供热范围和供热方式", .require⟩
theorem cases_b895a1a5951d_8 : Cases norm_b895a1a5951d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供热企业应当与用户签订供用热合同，明确双方的权利和义务，建立用户档案。 -/
def norm_b895a1a5951d_14 : Norm := ⟨"供热企业", "与用户签订供用热合同，明确双方的权利和义务，建立用户档案", .require⟩
theorem cases_b895a1a5951d_14 : Cases norm_b895a1a5951d_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供热企业应当在采暖期开始前对供用热设施充水试压，并确定试压时间，在试压七日前通知用户。 -/
def norm_b895a1a5951d_21 : Norm := ⟨"供热企业", "在采暖期开始前对供用热设施充水试压，并确定试压时间，在试压七日前通知用户", .require⟩
theorem cases_b895a1a5951d_21 : Cases norm_b895a1a5951d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供热企业应当在采暖期开始五日前启动全系统低温运行，做好调试、排气、故障排除等工作。 -/
def norm_b895a1a5951d_22 : Norm := ⟨"供热企业", "在采暖期开始五日前启动全系统低温运行，做好调试、排气、故障排除等工作", .require⟩
theorem cases_b895a1a5951d_22 : Cases norm_b895a1a5951d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热企业应当加快智慧供热建设，在热源厂、换热站设置在线监控设施，设置户内测温点，连续监测供热质量，并将监测数据实时上传供热主管部门监控管理平台。 -/
def norm_b895a1a5951d_24 : Norm := ⟨"供热企业", "加快智慧供热建设，在热源厂、换热站设置在线监控设施，设置户内测温点，连续监测供热质量，并将监测数据实时上传供热主管部门监控管理平台", .require⟩
theorem cases_b895a1a5951d_24 : Cases norm_b895a1a5951d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热主管部门应当建立健全争议处理机制，及时协调处理供热争议。 -/
def norm_b895a1a5951d_33 : Norm := ⟨"供热主管部门", "建立健全争议处理机制，及时协调处理供热争议", .require⟩
theorem cases_b895a1a5951d_33 : Cases norm_b895a1a5951d_33 .aligned .opposed := obligation _ _

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
-/
/- 原文节选　第三条　出租汽车经营者应当使用符合规定的车辆从事出租汽车经营。 -/
def norm_c545c05869d9_3 : Norm := ⟨"出租汽车经营者", "使用符合规定的车辆从事出租汽车经营", .require⟩
theorem cases_c545c05869d9_3 : Cases norm_c545c05869d9_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　出租汽车经营者应当建立服务监督制度，公布受理渠道，及时受理咨询、投诉、遗失物协助查找等事宜。 -/
def norm_c545c05869d9_5 : Norm := ⟨"出租汽车经营者", "建立服务监督制度，公布受理渠道，及时受理咨询、投诉、遗失物协助查找等事宜", .require⟩
theorem cases_c545c05869d9_5 : Cases norm_c545c05869d9_5 .aligned .opposed := obligation _ _

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
-/
/- 原文节选　第九条　市人民代表大会常务委员会应当在换届后的六个月内编制地方立法规划，每年第四季度编制下一年度立法计划。 -/
def norm_644c50a64345_9 : Norm := ⟨"市人民代表大会常务委员会", "在换届后的六个月内编制地方立法规划，每年第四季度编制下一年度立法计划", .require⟩
theorem cases_644c50a64345_9 : Cases norm_644c50a64345_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民代表大会常务委员会法制工作机构应当组织协调有关的专门委员会、常务委员会工作机构对立法建议书进行审查，充分调研论证，提出是否列入地方立法规划和年度立法计划的意见，由常务委员会法制工作机构提请常务委员会主任会议决定。 -/
def norm_644c50a64345_12 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "组织协调有关的专门委员会、常务委员会工作机构对立法建议书进行审查，充分调研论证，提出是否列入地方立法规划和年度立法计划的意见，由常务委员会法制工作机构提请常务委员会主任会议决定", .require⟩
theorem cases_644c50a64345_12 : Cases norm_644c50a64345_12 .aligned .opposed := obligation _ _

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
-/
/- 原文节选　第七条　本市各级人民政府应当加强历史文化名城保护的宣传教育，普及保护知识，增强公众保护意识。 -/
def norm_25ca18dd5896_7 : Norm := ⟨"本市各级人民政府", "加强历史文化名城保护的宣传教育，普及保护知识，增强公众保护意识", .require⟩
theorem cases_25ca18dd5896_7 : Cases norm_25ca18dd5896_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立历史文化名城保护名录。 -/
def norm_25ca18dd5896_11 : Norm := ⟨"市人民政府", "建立历史文化名城保护名录", .require⟩
theorem cases_25ca18dd5896_11 : Cases norm_25ca18dd5896_11 .aligned .opposed := obligation _ _

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
-/
/- 原文节选　第八条　任何单位和个人应当爱护城市绿地及绿化设施，并有权对损坏绿地及绿化设施的行为进行劝阻、投诉和举报。 -/
def norm_4dd4e4997210_8 : Norm := ⟨"任何单位和个人", "爱护城市绿地及绿化设施，并有权对损坏绿地及绿化设施的行为进行劝阻、投诉和举报", .require⟩
theorem cases_4dd4e4997210_8 : Cases norm_4dd4e4997210_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市绿化行政主管部门应当主动听取社会公众的意见和建议，改进城市绿化工作，提高绿化质量和水平，推动城市绿化不断适应社会发展和城市居民的需求。 -/
def norm_4dd4e4997210_9 : Norm := ⟨"城市绿化行政主管部门", "主动听取社会公众的意见和建议，改进城市绿化工作，提高绿化质量和水平，推动城市绿化不断适应社会发展和城市居民的需求", .require⟩
theorem cases_4dd4e4997210_9 : Cases norm_4dd4e4997210_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自改变城市绿化规划用地和已建城市绿地性质。 -/
def norm_4dd4e4997210_26 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化规划用地和已建城市绿地性质", .forbid⟩
theorem cases_4dd4e4997210_26 : Cases norm_4dd4e4997210_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_4dd4e4997210_27 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_4dd4e4997210_27 : Cases norm_4dd4e4997210_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自迁移和砍伐树木。 -/
def norm_4dd4e4997210_29 : Norm := ⟨"任何单位和个人", "擅自迁移和砍伐树木", .forbid⟩
theorem cases_4dd4e4997210_29 : Cases norm_4dd4e4997210_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　城市绿化行政主管部门应当会同有关部门加强对城市树木花草病虫害的调查与监测，做好城市植物病虫害以及其他自然灾害防治的监督管理工作。 -/
def norm_4dd4e4997210_34 : Norm := ⟨"城市绿化行政主管部门", "会同有关部门加强对城市树木花草病虫害的调查与监测，做好城市植物病虫害以及其他自然灾害防治的监督管理工作", .require⟩
theorem cases_4dd4e4997210_34 : Cases norm_4dd4e4997210_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市绿化行政主管部门应当组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理。 -/
def norm_4dd4e4997210_35 : Norm := ⟨"城市绿化行政主管部门", "组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理", .require⟩
theorem cases_4dd4e4997210_35 : Cases norm_4dd4e4997210_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市绿化行政主管部门应当加强与审批服务、公安、自然资源与规划、城市管理、城市绿化行政执法等部门的工作协调,建立日常巡查、信息共享、案情通报、案件移送等制度,依法查处城市绿化违法行为。 -/
def norm_4dd4e4997210_37 : Norm := ⟨"城市绿化行政主管部门", "加强与审批服务、公安、自然资源与规划、城市管理、城市绿化行政执法等部门的工作协调,建立日常巡查、信息共享、案情通报、案件移送等制度,依法查处城市绿化违法行为", .require⟩
theorem cases_4dd4e4997210_37 : Cases norm_4dd4e4997210_37 .aligned .opposed := obligation _ _

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
-/
/- 原文节选　第二十二条　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。 -/
def norm_141d49870ee7_22 : Norm := ⟨"各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .require⟩
theorem cases_141d49870ee7_22 : Cases norm_141d49870ee7_22 .aligned .opposed := obligation _ _

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
-/
/- 原文节选　第五条　家庭成员应当尊重、关心和照顾老年人。 -/
def norm_00a3dc253861_5 : Norm := ⟨"家庭成员", "尊重、关心和照顾老年人", .require⟩
theorem cases_00a3dc253861_5 : Cases norm_00a3dc253861_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老服务组织应当按照规定标准提供养老服务，在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉渠道等信息。 -/
def norm_00a3dc253861_33 : Norm := ⟨"养老服务组织", "按照规定标准提供养老服务，在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉渠道等信息", .require⟩
theorem cases_00a3dc253861_33 : Cases norm_00a3dc253861_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老服务组织应当依法履行安全生产主体责任，制定应急预案，定期组织安全培训和应急演练，建立健全消防、应急安全值守、设施设备、食品药品、卫生防疫等管理制度，定期开展安全巡查，及时消除安全隐患。 -/
def norm_00a3dc253861_34 : Norm := ⟨"养老服务组织", "依法履行安全生产主体责任，制定应急预案，定期组织安全培训和应急演练，建立健全消防、应急安全值守、设施设备、食品药品、卫生防疫等管理制度，定期开展安全巡查，及时消除安全隐患", .require⟩
theorem cases_00a3dc253861_34 : Cases norm_00a3dc253861_34 .aligned .opposed := obligation _ _

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
-/
/- 原文节选　第五条　本市快递行业协会应当依法制定和组织实施行业规范，加强行业自律，引导企业守法、诚信、安全经营，维护企业合法权益，促进快递业健康发展。 -/
def norm_3b5399f23622_5 : Norm := ⟨"本市快递行业协会", "依法制定和组织实施行业规范，加强行业自律，引导企业守法、诚信、安全经营，维护企业合法权益，促进快递业健康发展", .require⟩
theorem cases_3b5399f23622_5 : Cases norm_3b5399f23622_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　快递业主管部门应当与商务、交通运输、海关、税务等部门建立快件跨境协作机制，推动国际快件进出境通关一体化，为国际快件通关提供便捷服务。 -/
def norm_3b5399f23622_11 : Norm := ⟨"快递业主管部门", "与商务、交通运输、海关、税务等部门建立快件跨境协作机制，推动国际快件进出境通关一体化，为国际快件通关提供便捷服务", .require⟩
theorem cases_3b5399f23622_11 : Cases norm_3b5399f23622_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　快递业主管部门应当建立和完善以随机抽查为重点的日常监督检查制度。 -/
def norm_3b5399f23622_19 : Norm := ⟨"快递业主管部门", "建立和完善以随机抽查为重点的日常监督检查制度", .require⟩
theorem cases_3b5399f23622_19 : Cases norm_3b5399f23622_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　快递业主管部门应当与商务、市场监督管理、公安、国家安全、海关等部门相互配合，建立健全快递业安全保障机制，加强对快递服务与信息安全、寄递渠道安全的监督管理。 -/
def norm_3b5399f23622_20 : Norm := ⟨"快递业主管部门", "与商务、市场监督管理、公安、国家安全、海关等部门相互配合，建立健全快递业安全保障机制，加强对快递服务与信息安全、寄递渠道安全的监督管理", .require⟩
theorem cases_3b5399f23622_20 : Cases norm_3b5399f23622_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　快递业主管部门应当向社会公布联系方式，接受申诉和举报，及时核实处理，并在规定时限内给予答复。 -/
def norm_3b5399f23622_21 : Norm := ⟨"快递业主管部门", "向社会公布联系方式，接受申诉和举报，及时核实处理，并在规定时限内给予答复", .require⟩
theorem cases_3b5399f23622_21 : Cases norm_3b5399f23622_21 .aligned .opposed := obligation _ _

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
-/
/- 原文节选　第十条　公民应当自觉树立和践行社会主义核心价值观，恪守社会公德、职业道德、家庭美德和个人品德。 -/
def norm_13f2540452ed_10 : Norm := ⟨"公民", "自觉树立和践行社会主义核心价值观，恪守社会公德、职业道德、家庭美德和个人品德", .require⟩
theorem cases_13f2540452ed_10 : Cases norm_13f2540452ed_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当加大对文明促进基础设施建设的投入，完善环境卫生、公共秩序、交通出行、文化体育、公益宣传、无障碍环境等公共服务设施，为单位和个人践行文明行为提供保障。 -/
def norm_13f2540452ed_32 : Norm := ⟨"各级人民政府", "加大对文明促进基础设施建设的投入，完善环境卫生、公共秩序、交通出行、文化体育、公益宣传、无障碍环境等公共服务设施，为单位和个人践行文明行为提供保障", .require⟩
theorem cases_13f2540452ed_32 : Cases norm_13f2540452ed_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共场所经营管理单位应当按照有关规定配备爱心座椅、轮椅、母婴室等便民设施，设置“一米线”等文明引导标识，保持环境整洁卫生，维护良好秩序，开展文明宣传，加强巡查管理，引导、规范文明行为。 -/
def norm_13f2540452ed_33 : Norm := ⟨"公共场所经营管理单位", "按照有关规定配备爱心座椅、轮椅、母婴室等便民设施，设置“一米线”等文明引导标识，保持环境整洁卫生，维护良好秩序，开展文明宣传，加强巡查管理，引导、规范文明行为", .require⟩
theorem cases_13f2540452ed_33 : Cases norm_13f2540452ed_33 .aligned .opposed := obligation _ _

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
-/
/- 原文节选　第十条　文化和旅游部门应当根据文物普查情况，会同自然资源和规划、水利、海洋发展和渔业等部门在埋藏文物丰富的区域依法划定地下文物保护区和水下文物保护区，报本级人民政府公布，并纳入国土空间规划。 -/
def norm_5ff8c5397f83_10 : Norm := ⟨"文化和旅游部门", "根据文物普查情况，会同自然资源和规划、水利、海洋发展和渔业等部门在埋藏文物丰富的区域依法划定地下文物保护区和水下文物保护区，报本级人民政府公布，并纳入国土空间规划", .require⟩
theorem cases_5ff8c5397f83_10 : Cases norm_5ff8c5397f83_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　文物收藏单位应当利用收藏的文物进行研究、展示、教育等活动。 -/
def norm_5ff8c5397f83_26 : Norm := ⟨"文物收藏单位", "利用收藏的文物进行研究、展示、教育等活动", .require⟩
theorem cases_5ff8c5397f83_26 : Cases norm_5ff8c5397f83_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文化和旅游部门应当建立文物违法举报制度，公开举报方式，加强监督检查，依法查处文物违法行为。 -/
def norm_5ff8c5397f83_28 : Norm := ⟨"文化和旅游部门", "建立文物违法举报制度，公开举报方式，加强监督检查，依法查处文物违法行为", .require⟩
theorem cases_5ff8c5397f83_28 : Cases norm_5ff8c5397f83_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　文化和旅游部门应当将不可移动文物名单和有关信息告知同级发展改革、自然资源和规划、住房城乡建设、城市管理、交通运输、水利和审批服务等部门。 -/
def norm_5ff8c5397f83_30 : Norm := ⟨"文化和旅游部门", "将不可移动文物名单和有关信息告知同级发展改革、自然资源和规划、住房城乡建设、城市管理、交通运输、水利和审批服务等部门", .require⟩
theorem cases_5ff8c5397f83_30 : Cases norm_5ff8c5397f83_30 .aligned .opposed := obligation _ _

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
-/
/- 原文节选　第七条　各级人民政府应当加强海洋生态保护法律、法规的宣传教育，提升全社会水生生物资源养护和水域生态环境保护意识。 -/
def norm_ffb29b320ede_7 : Norm := ⟨"各级人民政府", "加强海洋生态保护法律、法规的宣传教育，提升全社会水生生物资源养护和水域生态环境保护意识", .require⟩
theorem cases_ffb29b320ede_7 : Cases norm_ffb29b320ede_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府海洋发展和渔业行政主管部门应当建立海洋牧场信息库，实行海洋牧场管理信息公开制度。 -/
def norm_ffb29b320ede_24 : Norm := ⟨"市人民政府海洋发展和渔业行政主管部门", "建立海洋牧场信息库，实行海洋牧场管理信息公开制度", .require⟩
theorem cases_ffb29b320ede_24 : Cases norm_ffb29b320ede_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　沿海县级人民政府应当落实海洋牧场安全生产属地管理责任，相关行政主管部门按照职责加强对海洋牧场平台运营安全的日常监督管理，定期登临平台实施现场检查。 -/
def norm_ffb29b320ede_25 : Norm := ⟨"沿海县级人民政府", "落实海洋牧场安全生产属地管理责任，相关行政主管部门按照职责加强对海洋牧场平台运营安全的日常监督管理，定期登临平台实施现场检查", .require⟩
theorem cases_ffb29b320ede_25 : Cases norm_ffb29b320ede_25 .aligned .opposed := obligation _ _

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
-/
/- 原文节选　第十八条　建设单位应当在建设项目竣工验收后三个月内，向城市建设档案管理机构移交符合规定的建设项目档案。 -/
def norm_4d56495935c9_18 : Norm := ⟨"建设单位", "在建设项目竣工验收后三个月内，向城市建设档案管理机构移交符合规定的建设项目档案", .require⟩
theorem cases_4d56495935c9_18 : Cases norm_4d56495935c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施和监测设施。 -/
def norm_4d56495935c9_22 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施和监测设施", .forbid⟩
theorem cases_4d56495935c9_22 : Cases norm_4d56495935c9_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　市人民政府应当建立海绵城市建设工作通报制度，定期通报海绵城市建设工作情况。 -/
def norm_4d56495935c9_23 : Norm := ⟨"市人民政府", "建立海绵城市建设工作通报制度，定期通报海绵城市建设工作情况", .require⟩
theorem cases_4d56495935c9_23 : Cases norm_4d56495935c9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府住房城乡建设主管部门应当建设海绵城市信息管理系统，接入市信息资源共享平台，实现海绵城市监测数据的融合应用，提升海绵城市建设信息化水平。 -/
def norm_4d56495935c9_25 : Norm := ⟨"市人民政府住房城乡建设主管部门", "建设海绵城市信息管理系统，接入市信息资源共享平台，实现海绵城市监测数据的融合应用，提升海绵城市建设信息化水平", .require⟩
theorem cases_4d56495935c9_25 : Cases norm_4d56495935c9_25 .aligned .opposed := obligation _ _

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
-/
/- 原文节选　第九条　燃气经营者应当按照规定建立并使用与燃气管理部门监管平台相适应的信息化管理系统，汇集服务情况、检查记录等数据并及时上传。 -/
def norm_bfa8c2f07ff7_9 : Norm := ⟨"燃气经营者", "按照规定建立并使用与燃气管理部门监管平台相适应的信息化管理系统，汇集服务情况、检查记录等数据并及时上传", .require⟩
theorem cases_bfa8c2f07ff7_9 : Cases norm_bfa8c2f07ff7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　燃气经营者应当对燃气用户进行安全用气指导，发放安全用气宣传材料，并每年为城镇居民用户开展不少于一次入户安全检查，为农村居民用户开展不少于二次入户安全检查。 -/
def norm_bfa8c2f07ff7_10 : Norm := ⟨"燃气经营者", "对燃气用户进行安全用气指导，发放安全用气宣传材料，并每年为城镇居民用户开展不少于一次入户安全检查，为农村居民用户开展不少于二次入户安全检查", .require⟩
theorem cases_bfa8c2f07ff7_10 : Cases norm_bfa8c2f07ff7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　瓶装燃气经营者应当建立瓶装燃气配送制度，根据用户预约，及时安排配送人员，将瓶装燃气配送到用户约定使用场所。 -/
def norm_bfa8c2f07ff7_11 : Norm := ⟨"瓶装燃气经营者", "建立瓶装燃气配送制度，根据用户预约，及时安排配送人员，将瓶装燃气配送到用户约定使用场所", .require⟩
theorem cases_bfa8c2f07ff7_11 : Cases norm_bfa8c2f07ff7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　瓶装燃气经营者应当制定配送服务管理制度，建立线上线下相结合的服务体系，配备与经营规模相适应的配送人员、车辆，并公开配送服务规范、服务平台、服务电话、收费项目等信息。 -/
def norm_bfa8c2f07ff7_12 : Norm := ⟨"瓶装燃气经营者", "制定配送服务管理制度，建立线上线下相结合的服务体系，配备与经营规模相适应的配送人员、车辆，并公开配送服务规范、服务平台、服务电话、收费项目等信息", .require⟩
theorem cases_bfa8c2f07ff7_12 : Cases norm_bfa8c2f07ff7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　瓶装燃气经营者不得向地下室、半地下室、密闭空间等不具备安全用气条件的场所供应瓶装燃气。 -/
def norm_bfa8c2f07ff7_13 : Norm := ⟨"瓶装燃气经营者", "向地下室、半地下室、密闭空间等不具备安全用气条件的场所供应瓶装燃气", .forbid⟩
theorem cases_bfa8c2f07ff7_13 : Cases norm_bfa8c2f07ff7_13 .opposed .aligned := prohibition _ _

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
-/
/- 原文节选　第十一条　物业行业协会应当加强行业自律，依法制定和组织实施自律性规范，提高从业人员整体素质和技能水平，调解行业纠纷，维护会员合法权益，推动行业健康有序发展。 -/
def norm_979647aa11db_11 : Norm := ⟨"物业行业协会", "加强行业自律，依法制定和组织实施自律性规范，提高从业人员整体素质和技能水平，调解行业纠纷，维护会员合法权益，推动行业健康有序发展", .require⟩
theorem cases_979647aa11db_11 : Cases norm_979647aa11db_11 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　业主应当根据物业服务合同约定及时足额支付物业费。 -/
def norm_979647aa11db_55 : Norm := ⟨"业主", "根据物业服务合同约定及时足额支付物业费", .require⟩
theorem cases_979647aa11db_55 : Cases norm_979647aa11db_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　购买商品房的业主应当在办理商品房交付手续前，一次性足额交存首期专项维修资金。 -/
def norm_979647aa11db_64 : Norm := ⟨"购买商品房的业主", "在办理商品房交付手续前，一次性足额交存首期专项维修资金", .require⟩
theorem cases_979647aa11db_64 : Cases norm_979647aa11db_64 .aligned .opposed := obligation _ _

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
-/
/- 原文节选　第七条　电梯行业协会等有关社会组织应当建立行业自律机制，推进行业诚信体系建设，协助做好电梯安全工作。 -/
def norm_fc4a37c559f5_7 : Norm := ⟨"电梯行业协会等有关社会组织", "建立行业自律机制，推进行业诚信体系建设，协助做好电梯安全工作", .require⟩
theorem cases_fc4a37c559f5_7 : Cases norm_fc4a37c559f5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当委托具有相应资质的单位对电梯安装、运行所涉及的建筑结构进行设计。 -/
def norm_fc4a37c559f5_9 : Norm := ⟨"建设单位", "委托具有相应资质的单位对电梯安装、运行所涉及的建筑结构进行设计", .require⟩
theorem cases_fc4a37c559f5_9 : Cases norm_fc4a37c559f5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　电梯制造单位应当保证电梯的质量、安全性能和能效指标符合法律法规、安全技术规范和相关标准要求，依法向电梯使用单位提供相关技术资料，保证电梯零部件的供应，并提供必需的技能培训以及其他技术指导和服务。 -/
def norm_fc4a37c559f5_10 : Norm := ⟨"电梯制造单位", "保证电梯的质量、安全性能和能效指标符合法律法规、安全技术规范和相关标准要求，依法向电梯使用单位提供相关技术资料，保证电梯零部件的供应，并提供必需的技能培训以及其他技术指导和服务", .require⟩
theorem cases_fc4a37c559f5_10 : Cases norm_fc4a37c559f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　电梯经营单位应当销售符合法律法规、安全技术规范以及相关标准要求的电梯，并建立销售记录制度。 -/
def norm_fc4a37c559f5_15 : Norm := ⟨"电梯经营单位", "销售符合法律法规、安全技术规范以及相关标准要求的电梯，并建立销售记录制度", .require⟩
theorem cases_fc4a37c559f5_15 : Cases norm_fc4a37c559f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电梯使用单位应当保持电梯通道畅通。 -/
def norm_fc4a37c559f5_18 : Norm := ⟨"电梯使用单位", "保持电梯通道畅通", .require⟩
theorem cases_fc4a37c559f5_18 : Cases norm_fc4a37c559f5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　电梯使用单位应当依法办理电梯使用登记。 -/
def norm_fc4a37c559f5_20 : Norm := ⟨"电梯使用单位", "依法办理电梯使用登记", .require⟩
theorem cases_fc4a37c559f5_20 : Cases norm_fc4a37c559f5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　电梯维护保养单位不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。 -/
def norm_fc4a37c559f5_25 : Norm := ⟨"电梯维护保养单位", "将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包", .forbid⟩
theorem cases_fc4a37c559f5_25 : Cases norm_fc4a37c559f5_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　特种设备安全监督管理部门应当制定年度监督检查计划，按照规定对电梯生产、经营、使用、维护保养单位和检验检测机构实施监督检查。 -/
def norm_fc4a37c559f5_38 : Norm := ⟨"特种设备安全监督管理部门", "制定年度监督检查计划，按照规定对电梯生产、经营、使用、维护保养单位和检验检测机构实施监督检查", .require⟩
theorem cases_fc4a37c559f5_38 : Cases norm_fc4a37c559f5_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　特种设备安全监督管理部门应当建立电梯信息动态监督管理系统，实现电梯安全管理信息化、网络化。 -/
def norm_fc4a37c559f5_40 : Norm := ⟨"特种设备安全监督管理部门", "建立电梯信息动态监督管理系统，实现电梯安全管理信息化、网络化", .require⟩
theorem cases_fc4a37c559f5_40 : Cases norm_fc4a37c559f5_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　特种设备安全监督管理部门应当公开投诉举报电话、通信地址、电子邮箱等，受理电梯生产、经营、使用、维护保养、检验检测等违法行为的投诉举报，及时处理并反馈。 -/
def norm_fc4a37c559f5_41 : Norm := ⟨"特种设备安全监督管理部门", "公开投诉举报电话、通信地址、电子邮箱等，受理电梯生产、经营、使用、维护保养、检验检测等违法行为的投诉举报，及时处理并反馈", .require⟩
theorem cases_fc4a37c559f5_41 : Cases norm_fc4a37c559f5_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　住房城乡建设部门应当监督设计单位按照相关标准进行电梯选型、配置，加强对在建项目电梯安装施工现场的安全生产监督，对电梯安装、运行所涉及的建筑工程质量实施监督，监督物业服务企业依法履行电梯日常安全运行管理义务。 -/
def norm_fc4a37c559f5_42 : Norm := ⟨"住房城乡建设部门", "监督设计单位按照相关标准进行电梯选型、配置，加强对在建项目电梯安装施工现场的安全生产监督，对电梯安装、运行所涉及的建筑工程质量实施监督，监督物业服务企业依法履行电梯日常安全运行管理义务", .require⟩
theorem cases_fc4a37c559f5_42 : Cases norm_fc4a37c559f5_42 .aligned .opposed := obligation _ _

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
-/
/- 原文节选　第十五条　定点经营单位应当建立电子采购台账，如实记录剧毒、高毒农药的名称、有关许可证明文件编号、规格、数量、生产企业和供货人名称及其联系方式、进货日期等内容，即时上传县（市、区）农业农村主管部门。 -/
def norm_0f345feee653_15 : Norm := ⟨"定点经营单位", "建立电子采购台账，如实记录剧毒、高毒农药的名称、有关许可证明文件编号、规格、数量、生产企业和供货人名称及其联系方式、进货日期等内容，即时上传县（市、区）农业农村主管部门", .require⟩
theorem cases_0f345feee653_15 : Cases norm_0f345feee653_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　定点经营单位应当为剧毒、高毒农药使用者提供统一防治服务或者派专业人员现场监督指导用药。 -/
def norm_0f345feee653_19 : Norm := ⟨"定点经营单位", "为剧毒、高毒农药使用者提供统一防治服务或者派专业人员现场监督指导用药", .require⟩
theorem cases_0f345feee653_19 : Cases norm_0f345feee653_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　定点经营单位应当将使用后的剧毒、高毒农药容器、包装物回收。 -/
def norm_0f345feee653_22 : Norm := ⟨"定点经营单位", "将使用后的剧毒、高毒农药容器、包装物回收", .require⟩
theorem cases_0f345feee653_22 : Cases norm_0f345feee653_22 .aligned .opposed := obligation _ _

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
-/
/- 原文节选　第二十二条　各级人民政府应当加强不可移动红色文化资源周边区域的生态环境保护，防止地质灾害、水土流失、环境污染等对不可移动红色文化资源生态环境和历史风貌造成破坏。 -/
def norm_0aed0c475d80_22 : Norm := ⟨"各级人民政府", "加强不可移动红色文化资源周边区域的生态环境保护，防止地质灾害、水土流失、环境污染等对不可移动红色文化资源生态环境和历史风貌造成破坏", .require⟩
theorem cases_0aed0c475d80_22 : Cases norm_0aed0c475d80_22 .aligned .opposed := obligation _ _

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
-/
/- 原文节选　第十一条　道路运输企业应当定期向所在地公安机关交通管理部门报送重点车辆驾驶人信息，督促驾驶人及时处理道路交通安全违法行为和交通事故。 -/
def norm_3b38080ff161_11 : Norm := ⟨"道路运输企业", "定期向所在地公安机关交通管理部门报送重点车辆驾驶人信息，督促驾驶人及时处理道路交通安全违法行为和交通事故", .require⟩
theorem cases_3b38080ff161_11 : Cases norm_3b38080ff161_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关交通管理部门应当定期向农业农村部门通报拖拉机驾驶人的道路交通安全违法行为处罚信息。 -/
def norm_3b38080ff161_15 : Norm := ⟨"公安机关交通管理部门", "定期向农业农村部门通报拖拉机驾驶人的道路交通安全违法行为处罚信息", .require⟩
theorem cases_3b38080ff161_15 : Cases norm_3b38080ff161_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供电企业应当保障道路交通设施供电。 -/
def norm_3b38080ff161_20 : Norm := ⟨"供电企业", "保障道路交通设施供电", .require⟩
theorem cases_3b38080ff161_20 : Cases norm_3b38080ff161_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　道路管理部门应当定期排查道路安全隐患，发现隐患及时整改。 -/
def norm_3b38080ff161_34 : Norm := ⟨"道路管理部门", "定期排查道路安全隐患，发现隐患及时整改", .require⟩
theorem cases_3b38080ff161_34 : Cases norm_3b38080ff161_34 .aligned .opposed := obligation _ _

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
-/
/- 原文节选　第五条　各级人民政府应当组织开展防汛抗旱知识宣传和培训。 -/
def norm_a186eceadbeb_5 : Norm := ⟨"各级人民政府", "组织开展防汛抗旱知识宣传和培训", .require⟩
theorem cases_a186eceadbeb_5 : Cases norm_a186eceadbeb_5 .aligned .opposed := obligation _ _

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
-/
/- 原文节选　第七条　潍坊市人民政府和青州市人民政府应当对在青州古城保护工作中做出突出贡献的单位和个人给予通报表扬或者表彰、奖励。 -/
def norm_b4d17d614b45_7 : Norm := ⟨"潍坊市人民政府和青州市人民政府", "对在青州古城保护工作中做出突出贡献的单位和个人给予通报表扬或者表彰、奖励", .require⟩
theorem cases_b4d17d614b45_7 : Cases norm_b4d17d614b45_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　青州市人民政府应当根据城市总体规划和土地利用总体规划，组织编制和修订青州历史文化名城保护规划、历史文化街区保护规划。 -/
def norm_b4d17d614b45_8 : Norm := ⟨"青州市人民政府", "根据城市总体规划和土地利用总体规划，组织编制和修订青州历史文化名城保护规划、历史文化街区保护规划", .require⟩
theorem cases_b4d17d614b45_8 : Cases norm_b4d17d614b45_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　青州古城保护管理机构应当加强青州古城无形资产的保护和利用。 -/
def norm_b4d17d614b45_31 : Norm := ⟨"青州古城保护管理机构", "加强青州古城无形资产的保护和利用", .require⟩
theorem cases_b4d17d614b45_31 : Cases norm_b4d17d614b45_31 .aligned .opposed := obligation _ _

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
-/
/- 原文节选　第四条　风筝行业协会应当建立健全行业规范，加强行业自律和诚信建设，依法依规为会员提供服务，反映行业诉求，维护会员合法权益。 -/
def norm_167b85096c28_4 : Norm := ⟨"风筝行业协会", "建立健全行业规范，加强行业自律和诚信建设，依法依规为会员提供服务，反映行业诉求，维护会员合法权益", .require⟩
theorem cases_167b85096c28_4 : Cases norm_167b85096c28_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当支持国际风筝联合会总部建设，推动建设世界风筝公园，促进国际文化交流与合作，巩固提升潍坊世界风筝文化交流中心地位。 -/
def norm_167b85096c28_18 : Norm := ⟨"市人民政府", "支持国际风筝联合会总部建设，推动建设世界风筝公园，促进国际文化交流与合作，巩固提升潍坊世界风筝文化交流中心地位", .require⟩
theorem cases_167b85096c28_18 : Cases norm_167b85096c28_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
