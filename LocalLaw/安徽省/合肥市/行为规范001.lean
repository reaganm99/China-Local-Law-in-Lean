import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
-/
/- 原文节选　第三十三条　市人民代表大会常务委员会法制工作委员会应当会同有关工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。 -/
def norm_85032ca7f8cb_33 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "会同有关工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程", .require⟩
theorem cases_85032ca7f8cb_33 : Cases norm_85032ca7f8cb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民代表大会常务委员会应当编制立法规划和年度立法计划，并以书面形式报省人民代表大会常务委员会。 -/
def norm_85032ca7f8cb_36 : Norm := ⟨"市人民代表大会常务委员会", "编制立法规划和年度立法计划，并以书面形式报省人民代表大会常务委员会", .require⟩
theorem cases_85032ca7f8cb_36 : Cases norm_85032ca7f8cb_36 .aligned .opposed := obligation _ _

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
-/
/- 原文节选　第六条　市规划部门应当按照学校布局规划，预留学校建设用地。 -/
def norm_86919fe9a9e0_6 : Norm := ⟨"市规划部门", "按照学校布局规划，预留学校建设用地", .require⟩
theorem cases_86919fe9a9e0_6 : Cases norm_86919fe9a9e0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市教育行政主管部门应当会同发展改革、规划、建设、国土资源、财政部门和区人民政府编制确定年度学校建设计划，报市人民政府批准后实施，并实行年度督查制度。 -/
def norm_86919fe9a9e0_13 : Norm := ⟨"市教育行政主管部门", "会同发展改革、规划、建设、国土资源、财政部门和区人民政府编制确定年度学校建设计划，报市人民政府批准后实施，并实行年度督查制度", .require⟩
theorem cases_86919fe9a9e0_13 : Cases norm_86919fe9a9e0_13 .aligned .opposed := obligation _ _

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
-/
/- 原文节选　第五条　各级人民政府应当开展控制学生非正常辍学工作的监督检查。 -/
def norm_0ae5cfdd4786_5 : Norm := ⟨"各级人民政府", "开展控制学生非正常辍学工作的监督检查", .require⟩
theorem cases_0ae5cfdd4786_5 : Cases norm_0ae5cfdd4786_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加大对义务教育阶段的经费投入，改善办学条件。 -/
def norm_0ae5cfdd4786_6 : Norm := ⟨"各级人民政府", "加大对义务教育阶段的经费投入，改善办学条件", .require⟩
theorem cases_0ae5cfdd4786_6 : Cases norm_0ae5cfdd4786_6 .aligned .opposed := obligation _ _

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
-/
/- 原文节选　第二十二条　各级社会治安综合治理机构和各级政法机关必须加强自身队伍建设和基层基础工作，强化廉政和服务意识，严格履行法定职责。 -/
def norm_4938627d94e0_22 : Norm := ⟨"各级社会治安综合治理机构和各级政法机关", "加强自身队伍建设和基层基础工作，强化廉政和服务意识，严格履行法定职责", .require⟩
theorem cases_4938627d94e0_22 : Cases norm_4938627d94e0_22 .aligned .opposed := obligation _ _

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
-/
/- 原文节选　第十条　市人民政府应当规划建设大科学装置集中区，支持全超导托卡马克、同步辐射光源、稳态强磁场等大科学装置性能升级，推动聚变堆主机关键系统综合研究设施等大科学装置建设，推动重大科技基础设施集群化、协同化发展。 -/
def norm_9f4cb42d018c_10 : Norm := ⟨"市人民政府", "规划建设大科学装置集中区，支持全超导托卡马克、同步辐射光源、稳态强磁场等大科学装置性能升级，推动聚变堆主机关键系统综合研究设施等大科学装置建设，推动重大科技基础设施集群化、协同化发展", .require⟩
theorem cases_9f4cb42d018c_10 : Cases norm_9f4cb42d018c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当推动合肥综合性国家科学中心能源研究院、人工智能研究院、大健康研究院、未来技术研究院、环境研究院等各类前沿交叉研究平台建设。 -/
def norm_9f4cb42d018c_11 : Norm := ⟨"市人民政府", "推动合肥综合性国家科学中心能源研究院、人工智能研究院、大健康研究院、未来技术研究院、环境研究院等各类前沿交叉研究平台建设", .require⟩
theorem cases_9f4cb42d018c_11 : Cases norm_9f4cb42d018c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当支持高等院校、科研院所、企业和个人投资建设各类概念验证中心，为实验阶段的科技成果提供技术概念验证、商业化开发等服务，支持建设综合性和专业性中试基地，为科技成果转化提供投产前试验或者试生产服务，支持高等院校与企业合作建立中试平台。 -/
def norm_9f4cb42d018c_16 : Norm := ⟨"市人民政府", "支持高等院校、科研院所、企业和个人投资建设各类概念验证中心，为实验阶段的科技成果提供技术概念验证、商业化开发等服务，支持建设综合性和专业性中试基地，为科技成果转化提供投产前试验或者试生产服务，支持高等院校与企业合作建立中试平台", .require⟩
theorem cases_9f4cb42d018c_16 : Cases norm_9f4cb42d018c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当加快布局量子信息、生物制造、先进核能、下一代人工智能、分布式能源、类脑科学、质子医疗装备、新一代半导体、精准医疗、超导技术等未来产业，加快应用基础研究、技术开发、市场应用、产业链构建协同推进。 -/
def norm_9f4cb42d018c_27 : Norm := ⟨"市人民政府", "加快布局量子信息、生物制造、先进核能、下一代人工智能、分布式能源、类脑科学、质子医疗装备、新一代半导体、精准医疗、超导技术等未来产业，加快应用基础研究、技术开发、市场应用、产业链构建协同推进", .require⟩
theorem cases_9f4cb42d018c_27 : Cases norm_9f4cb42d018c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当制定人才引进制度，编制重点单位人才需求目录，建立市场化的人才发现和引进机制。 -/
def norm_9f4cb42d018c_29 : Norm := ⟨"市人民政府", "制定人才引进制度，编制重点单位人才需求目录，建立市场化的人才发现和引进机制", .require⟩
theorem cases_9f4cb42d018c_29 : Cases norm_9f4cb42d018c_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府司法行政部门应当会同有关部门建立公共法律服务平台，为高等院校、科研院所、企业以及科技人员的科技创新活动提供公共法律服务。 -/
def norm_9f4cb42d018c_46 : Norm := ⟨"市人民政府司法行政部门", "会同有关部门建立公共法律服务平台，为高等院校、科研院所、企业以及科技人员的科技创新活动提供公共法律服务", .require⟩
theorem cases_9f4cb42d018c_46 : Cases norm_9f4cb42d018c_46 .aligned .opposed := obligation _ _

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
-/
/- 原文节选　第四条　市人民政府应当建立饮用水水源生态保护补偿机制，扩大补偿范围。 -/
def norm_a377b3df02c0_4 : Norm := ⟨"市人民政府", "建立饮用水水源生态保护补偿机制，扩大补偿范围", .require⟩
theorem cases_a377b3df02c0_4 : Cases norm_a377b3df02c0_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市生态环境主管部门应当会同有关部门，组织编制饮用水水源环境保护规划，报市人民政府批准后实施。 -/
def norm_a377b3df02c0_8 : Norm := ⟨"市生态环境主管部门", "会同有关部门，组织编制饮用水水源环境保护规划，报市人民政府批准后实施", .require⟩
theorem cases_a377b3df02c0_8 : Cases norm_a377b3df02c0_8 .aligned .opposed := obligation _ _

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
-/
/- 原文节选　第五条　市人民政府应当加强对三河历史文化名镇保护工作的领导。 -/
def norm_bc246a44de47_5 : Norm := ⟨"市人民政府", "加强对三河历史文化名镇保护工作的领导", .require⟩
theorem cases_bc246a44de47_5 : Cases norm_bc246a44de47_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　三河镇人民政府应当组织对三河历史文化名镇的文物古迹、古树名木、历史建筑等进行普查，建立档案，协助有关部门做好确认公布工作。 -/
def norm_bc246a44de47_8 : Norm := ⟨"三河镇人民政府", "组织对三河历史文化名镇的文物古迹、古树名木、历史建筑等进行普查，建立档案，协助有关部门做好确认公布工作", .require⟩
theorem cases_bc246a44de47_8 : Cases norm_bc246a44de47_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　三河镇人民政府应当会同有关部门进行非物质文化遗产的普查，对具有重要历史、文化、科学价值的项目，按照规定程序申请列入非物质文化遗产名录。 -/
def norm_bc246a44de47_20 : Norm := ⟨"三河镇人民政府", "会同有关部门进行非物质文化遗产的普查，对具有重要历史、文化、科学价值的项目，按照规定程序申请列入非物质文化遗产名录", .require⟩
theorem cases_bc246a44de47_20 : Cases norm_bc246a44de47_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　三河镇人民政府应当科学合理地开发利用非物质文化遗产资源，促进非物质文化遗产运用于文化、旅游等有关产业发展。 -/
def norm_bc246a44de47_23 : Norm := ⟨"三河镇人民政府", "科学合理地开发利用非物质文化遗产资源，促进非物质文化遗产运用于文化、旅游等有关产业发展", .require⟩
theorem cases_bc246a44de47_23 : Cases norm_bc246a44de47_23 .aligned .opposed := obligation _ _

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
-/
/- 原文节选　第六条　学校应当依法履行对学生进行安全教育、管理和保护的职责。 -/
def norm_44043b58d5e1_6 : Norm := ⟨"学校", "依法履行对学生进行安全教育、管理和保护的职责", .require⟩
theorem cases_44043b58d5e1_6 : Cases norm_44043b58d5e1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　学校举办者和学校应当提供符合国家和省规定的安全、卫生标准的校舍、场地以及其他教育教学和生活设施设备。 -/
def norm_44043b58d5e1_11 : Norm := ⟨"学校举办者和学校", "提供符合国家和省规定的安全、卫生标准的校舍、场地以及其他教育教学和生活设施设备", .require⟩
theorem cases_44043b58d5e1_11 : Cases norm_44043b58d5e1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　学校应当建立校内安全工作领导组织，设立保卫机构，配备专（兼）职安全保卫人员，明确其安全保卫职责，并保证必要的经费。 -/
def norm_44043b58d5e1_12 : Norm := ⟨"学校", "建立校内安全工作领导组织，设立保卫机构，配备专（兼）职安全保卫人员，明确其安全保卫职责，并保证必要的经费", .require⟩
theorem cases_44043b58d5e1_12 : Cases norm_44043b58d5e1_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　学校应当为学生投保校方责任保险，政府举办的学校保险费用从学校公用经费中支出，社会力量举办的学校保险费用由学校举办者或者学校承担。 -/
def norm_44043b58d5e1_31 : Norm := ⟨"学校", "为学生投保校方责任保险，政府举办的学校保险费用从学校公用经费中支出，社会力量举办的学校保险费用由学校举办者或者学校承担", .require⟩
theorem cases_44043b58d5e1_31 : Cases norm_44043b58d5e1_31 .aligned .opposed := obligation _ _

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
-/
/- 原文节选　第三十六条　市人民政府应当建立统一的诉求处理网络平台，受理投资人或者企业对损害其合法权益或者投资环境行为的投诉或者举报。 -/
def norm_ff2f8f34ec24_36 : Norm := ⟨"市人民政府", "建立统一的诉求处理网络平台，受理投资人或者企业对损害其合法权益或者投资环境行为的投诉或者举报", .require⟩
theorem cases_ff2f8f34ec24_36 : Cases norm_ff2f8f34ec24_36 .aligned .opposed := obligation _ _

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
-/
/- 原文节选　第二十一条　数据资源部门应当组织有关部门编制政务数据资源目录，建立全市统一的数据资源共享平台，实行各部门、各层级、各业务系统以及供水、供电、供气等单位数据信息共享和应用。 -/
def norm_b99e924cb398_21 : Norm := ⟨"数据资源部门", "组织有关部门编制政务数据资源目录，建立全市统一的数据资源共享平台，实行各部门、各层级、各业务系统以及供水、供电、供气等单位数据信息共享和应用", .require⟩
theorem cases_b99e924cb398_21 : Cases norm_b99e924cb398_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　税务部门应当按照国家规定精简办税材料和流程，公开办理时限，缩减办税时间，扩大使用电子发票的范围，逐步实行全程网上办税。 -/
def norm_b99e924cb398_23 : Norm := ⟨"税务部门", "按照国家规定精简办税材料和流程，公开办理时限，缩减办税时间，扩大使用电子发票的范围，逐步实行全程网上办税", .require⟩
theorem cases_b99e924cb398_23 : Cases norm_b99e924cb398_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　不动产登记部门应当建立统一的不动产登记平台，会同有关部门优化不动产登记流程，减少办理环节，缩短办理时限。 -/
def norm_b99e924cb398_24 : Norm := ⟨"不动产登记部门", "建立统一的不动产登记平台，会同有关部门优化不动产登记流程，减少办理环节，缩短办理时限", .require⟩
theorem cases_b99e924cb398_24 : Cases norm_b99e924cb398_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　人力资源和社会保障部门应当建立公共就业服务体系平台，实行机构监督管理、劳动者求职、企业用工等服务一网办理，为市场主体提供用工指导、政策咨询等服务。 -/
def norm_b99e924cb398_35 : Norm := ⟨"人力资源和社会保障部门", "建立公共就业服务体系平台，实行机构监督管理、劳动者求职、企业用工等服务一网办理，为市场主体提供用工指导、政策咨询等服务", .require⟩
theorem cases_b99e924cb398_35 : Cases norm_b99e924cb398_35 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民政府应当规划、建设创新法律服务区，打造区域性法律服务中心，提供高端法律服务。 -/
def norm_b99e924cb398_54 : Norm := ⟨"市人民政府", "规划、建设创新法律服务区，打造区域性法律服务中心，提供高端法律服务", .require⟩
theorem cases_b99e924cb398_54 : Cases norm_b99e924cb398_54 .aligned .opposed := obligation _ _

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
-/
/- 原文节选　第十八条　市物业管理主管部门应当建设市物业管理信息平台，实现投诉、表决、征求意见等功能。 -/
def norm_acefd529c497_18 : Norm := ⟨"市物业管理主管部门", "建设市物业管理信息平台，实现投诉、表决、征求意见等功能", .require⟩
theorem cases_acefd529c497_18 : Cases norm_acefd529c497_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　物业服务企业应当按照法律、法规规定和物业服务合同约定提供物业服务，做好住宅小区内绿化养护、环境卫生、秩序维护等综合服务工作。 -/
def norm_acefd529c497_25 : Norm := ⟨"物业服务企业", "按照法律、法规规定和物业服务合同约定提供物业服务，做好住宅小区内绿化养护、环境卫生、秩序维护等综合服务工作", .require⟩
theorem cases_acefd529c497_25 : Cases norm_acefd529c497_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市物业管理主管部门应当制定业主大会选聘物业服务企业办法。 -/
def norm_acefd529c497_43 : Norm := ⟨"市物业管理主管部门", "制定业主大会选聘物业服务企业办法", .require⟩
theorem cases_acefd529c497_43 : Cases norm_acefd529c497_43 .aligned .opposed := obligation _ _

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
-/
/- 原文节选　第十条　市人民政府应当按照国家规定建设单项或者综合类体育场馆。 -/
def norm_f42f52b7c44c_10 : Norm := ⟨"市人民政府", "按照国家规定建设单项或者综合类体育场馆", .require⟩
theorem cases_f42f52b7c44c_10 : Cases norm_f42f52b7c44c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（市）区人民政府及其有关部门应当结合林业生产用地、山地、河道湖泊堤岸、滩涂湿地等资源，建设森林步道、登山步道、健身步道、骑行道等。 -/
def norm_f42f52b7c44c_12 : Norm := ⟨"县（市）区人民政府及其有关部门", "结合林业生产用地、山地、河道湖泊堤岸、滩涂湿地等资源，建设森林步道、登山步道、健身步道、骑行道等", .require⟩
theorem cases_f42f52b7c44c_12 : Cases norm_f42f52b7c44c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　新建学校应当按照规定配置符合开放条件的体育场地设施，定期进行检查、维护，适时予以更新。 -/
def norm_f42f52b7c44c_15 : Norm := ⟨"新建学校", "按照规定配置符合开放条件的体育场地设施，定期进行检查、维护，适时予以更新", .require⟩
theorem cases_f42f52b7c44c_15 : Cases norm_f42f52b7c44c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市体育行政主管部门应当建立全民健身公共服务信息平台，公布全民健身场地设施名录，为公众提供预订、查询、报名等服务。 -/
def norm_f42f52b7c44c_22 : Norm := ⟨"市体育行政主管部门", "建立全民健身公共服务信息平台，公布全民健身场地设施名录，为公众提供预订、查询、报名等服务", .require⟩
theorem cases_f42f52b7c44c_22 : Cases norm_f42f52b7c44c_22 .aligned .opposed := obligation _ _

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
-/
/- 原文节选　第四条　市人民政府应当加强对公共资源交易工作的领导，制定公共资源交易目录，制定统一的交易制度和规则，建立统一规范的公共资源交易平台和电子交易、服务系统，推进各类公共资源交易纳入统一平台。 -/
def norm_8d9ba4f5e1fb_4 : Norm := ⟨"市人民政府", "加强对公共资源交易工作的领导，制定公共资源交易目录，制定统一的交易制度和规则，建立统一规范的公共资源交易平台和电子交易、服务系统，推进各类公共资源交易纳入统一平台", .require⟩
theorem cases_8d9ba4f5e1fb_4 : Cases norm_8d9ba4f5e1fb_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当设立公共资源交易中心。 -/
def norm_8d9ba4f5e1fb_8 : Norm := ⟨"市人民政府", "设立公共资源交易中心", .require⟩
theorem cases_8d9ba4f5e1fb_8 : Cases norm_8d9ba4f5e1fb_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公共资源交易项目单位应当在公共资源交易合同签订后，依法向公共资源交易行政主管部门提交书面报告,或者向有关部门备案。 -/
def norm_8d9ba4f5e1fb_26 : Norm := ⟨"公共资源交易项目单位", "在公共资源交易合同签订后，依法向公共资源交易行政主管部门提交书面报告,或者向有关部门备案", .require⟩
theorem cases_8d9ba4f5e1fb_26 : Cases norm_8d9ba4f5e1fb_26 .aligned .opposed := obligation _ _

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
-/
/- 原文节选　第四条　市人民政府应当加强对公园建设的组织领导，建立市、县（市）区联动、部门协作配合的工作机制。 -/
def norm_d615cb1ded8d_4 : Norm := ⟨"市人民政府", "加强对公园建设的组织领导，建立市、县（市）区联动、部门协作配合的工作机制", .require⟩
theorem cases_d615cb1ded8d_4 : Cases norm_d615cb1ded8d_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公园主管部门应当会同有关部门，加强对新建、改建、扩建公园项目从招标投标到竣工验收全过程的监督管理。 -/
def norm_d615cb1ded8d_20 : Norm := ⟨"公园主管部门", "会同有关部门，加强对新建、改建、扩建公园项目从招标投标到竣工验收全过程的监督管理", .require⟩
theorem cases_d615cb1ded8d_20 : Cases norm_d615cb1ded8d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得以改造、搬迁等名义将公园迁移到偏远位置。 -/
def norm_d615cb1ded8d_22 : Norm := ⟨"任何单位和个人", "以改造、搬迁等名义将公园迁移到偏远位置", .forbid⟩
theorem cases_d615cb1ded8d_22 : Cases norm_d615cb1ded8d_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　公园管理机构应当加强公园日常管理，制定管理规范、操作规程，规定公园管理人员、服务人员、游客等的行为准则，并向社会公开。 -/
def norm_d615cb1ded8d_24 : Norm := ⟨"公园管理机构", "加强公园日常管理，制定管理规范、操作规程，规定公园管理人员、服务人员、游客等的行为准则，并向社会公开", .require⟩
theorem cases_d615cb1ded8d_24 : Cases norm_d615cb1ded8d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公园管理机构应当制定车辆管理规定。 -/
def norm_d615cb1ded8d_26 : Norm := ⟨"公园管理机构", "制定车辆管理规定", .require⟩
theorem cases_d615cb1ded8d_26 : Cases norm_d615cb1ded8d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园管理机构应当制定娱乐、健身等活动管理规定，明确开展娱乐、健身等活动的区域、时段和音量。 -/
def norm_d615cb1ded8d_27 : Norm := ⟨"公园管理机构", "制定娱乐、健身等活动管理规定，明确开展娱乐、健身等活动的区域、时段和音量", .require⟩
theorem cases_d615cb1ded8d_27 : Cases norm_d615cb1ded8d_27 .aligned .opposed := obligation _ _

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
-/
/- 原文节选　第十三条　公安机关和农业农村部门应当为养犬登记、犬只免疫提供便民服务。 -/
def norm_0ed234e1bec3_13 : Norm := ⟨"公安机关和农业农村部门", "为养犬登记、犬只免疫提供便民服务", .require⟩
theorem cases_0ed234e1bec3_13 : Cases norm_0ed234e1bec3_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当依据本条例制定相应的实施细则。 -/
def norm_0ed234e1bec3_39 : Norm := ⟨"市人民政府", "依据本条例制定相应的实施细则", .require⟩
theorem cases_0ed234e1bec3_39 : Cases norm_0ed234e1bec3_39 .aligned .opposed := obligation _ _

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
-/
/- 原文节选　第六条　餐饮行业协会应当依法发挥行业自律、引导、服务作用，促进餐饮业节约型标准的推广实施，制定行业公约，制止餐饮浪费。 -/
def norm_19c55b744c7d_6 : Norm := ⟨"餐饮行业协会", "依法发挥行业自律、引导、服务作用，促进餐饮业节约型标准的推广实施，制定行业公约，制止餐饮浪费", .require⟩
theorem cases_19c55b744c7d_6 : Cases norm_19c55b744c7d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当树立厉行节约、反对浪费的观念，养成爱惜粮食、文明餐饮的习惯。 -/
def norm_19c55b744c7d_9 : Norm := ⟨"公民", "树立厉行节约、反对浪费的观念，养成爱惜粮食、文明餐饮的习惯", .require⟩
theorem cases_19c55b744c7d_9 : Cases norm_19c55b744c7d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　消费者应当理性消费，按照就餐人数合理、适量点餐，践行光盘行动。 -/
def norm_19c55b744c7d_11 : Norm := ⟨"消费者", "理性消费，按照就餐人数合理、适量点餐，践行光盘行动", .require⟩
theorem cases_19c55b744c7d_11 : Cases norm_19c55b744c7d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　餐饮经营者应当依法从事餐饮经营活动，执行餐饮业节约型标准，建立制止餐饮浪费制度。 -/
def norm_19c55b744c7d_13 : Norm := ⟨"餐饮经营者", "依法从事餐饮经营活动，执行餐饮业节约型标准，建立制止餐饮浪费制度", .require⟩
theorem cases_19c55b744c7d_13 : Cases norm_19c55b744c7d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　餐饮经营者应当设计满足不同消费需求的标准化菜肴或者套餐，提供半份菜、小份菜、位菜等，便于消费者选择。 -/
def norm_19c55b744c7d_14 : Norm := ⟨"餐饮经营者", "设计满足不同消费需求的标准化菜肴或者套餐，提供半份菜、小份菜、位菜等，便于消费者选择", .require⟩
theorem cases_19c55b744c7d_14 : Cases norm_19c55b744c7d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　餐饮经营者应当标明菜品份量和价格，在套餐上注明建议消费人数，引导消费者适度合理点餐。 -/
def norm_19c55b744c7d_16 : Norm := ⟨"餐饮经营者", "标明菜品份量和价格，在套餐上注明建议消费人数，引导消费者适度合理点餐", .require⟩
theorem cases_19c55b744c7d_16 : Cases norm_19c55b744c7d_16 .aligned .opposed := obligation _ _

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
-/
/- 原文节选　第四条　劳动行政主管部门应当加强信息化建设，构建和完善信息服务平台，简化办事程序，提高管理与服务效能。 -/
def norm_6b6e6808be09_4 : Norm := ⟨"劳动行政主管部门", "加强信息化建设，构建和完善信息服务平台，简化办事程序，提高管理与服务效能", .require⟩
theorem cases_6b6e6808be09_4 : Cases norm_6b6e6808be09_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　职业中介机构应当在服务场所显著位置悬挂人力资源服务许可证、营业执照等职业介绍的合法证照，标明服务内容、收费项目及标准，公示从业人员工号、照片，公布当地劳动、工商行政管理、价格等行政部门的投诉举报电话。 -/
def norm_6b6e6808be09_9 : Norm := ⟨"职业中介机构", "在服务场所显著位置悬挂人力资源服务许可证、营业执照等职业介绍的合法证照，标明服务内容、收费项目及标准，公示从业人员工号、照片，公布当地劳动、工商行政管理、价格等行政部门的投诉举报电话", .require⟩
theorem cases_6b6e6808be09_9 : Cases norm_6b6e6808be09_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　职业中介机构应当建立服务台账，记录服务对象、服务过程、服务结果和收费情况等，并接受劳动、价格等行政部门的监督检查。 -/
def norm_6b6e6808be09_10 : Norm := ⟨"职业中介机构", "建立服务台账，记录服务对象、服务过程、服务结果和收费情况等，并接受劳动、价格等行政部门的监督检查", .require⟩
theorem cases_6b6e6808be09_10 : Cases norm_6b6e6808be09_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　劳动行政主管部门应当对用人单位遵守劳动法律法规的情况进行诚信等级评价和分类管理。 -/
def norm_6b6e6808be09_26 : Norm := ⟨"劳动行政主管部门", "对用人单位遵守劳动法律法规的情况进行诚信等级评价和分类管理", .require⟩
theorem cases_6b6e6808be09_26 : Cases norm_6b6e6808be09_26 .aligned .opposed := obligation _ _

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
-/
/- 原文节选　第七条　市古树名木保护主管部门应当按照国家规定每十年组织开展一次古树名木和古树后备资源普查。 -/
def norm_982f50e8f9d3_7 : Norm := ⟨"市古树名木保护主管部门", "按照国家规定每十年组织开展一次古树名木和古树后备资源普查", .require⟩
theorem cases_982f50e8f9d3_7 : Cases norm_982f50e8f9d3_7 .aligned .opposed := obligation _ _

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
-/
/- 原文节选　第十五条　城乡建设部门应当加强对建设单位、施工单位的行业指导及监督管理，并将建筑施工噪声污染防治工作纳入安全文明施工管理，并会同有关部门组织推广使用低噪声建筑施工设备和工艺。 -/
def norm_c18dfeedc321_15 : Norm := ⟨"城乡建设部门", "加强对建设单位、施工单位的行业指导及监督管理，并将建筑施工噪声污染防治工作纳入安全文明施工管理，并会同有关部门组织推广使用低噪声建筑施工设备和工艺", .require⟩
theorem cases_c18dfeedc321_15 : Cases norm_c18dfeedc321_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当按照规定将噪声污染防治费用列入工程造价，在施工合同中明确施工单位的噪声污染防治责任。 -/
def norm_c18dfeedc321_16 : Norm := ⟨"建设单位", "按照规定将噪声污染防治费用列入工程造价，在施工合同中明确施工单位的噪声污染防治责任", .require⟩
theorem cases_c18dfeedc321_16 : Cases norm_c18dfeedc321_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工单位应当在施工现场公告建设项目名称、施工场所和期限、施工内容、投诉渠道、监督电话等信息。 -/
def norm_c18dfeedc321_18 : Norm := ⟨"施工单位", "在施工现场公告建设项目名称、施工场所和期限、施工内容、投诉渠道、监督电话等信息", .require⟩
theorem cases_c18dfeedc321_18 : Cases norm_c18dfeedc321_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市轨道交通运营单位应当加强对城市轨道交通线路和车辆的维护保养，按照国家规定开展噪声监测和故障诊断，保存原始监测记录，保持减振降噪设施正常运行。 -/
def norm_c18dfeedc321_39 : Norm := ⟨"城市轨道交通运营单位", "加强对城市轨道交通线路和车辆的维护保养，按照国家规定开展噪声监测和故障诊断，保存原始监测记录，保持减振降噪设施正常运行", .require⟩
theorem cases_c18dfeedc321_39 : Cases norm_c18dfeedc321_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市生态环境主管部门应当依法确定工业企业噪声重点排污单位名录，并按照规定发布和更新。 -/
def norm_c18dfeedc321_43 : Norm := ⟨"市生态环境主管部门", "依法确定工业企业噪声重点排污单位名录，并按照规定发布和更新", .require⟩
theorem cases_c18dfeedc321_43 : Cases norm_c18dfeedc321_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　排放噪声的工业企业应当采取减振降噪措施，加强厂区内固定设备、运输工具、货物装卸等噪声源管理，避免突发噪声扰民。 -/
def norm_c18dfeedc321_45 : Norm := ⟨"排放噪声的工业企业", "采取减振降噪措施，加强厂区内固定设备、运输工具、货物装卸等噪声源管理，避免突发噪声扰民", .require⟩
theorem cases_c18dfeedc321_45 : Cases norm_c18dfeedc321_45 .aligned .opposed := obligation _ _

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
-/
/- 原文节选　第八条　市规划管理部门应当按照先地下、后地上的原则，会同市城乡建设行政主管部门、地下管线行业管理部门等有关部门和单位，组织编制地下管线综合规划和综合管廊规划，统筹地下各类设施、管线布局以及军事地下管线的需求，明确地下管线和设施的空间位置、规模、走向等，经依法批准后实施。 -/
def norm_7e4dea7042cf_8 : Norm := ⟨"市规划管理部门", "按照先地下、后地上的原则，会同市城乡建设行政主管部门、地下管线行业管理部门等有关部门和单位，组织编制地下管线综合规划和综合管廊规划，统筹地下各类设施、管线布局以及军事地下管线的需求，明确地下管线和设施的空间位置、规模、走向等，经依法批准后实施", .require⟩
theorem cases_7e4dea7042cf_8 : Cases norm_7e4dea7042cf_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　地下管线建设单位应当委托设计单位进行地下管线工程专项设计。 -/
def norm_7e4dea7042cf_17 : Norm := ⟨"地下管线建设单位", "委托设计单位进行地下管线工程专项设计", .require⟩
theorem cases_7e4dea7042cf_17 : Cases norm_7e4dea7042cf_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自迁移、变更地下管线。 -/
def norm_7e4dea7042cf_31 : Norm := ⟨"任何单位和个人", "擅自迁移、变更地下管线", .forbid⟩
theorem cases_7e4dea7042cf_31 : Cases norm_7e4dea7042cf_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　地下管线行业管理部门和管线单位应当建立专业管线信息系统。 -/
def norm_7e4dea7042cf_34 : Norm := ⟨"地下管线行业管理部门和管线单位", "建立专业管线信息系统", .require⟩
theorem cases_7e4dea7042cf_34 : Cases norm_7e4dea7042cf_34 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当依据本条例制定相应的实施细则。 -/
def norm_7e4dea7042cf_52 : Norm := ⟨"市人民政府", "依据本条例制定相应的实施细则", .require⟩
theorem cases_7e4dea7042cf_52 : Cases norm_7e4dea7042cf_52 .aligned .opposed := obligation _ _

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
-/
/- 原文节选　第六条　市城乡建设行政主管部门应当会同市自然资源和规划部门以及管线行业管理部门、单位等，根据国土空间总体规划等组织编制地下综合管廊专项规划。 -/
def norm_b6de4ce093af_6 : Norm := ⟨"市城乡建设行政主管部门", "会同市自然资源和规划部门以及管线行业管理部门、单位等，根据国土空间总体规划等组织编制地下综合管廊专项规划", .require⟩
theorem cases_b6de4ce093af_6 : Cases norm_b6de4ce093af_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城乡建设行政主管部门应当结合地下综合管廊专项规划、道路建设计划和管线年度建设计划等，组织编制地下综合管廊年度建设计划，并及时告知管线行业管理部门和单位。 -/
def norm_b6de4ce093af_7 : Norm := ⟨"市城乡建设行政主管部门", "结合地下综合管廊专项规划、道路建设计划和管线年度建设计划等，组织编制地下综合管廊年度建设计划，并及时告知管线行业管理部门和单位", .require⟩
theorem cases_b6de4ce093af_7 : Cases norm_b6de4ce093af_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　地下综合管廊建设单位应当依法办理建设工程有关手续。 -/
def norm_b6de4ce093af_9 : Norm := ⟨"地下综合管廊建设单位", "依法办理建设工程有关手续", .require⟩
theorem cases_b6de4ce093af_9 : Cases norm_b6de4ce093af_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城乡建设行政主管部门应当会同有关部门根据国家标准，划定地下综合管廊的安全保护范围。 -/
def norm_b6de4ce093af_21 : Norm := ⟨"市城乡建设行政主管部门", "会同有关部门根据国家标准，划定地下综合管廊的安全保护范围", .require⟩
theorem cases_b6de4ce093af_21 : Cases norm_b6de4ce093af_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市城乡建设行政主管部门应当会同有关部门组织建立市级综合管廊信息管理平台，并纳入城市生命线安全工程。 -/
def norm_b6de4ce093af_25 : Norm := ⟨"市城乡建设行政主管部门", "会同有关部门组织建立市级综合管廊信息管理平台，并纳入城市生命线安全工程", .require⟩
theorem cases_b6de4ce093af_25 : Cases norm_b6de4ce093af_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　地下综合管廊运营管理单位应当及时接收、储存、更新管廊及入廊管线信息，并按照有关规定报送城乡建设行政主管部门。 -/
def norm_b6de4ce093af_26 : Norm := ⟨"地下综合管廊运营管理单位", "及时接收、储存、更新管廊及入廊管线信息，并按照有关规定报送城乡建设行政主管部门", .require⟩
theorem cases_b6de4ce093af_26 : Cases norm_b6de4ce093af_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当依据本条例制定相应的实施细则。 -/
def norm_b6de4ce093af_33 : Norm := ⟨"市人民政府", "依据本条例制定相应的实施细则", .require⟩
theorem cases_b6de4ce093af_33 : Cases norm_b6de4ce093af_33 .aligned .opposed := obligation _ _

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
-/
/- 原文节选　第十六条　网格化服务管理主管单位应当制定网格事项分级分类办理制度，建立信息收集、问题发现、事件上报、任务交办、协同处置、结果反馈、督办评价等工作机制。 -/
def norm_82f0cc302c97_16 : Norm := ⟨"网格化服务管理主管单位", "制定网格事项分级分类办理制度，建立信息收集、问题发现、事件上报、任务交办、协同处置、结果反馈、督办评价等工作机制", .require⟩
theorem cases_82f0cc302c97_16 : Cases norm_82f0cc302c97_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网格化服务管理机构应当实行统一受理、集中梳理、归口管理、依法处理、限期办理、及时反馈的工作流程。 -/
def norm_82f0cc302c97_17 : Norm := ⟨"网格化服务管理机构", "实行统一受理、集中梳理、归口管理、依法处理、限期办理、及时反馈的工作流程", .require⟩
theorem cases_82f0cc302c97_17 : Cases norm_82f0cc302c97_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　网格化服务管理主管单位以及有关部门应当加强网格化信息安全管理，落实信息安全管理责任，保证数据资源以及服务管理对象的信息安全。 -/
def norm_82f0cc302c97_20 : Norm := ⟨"网格化服务管理主管单位以及有关部门", "加强网格化信息安全管理，落实信息安全管理责任，保证数据资源以及服务管理对象的信息安全", .require⟩
theorem cases_82f0cc302c97_20 : Cases norm_82f0cc302c97_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（市）区人民政府应当依法保障网格长、专职网格员各项待遇，根据实际给予符合条件的兼职网格员适当补助。 -/
def norm_82f0cc302c97_21 : Norm := ⟨"县（市）区人民政府", "依法保障网格长、专职网格员各项待遇，根据实际给予符合条件的兼职网格员适当补助", .require⟩
theorem cases_82f0cc302c97_21 : Cases norm_82f0cc302c97_21 .aligned .opposed := obligation _ _

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
-/
/- 原文节选　第六条　市人民政府应当根据国家标准、技术规范和本条例，制定城乡规划管理技术规定。 -/
def norm_17f0adbb0342_6 : Norm := ⟨"市人民政府", "根据国家标准、技术规范和本条例，制定城乡规划管理技术规定", .require⟩
theorem cases_17f0adbb0342_6 : Cases norm_17f0adbb0342_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　控制性详细规划的组织编制机关应当建立评估机制，定期对控制性详细规划进行评估并向审批机关提出建议。 -/
def norm_17f0adbb0342_20 : Norm := ⟨"控制性详细规划的组织编制机关", "建立评估机制，定期对控制性详细规划进行评估并向审批机关提出建议", .require⟩
theorem cases_17f0adbb0342_20 : Cases norm_17f0adbb0342_20 .aligned .opposed := obligation _ _

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
-/
/- 原文节选　第二十一条　城市供水单位应当建立健全水质管理和责任追究制度，确保水质符合国家标准，并取得卫生许可，方可供应生活饮用水。 -/
def norm_26073ceee461_21 : Norm := ⟨"城市供水单位", "建立健全水质管理和责任追究制度，确保水质符合国家标准，并取得卫生许可，方可供应生活饮用水", .require⟩
theorem cases_26073ceee461_21 : Cases norm_26073ceee461_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市供水单位应当制定涉及水源、水质、供水设施等突发事件处置的供水应急预案，建立应急救援组织，配备救援器材设备，并定期组织应急处置演练。 -/
def norm_26073ceee461_22 : Norm := ⟨"城市供水单位", "制定涉及水源、水质、供水设施等突发事件处置的供水应急预案，建立应急救援组织，配备救援器材设备，并定期组织应急处置演练", .require⟩
theorem cases_26073ceee461_22 : Cases norm_26073ceee461_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市供水单位应当按照国家和省规定检测水源水、出厂水、管网末梢水的水质，并定期向市、县（市）人民政府城市供水行政主管部门和卫生健康部门报告检测结果。 -/
def norm_26073ceee461_23 : Norm := ⟨"城市供水单位", "按照国家和省规定检测水源水、出厂水、管网末梢水的水质，并定期向市、县（市）人民政府城市供水行政主管部门和卫生健康部门报告检测结果", .require⟩
theorem cases_26073ceee461_23 : Cases norm_26073ceee461_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市供水单位应当按照国家有关规定设置管网测压点，做好水压监测工作，确保供水管网的压力符合国家规定标准。 -/
def norm_26073ceee461_27 : Norm := ⟨"城市供水单位", "按照国家有关规定设置管网测压点，做好水压监测工作，确保供水管网的压力符合国家规定标准", .require⟩
theorem cases_26073ceee461_27 : Cases norm_26073ceee461_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市供水单位应当履行普遍服务义务，受理符合城市规划且具备供水条件用户的供水申请，并按照规定办理供水手续。 -/
def norm_26073ceee461_28 : Norm := ⟨"城市供水单位", "履行普遍服务义务，受理符合城市规划且具备供水条件用户的供水申请，并按照规定办理供水手续", .require⟩
theorem cases_26073ceee461_28 : Cases norm_26073ceee461_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得妨碍城市供水单位对城市供水管网设施的依法统一管理和维护。 -/
def norm_26073ceee461_30 : Norm := ⟨"任何单位和个人", "妨碍城市供水单位对城市供水管网设施的依法统一管理和维护", .forbid⟩
theorem cases_26073ceee461_30 : Cases norm_26073ceee461_30 .opposed .aligned := prohibition _ _

