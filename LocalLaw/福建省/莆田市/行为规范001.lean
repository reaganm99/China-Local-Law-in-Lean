import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
-/
/- 原文节选　第四条　本市各级人民政府应当建立健全河湖林田长工作机制，将河湖林田长制工作经费纳入本级预算。 -/
def norm_684c6c0030a3_4 : Norm := ⟨"本市各级人民政府", "建立健全河湖林田长工作机制，将河湖林田长制工作经费纳入本级预算", .require⟩
theorem cases_684c6c0030a3_4 : Cases norm_684c6c0030a3_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当建立全市统一的河湖林田管理信息化平台，推动相关数据资源共建共享，实现信息共享、协同治理、智能预警。 -/
def norm_684c6c0030a3_12 : Norm := ⟨"市人民政府", "建立全市统一的河湖林田管理信息化平台，推动相关数据资源共建共享，实现信息共享、协同治理、智能预警", .require⟩
theorem cases_684c6c0030a3_12 : Cases norm_684c6c0030a3_12 .aligned .opposed := obligation _ _

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
-/
/- 原文节选　第五条　市人民政府应当加强对东圳库区水环境保护工作的领导。 -/
def norm_e06f906e2bcf_5 : Norm := ⟨"市人民政府", "加强对东圳库区水环境保护工作的领导", .require⟩
theorem cases_e06f906e2bcf_5 : Cases norm_e06f906e2bcf_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府和有关部门应当加强东圳库区水环境保护的宣传教育。 -/
def norm_e06f906e2bcf_8 : Norm := ⟨"各级人民政府和有关部门", "加强东圳库区水环境保护的宣传教育", .require⟩
theorem cases_e06f906e2bcf_8 : Cases norm_e06f906e2bcf_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府以及城厢区人民政府应当依法组织一级保护区内的居民限期迁出，搬迁和补偿安置的具体方案由市人民政府制定。 -/
def norm_e06f906e2bcf_15 : Norm := ⟨"市人民政府以及城厢区人民政府", "依法组织一级保护区内的居民限期迁出，搬迁和补偿安置的具体方案由市人民政府制定", .require⟩
theorem cases_e06f906e2bcf_15 : Cases norm_e06f906e2bcf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（区）人民政府应当加强东圳库区垃圾处理系统建设，全面推行垃圾分类制度。 -/
def norm_e06f906e2bcf_16 : Norm := ⟨"县（区）人民政府", "加强东圳库区垃圾处理系统建设，全面推行垃圾分类制度", .require⟩
theorem cases_e06f906e2bcf_16 : Cases norm_e06f906e2bcf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县（区）人民政府应当加强东圳库区的污水收集管网和污水集中处理设施建设，逐步扩大污水收集管网的覆盖面。 -/
def norm_e06f906e2bcf_17 : Norm := ⟨"县（区）人民政府", "加强东圳库区的污水收集管网和污水集中处理设施建设，逐步扩大污水收集管网的覆盖面", .require⟩
theorem cases_e06f906e2bcf_17 : Cases norm_e06f906e2bcf_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府应当在东圳库区的道路、桥梁等交通穿越区域建设路面、桥面污水收集处理设施和防撞护栏、事故导流槽、应急池等安全防护设施。 -/
def norm_e06f906e2bcf_20 : Norm := ⟨"县（区）人民政府", "在东圳库区的道路、桥梁等交通穿越区域建设路面、桥面污水收集处理设施和防撞护栏、事故导流槽、应急池等安全防护设施", .require⟩
theorem cases_e06f906e2bcf_20 : Cases norm_e06f906e2bcf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　水行政主管部门应当定期对一级保护区的水域和入库溪流进行生态疏浚，并对清理的淤泥进行综合利用或者妥善处置，防止造成水体污染。 -/
def norm_e06f906e2bcf_21 : Norm := ⟨"水行政主管部门", "定期对一级保护区的水域和入库溪流进行生态疏浚，并对清理的淤泥进行综合利用或者妥善处置，防止造成水体污染", .require⟩
theorem cases_e06f906e2bcf_21 : Cases norm_e06f906e2bcf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立健全东圳库区生态保护补偿机制，确定合理的补偿范围和标准，并与水环境保护目标责任制考核相挂钩。 -/
def norm_e06f906e2bcf_22 : Norm := ⟨"市人民政府", "建立健全东圳库区生态保护补偿机制，确定合理的补偿范围和标准，并与水环境保护目标责任制考核相挂钩", .require⟩
theorem cases_e06f906e2bcf_22 : Cases norm_e06f906e2bcf_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　林业和水行政主管部门应当在东圳库区的荒山、荒地有计划地进行植树造林，防止水土流失。 -/
def norm_e06f906e2bcf_24 : Norm := ⟨"林业和水行政主管部门", "在东圳库区的荒山、荒地有计划地进行植树造林，防止水土流失", .require⟩
theorem cases_e06f906e2bcf_24 : Cases norm_e06f906e2bcf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市水行政主管部门应当在一级保护区的环库沿岸和溪流入库口等重要区域建设库滨带生态治理工程，采取人工湿地、水源涵养林、植被缓冲带和隔离带等相结合的治理措施，拦截陆域面源污染，净化入库溪流水质。 -/
def norm_e06f906e2bcf_26 : Norm := ⟨"市水行政主管部门", "在一级保护区的环库沿岸和溪流入库口等重要区域建设库滨带生态治理工程，采取人工湿地、水源涵养林、植被缓冲带和隔离带等相结合的治理措施，拦截陆域面源污染，净化入库溪流水质", .require⟩
theorem cases_e06f906e2bcf_26 : Cases norm_e06f906e2bcf_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　东圳水库管理机构应当制定生态养鱼规划，实施有利于净化水质的鱼苗投放计划，加强对外来水生物种的监测和管理，保持水生物种的多样性。 -/
def norm_e06f906e2bcf_27 : Norm := ⟨"东圳水库管理机构", "制定生态养鱼规划，实施有利于净化水质的鱼苗投放计划，加强对外来水生物种的监测和管理，保持水生物种的多样性", .require⟩
theorem cases_e06f906e2bcf_27 : Cases norm_e06f906e2bcf_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市生态环境主管部门应当在东圳库区内的跨县（区）流域交界断面设置在线监测点，并与全市生态环境监测网络联网，收集的监测数据作为流域交界断面水质交接责任制考核的主要依据。 -/
def norm_e06f906e2bcf_33 : Norm := ⟨"市生态环境主管部门", "在东圳库区内的跨县（区）流域交界断面设置在线监测点，并与全市生态环境监测网络联网，收集的监测数据作为流域交界断面水质交接责任制考核的主要依据", .require⟩
theorem cases_e06f906e2bcf_33 : Cases norm_e06f906e2bcf_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市生态环境主管部门应当会同市水行政主管部门定期对东圳库区水量、水质、监测监控、监督管理等情况进行综合评估，并向库长报告。 -/
def norm_e06f906e2bcf_36 : Norm := ⟨"市生态环境主管部门", "会同市水行政主管部门定期对东圳库区水量、水质、监测监控、监督管理等情况进行综合评估，并向库长报告", .require⟩
theorem cases_e06f906e2bcf_36 : Cases norm_e06f906e2bcf_36 .aligned .opposed := obligation _ _

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
-/
/- 原文节选　第十条　常务委员会法制工作委员会应当会同有关专门委员会、常务委员会其他工作机构、市人民政府司法行政部门，在广泛征求社会各方面意见的基础上，负责编制立法规划和年度立法计划。 -/
def norm_2653133ec44d_10 : Norm := ⟨"常务委员会法制工作委员会", "会同有关专门委员会、常务委员会其他工作机构、市人民政府司法行政部门，在广泛征求社会各方面意见的基础上，负责编制立法规划和年度立法计划", .require⟩
theorem cases_2653133ec44d_10 : Cases norm_2653133ec44d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会工作机构应当根据年度立法计划向起草单位发送立项通知书，明确法规需要重点解决的问题和拟提请常务委员会会议审议的时间，督促落实年度立法计划。 -/
def norm_2653133ec44d_11 : Norm := ⟨"常务委员会工作机构", "根据年度立法计划向起草单位发送立项通知书，明确法规需要重点解决的问题和拟提请常务委员会会议审议的时间，督促落实年度立法计划", .require⟩
theorem cases_2653133ec44d_11 : Cases norm_2653133ec44d_11 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　常务委员会应当完善备案审查工作机制，细化审查内容，规范审查程序，综合运用依申请审查、主动审查、专项审查、移送审查和联合审查等方式，依法开展审查工作。 -/
def norm_2653133ec44d_50 : Norm := ⟨"常务委员会", "完善备案审查工作机制，细化审查内容，规范审查程序，综合运用依申请审查、主动审查、专项审查、移送审查和联合审查等方式，依法开展审查工作", .require⟩
theorem cases_2653133ec44d_50 : Cases norm_2653133ec44d_50 .aligned .opposed := obligation _ _

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
-/
/- 原文节选　第七条　卫生健康部门应当会同医疗保障部门建立完善双向转诊管理办法和服务标准，规范转诊程序，优化转诊流程，逐步实现不同级别、不同类别医疗机构之间的有序转诊。 -/
def norm_ead69f0e87cd_7 : Norm := ⟨"卫生健康部门", "会同医疗保障部门建立完善双向转诊管理办法和服务标准，规范转诊程序，优化转诊流程，逐步实现不同级别、不同类别医疗机构之间的有序转诊", .require⟩
theorem cases_ead69f0e87cd_7 : Cases norm_ead69f0e87cd_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　卫生健康部门应当明确和落实各级各类医疗机构诊疗服务功能，完善治疗、康复、长期护理服务链，为患者提供科学、适宜、连续性的诊疗服务。 -/
def norm_ead69f0e87cd_8 : Norm := ⟨"卫生健康部门", "明确和落实各级各类医疗机构诊疗服务功能，完善治疗、康复、长期护理服务链，为患者提供科学、适宜、连续性的诊疗服务", .require⟩
theorem cases_ead69f0e87cd_8 : Cases norm_ead69f0e87cd_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　卫生健康部门应当引导各级各类医疗机构建立目标明确、权责清晰的分工协作机制，促进优质医疗资源下沉，优化医疗资源配置。 -/
def norm_ead69f0e87cd_9 : Norm := ⟨"卫生健康部门", "引导各级各类医疗机构建立目标明确、权责清晰的分工协作机制，促进优质医疗资源下沉，优化医疗资源配置", .require⟩
theorem cases_ead69f0e87cd_9 : Cases norm_ead69f0e87cd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　卫生健康部门应当会同医疗保障等部门，以基层医疗卫生机构为主要平台，建立以全科医生为主体、全科专科有效联动、医防有机融合的家庭医生签约服务制度。 -/
def norm_ead69f0e87cd_10 : Norm := ⟨"卫生健康部门", "会同医疗保障等部门，以基层医疗卫生机构为主要平台，建立以全科医生为主体、全科专科有效联动、医防有机融合的家庭医生签约服务制度", .require⟩
theorem cases_ead69f0e87cd_10 : Cases norm_ead69f0e87cd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生健康部门应当推进联合病房建设，建立健全联合病房设置、运行、退出等机制，构建新型区域分级诊疗服务体系。 -/
def norm_ead69f0e87cd_11 : Norm := ⟨"卫生健康部门", "推进联合病房建设，建立健全联合病房设置、运行、退出等机制，构建新型区域分级诊疗服务体系", .require⟩
theorem cases_ead69f0e87cd_11 : Cases norm_ead69f0e87cd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　基层医疗卫生机构应当逐步提高康复、护理床位比例，根据自身条件和服务需求设置老年护理、安宁疗护床位，开展医养结合服务。 -/
def norm_ead69f0e87cd_12 : Norm := ⟨"基层医疗卫生机构", "逐步提高康复、护理床位比例，根据自身条件和服务需求设置老年护理、安宁疗护床位，开展医养结合服务", .require⟩
theorem cases_ead69f0e87cd_12 : Cases norm_ead69f0e87cd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　基层医疗卫生机构应当坚持中西医并重，扩大中医药服务供给，在治未病、疾病治疗、康复等领域规范开展中医药服务。 -/
def norm_ead69f0e87cd_13 : Norm := ⟨"基层医疗卫生机构", "坚持中西医并重，扩大中医药服务供给，在治未病、疾病治疗、康复等领域规范开展中医药服务", .require⟩
theorem cases_ead69f0e87cd_13 : Cases norm_ead69f0e87cd_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　医疗保障部门应当将符合条件的基层医疗卫生机构纳入基本医疗保险定点范围，完善紧密型县域医疗卫生共同体基本医疗保险基金总额付费、结余留用、合理超支分担机制，推进分级诊疗基本医疗保险支付方式改革。 -/
def norm_ead69f0e87cd_15 : Norm := ⟨"医疗保障部门", "将符合条件的基层医疗卫生机构纳入基本医疗保险定点范围，完善紧密型县域医疗卫生共同体基本医疗保险基金总额付费、结余留用、合理超支分担机制，推进分级诊疗基本医疗保险支付方式改革", .require⟩
theorem cases_ead69f0e87cd_15 : Cases norm_ead69f0e87cd_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市卫生健康部门应当会同市医疗保障部门建立药品供应保障上下联动机制，合理确定基层医疗卫生机构配备使用的药品品种和数量，加强基层医疗卫生机构与二级以上医疗机构用药目录衔接，提高慢性病、常见病基层就诊的用药便利性，推进医疗联合体内药品供应和药学服务同质化。 -/
def norm_ead69f0e87cd_16 : Norm := ⟨"市卫生健康部门", "会同市医疗保障部门建立药品供应保障上下联动机制，合理确定基层医疗卫生机构配备使用的药品品种和数量，加强基层医疗卫生机构与二级以上医疗机构用药目录衔接，提高慢性病、常见病基层就诊的用药便利性，推进医疗联合体内药品供应和药学服务同质化", .require⟩
theorem cases_ead69f0e87cd_16 : Cases norm_ead69f0e87cd_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市卫生健康部门应当建立基层医疗卫生人员培训、定期免费进修和全科医生培养制度。 -/
def norm_ead69f0e87cd_18 : Norm := ⟨"市卫生健康部门", "建立基层医疗卫生人员培训、定期免费进修和全科医生培养制度", .require⟩
theorem cases_ead69f0e87cd_18 : Cases norm_ead69f0e87cd_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当加强分级诊疗制度和政策宣传普及，引导全社会树立科学、理性、有序的就医理念，推动形成科学有效的分级诊疗格局。 -/
def norm_ead69f0e87cd_20 : Norm := ⟨"各级人民政府", "加强分级诊疗制度和政策宣传普及，引导全社会树立科学、理性、有序的就医理念，推动形成科学有效的分级诊疗格局", .require⟩
theorem cases_ead69f0e87cd_20 : Cases norm_ead69f0e87cd_20 .aligned .opposed := obligation _ _

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
-/
/- 原文节选　第五条　市人民政府应当建立历史文化名城保护工作协调机构，负责统筹协调名城保护工作，建立完善名城保护工作考核机制，研究名城保护工作的重大事项。 -/
def norm_13d559671429_5 : Norm := ⟨"市人民政府", "建立历史文化名城保护工作协调机构，负责统筹协调名城保护工作，建立完善名城保护工作考核机制，研究名城保护工作的重大事项", .require⟩
theorem cases_13d559671429_5 : Cases norm_13d559671429_5 .aligned .opposed := obligation _ _

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
-/
/- 原文节选　第六条　任何单位和个人应当自觉维护城乡环境卫生，对破坏城乡环境卫生、损坏环境卫生设施的行为有权劝阻和举报。 -/
def norm_eed03bb2e2ef_6 : Norm := ⟨"任何单位和个人", "自觉维护城乡环境卫生，对破坏城乡环境卫生、损坏环境卫生设施的行为有权劝阻和举报", .require⟩
theorem cases_eed03bb2e2ef_6 : Cases norm_eed03bb2e2ef_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　餐饮经营者应当设置符合标准的餐厨垃圾收集容器、油水分离器、油水隔油池等设施，产生的餐厨垃圾实行统一收运、集中处理。 -/
def norm_eed03bb2e2ef_16 : Norm := ⟨"餐饮经营者", "设置符合标准的餐厨垃圾收集容器、油水分离器、油水隔油池等设施，产生的餐厨垃圾实行统一收运、集中处理", .require⟩
theorem cases_eed03bb2e2ef_16 : Cases norm_eed03bb2e2ef_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市城乡环境卫生主管部门应当会同发展和改革、财政、自然资源、生态环境等部门，根据国土空间规划和环境卫生设施设置标准，编制城乡环境卫生设施布局专项规划和年度建设计划，按照规定程序报批后组织实施。 -/
def norm_eed03bb2e2ef_26 : Norm := ⟨"市城乡环境卫生主管部门", "会同发展和改革、财政、自然资源、生态环境等部门，根据国土空间规划和环境卫生设施设置标准，编制城乡环境卫生设施布局专项规划和年度建设计划，按照规定程序报批后组织实施", .require⟩
theorem cases_eed03bb2e2ef_26 : Cases norm_eed03bb2e2ef_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县（区）人民政府应当加快城镇雨污管道和污水处理设施建设，提高城乡排水和污水处理能力。 -/
def norm_eed03bb2e2ef_29 : Norm := ⟨"县（区）人民政府", "加快城镇雨污管道和污水处理设施建设，提高城乡排水和污水处理能力", .require⟩
theorem cases_eed03bb2e2ef_29 : Cases norm_eed03bb2e2ef_29 .aligned .opposed := obligation _ _

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
-/
/- 原文节选　第九条　住房和城乡建设主管部门应当会同自然资源、水行政、城市管理、生态环境、农业农村等主管部门编制城市内河管理专项规划，报本级人民政府批准后公布实施。 -/
def norm_af721c0a1854_9 : Norm := ⟨"住房和城乡建设主管部门", "会同自然资源、水行政、城市管理、生态环境、农业农村等主管部门编制城市内河管理专项规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_af721c0a1854_9 : Cases norm_af721c0a1854_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住房和城乡建设主管部门应当会同自然资源、水行政、城市管理、生态环境、农业农村等主管部门根据城市内河管理专项规划编制城市内河整治分期实施方案，并制定城市内河整治年度计划，明确整治项目的名称、内容、实施主体、期限和资金筹措等，报本级人民政府批准后实施。 -/
def norm_af721c0a1854_10 : Norm := ⟨"住房和城乡建设主管部门", "会同自然资源、水行政、城市管理、生态环境、农业农村等主管部门根据城市内河管理专项规划编制城市内河整治分期实施方案，并制定城市内河整治年度计划，明确整治项目的名称、内容、实施主体、期限和资金筹措等，报本级人民政府批准后实施", .require⟩
theorem cases_af721c0a1854_10 : Cases norm_af721c0a1854_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　住房和城乡建设主管部门应当统筹规划建设城镇污水集中处理设施及配套管网，加强城镇排水与污水管网质量管控，建立定期排查和养护机制，推进老旧污水管网改造和破损修复，提高城镇污水收集、处理效能。 -/
def norm_af721c0a1854_13 : Norm := ⟨"住房和城乡建设主管部门", "统筹规划建设城镇污水集中处理设施及配套管网，加强城镇排水与污水管网质量管控，建立定期排查和养护机制，推进老旧污水管网改造和破损修复，提高城镇污水收集、处理效能", .require⟩
theorem cases_af721c0a1854_13 : Cases norm_af721c0a1854_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生态环境主管部门应当加强城市内河入河排污口监督管理和水质监测溯源，建立更新入河排污口管理台账。 -/
def norm_af721c0a1854_14 : Norm := ⟨"生态环境主管部门", "加强城市内河入河排污口监督管理和水质监测溯源，建立更新入河排污口管理台账", .require⟩
theorem cases_af721c0a1854_14 : Cases norm_af721c0a1854_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　住房和城乡建设主管部门应当会同水行政、城市管理、生态环境、自然资源等主管部门分别做好本行政区域城市内河水系、水域、河道岸线、市政道路、污水管道、雨水管道、排污口、环境保护设施等基础情况调查工作，建立健全城市内河建设管理档案，加强城市内河管理信息化、数字化建设。 -/
def norm_af721c0a1854_17 : Norm := ⟨"住房和城乡建设主管部门", "会同水行政、城市管理、生态环境、自然资源等主管部门分别做好本行政区域城市内河水系、水域、河道岸线、市政道路、污水管道、雨水管道、排污口、环境保护设施等基础情况调查工作，建立健全城市内河建设管理档案，加强城市内河管理信息化、数字化建设", .require⟩
theorem cases_af721c0a1854_17 : Cases norm_af721c0a1854_17 .aligned .opposed := obligation _ _

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
-/
/- 原文节选　第十一条　市园林绿化主管部门应当组织科学编制适宜本市种植的树种和其他植物名录，并向社会公布。 -/
def norm_11ff289ebeb2_11 : Norm := ⟨"市园林绿化主管部门", "组织科学编制适宜本市种植的树种和其他植物名录，并向社会公布", .require⟩
theorem cases_11ff289ebeb2_11 : Cases norm_11ff289ebeb2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市园林绿化主管部门应当组织制定园林绿化管理养护技术规范。 -/
def norm_11ff289ebeb2_19 : Norm := ⟨"市园林绿化主管部门", "组织制定园林绿化管理养护技术规范", .require⟩
theorem cases_11ff289ebeb2_19 : Cases norm_11ff289ebeb2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用现有园林绿地。 -/
def norm_11ff289ebeb2_20 : Norm := ⟨"任何单位和个人", "擅自占用现有园林绿地", .forbid⟩
theorem cases_11ff289ebeb2_20 : Cases norm_11ff289ebeb2_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县（区）人民政府应当组织开展本行政区域荔枝林资源普查工作，划定荔枝林保护边界，对河岸断带荔枝林采取补植措施，维护荔枝林岸线的生态功能。 -/
def norm_11ff289ebeb2_23 : Norm := ⟨"县（区）人民政府", "组织开展本行政区域荔枝林资源普查工作，划定荔枝林保护边界，对河岸断带荔枝林采取补植措施，维护荔枝林岸线的生态功能", .require⟩
theorem cases_11ff289ebeb2_23 : Cases norm_11ff289ebeb2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　园林绿化主管部门应当会同有关部门加强对园林绿地树木花草病虫害的调查与监测，推广生物防治，编制应急处置预案，做好植物病虫害以及其他自然灾害防治的监督管理工作。 -/
def norm_11ff289ebeb2_26 : Norm := ⟨"园林绿化主管部门", "会同有关部门加强对园林绿地树木花草病虫害的调查与监测，推广生物防治，编制应急处置预案，做好植物病虫害以及其他自然灾害防治的监督管理工作", .require⟩
theorem cases_11ff289ebeb2_26 : Cases norm_11ff289ebeb2_26 .aligned .opposed := obligation _ _

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
-/
/- 原文节选　第十四条　市住房和城乡建设主管部门应当依据省村民住宅建设技术标准，制定体现莆田传统民居风格的通用图集。 -/
def norm_f705b891eeef_14 : Norm := ⟨"市住房和城乡建设主管部门", "依据省村民住宅建设技术标准，制定体现莆田传统民居风格的通用图集", .require⟩
theorem cases_f705b891eeef_14 : Cases norm_f705b891eeef_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市园林主管部门应当对绿心古树名木资源进行调查、鉴定、定级，按照规定程序报请确认和备案，并确定编号，设置保护标志，建立管护责任制度。 -/
def norm_f705b891eeef_18 : Norm := ⟨"市园林主管部门", "对绿心古树名木资源进行调查、鉴定、定级，按照规定程序报请确认和备案，并确定编号，设置保护标志，建立管护责任制度", .require⟩
theorem cases_f705b891eeef_18 : Cases norm_f705b891eeef_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　林业主管部门应当会同自然资源、水行政、海洋与渔业主管部门，对绿心河道、湖泊和木兰溪入海口等区域的湿地资源进行调查、监测和评估，并按照规定程序列入一般湿地名录或者申请列入重要湿地名录。 -/
def norm_f705b891eeef_20 : Norm := ⟨"林业主管部门", "会同自然资源、水行政、海洋与渔业主管部门，对绿心河道、湖泊和木兰溪入海口等区域的湿地资源进行调查、监测和评估，并按照规定程序列入一般湿地名录或者申请列入重要湿地名录", .require⟩
theorem cases_f705b891eeef_20 : Cases norm_f705b891eeef_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市住房和城乡建设主管部门应当会同市文化和旅游主管部门对绿心历史文化名村、传统村落资源进行普查、登记和建档，形成资源名单，并向社会公布。 -/
def norm_f705b891eeef_22 : Norm := ⟨"市住房和城乡建设主管部门", "会同市文化和旅游主管部门对绿心历史文化名村、传统村落资源进行普查、登记和建档，形成资源名单，并向社会公布", .require⟩
theorem cases_f705b891eeef_22 : Cases norm_f705b891eeef_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市自然资源主管部门应当会同市文化和旅游主管部门对绿心历史建筑进行普查，并按照规定程序列入历史建筑名录。 -/
def norm_f705b891eeef_23 : Norm := ⟨"市自然资源主管部门", "会同市文化和旅游主管部门对绿心历史建筑进行普查，并按照规定程序列入历史建筑名录", .require⟩
theorem cases_f705b891eeef_23 : Cases norm_f705b891eeef_23 .aligned .opposed := obligation _ _

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
-/
/- 原文节选　第六条　各级人民政府及有关部门应当利用报刊、广播、电视、网络等媒体开展山体保护宣传，提高公众的山体保护意识。 -/
def norm_d4e72af1d765_6 : Norm := ⟨"各级人民政府及有关部门", "利用报刊、广播、电视、网络等媒体开展山体保护宣传，提高公众的山体保护意识", .require⟩
theorem cases_d4e72af1d765_6 : Cases norm_d4e72af1d765_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市自然资源主管部门应当组织编制山体保护规划，报市人民政府批准后公布实施，并报市人民代表大会常务委员会备案。 -/
def norm_d4e72af1d765_7 : Norm := ⟨"市自然资源主管部门", "组织编制山体保护规划，报市人民政府批准后公布实施，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_d4e72af1d765_7 : Cases norm_d4e72af1d765_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自然资源主管部门应当会同有关部门，综合山体的区域位置、自然人文景观等要素，以及水源涵养、生物多样性保护、水土流失防治等生态保护需要，建立山体保护名录。 -/
def norm_d4e72af1d765_9 : Norm := ⟨"自然资源主管部门", "会同有关部门，综合山体的区域位置、自然人文景观等要素，以及水源涵养、生物多样性保护、水土流失防治等生态保护需要，建立山体保护名录", .require⟩
theorem cases_d4e72af1d765_9 : Cases norm_d4e72af1d765_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县（区）人民政府应当根据山体保护规划划定重点保护山体保护控制线，设置保护界桩、保护标志，标明保护范围、责任单位以及举报电话等。 -/
def norm_d4e72af1d765_13 : Norm := ⟨"县（区）人民政府", "根据山体保护规划划定重点保护山体保护控制线，设置保护界桩、保护标志，标明保护范围、责任单位以及举报电话等", .require⟩
theorem cases_d4e72af1d765_13 : Cases norm_d4e72af1d765_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　林业主管部门应当采取抚育间伐、补植补造、林分改造以及有害生物防治等措施，提高森林覆盖率、蓄积量和水源涵养能力，保护山体生物多样性，维护生态系统稳定。 -/
def norm_d4e72af1d765_18 : Norm := ⟨"林业主管部门", "采取抚育间伐、补植补造、林分改造以及有害生物防治等措施，提高森林覆盖率、蓄积量和水源涵养能力，保护山体生物多样性，维护生态系统稳定", .require⟩
theorem cases_d4e72af1d765_18 : Cases norm_d4e72af1d765_18 .aligned .opposed := obligation _ _

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
-/
/- 原文节选　第九条　市人民政府应当组织编制流域河湖岸线规划，划定河湖岸线保护范围。 -/
def norm_e0ba4add2a02_9 : Norm := ⟨"市人民政府", "组织编制流域河湖岸线规划，划定河湖岸线保护范围", .require⟩
theorem cases_e0ba4add2a02_9 : Cases norm_e0ba4add2a02_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市自然资源主管部门应当会同市有关主管部门定期组织流域水流、土地、森林、湿地等自然资源状况调查，建立资源基础数据库，开展资源环境承载能力评价，并向社会公布流域自然资源状况。 -/
def norm_e0ba4add2a02_10 : Norm := ⟨"市自然资源主管部门", "会同市有关主管部门定期组织流域水流、土地、森林、湿地等自然资源状况调查，建立资源基础数据库，开展资源环境承载能力评价，并向社会公布流域自然资源状况", .require⟩
theorem cases_e0ba4add2a02_10 : Cases norm_e0ba4add2a02_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市林业主管部门应当会同仙游县人民政府依法组织木兰溪源省级自然保护区的勘界工作，落实土地权属，规范设置标桩、标牌，明确功能分区边界。 -/
def norm_e0ba4add2a02_11 : Norm := ⟨"市林业主管部门", "会同仙游县人民政府依法组织木兰溪源省级自然保护区的勘界工作，落实土地权属，规范设置标桩、标牌，明确功能分区边界", .require⟩
theorem cases_e0ba4add2a02_11 : Cases norm_e0ba4add2a02_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市水行政主管部门应当会同县（区）人民政府制定流域水量分配方案，优先满足城乡居民生活用水，保障基本生态用水，统筹农业、工业用水等需要，报市人民政府批准后实施。 -/
def norm_e0ba4add2a02_12 : Norm := ⟨"市水行政主管部门", "会同县（区）人民政府制定流域水量分配方案，优先满足城乡居民生活用水，保障基本生态用水，统筹农业、工业用水等需要，报市人民政府批准后实施", .require⟩
theorem cases_e0ba4add2a02_12 : Cases norm_e0ba4add2a02_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市文化和旅游主管部门应当会同市住房和城乡建设、水行政、农业农村等主管部门及县（区）人民政府，对流域内具有人文历史价值的古水利工程、古码头、古桥、古渡等水文化遗产进行普查登记，编制流域水文化遗产保护名录，组织申报各级文物保护单位或者提升文物保护单位级别。 -/
def norm_e0ba4add2a02_16 : Norm := ⟨"市文化和旅游主管部门", "会同市住房和城乡建设、水行政、农业农村等主管部门及县（区）人民政府，对流域内具有人文历史价值的古水利工程、古码头、古桥、古渡等水文化遗产进行普查登记，编制流域水文化遗产保护名录，组织申报各级文物保护单位或者提升文物保护单位级别", .require⟩
theorem cases_e0ba4add2a02_16 : Cases norm_e0ba4add2a02_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当组织市生态环境、农业农村、林业等主管部门制定流域农业面源污染综合防治方案，控制和削减污染物进入水体，降低农业生产对流域水质的危害。 -/
def norm_e0ba4add2a02_23 : Norm := ⟨"市人民政府", "组织市生态环境、农业农村、林业等主管部门制定流域农业面源污染综合防治方案，控制和削减污染物进入水体，降低农业生产对流域水质的危害", .require⟩
theorem cases_e0ba4add2a02_23 : Cases norm_e0ba4add2a02_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当根据流域生态环境保护需要，依法划定和调整畜禽养殖禁养区，并向社会公布。 -/
def norm_e0ba4add2a02_24 : Norm := ⟨"市人民政府", "根据流域生态环境保护需要，依法划定和调整畜禽养殖禁养区，并向社会公布", .require⟩
theorem cases_e0ba4add2a02_24 : Cases norm_e0ba4add2a02_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市水行政主管部门应当会同市有关主管部门制定和组织实施流域河湖水系连通修复方案，逐步改善流域河湖连通状况，增加河湖生态流量，维护河湖水系生态功能。 -/
def norm_e0ba4add2a02_31 : Norm := ⟨"市水行政主管部门", "会同市有关主管部门制定和组织实施流域河湖水系连通修复方案，逐步改善流域河湖连通状况，增加河湖生态流量，维护河湖水系生态功能", .require⟩
theorem cases_e0ba4add2a02_31 : Cases norm_e0ba4add2a02_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当建立流域保护协调机制，统一指导、统筹协调流域保护工作，制定流域保护重要规划、重大政策，协调跨行政区域、跨主管部门重大事项，督促检查流域保护重要工作的落实情况，健全流域生态环境、自然资源及管理执法等方面的信息共享系统。 -/
def norm_e0ba4add2a02_35 : Norm := ⟨"市人民政府", "建立流域保护协调机制，统一指导、统筹协调流域保护工作，制定流域保护重要规划、重大政策，协调跨行政区域、跨主管部门重大事项，督促检查流域保护重要工作的落实情况，健全流域生态环境、自然资源及管理执法等方面的信息共享系统", .require⟩
theorem cases_e0ba4add2a02_35 : Cases norm_e0ba4add2a02_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建立健全流域生态保护补偿制度，加大干流及一级支流源头、上游水源涵养地等区域的补偿力度，引导流域上下游、左右岸、干支流地方人民政府之间开展横向生态保护补偿。 -/
def norm_e0ba4add2a02_36 : Norm := ⟨"市人民政府", "建立健全流域生态保护补偿制度，加大干流及一级支流源头、上游水源涵养地等区域的补偿力度，引导流域上下游、左右岸、干支流地方人民政府之间开展横向生态保护补偿", .require⟩
theorem cases_e0ba4add2a02_36 : Cases norm_e0ba4add2a02_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市生态环境主管部门应当会同市水行政主管部门、县（区）人民政府健全流域水环境监测网络，在干流及一级支流河口区域、重点保护河段、工业集聚区、人口密集区等重点水域科学设置水环境质量和水污染源监测设备，加强实时监测、大数据分析、预报预警、应急处置等智能体系建设。 -/
def norm_e0ba4add2a02_39 : Norm := ⟨"市生态环境主管部门", "会同市水行政主管部门、县（区）人民政府健全流域水环境监测网络，在干流及一级支流河口区域、重点保护河段、工业集聚区、人口密集区等重点水域科学设置水环境质量和水污染源监测设备，加强实时监测、大数据分析、预报预警、应急处置等智能体系建设", .require⟩
theorem cases_e0ba4add2a02_39 : Cases norm_e0ba4add2a02_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市生态环境主管部门应当会同市水行政主管部门、县（区）人民政府统一规划和设置流域跨县（区）和跨乡（镇）、街道办事处交接断面水质实时监测站（点），并与生态环境主管部门监控设备联网。 -/
def norm_e0ba4add2a02_40 : Norm := ⟨"市生态环境主管部门", "会同市水行政主管部门、县（区）人民政府统一规划和设置流域跨县（区）和跨乡（镇）、街道办事处交接断面水质实时监测站（点），并与生态环境主管部门监控设备联网", .require⟩
theorem cases_e0ba4add2a02_40 : Cases norm_e0ba4add2a02_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市生态环境主管部门应当会同市有关主管部门、县（区）人民政府建立健全流域突发生态环境事件应急联动工作机制，衔接全市突发事件应急体系，加强对重点生态区位、水利工程、工业集聚区及水污染物排放工业企业等突发生态环境事件的应急管理。 -/
def norm_e0ba4add2a02_42 : Norm := ⟨"市生态环境主管部门", "会同市有关主管部门、县（区）人民政府建立健全流域突发生态环境事件应急联动工作机制，衔接全市突发事件应急体系，加强对重点生态区位、水利工程、工业集聚区及水污染物排放工业企业等突发生态环境事件的应急管理", .require⟩
theorem cases_e0ba4add2a02_42 : Cases norm_e0ba4add2a02_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市生态环境主管部门应当定期发布流域水环境质量状况公报。 -/
def norm_e0ba4add2a02_43 : Norm := ⟨"市生态环境主管部门", "定期发布流域水环境质量状况公报", .require⟩
theorem cases_e0ba4add2a02_43 : Cases norm_e0ba4add2a02_43 .aligned .opposed := obligation _ _

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
-/
/- 原文节选　第四条　市人民政府应当加强对湄洲岛规划、建设、保护、管理工作的领导，建立湄洲岛保护成效考核制度。 -/
def norm_684a47b083b5_4 : Norm := ⟨"市人民政府", "加强对湄洲岛规划、建设、保护、管理工作的领导，建立湄洲岛保护成效考核制度", .require⟩
theorem cases_684a47b083b5_4 : Cases norm_684a47b083b5_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当组织修编湄洲岛国土空间规划，报市人民代表大会常务委员会备案。 -/
def norm_684a47b083b5_7 : Norm := ⟨"市人民政府", "组织修编湄洲岛国土空间规划，报市人民代表大会常务委员会备案", .require⟩
theorem cases_684a47b083b5_7 : Cases norm_684a47b083b5_7 .aligned .opposed := obligation _ _

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
-/
/- 原文节选　第七条　市文化和旅游主管部门应当依法认定莆仙戏项目的保护单位和代表性传承人。 -/
def norm_17ec0f94fb37_7 : Norm := ⟨"市文化和旅游主管部门", "依法认定莆仙戏项目的保护单位和代表性传承人", .require⟩
theorem cases_17ec0f94fb37_7 : Cases norm_17ec0f94fb37_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市文化和旅游主管部门应当会同市场监督管理等有关部门建立市场巡查责任制度，组织开展莆仙戏演出市场监管工作，依法查处擅自使用其他莆仙戏演出院团名称或者与其近似名称的行为和各类违法违规演出活动，规范市场秩序。 -/
def norm_17ec0f94fb37_17 : Norm := ⟨"市文化和旅游主管部门", "会同市场监督管理等有关部门建立市场巡查责任制度，组织开展莆仙戏演出市场监管工作，依法查处擅自使用其他莆仙戏演出院团名称或者与其近似名称的行为和各类违法违规演出活动，规范市场秩序", .require⟩
theorem cases_17ec0f94fb37_17 : Cases norm_17ec0f94fb37_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
