import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
-/
/- 原文节选　第六条　县人民政府文化和旅游主管部门应当确定平遥推光漆器髹饰技艺项目保护单位。 -/
def norm_bee3c3390662_6 : Norm := ⟨"县人民政府文化和旅游主管部门", "确定平遥推光漆器髹饰技艺项目保护单位", .require⟩
theorem cases_bee3c3390662_6 : Cases norm_bee3c3390662_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　平遥推光漆器行业协会应当加强行业自律，通过搭建平台，组织技艺交流、展览展示等宣传推广活动，促进平遥推光漆器髹饰技艺的传承和发展。 -/
def norm_bee3c3390662_7 : Norm := ⟨"平遥推光漆器行业协会", "加强行业自律，通过搭建平台，组织技艺交流、展览展示等宣传推广活动，促进平遥推光漆器髹饰技艺的传承和发展", .require⟩
theorem cases_bee3c3390662_7 : Cases norm_bee3c3390662_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府市场监督管理部门应当组织有关部门以及平遥推光漆器行业协会、生产企业开展平遥推光漆器有关地方标准的制定和完善。 -/
def norm_bee3c3390662_8 : Norm := ⟨"市人民政府市场监督管理部门", "组织有关部门以及平遥推光漆器行业协会、生产企业开展平遥推光漆器有关地方标准的制定和完善", .require⟩
theorem cases_bee3c3390662_8 : Cases norm_bee3c3390662_8 .aligned .opposed := obligation _ _

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
-/
/- 原文节选　第十三条　公安机关和农业农村部门应当为养犬登记、犬只免疫等提供便民服务。 -/
def norm_f11c667e11e8_13 : Norm := ⟨"公安机关和农业农村部门", "为养犬登记、犬只免疫等提供便民服务", .require⟩
theorem cases_f11c667e11e8_13 : Cases norm_f11c667e11e8_13 .aligned .opposed := obligation _ _

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
-/
/- 原文节选　第十一条　市人民政府住房和城乡建设主管部门应当编制农民自建低层住宅设计通用图集，提供网络查询、下载服务，免费供建房人选用。 -/
def norm_866070201625_11 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "编制农民自建低层住宅设计通用图集，提供网络查询、下载服务，免费供建房人选用", .require⟩
theorem cases_866070201625_11 : Cases norm_866070201625_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　乡（镇）人民政府应当指导农民自建低层住宅建房人与施工方、监理方签订房屋建设施工、监理合同，明确双方权利义务关系。 -/
def norm_866070201625_23 : Norm := ⟨"乡（镇）人民政府", "指导农民自建低层住宅建房人与施工方、监理方签订房屋建设施工、监理合同，明确双方权利义务关系", .require⟩
theorem cases_866070201625_23 : Cases norm_866070201625_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　乡（镇）人民政府应当建立农民自建低层住宅建筑活动巡查制度，及时发现、制止并依法处理建设过程中的违法违规行为。 -/
def norm_866070201625_25 : Norm := ⟨"乡（镇）人民政府", "建立农民自建低层住宅建筑活动巡查制度，及时发现、制止并依法处理建设过程中的违法违规行为", .require⟩
theorem cases_866070201625_25 : Cases norm_866070201625_25 .aligned .opposed := obligation _ _

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
-/
/- 原文节选　第十条　生态环境主管部门应当将医疗废物申报情况十五日内抄送卫生健康主管部门和市容环境卫生主管部门。 -/
def norm_d9b4fb1db304_10 : Norm := ⟨"生态环境主管部门", "将医疗废物申报情况十五日内抄送卫生健康主管部门和市容环境卫生主管部门", .require⟩
theorem cases_d9b4fb1db304_10 : Cases norm_d9b4fb1db304_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　医疗卫生机构应当根据《医疗废物分类目录》，对医疗废物按照感染性、病理性、损伤性、药物性、化学性进行分类收集、暂时贮存和运送。 -/
def norm_d9b4fb1db304_12 : Norm := ⟨"医疗卫生机构", "根据《医疗废物分类目录》，对医疗废物按照感染性、病理性、损伤性、药物性、化学性进行分类收集、暂时贮存和运送", .require⟩
theorem cases_d9b4fb1db304_12 : Cases norm_d9b4fb1db304_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　医疗卫生机构应当使用符合国家标准的医疗废物专用包装物、容器。 -/
def norm_d9b4fb1db304_13 : Norm := ⟨"医疗卫生机构", "使用符合国家标准的医疗废物专用包装物、容器", .require⟩
theorem cases_d9b4fb1db304_13 : Cases norm_d9b4fb1db304_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　医疗卫生机构应当设置医疗废物暂时贮存设施、设备，置放于固定场所待运，并设置明显的警示标识和警示说明。 -/
def norm_d9b4fb1db304_14 : Norm := ⟨"医疗卫生机构", "设置医疗废物暂时贮存设施、设备，置放于固定场所待运，并设置明显的警示标识和警示说明", .require⟩
theorem cases_d9b4fb1db304_14 : Cases norm_d9b4fb1db304_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　医疗卫生机构应当与医疗废物集中处置单位签订医疗废物处置协议。 -/
def norm_d9b4fb1db304_15 : Norm := ⟨"医疗卫生机构", "与医疗废物集中处置单位签订医疗废物处置协议", .require⟩
theorem cases_d9b4fb1db304_15 : Cases norm_d9b4fb1db304_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　医疗废物集中处置单位应当至少每2天到医疗卫生机构或者医疗废物暂时贮存点收集、运送一次医疗废物。 -/
def norm_d9b4fb1db304_18 : Norm := ⟨"医疗废物集中处置单位", "至少每2天到医疗卫生机构或者医疗废物暂时贮存点收集、运送一次医疗废物", .require⟩
theorem cases_d9b4fb1db304_18 : Cases norm_d9b4fb1db304_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　医疗废物集中处置单位不得以任何理由拒收医疗废物。 -/
def norm_d9b4fb1db304_19 : Norm := ⟨"医疗废物集中处置单位", "以任何理由拒收医疗废物", .forbid⟩
theorem cases_d9b4fb1db304_19 : Cases norm_d9b4fb1db304_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　生态环境主管部门应当会同卫生健康主管部门、市容环境卫生主管部门每半年召开一次联席会议，对医疗废物的申报情况和处理情况进行通报。 -/
def norm_d9b4fb1db304_22 : Norm := ⟨"生态环境主管部门", "会同卫生健康主管部门、市容环境卫生主管部门每半年召开一次联席会议，对医疗废物的申报情况和处理情况进行通报", .require⟩
theorem cases_d9b4fb1db304_22 : Cases norm_d9b4fb1db304_22 .aligned .opposed := obligation _ _

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。 -/
def norm_f3155e3327e6_4 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_f3155e3327e6_4 : Cases norm_f3155e3327e6_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当将立法经费列入本级财政预算，并予以保障。 -/
def norm_f3155e3327e6_6 : Norm := ⟨"市人民政府", "将立法经费列入本级财政预算，并予以保障", .require⟩
theorem cases_f3155e3327e6_6 : Cases norm_f3155e3327e6_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民代表大会常务委员会应当在本届第一次人民代表大会结束六个月内编制五年立法规划，在每年的第四季度制定下一年度立法计划，加强对立法工作的统筹安排。 -/
def norm_f3155e3327e6_13 : Norm := ⟨"市人民代表大会常务委员会", "在本届第一次人民代表大会结束六个月内编制五年立法规划，在每年的第四季度制定下一年度立法计划，加强对立法工作的统筹安排", .require⟩
theorem cases_f3155e3327e6_13 : Cases norm_f3155e3327e6_13 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　市人民代表大会常务委员会应当将推动地方性法规实施工作纳入年度工作要点，有计划地开展地方性法规执法检查。 -/
def norm_f3155e3327e6_76 : Norm := ⟨"市人民代表大会常务委员会", "将推动地方性法规实施工作纳入年度工作要点，有计划地开展地方性法规执法检查", .require⟩
theorem cases_f3155e3327e6_76 : Cases norm_f3155e3327e6_76 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_f3155e3327e6_79 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_f3155e3327e6_79 : Cases norm_f3155e3327e6_79 .aligned .opposed := obligation _ _

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
-/
/- 原文节选　第十七条　供热企业应当与用户依法签订供用热合同。 -/
def norm_68e3f826fcbd_17 : Norm := ⟨"供热企业", "与用户依法签订供用热合同", .require⟩
theorem cases_68e3f826fcbd_17 : Cases norm_68e3f826fcbd_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供热企业应当建立智慧供热管理系统，实时向供热主管部门提供热源、热网、换热站、用户室温监测等数据，接受供热主管部门监督。 -/
def norm_68e3f826fcbd_19 : Norm := ⟨"供热企业", "建立智慧供热管理系统，实时向供热主管部门提供热源、热网、换热站、用户室温监测等数据，接受供热主管部门监督", .require⟩
theorem cases_68e3f826fcbd_19 : Cases norm_68e3f826fcbd_19 .aligned .opposed := obligation _ _

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
-/
/- 原文节选　第二十条　县人民政府应当建立红色文化遗址保护管理安全机制，对红色文化遗址的防火、防盗、防雷、防汛以及防自然损坏等安全管理情况开展检查，及时发现和消除安全隐患。 -/
def norm_833689853cc3_20 : Norm := ⟨"县人民政府", "建立红色文化遗址保护管理安全机制，对红色文化遗址的防火、防盗、防雷、防汛以及防自然损坏等安全管理情况开展检查，及时发现和消除安全隐患", .require⟩
theorem cases_833689853cc3_20 : Cases norm_833689853cc3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县人民政府文物行政主管部门应当会同退役军人事务行政主管部门和史志研究机构建立红色文化遗址档案，并运用现代信息技术对相关资料进行数字化保护利用。 -/
def norm_833689853cc3_21 : Norm := ⟨"县人民政府文物行政主管部门", "会同退役军人事务行政主管部门和史志研究机构建立红色文化遗址档案，并运用现代信息技术对相关资料进行数字化保护利用", .require⟩
theorem cases_833689853cc3_21 : Cases norm_833689853cc3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县人民政府及其相关部门应当根据红色文化遗址保护实际需要，加强专业人员培养和队伍建设，提高职业素养和服务能力。 -/
def norm_833689853cc3_22 : Norm := ⟨"县人民政府及其相关部门", "根据红色文化遗址保护实际需要，加强专业人员培养和队伍建设，提高职业素养和服务能力", .require⟩
theorem cases_833689853cc3_22 : Cases norm_833689853cc3_22 .aligned .opposed := obligation _ _

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
-/
/- 原文节选　第五条　平遥牛肉行业协会应当加强行业自律，推进行业诚信建设，维护会员合法权益，组织行业培训、信息交流、知识产权保护以及产品推介等活动，协助行政主管部门制定平遥牛肉产业规划和发展有关政策，服务平遥牛肉产业发展。 -/
def norm_57375bba726f_5 : Norm := ⟨"平遥牛肉行业协会", "加强行业自律，推进行业诚信建设，维护会员合法权益，组织行业培训、信息交流、知识产权保护以及产品推介等活动，协助行政主管部门制定平遥牛肉产业规划和发展有关政策，服务平遥牛肉产业发展", .require⟩
theorem cases_57375bba726f_5 : Cases norm_57375bba726f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　平遥牛肉生产经营者应当依法建立食品安全追溯体系，记录并保存食品原料、食品添加剂、食品相关产品的进货查验、出厂检验等信息，保证食品安全信息可追溯。 -/
def norm_57375bba726f_10 : Norm := ⟨"平遥牛肉生产经营者", "依法建立食品安全追溯体系，记录并保存食品原料、食品添加剂、食品相关产品的进货查验、出厂检验等信息，保证食品安全信息可追溯", .require⟩
theorem cases_57375bba726f_10 : Cases norm_57375bba726f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县人民政府文化和旅游主管部门应当将平遥牛肉文化融入平遥古城城市形象推广和文旅宣传体系，支持建设平遥牛肉博物馆、展示馆等文化场所，传播平遥牛肉文化。 -/
def norm_57375bba726f_19 : Norm := ⟨"县人民政府文化和旅游主管部门", "将平遥牛肉文化融入平遥古城城市形象推广和文旅宣传体系，支持建设平遥牛肉博物馆、展示馆等文化场所，传播平遥牛肉文化", .require⟩
theorem cases_57375bba726f_19 : Cases norm_57375bba726f_19 .aligned .opposed := obligation _ _

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
-/
/- 原文节选　第五条　任何单位和个人应当履行扬尘污染防治义务，采取有效措施，防止和减少扬尘污染。 -/
def norm_8ae9c336785c_5 : Norm := ⟨"任何单位和个人", "履行扬尘污染防治义务，采取有效措施，防止和减少扬尘污染", .require⟩
theorem cases_8ae9c336785c_5 : Cases norm_8ae9c336785c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　工程建设单位应当在施工承包合同中明确施工单位扬尘污染防治责任，并将扬尘污染防治费用列入工程造价，足额支付施工单位，专款专用。 -/
def norm_8ae9c336785c_11 : Norm := ⟨"工程建设单位", "在施工承包合同中明确施工单位扬尘污染防治责任，并将扬尘污染防治费用列入工程造价，足额支付施工单位，专款专用", .require⟩
theorem cases_8ae9c336785c_11 : Cases norm_8ae9c336785c_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，加强对扬尘污染的日常监督和现场检查。 -/
def norm_8ae9c336785c_23 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度，加强对扬尘污染的日常监督和现场检查", .require⟩
theorem cases_8ae9c336785c_23 : Cases norm_8ae9c336785c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境主管部门应当会同有关部门确定并公布重点扬尘污染源。 -/
def norm_8ae9c336785c_25 : Norm := ⟨"生态环境主管部门", "会同有关部门确定并公布重点扬尘污染源", .require⟩
theorem cases_8ae9c336785c_25 : Cases norm_8ae9c336785c_25 .aligned .opposed := obligation _ _

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
-/
/- 原文节选　第八条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，遵守法律法规、公序良俗。 -/
def norm_57b87593fd10_8 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，遵守法律法规、公序良俗", .require⟩
theorem cases_57b87593fd10_8 : Cases norm_57b87593fd10_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府及其有关部门应当建设完善交通、生活、环卫、文化等公共设施，配套公共厕所、停车泊位、无障碍设施等附属设施。 -/
def norm_57b87593fd10_27 : Norm := ⟨"各级人民政府及其有关部门", "建设完善交通、生活、环卫、文化等公共设施，配套公共厕所、停车泊位、无障碍设施等附属设施", .require⟩
theorem cases_57b87593fd10_27 : Cases norm_57b87593fd10_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关交通管理部门应当加强交通管理和文明出行宣传，保持道路交通信号灯、交通标志、交通标线的清晰规范。 -/
def norm_57b87593fd10_28 : Norm := ⟨"公安机关交通管理部门", "加强交通管理和文明出行宣传，保持道路交通信号灯、交通标志、交通标线的清晰规范", .require⟩
theorem cases_57b87593fd10_28 : Cases norm_57b87593fd10_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理综合行政执法部门应当对城市管理中的不文明行为加强监管，依法查处。 -/
def norm_57b87593fd10_30 : Norm := ⟨"城市管理综合行政执法部门", "对城市管理中的不文明行为加强监管，依法查处", .require⟩
theorem cases_57b87593fd10_30 : Cases norm_57b87593fd10_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　教育主管部门和教育机构应当将文明行为纳入教育、教学内容，提升师生文明素养，培养文明行为习惯。 -/
def norm_57b87593fd10_31 : Norm := ⟨"教育主管部门和教育机构", "将文明行为纳入教育、教学内容，提升师生文明素养，培养文明行为习惯", .require⟩
theorem cases_57b87593fd10_31 : Cases norm_57b87593fd10_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　村（居）民委员会应当制定或者完善村规民约（居民公约），推进移风易俗，遏制陈规陋习。 -/
def norm_57b87593fd10_33 : Norm := ⟨"村（居）民委员会", "制定或者完善村规民约（居民公约），推进移风易俗，遏制陈规陋习", .require⟩
theorem cases_57b87593fd10_33 : Cases norm_57b87593fd10_33 .aligned .opposed := obligation _ _

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
-/
/- 原文节选　第七条　市人民政府应当组织市城市管理、住房和城乡建设、规划和自然资源、水行政等有关部门依法依规制定海绵城市建设标准规范和技术导则。 -/
def norm_f015a54d8ddb_7 : Norm := ⟨"市人民政府", "组织市城市管理、住房和城乡建设、规划和自然资源、水行政等有关部门依法依规制定海绵城市建设标准规范和技术导则", .require⟩
theorem cases_f015a54d8ddb_7 : Cases norm_f015a54d8ddb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　运行维护单位应当建立海绵城市设施维护制度和操作规程，配备专人管理，开展定期巡查、养护、维修和监测，建立运行维护台账，保障海绵城市设施正常运行。 -/
def norm_f015a54d8ddb_17 : Norm := ⟨"运行维护单位", "建立海绵城市设施维护制度和操作规程，配备专人管理，开展定期巡查、养护、维修和监测，建立运行维护台账，保障海绵城市设施正常运行", .require⟩
theorem cases_f015a54d8ddb_17 : Cases norm_f015a54d8ddb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　运行维护单位应当在城市雨水行泄通道、下穿式立交桥、缓洪池等易发生内涝的路段、区域，设置警示标识和监测预警装置。 -/
def norm_f015a54d8ddb_18 : Norm := ⟨"运行维护单位", "在城市雨水行泄通道、下穿式立交桥、缓洪池等易发生内涝的路段、区域，设置警示标识和监测预警装置", .require⟩
theorem cases_f015a54d8ddb_18 : Cases norm_f015a54d8ddb_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得侵占、损毁、擅自移动海绵城市设施及其配套监测设施。 -/
def norm_f015a54d8ddb_19 : Norm := ⟨"任何单位和个人", "侵占、损毁、擅自移动海绵城市设施及其配套监测设施", .forbid⟩
theorem cases_f015a54d8ddb_19 : Cases norm_f015a54d8ddb_19 .opposed .aligned := prohibition _ _

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
-/
/- 原文节选　第六条　相关行业协会应当加强业内自律管理，协助监督管理部门做好燃煤污染防治工作。 -/
def norm_dd849316cd96_6 : Norm := ⟨"相关行业协会", "加强业内自律管理，协助监督管理部门做好燃煤污染防治工作", .require⟩
theorem cases_dd849316cd96_6 : Cases norm_dd849316cd96_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当按照省人民政府要求及本市环境保护需要确定燃煤总量控制目标，制定燃煤削减和清洁能源改造计划并组织实施，降低煤炭在一次能源消费结构中的比重。 -/
def norm_dd849316cd96_11 : Norm := ⟨"市人民政府", "按照省人民政府要求及本市环境保护需要确定燃煤总量控制目标，制定燃煤削减和清洁能源改造计划并组织实施，降低煤炭在一次能源消费结构中的比重", .require⟩
theorem cases_dd849316cd96_11 : Cases norm_dd849316cd96_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据大气环境质量改善要求划定市建成区为禁煤区并逐渐扩展。 -/
def norm_dd849316cd96_12 : Norm := ⟨"市人民政府", "根据大气环境质量改善要求划定市建成区为禁煤区并逐渐扩展", .require⟩
theorem cases_dd849316cd96_12 : Cases norm_dd849316cd96_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立二氧化硫污染物浓度预警机制，确定预警等级，采取应急预防措施。 -/
def norm_dd849316cd96_25 : Norm := ⟨"市人民政府", "建立二氧化硫污染物浓度预警机制，确定预警等级，采取应急预防措施", .require⟩
theorem cases_dd849316cd96_25 : Cases norm_dd849316cd96_25 .aligned .opposed := obligation _ _

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
-/
/- 原文节选　第九条　市人民政府环境卫生主管部门应当根据经济社会发展水平和生活垃圾处理需要，编制生活垃圾分类目录、分类指引和分类收集容器设置规范，并向社会公布。 -/
def norm_9dc24a9dc065_9 : Norm := ⟨"市人民政府环境卫生主管部门", "根据经济社会发展水平和生活垃圾处理需要，编制生活垃圾分类目录、分类指引和分类收集容器设置规范，并向社会公布", .require⟩
theorem cases_9dc24a9dc065_9 : Cases norm_9dc24a9dc065_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府环境卫生主管部门应当建立生活垃圾分类监管平台，与住房城乡建设、生态环境、商务等相关主管部门实现信息共享互通。 -/
def norm_9dc24a9dc065_24 : Norm := ⟨"市人民政府环境卫生主管部门", "建立生活垃圾分类监管平台，与住房城乡建设、生态环境、商务等相关主管部门实现信息共享互通", .require⟩
theorem cases_9dc24a9dc065_24 : Cases norm_9dc24a9dc065_24 .aligned .opposed := obligation _ _

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
-/
/- 原文节选　第五条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，参与相关标准的制定，提供电梯安全培训、宣传教育和咨询等服务，促进行业有序竞争。 -/
def norm_8d97717d95e4_5 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，参与相关标准的制定，提供电梯安全培训、宣传教育和咨询等服务，促进行业有序竞争", .require⟩
theorem cases_8d97717d95e4_5 : Cases norm_8d97717d95e4_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　电梯制造单位应当保证其制造的电梯符合安全技术规范以及相关标准，并对电梯安全性能负责。 -/
def norm_8d97717d95e4_9 : Norm := ⟨"电梯制造单位", "保证其制造的电梯符合安全技术规范以及相关标准，并对电梯安全性能负责", .require⟩
theorem cases_8d97717d95e4_9 : Cases norm_8d97717d95e4_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　电梯使用单位应当按照安全技术规范，在检验合格有效期届满前一个月向检验机构提出定期检验要求。 -/
def norm_8d97717d95e4_27 : Norm := ⟨"电梯使用单位", "按照安全技术规范，在检验合格有效期届满前一个月向检验机构提出定期检验要求", .require⟩
theorem cases_8d97717d95e4_27 : Cases norm_8d97717d95e4_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府市场监督管理部门应当每年制定安全监督检查计划，按照有关规定对电梯生产、经营、使用、维护保养单位和检验、检测机构实施监督检查。 -/
def norm_8d97717d95e4_31 : Norm := ⟨"市人民政府市场监督管理部门", "每年制定安全监督检查计划，按照有关规定对电梯生产、经营、使用、维护保养单位和检验、检测机构实施监督检查", .require⟩
theorem cases_8d97717d95e4_31 : Cases norm_8d97717d95e4_31 .aligned .opposed := obligation _ _

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
-/
/- 原文节选　第二十六条　市人民政府应当建立跨县（市、区）的集中式饮用水水源地保护联防联控协作机制，实现跨区域联合监测、交叉检查、联合执法、应急联动、信息共享。 -/
def norm_a0f77e9bab36_26 : Norm := ⟨"市人民政府", "建立跨县（市、区）的集中式饮用水水源地保护联防联控协作机制，实现跨区域联合监测、交叉检查、联合执法、应急联动、信息共享", .require⟩
theorem cases_a0f77e9bab36_26 : Cases norm_a0f77e9bab36_26 .aligned .opposed := obligation _ _

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
-/
/- 原文节选　第六条　市城市管理部门应当会同相关部门，根据本市城市总体规划、国民经济和社会发展计划，制定餐厨废弃物处置设施规划，并纳入本市市容环境卫生设施专项规划，统筹安排餐厨废弃物收集、运输、处理设施的投入、布局、用地和规模。 -/
def norm_ec05bfbecb8b_6 : Norm := ⟨"市城市管理部门", "会同相关部门，根据本市城市总体规划、国民经济和社会发展计划，制定餐厨废弃物处置设施规划，并纳入本市市容环境卫生设施专项规划，统筹安排餐厨废弃物收集、运输、处理设施的投入、布局、用地和规模", .require⟩
theorem cases_ec05bfbecb8b_6 : Cases norm_ec05bfbecb8b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　餐饮行业协会应当发挥行业自律作用，参与制定有关标准，规范行业行为，推广减少产生餐厨废弃物的技术和方法，将餐厨废弃物管理纳入餐饮企业等级评定和诚信管理范围。 -/
def norm_ec05bfbecb8b_7 : Norm := ⟨"餐饮行业协会", "发挥行业自律作用，参与制定有关标准，规范行业行为，推广减少产生餐厨废弃物的技术和方法，将餐厨废弃物管理纳入餐饮企业等级评定和诚信管理范围", .require⟩
theorem cases_ec05bfbecb8b_7 : Cases norm_ec05bfbecb8b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市容环境卫生管理部门应当建立健全餐厨废弃物产生、收集、运输和处理的联单信息化管理制度，建立信息平台，对餐厨废弃物产生、收集、运输和处理单位执行本条例的情况进行监督检查。 -/
def norm_ec05bfbecb8b_18 : Norm := ⟨"市容环境卫生管理部门", "建立健全餐厨废弃物产生、收集、运输和处理的联单信息化管理制度，建立信息平台，对餐厨废弃物产生、收集、运输和处理单位执行本条例的情况进行监督检查", .require⟩
theorem cases_ec05bfbecb8b_18 : Cases norm_ec05bfbecb8b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市容环境卫生管理部门应当会同有关部门制定本行政区域的餐厨废弃物收集、运输、处理应急预案，建立餐厨废弃物收集、运输和处理的应急机制。 -/
def norm_ec05bfbecb8b_21 : Norm := ⟨"市容环境卫生管理部门", "会同有关部门制定本行政区域的餐厨废弃物收集、运输、处理应急预案，建立餐厨废弃物收集、运输和处理的应急机制", .require⟩
theorem cases_ec05bfbecb8b_21 : Cases norm_ec05bfbecb8b_21 .aligned .opposed := obligation _ _

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
-/
/- 原文节选　第五条　餐饮行业协会和其他餐饮协会应当加强行业自律，引导、督促餐饮服务提供者遵守本规定。 -/
def norm_855b6cf2819d_5 : Norm := ⟨"餐饮行业协会和其他餐饮协会", "加强行业自律，引导、督促餐饮服务提供者遵守本规定", .require⟩
theorem cases_855b6cf2819d_5 : Cases norm_855b6cf2819d_5 .aligned .opposed := obligation _ _

end LocalLaw.Duty