/- 原文节选　第五十条　城市供水行政主管部门和城市供水单位应当依法按照有关技术标准建立城市供水管网地理信息系统，在采取有效保密措施的基础上，接入在线监测、数字化城市、智慧城市等城市管理信息平台。 -/
def norm_26073ceee461_50 : Norm := ⟨"城市供水行政主管部门和城市供水单位", "依法按照有关技术标准建立城市供水管网地理信息系统，在采取有效保密措施的基础上，接入在线监测、数字化城市、智慧城市等城市管理信息平台", .require⟩
theorem cases_26073ceee461_50 : Cases norm_26073ceee461_50 .aligned .opposed := obligation _ _

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
-/
/- 原文节选　第九条　市城乡建设主管部门应当会同自然资源和规划等部门根据国家、省有关规定编制城市更新专项规划，报市人民政府批准后实施。 -/
def norm_efbf6f3cbffc_9 : Norm := ⟨"市城乡建设主管部门", "会同自然资源和规划等部门根据国家、省有关规定编制城市更新专项规划，报市人民政府批准后实施", .require⟩
theorem cases_efbf6f3cbffc_9 : Cases norm_efbf6f3cbffc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城乡建设主管部门应当会同有关部门建立城市更新项目库，并实行动态调整。 -/
def norm_efbf6f3cbffc_11 : Norm := ⟨"市城乡建设主管部门", "会同有关部门建立城市更新项目库，并实行动态调整", .require⟩
theorem cases_efbf6f3cbffc_11 : Cases norm_efbf6f3cbffc_11 .aligned .opposed := obligation _ _

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
-/
/- 原文节选　第十一条　有关行政主管部门应当创新城市管理工作机制，与社会组织之间建立有效的沟通和联系，通过招聘监督员、协管员、志愿者等方式，鼓励公众参与城市管理。 -/
def norm_c30e87c6a164_11 : Norm := ⟨"有关行政主管部门", "创新城市管理工作机制，与社会组织之间建立有效的沟通和联系，通过招聘监督员、协管员、志愿者等方式，鼓励公众参与城市管理", .require⟩
theorem cases_c30e87c6a164_11 : Cases norm_c30e87c6a164_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　有关行政主管部门应当依据城市总体规划和实际需要，编制相关专项规划，经批准后公布实施。 -/
def norm_c30e87c6a164_12 : Norm := ⟨"有关行政主管部门", "依据城市总体规划和实际需要，编制相关专项规划，经批准后公布实施", .require⟩
theorem cases_c30e87c6a164_12 : Cases norm_c30e87c6a164_12 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　有关部门应当通过座谈会、听证会、专家咨询、网络征询、问卷调查等多种方式，鼓励与倡导公众参与城市管理活动。 -/
def norm_c30e87c6a164_51 : Norm := ⟨"有关部门", "通过座谈会、听证会、专家咨询、网络征询、问卷调查等多种方式，鼓励与倡导公众参与城市管理活动", .require⟩
theorem cases_c30e87c6a164_51 : Cases norm_c30e87c6a164_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　有关行政主管部门应当将其职责范围、执法依据、处罚标准、执法程序、监督电话等予以公开，接受社会公众监督。 -/
def norm_c30e87c6a164_55 : Norm := ⟨"有关行政主管部门", "将其职责范围、执法依据、处罚标准、执法程序、监督电话等予以公开，接受社会公众监督", .require⟩
theorem cases_c30e87c6a164_55 : Cases norm_c30e87c6a164_55 .aligned .opposed := obligation _ _

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
-/
/- 原文节选　第八条　市人民政府应当组织城乡规划部门和绿化行政主管部门共同编制本市城市绿地系统规划，并纳入城市总体规划。 -/
def norm_b01603cd0151_8 : Norm := ⟨"市人民政府", "组织城乡规划部门和绿化行政主管部门共同编制本市城市绿地系统规划，并纳入城市总体规划", .require⟩
theorem cases_b01603cd0151_8 : Cases norm_b01603cd0151_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　单位和个人不得擅自占用城市绿化用地。 -/
def norm_b01603cd0151_29 : Norm := ⟨"单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_b01603cd0151_29 : Cases norm_b01603cd0151_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　单位和个人不得擅自改变已建成绿地的使用性质。 -/
def norm_b01603cd0151_30 : Norm := ⟨"单位和个人", "擅自改变已建成绿地的使用性质", .forbid⟩
theorem cases_b01603cd0151_30 : Cases norm_b01603cd0151_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　市绿化行政主管部门应当建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害植物和有害生物预警预防控制体系。 -/
def norm_b01603cd0151_36 : Norm := ⟨"市绿化行政主管部门", "建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害植物和有害生物预警预防控制体系", .require⟩
theorem cases_b01603cd0151_36 : Cases norm_b01603cd0151_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市绿化行政主管部门应当会同价格部门根据市场价格制定城市树木价值参考标准，并定期公布、调整。 -/
def norm_b01603cd0151_41 : Norm := ⟨"市绿化行政主管部门", "会同价格部门根据市场价格制定城市树木价值参考标准，并定期公布、调整", .require⟩
theorem cases_b01603cd0151_41 : Cases norm_b01603cd0151_41 .aligned .opposed := obligation _ _

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
-/
/- 原文节选　第六条　市人民政府应当组织编制城市节约用水规划。 -/
def norm_218386b4a27e_6 : Norm := ⟨"市人民政府", "组织编制城市节约用水规划", .require⟩
theorem cases_218386b4a27e_6 : Cases norm_218386b4a27e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　有关部门应当做好城市节约用水统计工作。 -/
def norm_218386b4a27e_11 : Norm := ⟨"有关部门", "做好城市节约用水统计工作", .require⟩
theorem cases_218386b4a27e_11 : Cases norm_218386b4a27e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市城乡建设行政主管部门应当组织编制再生水利用发展规划，报市人民政府批准后实施。 -/
def norm_218386b4a27e_14 : Norm := ⟨"市城乡建设行政主管部门", "组织编制再生水利用发展规划，报市人民政府批准后实施", .require⟩
theorem cases_218386b4a27e_14 : Cases norm_218386b4a27e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位不得实行居民生活用水包费制。 -/
def norm_218386b4a27e_15 : Norm := ⟨"任何单位", "实行居民生活用水包费制", .forbid⟩
theorem cases_218386b4a27e_15 : Cases norm_218386b4a27e_15 .opposed .aligned := prohibition _ _

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
-/
/- 原文节选　第四条　市人民政府应当加强对城市轨道交通建设和运营工作的领导，将城市轨道交通事业纳入国民经济和社会发展规划，对城市轨道交通安全运行负总责，统筹解决城市轨道交通建设和运营中的重大事项，建立财政补贴投入长效机制以及衔接高效、运行顺畅的管理体制和运行机制。 -/
def norm_e1d4b77b5a38_4 : Norm := ⟨"市人民政府", "加强对城市轨道交通建设和运营工作的领导，将城市轨道交通事业纳入国民经济和社会发展规划，对城市轨道交通安全运行负总责，统筹解决城市轨道交通建设和运营中的重大事项，建立财政补贴投入长效机制以及衔接高效、运行顺畅的管理体制和运行机制", .require⟩
theorem cases_e1d4b77b5a38_4 : Cases norm_e1d4b77b5a38_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市交通运输行政主管部门应当建立城市轨道交通与地面交通联动保障机制。 -/
def norm_e1d4b77b5a38_20 : Norm := ⟨"市交通运输行政主管部门", "建立城市轨道交通与地面交通联动保障机制", .require⟩
theorem cases_e1d4b77b5a38_20 : Cases norm_e1d4b77b5a38_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市轨道交通建设运营单位应当根据运营需要编制运行计划，报市交通运输行政主管部门备案，并同时报送市公安机关。 -/
def norm_e1d4b77b5a38_21 : Norm := ⟨"城市轨道交通建设运营单位", "根据运营需要编制运行计划，报市交通运输行政主管部门备案，并同时报送市公安机关", .require⟩
theorem cases_e1d4b77b5a38_21 : Cases norm_e1d4b77b5a38_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市轨道交通建设运营单位应当对设施设备进行定期检查、检测评估，及时养护维修和更新改造，并保存记录。 -/
def norm_e1d4b77b5a38_22 : Norm := ⟨"城市轨道交通建设运营单位", "对设施设备进行定期检查、检测评估，及时养护维修和更新改造，并保存记录", .require⟩
theorem cases_e1d4b77b5a38_22 : Cases norm_e1d4b77b5a38_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市轨道交通建设运营单位应当在车站周边五百米半径范围内，按照有关规定设置站外导向标识。 -/
def norm_e1d4b77b5a38_25 : Norm := ⟨"城市轨道交通建设运营单位", "在车站周边五百米半径范围内，按照有关规定设置站外导向标识", .require⟩
theorem cases_e1d4b77b5a38_25 : Cases norm_e1d4b77b5a38_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市轨道交通建设运营单位应当将运营服务质量承诺报送市交通运输行政主管部门备案，定期报告履行情况。 -/
def norm_e1d4b77b5a38_30 : Norm := ⟨"城市轨道交通建设运营单位", "将运营服务质量承诺报送市交通运输行政主管部门备案，定期报告履行情况", .require⟩
theorem cases_e1d4b77b5a38_30 : Cases norm_e1d4b77b5a38_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当组织有关部门划定城市轨道交通安全保护区。 -/
def norm_e1d4b77b5a38_37 : Norm := ⟨"市人民政府", "组织有关部门划定城市轨道交通安全保护区", .require⟩
theorem cases_e1d4b77b5a38_37 : Cases norm_e1d4b77b5a38_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市轨道交通建设运营单位应当编制安全保护区设置方案，经征求市交通运输行政主管部门、自然资源和规划、城乡建设等有关部门意见后，报市人民政府批准后公布。 -/
def norm_e1d4b77b5a38_38 : Norm := ⟨"城市轨道交通建设运营单位", "编制安全保护区设置方案，经征求市交通运输行政主管部门、自然资源和规划、城乡建设等有关部门意见后，报市人民政府批准后公布", .require⟩
theorem cases_e1d4b77b5a38_38 : Cases norm_e1d4b77b5a38_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市轨道交通建设运营单位应当按照有关规定开展日常巡查，建立巡查记录。 -/
def norm_e1d4b77b5a38_45 : Norm := ⟨"城市轨道交通建设运营单位", "按照有关规定开展日常巡查，建立巡查记录", .require⟩
theorem cases_e1d4b77b5a38_45 : Cases norm_e1d4b77b5a38_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府应当建立应急管理、公安、交通运输、综合治理等有关部门以及建设运营单位、社会力量多方参与的城市轨道交通公共安全协同防范体系和应急响应机制、处置机制、工作机制，制定并完善应对各类突发事件的专项应急预案、部门应急预案，成立应急指挥机构。 -/
def norm_e1d4b77b5a38_46 : Norm := ⟨"市人民政府", "建立应急管理、公安、交通运输、综合治理等有关部门以及建设运营单位、社会力量多方参与的城市轨道交通公共安全协同防范体系和应急响应机制、处置机制、工作机制，制定并完善应对各类突发事件的专项应急预案、部门应急预案，成立应急指挥机构", .require⟩
theorem cases_e1d4b77b5a38_46 : Cases norm_e1d4b77b5a38_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市应急管理部门应当将城市轨道交通建设、运营安全生产工作纳入安全生产综合监管管理，指导相关部门和城市轨道交通建设运营单位做好安全生产、自然灾害等突发事件的应急管理。 -/
def norm_e1d4b77b5a38_47 : Norm := ⟨"市应急管理部门", "将城市轨道交通建设、运营安全生产工作纳入安全生产综合监管管理，指导相关部门和城市轨道交通建设运营单位做好安全生产、自然灾害等突发事件的应急管理", .require⟩
theorem cases_e1d4b77b5a38_47 : Cases norm_e1d4b77b5a38_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　城市轨道交通建设运营单位应当建立完备的应急预案体系，制定本单位的建设、运营突发事件应急预案，编制应急预案操作手册，明确应对处置各类突发事件的现场操作规范、工作流程等，加强对有关人员培训，定期组织开展应急综合演练。 -/
def norm_e1d4b77b5a38_49 : Norm := ⟨"城市轨道交通建设运营单位", "建立完备的应急预案体系，制定本单位的建设、运营突发事件应急预案，编制应急预案操作手册，明确应对处置各类突发事件的现场操作规范、工作流程等，加强对有关人员培训，定期组织开展应急综合演练", .require⟩
theorem cases_e1d4b77b5a38_49 : Cases norm_e1d4b77b5a38_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城市轨道交通建设运营单位应当落实安全生产主体责任，建立安全生产责任制，设置安全生产管理机构，配备专职安全管理人员，建立安全生产预警和应急协调机制，建立健全安全生产管理制度和操作规程，落实安全防范措施。 -/
def norm_e1d4b77b5a38_52 : Norm := ⟨"城市轨道交通建设运营单位", "落实安全生产主体责任，建立安全生产责任制，设置安全生产管理机构，配备专职安全管理人员，建立安全生产预警和应急协调机制，建立健全安全生产管理制度和操作规程，落实安全防范措施", .require⟩
theorem cases_e1d4b77b5a38_52 : Cases norm_e1d4b77b5a38_52 .aligned .opposed := obligation _ _

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
-/
/- 原文节选　第二十六条　供热企业应当建立安全运行管理制度，制定供热运行、设施维护检修、事故处理等操作规程，保证供热系统安全正常运行。 -/
def norm_ee7cbd50941c_26 : Norm := ⟨"供热企业", "建立安全运行管理制度，制定供热运行、设施维护检修、事故处理等操作规程，保证供热系统安全正常运行", .require⟩
theorem cases_ee7cbd50941c_26 : Cases norm_ee7cbd50941c_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热企业应当实行规范化服务，将服务的内容、时间、收费标准等向社会公开，并接受监督。 -/
def norm_ee7cbd50941c_27 : Norm := ⟨"供热企业", "实行规范化服务，将服务的内容、时间、收费标准等向社会公开，并接受监督", .require⟩
theorem cases_ee7cbd50941c_27 : Cases norm_ee7cbd50941c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供热设施的产权人应当按照有关规定做好供热设施的管理、维护工作。 -/
def norm_ee7cbd50941c_29 : Norm := ⟨"供热设施的产权人", "按照有关规定做好供热设施的管理、维护工作", .require⟩
theorem cases_ee7cbd50941c_29 : Cases norm_ee7cbd50941c_29 .aligned .opposed := obligation _ _

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
-/
/- 原文节选　第十一条　县（区）土地行政主管部门应当建立基本农田档案，并抄送同级农业行政主管部门和市土地行政主管部门。 -/
def norm_3f953737490f_11 : Norm := ⟨"县（区）土地行政主管部门", "建立基本农田档案，并抄送同级农业行政主管部门和市土地行政主管部门", .require⟩
theorem cases_3f953737490f_11 : Cases norm_3f953737490f_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　使用基本农田进行农业生产的单位和个人应当改良土壤、维护排灌设施、防止水土流失、增加投入、增施有机肥料，合理使用化肥、农药，提高地力，防止基本农田的污染、破坏和地力衰退。 -/
def norm_3f953737490f_21 : Norm := ⟨"使用基本农田进行农业生产的单位和个人", "改良土壤、维护排灌设施、防止水土流失、增加投入、增施有机肥料，合理使用化肥、农药，提高地力，防止基本农田的污染、破坏和地力衰退", .require⟩
theorem cases_3f953737490f_21 : Cases norm_3f953737490f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市农业行政主管部门应当会同市土地行政主管部门根据本市实际情况，制定基本农田地力分等定级办法，并组织实施。 -/
def norm_3f953737490f_23 : Norm := ⟨"市农业行政主管部门", "会同市土地行政主管部门根据本市实际情况，制定基本农田地力分等定级办法，并组织实施", .require⟩
theorem cases_3f953737490f_23 : Cases norm_3f953737490f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县（区）农业行政主管部门应当为农业生产者提供施肥指导服务，并逐步建立基本农田地力与施肥效益长期定位监测网点，每两年向本级人民政府提出基本农田地力变化状况报告以及相应的地力保护措施。 -/
def norm_3f953737490f_24 : Norm := ⟨"县（区）农业行政主管部门", "为农业生产者提供施肥指导服务，并逐步建立基本农田地力与施肥效益长期定位监测网点，每两年向本级人民政府提出基本农田地力变化状况报告以及相应的地力保护措施", .require⟩
theorem cases_3f953737490f_24 : Cases norm_3f953737490f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县（区）和乡（镇）人民政府应当每两年将本行政区域内的基本农田保护情况向同级人民代表大会或者其常务委员会和上一级人民政府报告。 -/
def norm_3f953737490f_30 : Norm := ⟨"县（区）和乡（镇）人民政府", "每两年将本行政区域内的基本农田保护情况向同级人民代表大会或者其常务委员会和上一级人民政府报告", .require⟩
theorem cases_3f953737490f_30 : Cases norm_3f953737490f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县（区）土地行政主管部门和乡（镇）人民政府应当建立基本农田保护巡查制度，定期对基本农田保护情况进行检查。 -/
def norm_3f953737490f_31 : Norm := ⟨"县（区）土地行政主管部门和乡（镇）人民政府", "建立基本农田保护巡查制度，定期对基本农田保护情况进行检查", .require⟩
theorem cases_3f953737490f_31 : Cases norm_3f953737490f_31 .aligned .opposed := obligation _ _

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
-/
/- 原文节选　第十一条　各单位应当加强对生产设施和污染物处理设施的保养、检修，采取措施防止大气污染事故的发生。 -/
def norm_efcd18cdaea5_11 : Norm := ⟨"各单位", "加强对生产设施和污染物处理设施的保养、检修，采取措施防止大气污染事故的发生", .require⟩
theorem cases_efcd18cdaea5_11 : Cases norm_efcd18cdaea5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当在施工前向市、县（市）区人民政府工程建设有关部门提交施工工地扬尘污染防治方案，保障施工单位扬尘污染防治专项费用，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_efcd18cdaea5_18 : Norm := ⟨"建设单位", "在施工前向市、县（市）区人民政府工程建设有关部门提交施工工地扬尘污染防治方案，保障施工单位扬尘污染防治专项费用，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_efcd18cdaea5_18 : Cases norm_efcd18cdaea5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公安机关交通管理部门应当配合生态环境主管部门对行驶中的机动车污染物排放状况进行抽测。 -/
def norm_efcd18cdaea5_23 : Norm := ⟨"公安机关交通管理部门", "配合生态环境主管部门对行驶中的机动车污染物排放状况进行抽测", .require⟩
theorem cases_efcd18cdaea5_23 : Cases norm_efcd18cdaea5_23 .aligned .opposed := obligation _ _

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
-/
/- 原文节选　第十六条　家庭成员应当尊重、关心和照顾老年人。 -/
def norm_de787ca0874e_16 : Norm := ⟨"家庭成员", "尊重、关心和照顾老年人", .require⟩
theorem cases_de787ca0874e_16 : Cases norm_de787ca0874e_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市民政行政主管部门应当建立全市统一的智慧养老服务平台，提供养老服务信息查询、政策咨询、供需对接等服务。 -/
def norm_de787ca0874e_33 : Norm := ⟨"市民政行政主管部门", "建立全市统一的智慧养老服务平台，提供养老服务信息查询、政策咨询、供需对接等服务", .require⟩
theorem cases_de787ca0874e_33 : Cases norm_de787ca0874e_33 .aligned .opposed := obligation _ _

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
-/
/- 原文节选　第六条　各级人民政府及其有关行政部门应当在各自职责范围内依法支持工会开展劳动法律监督工作。 -/
def norm_d12ec12d1618_6 : Norm := ⟨"各级人民政府及其有关行政部门", "在各自职责范围内依法支持工会开展劳动法律监督工作", .require⟩
theorem cases_d12ec12d1618_6 : Cases norm_d12ec12d1618_6 .aligned .opposed := obligation _ _

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
-/
/- 原文节选　第十四条　城市管理部门应当对责任区制度的实施进行指导、监督。 -/
def norm_de04d8fbddfd_14 : Norm := ⟨"城市管理部门", "对责任区制度的实施进行指导、监督", .require⟩
theorem cases_de04d8fbddfd_14 : Cases norm_de04d8fbddfd_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自在城市道路范围内和公共场地堆放物料、搭建建筑物、构筑物或者其它设施。 -/
def norm_de04d8fbddfd_20 : Norm := ⟨"任何单位和个人", "擅自在城市道路范围内和公共场地堆放物料、搭建建筑物、构筑物或者其它设施", .forbid⟩
theorem cases_de04d8fbddfd_20 : Cases norm_de04d8fbddfd_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自占用城市道路、桥梁、地下通道及其他公共场所摆设摊点、兜售物品。 -/
def norm_de04d8fbddfd_21 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、桥梁、地下通道及其他公共场所摆设摊点、兜售物品", .forbid⟩
theorem cases_de04d8fbddfd_21 : Cases norm_de04d8fbddfd_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　沿街和广场周边的经营者不得超出门窗、外墙进行店外经营、作业、堆放货物或者展示商品。 -/
def norm_de04d8fbddfd_22 : Norm := ⟨"沿街和广场周边的经营者", "超出门窗、外墙进行店外经营、作业、堆放货物或者展示商品", .forbid⟩
theorem cases_de04d8fbddfd_22 : Cases norm_de04d8fbddfd_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得在城市建筑物、构筑物和其他设施以及树木上涂写、刻画。 -/
def norm_de04d8fbddfd_27 : Norm := ⟨"任何单位和个人", "在城市建筑物、构筑物和其他设施以及树木上涂写、刻画", .forbid⟩
theorem cases_de04d8fbddfd_27 : Cases norm_de04d8fbddfd_27 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　城市管理部门应当按照城市环境卫生设施专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所。 -/
def norm_de04d8fbddfd_47 : Norm := ⟨"城市管理部门", "按照城市环境卫生设施专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所", .require⟩
theorem cases_de04d8fbddfd_47 : Cases norm_de04d8fbddfd_47 .aligned .opposed := obligation _ _

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
-/
/- 原文节选　第八条　市建设行政主管部门应当根据市政设施专业规划，编制市政设施年度建设计划，并按国家规定的报批程序报批后实施。 -/
def norm_bf2c6b460b4e_8 : Norm := ⟨"市建设行政主管部门", "根据市政设施专业规划，编制市政设施年度建设计划，并按国家规定的报批程序报批后实施", .require⟩
theorem cases_bf2c6b460b4e_8 : Cases norm_bf2c6b460b4e_8 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市政管理部门应当公开办事程序，接受社会监督。 -/
def norm_bf2c6b460b4e_50 : Norm := ⟨"市政管理部门", "公开办事程序，接受社会监督", .require⟩
theorem cases_bf2c6b460b4e_50 : Cases norm_bf2c6b460b4e_50 .aligned .opposed := obligation _ _

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
-/
/- 原文节选　第二十三条　市公务员主管部门应当严格执行转任工作的各项规定，自觉接受监督。 -/
def norm_0f53aeecd945_23 : Norm := ⟨"市公务员主管部门", "严格执行转任工作的各项规定，自觉接受监督", .require⟩
theorem cases_0f53aeecd945_23 : Cases norm_0f53aeecd945_23 .aligned .opposed := obligation _ _

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
-/
/- 原文节选　第七条　市人民政府应当建立建筑垃圾减量化工作机制，实行源头减量目标管理，将建筑垃圾减量化纳入绿色发展和生态文明建设体系。 -/
def norm_5a8f058c4f93_7 : Norm := ⟨"市人民政府", "建立建筑垃圾减量化工作机制，实行源头减量目标管理，将建筑垃圾减量化纳入绿色发展和生态文明建设体系", .require⟩
theorem cases_5a8f058c4f93_7 : Cases norm_5a8f058c4f93_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　工程施工单位应当编制建筑垃圾处理方案，并在工程开工前，报市、县（市）区城市管理主管部门备案。 -/
def norm_5a8f058c4f93_10 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，并在工程开工前，报市、县（市）区城市管理主管部门备案", .require⟩
theorem cases_5a8f058c4f93_10 : Cases norm_5a8f058c4f93_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　工程施工单位应当在施工现场划定建筑垃圾分类贮存场所，分类收集建筑垃圾，规范运输车辆进出管理，及时清运建筑垃圾，并按照建筑垃圾处理方案以及相关规定处理。 -/
def norm_5a8f058c4f93_11 : Norm := ⟨"工程施工单位", "在施工现场划定建筑垃圾分类贮存场所，分类收集建筑垃圾，规范运输车辆进出管理，及时清运建筑垃圾，并按照建筑垃圾处理方案以及相关规定处理", .require⟩
theorem cases_5a8f058c4f93_11 : Cases norm_5a8f058c4f93_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理主管部门应当建立具备信息采集、数据统计、在线监管、查询服务等功能的信息化平台，对建筑垃圾处理进行全过程管控和流向追溯。 -/
def norm_5a8f058c4f93_30 : Norm := ⟨"城市管理主管部门", "建立具备信息采集、数据统计、在线监管、查询服务等功能的信息化平台，对建筑垃圾处理进行全过程管控和流向追溯", .require⟩
theorem cases_5a8f058c4f93_30 : Cases norm_5a8f058c4f93_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理主管部门应当会同有关部门建立建筑垃圾电子联单管理机制。 -/
def norm_5a8f058c4f93_31 : Norm := ⟨"城市管理主管部门", "会同有关部门建立建筑垃圾电子联单管理机制", .require⟩
theorem cases_5a8f058c4f93_31 : Cases norm_5a8f058c4f93_31 .aligned .opposed := obligation _ _

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
-/
/- 原文节选　第八条　市科学技术主管部门应当遴选精通技术、产业、金融、市场、法律、知识产权等专业知识和实践经验丰富的专家，建立技术经理人培育师资库。 -/
def norm_efe234ed0d7d_8 : Norm := ⟨"市科学技术主管部门", "遴选精通技术、产业、金融、市场、法律、知识产权等专业知识和实践经验丰富的专家，建立技术经理人培育师资库", .require⟩
theorem cases_efe234ed0d7d_8 : Cases norm_efe234ed0d7d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市科学技术主管部门应当会同有关部门以标准化、规范化、专业化为导向加强技术经理人管理。 -/
def norm_efe234ed0d7d_10 : Norm := ⟨"市科学技术主管部门", "会同有关部门以标准化、规范化、专业化为导向加强技术经理人管理", .require⟩
theorem cases_efe234ed0d7d_10 : Cases norm_efe234ed0d7d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市科学技术主管部门应当会同有关部门建立技术经理人评价机制，组织和引导有关单位逐步建立以科技创新质量、成果转化价值为导向的评价体系，引导技术经理人适应市场需求和科技发展。 -/
def norm_efe234ed0d7d_11 : Norm := ⟨"市科学技术主管部门", "会同有关部门建立技术经理人评价机制，组织和引导有关单位逐步建立以科技创新质量、成果转化价值为导向的评价体系，引导技术经理人适应市场需求和科技发展", .require⟩
theorem cases_efe234ed0d7d_11 : Cases norm_efe234ed0d7d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市科学技术主管部门应当加强资源整合，建立技术经理人信息化服务平台，为技术经理人提供科技成果库、需求库、案例库等，打造项目对接、专业培训、信息共享等一站式服务。 -/
def norm_efe234ed0d7d_18 : Norm := ⟨"市科学技术主管部门", "加强资源整合，建立技术经理人信息化服务平台，为技术经理人提供科技成果库、需求库、案例库等，打造项目对接、专业培训、信息共享等一站式服务", .require⟩
theorem cases_efe234ed0d7d_18 : Cases norm_efe234ed0d7d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当将符合条件的技术经理人纳入人才政策保障范围，按照规定在住房、医疗等方面提供便利。 -/
def norm_efe234ed0d7d_22 : Norm := ⟨"市人民政府", "将符合条件的技术经理人纳入人才政策保障范围，按照规定在住房、医疗等方面提供便利", .require⟩
theorem cases_efe234ed0d7d_22 : Cases norm_efe234ed0d7d_22 .aligned .opposed := obligation _ _

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
-/
/- 原文节选　第三条　各级人民政府应当把拥军优属工作纳入当地经济和社会发展总体规划，保障拥军优属工作所需经费。 -/
def norm_2947e2d52673_3 : Norm := ⟨"各级人民政府", "把拥军优属工作纳入当地经济和社会发展总体规划，保障拥军优属工作所需经费", .require⟩
theorem cases_2947e2d52673_3 : Cases norm_2947e2d52673_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当把拥军优属的宣传教育纳入爱国主义教育、全民国防教育和法制宣传教育规划。 -/
def norm_2947e2d52673_5 : Norm := ⟨"各级人民政府", "把拥军优属的宣传教育纳入爱国主义教育、全民国防教育和法制宣传教育规划", .require⟩
theorem cases_2947e2d52673_5 : Cases norm_2947e2d52673_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当支持和配合部队完成教育训练、军事演习、战备执勤、科研试验、国防施工等任务。 -/
def norm_2947e2d52673_6 : Norm := ⟨"各级人民政府", "支持和配合部队完成教育训练、军事演习、战备执勤、科研试验、国防施工等任务", .require⟩
theorem cases_2947e2d52673_6 : Cases norm_2947e2d52673_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及其有关部门和单位应当按用规定做好驻军的粮、油、副食品、水、电、煤、气及其他所需生活品的供应工作，支持和帮助驻军搞好农副业生产和营区基础设施建设。 -/
def norm_2947e2d52673_10 : Norm := ⟨"各级人民政府及其有关部门和单位", "按用规定做好驻军的粮、油、副食品、水、电、煤、气及其他所需生活品的供应工作，支持和帮助驻军搞好农副业生产和营区基础设施建设", .require⟩
theorem cases_2947e2d52673_10 : Cases norm_2947e2d52673_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当对立功、受奖的现役军人进行奖励，发给一次性奖励金。 -/
def norm_2947e2d52673_17 : Norm := ⟨"各级人民政府", "对立功、受奖的现役军人进行奖励，发给一次性奖励金", .require⟩
theorem cases_2947e2d52673_17 : Cases norm_2947e2d52673_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当建立优抚对象抚恤补助标准与当地群众生活水平同步提高的自然增长机制。 -/
def norm_2947e2d52673_25 : Norm := ⟨"各级人民政府", "建立优抚对象抚恤补助标准与当地群众生活水平同步提高的自然增长机制", .require⟩
theorem cases_2947e2d52673_25 : Cases norm_2947e2d52673_25 .aligned .opposed := obligation _ _

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
-/
/- 原文节选　第四条　公民应当遵守宪法、法律、法规以及文明公约等行为规范，积极参与文明行为促进工作。 -/
def norm_78a127bf9176_4 : Norm := ⟨"公民", "遵守宪法、法律、法规以及文明公约等行为规范，积极参与文明行为促进工作", .require⟩
theorem cases_78a127bf9176_4 : Cases norm_78a127bf9176_4 .aligned .opposed := obligation _ _

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
-/
/- 原文节选　第十三条　全国重点文物保护单位不得拆除。 -/
def norm_c88ce677dfa7_13 : Norm := ⟨"全国重点文物保护单位", "拆除", .forbid⟩
theorem cases_c88ce677dfa7_13 : Cases norm_c88ce677dfa7_13 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　文物收藏单位应当妥善保管收藏的文物，依法区分文物等级，设置文物档案，建立管理制度，并报所在地文物行政主管部门备案，接受文物行政主管部门的指导和监督。 -/
def norm_c88ce677dfa7_23 : Norm := ⟨"文物收藏单位", "妥善保管收藏的文物，依法区分文物等级，设置文物档案，建立管理制度，并报所在地文物行政主管部门备案，接受文物行政主管部门的指导和监督", .require⟩
theorem cases_c88ce677dfa7_23 : Cases norm_c88ce677dfa7_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当依据本办法制定相应的实施细则。 -/
def norm_c88ce677dfa7_37 : Norm := ⟨"市人民政府", "依据本办法制定相应的实施细则", .require⟩
theorem cases_c88ce677dfa7_37 : Cases norm_c88ce677dfa7_37 .aligned .opposed := obligation _ _

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
-/
/- 原文节选　第四条　市人民政府应当加强对智能网联汽车应用促进工作的领导，将智能网联汽车发展纳入国民经济和社会发展规划，建立应用管理联合工作机制，建设市智能网联汽车管理服务平台，加强车路协同基础设施建设。 -/
def norm_58d4255729b2_4 : Norm := ⟨"市人民政府", "加强对智能网联汽车应用促进工作的领导，将智能网联汽车发展纳入国民经济和社会发展规划，建立应用管理联合工作机制，建设市智能网联汽车管理服务平台，加强车路协同基础设施建设", .require⟩
theorem cases_58d4255729b2_4 : Cases norm_58d4255729b2_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市工业和信息化主管部门应当会同公安机关交通管理、交通运输等部门采取措施，建立智能网联汽车道路测试与示范应用工作推进机制，加强监督管理。 -/
def norm_58d4255729b2_5 : Norm := ⟨"市工业和信息化主管部门", "会同公安机关交通管理、交通运输等部门采取措施，建立智能网联汽车道路测试与示范应用工作推进机制，加强监督管理", .require⟩
theorem cases_58d4255729b2_5 : Cases norm_58d4255729b2_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市工业和信息化主管部门应当会同交通运输、公安机关交通管理等有关部门确定适当的区域、路段，支持智能网联汽车、功能型无人车开展道路测试、示范应用，并向社会公布。 -/
def norm_58d4255729b2_7 : Norm := ⟨"市工业和信息化主管部门", "会同交通运输、公安机关交通管理等有关部门确定适当的区域、路段，支持智能网联汽车、功能型无人车开展道路测试、示范应用，并向社会公布", .require⟩
theorem cases_58d4255729b2_7 : Cases norm_58d4255729b2_7 .aligned .opposed := obligation _ _

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
-/
/- 原文节选　第六条　有关部门应当加强宣传，倡导绿色出行，鼓励公众合理用车、减少出行停车需求。 -/
def norm_f48c7f0b6012_6 : Norm := ⟨"有关部门", "加强宣传，倡导绿色出行，鼓励公众合理用车、减少出行停车需求", .require⟩
theorem cases_f48c7f0b6012_6 : Cases norm_f48c7f0b6012_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市自然资源和规划部门应当会同有关部门依法制定新建、改建、扩建城市建设项目停车场配建地方性标准，合理确定配建指标并进行评估，实行动态调整，及时向社会公布。 -/
def norm_f48c7f0b6012_10 : Norm := ⟨"市自然资源和规划部门", "会同有关部门依法制定新建、改建、扩建城市建设项目停车场配建地方性标准，合理确定配建指标并进行评估，实行动态调整，及时向社会公布", .require⟩
theorem cases_f48c7f0b6012_10 : Cases norm_f48c7f0b6012_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关交通管理部门应当会同有关部门按照规定设置机动车路内停车泊位。 -/
def norm_f48c7f0b6012_13 : Norm := ⟨"公安机关交通管理部门", "会同有关部门按照规定设置机动车路内停车泊位", .require⟩
theorem cases_f48c7f0b6012_13 : Cases norm_f48c7f0b6012_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市自然资源和规划部门应当会同有关部门按照规定和本地配建标准，依法监督配套建设的机动车公共停车场配建标准执行情况。 -/
def norm_f48c7f0b6012_18 : Norm := ⟨"市自然资源和规划部门", "会同有关部门按照规定和本地配建标准，依法监督配套建设的机动车公共停车场配建标准执行情况", .require⟩
theorem cases_f48c7f0b6012_18 : Cases norm_f48c7f0b6012_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市城市管理主管部门应当定期组织开展停车资源普查，制定机动车公共停车场运营服务规范，建立停车资源共享利用协调机制，加强对停车场运营、错时共享停车工作的指导。 -/
def norm_f48c7f0b6012_19 : Norm := ⟨"市城市管理主管部门", "定期组织开展停车资源普查，制定机动车公共停车场运营服务规范，建立停车资源共享利用协调机制，加强对停车场运营、错时共享停车工作的指导", .require⟩
theorem cases_f48c7f0b6012_19 : Cases norm_f48c7f0b6012_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市城市管理主管部门应当会同有关部门建立市级停车综合管理服务平台，实行动态管理，并实时公布有关数据信息。 -/
def norm_f48c7f0b6012_20 : Norm := ⟨"市城市管理主管部门", "会同有关部门建立市级停车综合管理服务平台，实行动态管理，并实时公布有关数据信息", .require⟩
theorem cases_f48c7f0b6012_20 : Cases norm_f48c7f0b6012_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关交通管理部门应当加强机动车路内停车泊位管理，将设置地点、停车种类、收费时间、收费方式以及其他事项进行公告，并设置明显标识。 -/
def norm_f48c7f0b6012_27 : Norm := ⟨"公安机关交通管理部门", "加强机动车路内停车泊位管理，将设置地点、停车种类、收费时间、收费方式以及其他事项进行公告，并设置明显标识", .require⟩
theorem cases_f48c7f0b6012_27 : Cases norm_f48c7f0b6012_27 .aligned .opposed := obligation _ _

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
-/
/- 原文节选　第十五条　市人民政府应当组织有关行业主管部门会同规划部门编制新能源机动车充电站、加气站等配套基础设施建设规划，加快相关配套基础设施建设，提高智能化运营水平。 -/
def norm_9fa3009e1518_15 : Norm := ⟨"市人民政府", "组织有关行业主管部门会同规划部门编制新能源机动车充电站、加气站等配套基础设施建设规划，加快相关配套基础设施建设，提高智能化运营水平", .require⟩
theorem cases_9fa3009e1518_15 : Cases norm_9fa3009e1518_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　机动车排放检验机构和维修机构的行业协会应当加强行业自律。 -/
def norm_9fa3009e1518_22 : Norm := ⟨"机动车排放检验机构和维修机构的行业协会", "加强行业自律", .require⟩
theorem cases_9fa3009e1518_22 : Cases norm_9fa3009e1518_22 .aligned .opposed := obligation _ _

/- 《合肥市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602
-/
/- 原文节选　第五条　各级人民政府必须加强对民兵、预备役工作的领导，统筹安排民兵、预备役工作，组织、监督有关部门和单位完成民兵、预备役工作任务。 -/
def norm_673b14dd35ed_5 : Norm := ⟨"各级人民政府", "加强对民兵、预备役工作的领导，统筹安排民兵、预备役工作，组织、监督有关部门和单位完成民兵、预备役工作任务", .require⟩
theorem cases_673b14dd35ed_5 : Cases norm_673b14dd35ed_5 .aligned .opposed := obligation _ _

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
-/
/- 原文节选　第八条　水工程建设单位和个人应当按划定的管理范围，依法办理土地确权发证手续。 -/
def norm_5f508ca6ec35_8 : Norm := ⟨"水工程建设单位和个人", "按划定的管理范围，依法办理土地确权发证手续", .require⟩
theorem cases_5f508ca6ec35_8 : Cases norm_5f508ca6ec35_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水工程管理单位应当保证正常供水、排水。 -/
def norm_5f508ca6ec35_19 : Norm := ⟨"水工程管理单位", "保证正常供水、排水", .require⟩
theorem cases_5f508ca6ec35_19 : Cases norm_5f508ca6ec35_19 .aligned .opposed := obligation _ _

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
-/
/- 原文节选　第二十条　供水企业应当加强对公共供水管网的建设和维护，并采用先进技术、工艺和手段，降低城镇供水漏损率。 -/
def norm_9dc5c5065217_20 : Norm := ⟨"供水企业", "加强对公共供水管网的建设和维护，并采用先进技术、工艺和手段，降低城镇供水漏损率", .require⟩
theorem cases_9dc5c5065217_20 : Cases norm_9dc5c5065217_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当加强全市水环境监测监控体系的建设与管理，逐步推行水环境监测监控体系建设与管理的市场化。 -/
def norm_9dc5c5065217_25 : Norm := ⟨"市人民政府", "加强全市水环境监测监控体系的建设与管理，逐步推行水环境监测监控体系建设与管理的市场化", .require⟩
theorem cases_9dc5c5065217_25 : Cases norm_9dc5c5065217_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　水行政部门应当会同有关部门编制水土保持规划，报同级人民政府批准实施。 -/
def norm_9dc5c5065217_43 : Norm := ⟨"水行政部门", "会同有关部门编制水土保持规划，报同级人民政府批准实施", .require⟩
theorem cases_9dc5c5065217_43 : Cases norm_9dc5c5065217_43 .aligned .opposed := obligation _ _

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
-/
/- 原文节选　第二十六条　市水行政主管部门应当会同市建设行政等有关部门编制全市节约用水规划，报市人民政府批准后组织实施。 -/
def norm_c6737056e579_26 : Norm := ⟨"市水行政主管部门", "会同市建设行政等有关部门编制全市节约用水规划，报市人民政府批准后组织实施", .require⟩
theorem cases_c6737056e579_26 : Cases norm_c6737056e579_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市发展改革部门应当会同市水行政主管部门和其他有关部门，根据水资源状况，制定本市工业、农业、服务业的投资项目指导目录。 -/
def norm_c6737056e579_28 : Norm := ⟨"市发展改革部门", "会同市水行政主管部门和其他有关部门，根据水资源状况，制定本市工业、农业、服务业的投资项目指导目录", .require⟩
theorem cases_c6737056e579_28 : Cases norm_c6737056e579_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　工业用水单位应当采取有效措施降低水的消耗量，增加循环用水次数，提高水的重复利用率。 -/
def norm_c6737056e579_29 : Norm := ⟨"工业用水单位", "采取有效措施降低水的消耗量，增加循环用水次数，提高水的重复利用率", .require⟩
theorem cases_c6737056e579_29 : Cases norm_c6737056e579_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水单位应当加强供水管网维护管理，提高供水管网监测和维护水平，保障供水管网的漏失率符合国家规定标准。 -/
def norm_c6737056e579_33 : Norm := ⟨"供水单位", "加强供水管网维护管理，提高供水管网监测和维护水平，保障供水管网的漏失率符合国家规定标准", .require⟩
theorem cases_c6737056e579_33 : Cases norm_c6737056e579_33 .aligned .opposed := obligation _ _

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
-/
/- 原文节选　第十四条　建设单位应当按照批准的工程建设方案和施工方案施工，并接受有管辖权限的水行政主管部门的监督检查。 -/
def norm_537a7c9d3a5a_14 : Norm := ⟨"建设单位", "按照批准的工程建设方案和施工方案施工，并接受有管辖权限的水行政主管部门的监督检查", .require⟩
theorem cases_537a7c9d3a5a_14 : Cases norm_537a7c9d3a5a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当建立河道断面水质考核责任制。 -/
def norm_537a7c9d3a5a_24 : Norm := ⟨"市人民政府", "建立河道断面水质考核责任制", .require⟩
theorem cases_537a7c9d3a5a_24 : Cases norm_537a7c9d3a5a_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　河长制办事机构应当在河长责任区域的显著位置设立公示牌，载明河长姓名、职责范围、河湖概况、管护目标和监督电话等内容，接受社会监督。 -/
def norm_537a7c9d3a5a_32 : Norm := ⟨"河长制办事机构", "在河长责任区域的显著位置设立公示牌，载明河长姓名、职责范围、河湖概况、管护目标和监督电话等内容，接受社会监督", .require⟩
theorem cases_537a7c9d3a5a_32 : Cases norm_537a7c9d3a5a_32 .aligned .opposed := obligation _ _

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
-/
/- 原文节选　第十七条　消防安全责任人和特有工种人员应当经过消防安全培训。 -/
def norm_d236f17a97c9_17 : Norm := ⟨"消防安全责任人和特有工种人员", "经过消防安全培训", .require⟩
theorem cases_d236f17a97c9_17 : Cases norm_d236f17a97c9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建设工程施工单位应当明确施工现场消防安全责任，落实消防安全管理制度，设置符合规定的消防车通道和临时消防给水设施，并保持消防车通道畅通，配备必要的灭火器材，规范用火用电，消除火灾隐患。 -/
def norm_d236f17a97c9_27 : Norm := ⟨"建设工程施工单位", "明确施工现场消防安全责任，落实消防安全管理制度，设置符合规定的消防车通道和临时消防给水设施，并保持消防车通道畅通，配备必要的灭火器材，规范用火用电，消除火灾隐患", .require⟩
theorem cases_d236f17a97c9_27 : Cases norm_d236f17a97c9_27 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　发生火灾的单位和有关人员应当保护灾后现场，协助消防救援机构调查。 -/
def norm_d236f17a97c9_51 : Norm := ⟨"发生火灾的单位和有关人员", "保护灾后现场，协助消防救援机构调查", .require⟩
theorem cases_d236f17a97c9_51 : Cases norm_d236f17a97c9_51 .aligned .opposed := obligation _ _

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
-/
/- 原文节选　第三条　市人民政府应当加强全市燃放烟花爆竹安全管理工作，建立燃放烟花爆竹安全管理联席会议制度，强化联防联控长效工作机制，完善燃放烟花爆竹安全管理工作责任制及考核问责机制，并将燃放烟花爆竹安全管理作为文明创建和社会治安综合治理的重要内容，纳入政府目标管理考核范围。 -/
def norm_4538fa36d0d2_3 : Norm := ⟨"市人民政府", "加强全市燃放烟花爆竹安全管理工作，建立燃放烟花爆竹安全管理联席会议制度，强化联防联控长效工作机制，完善燃放烟花爆竹安全管理工作责任制及考核问责机制，并将燃放烟花爆竹安全管理作为文明创建和社会治安综合治理的重要内容，纳入政府目标管理考核范围", .require⟩
theorem cases_4538fa36d0d2_3 : Cases norm_4538fa36d0d2_3 .aligned .opposed := obligation _ _

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
-/
/- 原文节选　第十六条　燃气经营企业应当具备国家规定的条件，并取得县（市）区城乡建设行政主管部门核发的燃气经营许可证。 -/
def norm_4025f028eb97_16 : Norm := ⟨"燃气经营企业", "具备国家规定的条件，并取得县（市）区城乡建设行政主管部门核发的燃气经营许可证", .require⟩
theorem cases_4025f028eb97_16 : Cases norm_4025f028eb97_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　燃气经营企业应当提供多种方便用户的收费方式，供用户自行选择，并提供规范的票据。 -/
def norm_4025f028eb97_27 : Norm := ⟨"燃气经营企业", "提供多种方便用户的收费方式，供用户自行选择，并提供规范的票据", .require⟩
theorem cases_4025f028eb97_27 : Cases norm_4025f028eb97_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城乡建设行政主管部门应当会同城乡规划等有关部门依法划定燃气设施保护范围，并向社会公布。 -/
def norm_4025f028eb97_30 : Norm := ⟨"城乡建设行政主管部门", "会同城乡规划等有关部门依法划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_4025f028eb97_30 : Cases norm_4025f028eb97_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　燃气经营企业应当在市政燃气管网等场所和设施上设置醒目的安全警示或者安全保护标志，定时进行巡回检查，并做好安全检查记录。 -/
def norm_4025f028eb97_31 : Norm := ⟨"燃气经营企业", "在市政燃气管网等场所和设施上设置醒目的安全警示或者安全保护标志，定时进行巡回检查，并做好安全检查记录", .require⟩
theorem cases_4025f028eb97_31 : Cases norm_4025f028eb97_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营企业应当向社会公布应急电话，配备专兼职应急队伍或者人员，实行二十四小时值班制度，并配置必要的应急装备、器材。 -/
def norm_4025f028eb97_36 : Norm := ⟨"燃气经营企业", "向社会公布应急电话，配备专兼职应急队伍或者人员，实行二十四小时值班制度，并配置必要的应急装备、器材", .require⟩
theorem cases_4025f028eb97_36 : Cases norm_4025f028eb97_36 .aligned .opposed := obligation _ _

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
-/
/- 原文节选　第六条　市自然资源和规划部门应当会同卫生健康行政主管部门，根据人口流量、人口密度、年献血人次、服务区域、医疗资源配置和交通条件等情况制定献血屋设置规划，并报同级人民政府同意后实施。 -/
def norm_4563cd8632d4_6 : Norm := ⟨"市自然资源和规划部门", "会同卫生健康行政主管部门，根据人口流量、人口密度、年献血人次、服务区域、医疗资源配置和交通条件等情况制定献血屋设置规划，并报同级人民政府同意后实施", .require⟩
theorem cases_4563cd8632d4_6 : Cases norm_4563cd8632d4_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县（市）区人民政府应当按照市卫生健康行政主管部门的要求，确定流动采血车停放地点。 -/
def norm_4563cd8632d4_8 : Norm := ⟨"县（市）区人民政府", "按照市卫生健康行政主管部门的要求，确定流动采血车停放地点", .require⟩
theorem cases_4563cd8632d4_8 : Cases norm_4563cd8632d4_8 .aligned .opposed := obligation _ _

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
-/
/- 原文节选　第四条　市人民政府应当加强环城公园的保护工作，保障对环城公园保护管理经费的投入。 -/
def norm_f0ff3d26269a_4 : Norm := ⟨"市人民政府", "加强环城公园的保护工作，保障对环城公园保护管理经费的投入", .require⟩
theorem cases_f0ff3d26269a_4 : Cases norm_f0ff3d26269a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自在环城公园内占用绿地或者砍伐、移植树木。 -/
def norm_f0ff3d26269a_15 : Norm := ⟨"任何单位和个人", "擅自在环城公园内占用绿地或者砍伐、移植树木", .forbid⟩
theorem cases_f0ff3d26269a_15 : Cases norm_f0ff3d26269a_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　环城公园管理机构应当在景区、景点设置标志、路标和安全警示等标牌。 -/
def norm_f0ff3d26269a_22 : Norm := ⟨"环城公园管理机构", "在景区、景点设置标志、路标和安全警示等标牌", .require⟩
theorem cases_f0ff3d26269a_22 : Cases norm_f0ff3d26269a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　环城公园管理机构应当组织清扫保洁人员对景区内的道路、广场、桥梁、园林建筑等进行清扫、保洁，及时清除垃圾，保持环境的清洁。 -/
def norm_f0ff3d26269a_23 : Norm := ⟨"环城公园管理机构", "组织清扫保洁人员对景区内的道路、广场、桥梁、园林建筑等进行清扫、保洁，及时清除垃圾，保持环境的清洁", .require⟩
theorem cases_f0ff3d26269a_23 : Cases norm_f0ff3d26269a_23 .aligned .opposed := obligation _ _

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
-/
/- 原文节选　第三十四条　市人民政府应当依据本条例制定相应的实施细则。 -/
def norm_e29b95f24a95_34 : Norm := ⟨"市人民政府", "依据本条例制定相应的实施细则", .require⟩
theorem cases_e29b95f24a95_34 : Cases norm_e29b95f24a95_34 .aligned .opposed := obligation _ _

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
-/
/- 原文节选　第十四条　市人民政府应当加强知识产权快速协同保护，开展快速审查、快速确权、快速维权一站式服务，建立行政机关、司法机关、仲裁机构、调解组织和公证机构等共同参与的知识产权协同保护机制。 -/
def norm_f5d3abf38a96_14 : Norm := ⟨"市人民政府", "加强知识产权快速协同保护，开展快速审查、快速确权、快速维权一站式服务，建立行政机关、司法机关、仲裁机构、调解组织和公证机构等共同参与的知识产权协同保护机制", .require⟩
theorem cases_f5d3abf38a96_14 : Cases norm_f5d3abf38a96_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市知识产权主管部门应当会同有关部门制定电子商务知识产权保护措施，规范电子商务平台经营者的侵权投诉处理行为。 -/
def norm_f5d3abf38a96_18 : Norm := ⟨"市知识产权主管部门", "会同有关部门制定电子商务知识产权保护措施，规范电子商务平台经营者的侵权投诉处理行为", .require⟩
theorem cases_f5d3abf38a96_18 : Cases norm_f5d3abf38a96_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市知识产权主管部门应当会同有关部门逐步建立重大经济科技活动知识产权分析评议工作机制。 -/
def norm_f5d3abf38a96_24 : Norm := ⟨"市知识产权主管部门", "会同有关部门逐步建立重大经济科技活动知识产权分析评议工作机制", .require⟩
theorem cases_f5d3abf38a96_24 : Cases norm_f5d3abf38a96_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立知识产权交易、运营等服务平台，并与有关行业、产业信息服务平台互联互通，推进知识产权与创新资源、产业发展、金融资本融合。 -/
def norm_f5d3abf38a96_30 : Norm := ⟨"市人民政府", "建立知识产权交易、运营等服务平台，并与有关行业、产业信息服务平台互联互通，推进知识产权与创新资源、产业发展、金融资本融合", .require⟩
theorem cases_f5d3abf38a96_30 : Cases norm_f5d3abf38a96_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立知识产权金融创新工作机制，建立政府资金引导、社会资本参与、市场化运作的知识产权投资融资体系。 -/
def norm_f5d3abf38a96_31 : Norm := ⟨"市人民政府", "建立知识产权金融创新工作机制，建立政府资金引导、社会资本参与、市场化运作的知识产权投资融资体系", .require⟩
theorem cases_f5d3abf38a96_31 : Cases norm_f5d3abf38a96_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市知识产权主管部门应当会同有关部门加强知识产权公共服务规范化、标准化建设，明确服务事项和范围。 -/
def norm_f5d3abf38a96_42 : Norm := ⟨"市知识产权主管部门", "会同有关部门加强知识产权公共服务规范化、标准化建设，明确服务事项和范围", .require⟩
theorem cases_f5d3abf38a96_42 : Cases norm_f5d3abf38a96_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当建设创新法务区，为知识产权保护提供高端法律服务。 -/
def norm_f5d3abf38a96_43 : Norm := ⟨"市人民政府", "建设创新法务区，为知识产权保护提供高端法律服务", .require⟩
theorem cases_f5d3abf38a96_43 : Cases norm_f5d3abf38a96_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　税务部门应当落实国家有关知识产权税收优惠政策。 -/
def norm_f5d3abf38a96_47 : Norm := ⟨"税务部门", "落实国家有关知识产权税收优惠政策", .require⟩
theorem cases_f5d3abf38a96_47 : Cases norm_f5d3abf38a96_47 .aligned .opposed := obligation _ _

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
-/
/- 原文节选　第九条　企业应当结合技术创新和职工技能培训组织开展科普活动，提高职工的科学文化素质。 -/
def norm_b98b59b26b32_9 : Norm := ⟨"企业", "结合技术创新和职工技能培训组织开展科普活动，提高职工的科学文化素质", .require⟩
theorem cases_b98b59b26b32_9 : Cases norm_b98b59b26b32_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市科学技术协会应当会同有关部门建立科普评估制度，建立科普评估指标体系、科普监测工作网络，对科普场馆运行情况、科普项目和重大科普活动的开展情况进行评估。 -/
def norm_b98b59b26b32_26 : Norm := ⟨"市科学技术协会", "会同有关部门建立科普评估制度，建立科普评估指标体系、科普监测工作网络，对科普场馆运行情况、科普项目和重大科普活动的开展情况进行评估", .require⟩
theorem cases_b98b59b26b32_26 : Cases norm_b98b59b26b32_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市科学技术协会以及有关部门应当建立科普志愿者组织管理制度，加强科普志愿服务组织和队伍建设，开展科普志愿服务培训和经验推广等工作。 -/
def norm_b98b59b26b32_28 : Norm := ⟨"市科学技术协会以及有关部门", "建立科普志愿者组织管理制度，加强科普志愿服务组织和队伍建设，开展科普志愿服务培训和经验推广等工作", .require⟩
theorem cases_b98b59b26b32_28 : Cases norm_b98b59b26b32_28 .aligned .opposed := obligation _ _

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
-/
/- 原文节选　第十条　统计人员应当参加统计专业知识的培训，掌握应有的统计工作技能。 -/
def norm_5a98621ecafb_10 : Norm := ⟨"统计人员", "参加统计专业知识的培训，掌握应有的统计工作技能", .require⟩
theorem cases_5a98621ecafb_10 : Cases norm_5a98621ecafb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　统计行政主管部门应当及时收集统计调查对象的设立、变更、注销等资料，质量技术监督、工商行政管理、税务、民政、人事和其他有关部门有义务及时提供。 -/
def norm_5a98621ecafb_16 : Norm := ⟨"统计行政主管部门", "及时收集统计调查对象的设立、变更、注销等资料，质量技术监督、工商行政管理、税务、民政、人事和其他有关部门有义务及时提供", .require⟩
theorem cases_5a98621ecafb_16 : Cases norm_5a98621ecafb_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　统计行政主管部门应当加强统计执法检查工作，依法行使统计监督权，查处统计违法行为。 -/
def norm_5a98621ecafb_22 : Norm := ⟨"统计行政主管部门", "加强统计执法检查工作，依法行使统计监督权，查处统计违法行为", .require⟩
theorem cases_5a98621ecafb_22 : Cases norm_5a98621ecafb_22 .aligned .opposed := obligation _ _

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
-/
/- 原文节选　第八条　市人民政府城乡建设行政主管部门应当依据国民经济社会发展规划，结合城市建设和经济发展的实际需要，组织编制本市绿色建筑发展规划，报市人民政府批准后实施。 -/
def norm_70211215ceab_8 : Norm := ⟨"市人民政府城乡建设行政主管部门", "依据国民经济社会发展规划，结合城市建设和经济发展的实际需要，组织编制本市绿色建筑发展规划，报市人民政府批准后实施", .require⟩
theorem cases_70211215ceab_8 : Cases norm_70211215ceab_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　施工单位应当按照施工图设计文件和有关施工技术规范编制绿色建筑专项施工方案并组织实施。 -/
def norm_70211215ceab_15 : Norm := ⟨"施工单位", "按照施工图设计文件和有关施工技术规范编制绿色建筑专项施工方案并组织实施", .require⟩
theorem cases_70211215ceab_15 : Cases norm_70211215ceab_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当在建设项目施工和销售现场，明示该项目的绿色建筑等级、技术指标、技术措施、保护要求、保修期限等内容，并在销售合同、质量保证书和使用说明书中载明。 -/
def norm_70211215ceab_18 : Norm := ⟨"建设单位", "在建设项目施工和销售现场，明示该项目的绿色建筑等级、技术指标、技术措施、保护要求、保修期限等内容，并在销售合同、质量保证书和使用说明书中载明", .require⟩
theorem cases_70211215ceab_18 : Cases norm_70211215ceab_18 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市人民政府应当依据本条例制定相应的实施细则。 -/
def norm_70211215ceab_55 : Norm := ⟨"市人民政府", "依据本条例制定相应的实施细则", .require⟩
theorem cases_70211215ceab_55 : Cases norm_70211215ceab_55 .aligned .opposed := obligation _ _

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
-/
/- 原文节选　第十六条　公安机关交通管理部门和农业（农业机械）主管部门应当建立拖拉机、变型拖拉机以及驾驶人的登记、检验、考试、发证、交通违法和交通事故处理等信息共享机制。 -/
def norm_c8b59d605363_16 : Norm := ⟨"公安机关交通管理部门和农业（农业机械）主管部门", "建立拖拉机、变型拖拉机以及驾驶人的登记、检验、考试、发证、交通违法和交通事故处理等信息共享机制", .require⟩
theorem cases_c8b59d605363_16 : Cases norm_c8b59d605363_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　单位和个人不得占用道路打谷、晾晒物品、堆物作业和其他妨碍道路交通安全的活动。 -/
def norm_c8b59d605363_21 : Norm := ⟨"单位和个人", "占用道路打谷、晾晒物品、堆物作业和其他妨碍道路交通安全的活动", .forbid⟩
theorem cases_c8b59d605363_21 : Cases norm_c8b59d605363_21 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　公安机关交通管理部门应当每年对学校、企业等有关单位开展道路交通安全法律法规等方面的宣传教育。 -/
def norm_c8b59d605363_40 : Norm := ⟨"公安机关交通管理部门", "每年对学校、企业等有关单位开展道路交通安全法律法规等方面的宣传教育", .require⟩
theorem cases_c8b59d605363_40 : Cases norm_c8b59d605363_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　公安机关交通管理部门应当建立举报交通肇事逃逸事故奖励制度。 -/
def norm_c8b59d605363_45 : Norm := ⟨"公安机关交通管理部门", "建立举报交通肇事逃逸事故奖励制度", .require⟩
theorem cases_c8b59d605363_45 : Cases norm_c8b59d605363_45 .aligned .opposed := obligation _ _

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
-/
/- 原文节选　第十一条　市人民政府应当建立覆盖本市行政区域的地震监测网络。 -/
def norm_4c977261ece8_11 : Norm := ⟨"市人民政府", "建立覆盖本市行政区域的地震监测网络", .require⟩
theorem cases_4c977261ece8_11 : Cases norm_4c977261ece8_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　建设单位应当将建设工程的地震安全性评价业务委托具备相应资质的单位承担。 -/
def norm_4c977261ece8_20 : Norm := ⟨"建设单位", "将建设工程的地震安全性评价业务委托具备相应资质的单位承担", .require⟩
theorem cases_4c977261ece8_20 : Cases norm_4c977261ece8_20 .aligned .opposed := obligation _ _

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
-/
/- 原文节选　第五条　相关行业组织应当加强行业自律，组织制定非机动车安全管理行业规范，引导、协调、监督会员单位依法从事非机动车生产、销售、回收等经营活动，协助政府有关部门做好非机动车安全管理工作。 -/
def norm_a761f4bb454d_5 : Norm := ⟨"相关行业组织", "加强行业自律，组织制定非机动车安全管理行业规范，引导、协调、监督会员单位依法从事非机动车生产、销售、回收等经营活动，协助政府有关部门做好非机动车安全管理工作", .require⟩
theorem cases_a761f4bb454d_5 : Cases norm_a761f4bb454d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（市）区人民政府应当组织有关部门划定本辖区的非机动车停放场地，设置明显标识。 -/
def norm_a761f4bb454d_15 : Norm := ⟨"县（市）区人民政府", "组织有关部门划定本辖区的非机动车停放场地，设置明显标识", .require⟩
theorem cases_a761f4bb454d_15 : Cases norm_a761f4bb454d_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　交通运输部门应当建立总量控制、动态管理和淘汰机制以及行业信息服务平台，实施服务质量评价制度，督促互联网租赁非机动车运营企业落实管理主体责任。 -/
def norm_a761f4bb454d_23 : Norm := ⟨"交通运输部门", "建立总量控制、动态管理和淘汰机制以及行业信息服务平台，实施服务质量评价制度，督促互联网租赁非机动车运营企业落实管理主体责任", .require⟩
theorem cases_a761f4bb454d_23 : Cases norm_a761f4bb454d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市城市管理部门应当制定互联网租赁非机动车停放点位设置技术要求。 -/
def norm_a761f4bb454d_25 : Norm := ⟨"市城市管理部门", "制定互联网租赁非机动车停放点位设置技术要求", .require⟩
theorem cases_a761f4bb454d_25 : Cases norm_a761f4bb454d_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
