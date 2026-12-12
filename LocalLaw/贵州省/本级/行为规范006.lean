import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
-/
/- 原文节选　第四条　县级以上人民政府应当加强对河道保护与管理工作的领导，将河道保护与管理纳入国民经济和社会发展规划，河道保护与管理有关公共事项所需经费列入同级财政预算。 -/
def norm_e26f067e61cc_4 : Norm := ⟨"县级以上人民政府", "加强对河道保护与管理工作的领导，将河道保护与管理纳入国民经济和社会发展规划，河道保护与管理有关公共事项所需经费列入同级财政预算", .require⟩
theorem cases_e26f067e61cc_4 : Cases norm_e26f067e61cc_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当建立河（湖）长制工作机制，落实河道保护与管理主体责任，建立健全综合治理长效机制，推进水资源和水域岸线保护、水污染防治、水环境治理、水生态修复，维护河道自然生态，提升河道综合功能。 -/
def norm_e26f067e61cc_5 : Norm := ⟨"县级以上人民政府", "建立河（湖）长制工作机制，落实河道保护与管理主体责任，建立健全综合治理长效机制，推进水资源和水域岸线保护、水污染防治、水环境治理、水生态修复，维护河道自然生态，提升河道综合功能", .require⟩
theorem cases_e26f067e61cc_5 : Cases norm_e26f067e61cc_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府水行政主管部门应当会同有关部门根据需要编制河道相关专业规划，报本级人民政府批准后实施。 -/
def norm_e26f067e61cc_8 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同有关部门根据需要编制河道相关专业规划，报本级人民政府批准后实施", .require⟩
theorem cases_e26f067e61cc_8 : Cases norm_e26f067e61cc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府水行政主管部门应当对河道淤积情况进行监测，并根据监测情况制定整治疏浚计划，报经本级人民政府批准后实施。 -/
def norm_e26f067e61cc_12 : Norm := ⟨"县级以上人民政府水行政主管部门", "对河道淤积情况进行监测，并根据监测情况制定整治疏浚计划，报经本级人民政府批准后实施", .require⟩
theorem cases_e26f067e61cc_12 : Cases norm_e26f067e61cc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当建立河道保护管理执法联动机制，建立日常监管巡查制度，实行动态监管。 -/
def norm_e26f067e61cc_18 : Norm := ⟨"县级以上人民政府", "建立河道保护管理执法联动机制，建立日常监管巡查制度，实行动态监管", .require⟩
theorem cases_e26f067e61cc_18 : Cases norm_e26f067e61cc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当组织开展河道的划界工作，依法对本行政区域内的河道划定管理范围，根据需要划定护堤地范围和护岸地范围，设置界桩、界牌，并向社会公布。 -/
def norm_e26f067e61cc_21 : Norm := ⟨"县级以上人民政府", "组织开展河道的划界工作，依法对本行政区域内的河道划定管理范围，根据需要划定护堤地范围和护岸地范围，设置界桩、界牌，并向社会公布", .require⟩
theorem cases_e26f067e61cc_21 : Cases norm_e26f067e61cc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府水行政主管部门应当根据公布的河道管理范围在适当位置设置公告牌。 -/
def norm_e26f067e61cc_25 : Norm := ⟨"县级人民政府水行政主管部门", "根据公布的河道管理范围在适当位置设置公告牌", .require⟩
theorem cases_e26f067e61cc_25 : Cases norm_e26f067e61cc_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　河（湖）长制工作部门应当做好组织、协调、分办、督办工作，落实河（湖）长确定的事项。 -/
def norm_e26f067e61cc_40 : Norm := ⟨"河（湖）长制工作部门", "做好组织、协调、分办、督办工作，落实河（湖）长确定的事项", .require⟩
theorem cases_e26f067e61cc_40 : Cases norm_e26f067e61cc_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当建立河（湖）长制考核评价制度，畅通公众参与渠道，并聘请有关专业组织、社会公众对河（湖）长的履职情况进行监督和评估。 -/
def norm_e26f067e61cc_41 : Norm := ⟨"县级以上人民政府", "建立河（湖）长制考核评价制度，畅通公众参与渠道，并聘请有关专业组织、社会公众对河（湖）长的履职情况进行监督和评估", .require⟩
theorem cases_e26f067e61cc_41 : Cases norm_e26f067e61cc_41 .aligned .opposed := obligation _ _

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
-/
/- 原文节选　第三条　县级以上人民政府应当健全法律援助保障体系，将法律援助相关经费列入同级财政预算并及时足额拨付，根据经济社会发展和财力变化状况实行动态调整，保障法律援助工作需要。 -/
def norm_be512f61fbd4_3 : Norm := ⟨"县级以上人民政府", "健全法律援助保障体系，将法律援助相关经费列入同级财政预算并及时足额拨付，根据经济社会发展和财力变化状况实行动态调整，保障法律援助工作需要", .require⟩
theorem cases_be512f61fbd4_3 : Cases norm_be512f61fbd4_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府司法行政部门应当设立法律援助机构，配备与工作任务相适应的工作人员。 -/
def norm_be512f61fbd4_5 : Norm := ⟨"县级以上人民政府司法行政部门", "设立法律援助机构，配备与工作任务相适应的工作人员", .require⟩
theorem cases_be512f61fbd4_5 : Cases norm_be512f61fbd4_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　法律援助机构应当综合运用庭审旁听、征询意见、质量评估、集体讨论、案件回访及满意度测评等措施，督促法律援助人员提升服务质量。 -/
def norm_be512f61fbd4_23 : Norm := ⟨"法律援助机构", "综合运用庭审旁听、征询意见、质量评估、集体讨论、案件回访及满意度测评等措施，督促法律援助人员提升服务质量", .require⟩
theorem cases_be512f61fbd4_23 : Cases norm_be512f61fbd4_23 .aligned .opposed := obligation _ _

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
-/
/- 原文节选　第六条　县级以上人民政府应当将法治宣传教育工作纳入国民经济和社会发展规划，建立健全法治宣传教育机制。 -/
def norm_5b26eb0e5cc7_6 : Norm := ⟨"县级以上人民政府", "将法治宣传教育工作纳入国民经济和社会发展规划，建立健全法治宣传教育机制", .require⟩
theorem cases_5b26eb0e5cc7_6 : Cases norm_5b26eb0e5cc7_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当将法治宣传教育经费纳入本级预算，建立与法治宣传教育发展需求相适应的财政投入增长机制，保障法治宣传教育所需资金。 -/
def norm_5b26eb0e5cc7_9 : Norm := ⟨"县级以上人民政府", "将法治宣传教育经费纳入本级预算，建立与法治宣传教育发展需求相适应的财政投入增长机制，保障法治宣传教育所需资金", .require⟩
theorem cases_5b26eb0e5cc7_9 : Cases norm_5b26eb0e5cc7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当将法治宣传教育列入政府购买服务指导性目录。 -/
def norm_5b26eb0e5cc7_10 : Norm := ⟨"县级以上人民政府", "将法治宣传教育列入政府购买服务指导性目录", .require⟩
theorem cases_5b26eb0e5cc7_10 : Cases norm_5b26eb0e5cc7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府及有关部门应当对妇女、未成年人、老年人、残疾人加强权益保护相关法律、法规的宣传教育，帮助其提高依法维护自身合法权益的能力。 -/
def norm_5b26eb0e5cc7_11 : Norm := ⟨"各级人民政府及有关部门", "对妇女、未成年人、老年人、残疾人加强权益保护相关法律、法规的宣传教育，帮助其提高依法维护自身合法权益的能力", .require⟩
theorem cases_5b26eb0e5cc7_11 : Cases norm_5b26eb0e5cc7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强法治文化公园、法治文化广场、法治文化长廊、法治教育实践基地等法治文化设施建设和法治文化遗产保护。 -/
def norm_5b26eb0e5cc7_12 : Norm := ⟨"各级人民政府", "加强法治文化公园、法治文化广场、法治文化长廊、法治教育实践基地等法治文化设施建设和法治文化遗产保护", .require⟩
theorem cases_5b26eb0e5cc7_12 : Cases norm_5b26eb0e5cc7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及有关部门应当按照国家和省的有关规定，对在法治宣传教育工作中作出显著成绩的单位和个人给予表彰或者奖励。 -/
def norm_5b26eb0e5cc7_14 : Norm := ⟨"县级以上人民政府及有关部门", "按照国家和省的有关规定，对在法治宣传教育工作中作出显著成绩的单位和个人给予表彰或者奖励", .require⟩
theorem cases_5b26eb0e5cc7_14 : Cases norm_5b26eb0e5cc7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府及有关部门应当加强对突发事件应对相关法律、法规的宣传教育，引导公众增强法治意识，提高应对突发事件的意识和能力。 -/
def norm_5b26eb0e5cc7_15 : Norm := ⟨"各级人民政府及有关部门", "加强对突发事件应对相关法律、法规的宣传教育，引导公众增强法治意识，提高应对突发事件的意识和能力", .require⟩
theorem cases_5b26eb0e5cc7_15 : Cases norm_5b26eb0e5cc7_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府司法行政部门应当加强公共法律服务平台建设，运用贵州法律服务网、公共法律服务热线和实体平台等资源，为公众提供有关法律服务。 -/
def norm_5b26eb0e5cc7_20 : Norm := ⟨"县级以上人民政府司法行政部门", "加强公共法律服务平台建设，运用贵州法律服务网、公共法律服务热线和实体平台等资源，为公众提供有关法律服务", .require⟩
theorem cases_5b26eb0e5cc7_20 : Cases norm_5b26eb0e5cc7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府司法行政部门应当加强网络平台技术运用，实现法治宣传教育公共数据资源开放和共享，组织国家工作人员在线学法考试，实行普法工作绩效的统一管理考核。 -/
def norm_5b26eb0e5cc7_21 : Norm := ⟨"县级以上人民政府司法行政部门", "加强网络平台技术运用，实现法治宣传教育公共数据资源开放和共享，组织国家工作人员在线学法考试，实行普法工作绩效的统一管理考核", .require⟩
theorem cases_5b26eb0e5cc7_21 : Cases norm_5b26eb0e5cc7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府教育行政部门应当根据职责分工，将法治教育纳入国民教育体系，推进学校落实法治教育经费、师资、课时和教材，指导、监督学校开展法治教育。 -/
def norm_5b26eb0e5cc7_23 : Norm := ⟨"县级以上人民政府教育行政部门", "根据职责分工，将法治教育纳入国民教育体系，推进学校落实法治教育经费、师资、课时和教材，指导、监督学校开展法治教育", .require⟩
theorem cases_5b26eb0e5cc7_23 : Cases norm_5b26eb0e5cc7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　行业协会应当对成员单位进行相关法律、法规宣传教育，并督促其对本单位从业人员开展法治宣传教育。 -/
def norm_5b26eb0e5cc7_27 : Norm := ⟨"行业协会", "对成员单位进行相关法律、法规宣传教育，并督促其对本单位从业人员开展法治宣传教育", .require⟩
theorem cases_5b26eb0e5cc7_27 : Cases norm_5b26eb0e5cc7_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民代表大会常务委员会应当加强对法治宣传教育工作的监督检查。 -/
def norm_5b26eb0e5cc7_28 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对法治宣传教育工作的监督检查", .require⟩
theorem cases_5b26eb0e5cc7_28 : Cases norm_5b26eb0e5cc7_28 .aligned .opposed := obligation _ _

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
-/
/- 原文节选　第三条　各级人民政府应当加强对测绘工作的领导，促进测绘成果的应用，推进地理信息资源共享，鼓励发展地理信息产业。 -/
def norm_67148e06e594_3 : Norm := ⟨"各级人民政府", "加强对测绘工作的领导，促进测绘成果的应用，推进地理信息资源共享，鼓励发展地理信息产业", .require⟩
theorem cases_67148e06e594_3 : Cases norm_67148e06e594_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府和有关部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识。 -/
def norm_67148e06e594_6 : Norm := ⟨"各级人民政府和有关部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识", .require⟩
theorem cases_67148e06e594_6 : Cases norm_67148e06e594_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府自然资源主管部门应当会同发展改革、大数据等有关部门，根据国家和上一级人民政府的基础测绘规划及本行政区域的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。 -/
def norm_67148e06e594_9 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同发展改革、大数据等有关部门，根据国家和上一级人民政府的基础测绘规划及本行政区域的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施", .require⟩
theorem cases_67148e06e594_9 : Cases norm_67148e06e594_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府发展改革部门应当会同自然资源主管部门，根据本行政区域的基础测绘规划编制基础测绘年度计划，并分别报上一级部门备案。 -/
def norm_67148e06e594_10 : Norm := ⟨"县级以上人民政府发展改革部门", "会同自然资源主管部门，根据本行政区域的基础测绘规划编制基础测绘年度计划，并分别报上一级部门备案", .require⟩
theorem cases_67148e06e594_10 : Cases norm_67148e06e594_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　测绘单位应当建立健全技术和质量保证体系，对其完成的测绘成果质量负责。 -/
def norm_67148e06e594_24 : Norm := ⟨"测绘单位", "建立健全技术和质量保证体系，对其完成的测绘成果质量负责", .require⟩
theorem cases_67148e06e594_24 : Cases norm_67148e06e594_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府自然资源主管部门应当及时获取、处理、更新基础地理信息数据，依法通过地理信息公共服务平台等向社会提供地理信息公共服务。 -/
def norm_67148e06e594_29 : Norm := ⟨"县级以上人民政府自然资源主管部门", "及时获取、处理、更新基础地理信息数据，依法通过地理信息公共服务平台等向社会提供地理信息公共服务", .require⟩
theorem cases_67148e06e594_29 : Cases norm_67148e06e594_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当拓展综合地理信息服务，提升在线地理信息公共服务能力，推动地理信息在政府决策、产业发展、城市治理、防灾减灾、生态保护等领域的赋能应用。 -/
def norm_67148e06e594_30 : Norm := ⟨"县级以上人民政府", "拓展综合地理信息服务，提升在线地理信息公共服务能力，推动地理信息在政府决策、产业发展、城市治理、防灾减灾、生态保护等领域的赋能应用", .require⟩
theorem cases_67148e06e594_30 : Cases norm_67148e06e594_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　永久性测量标志的建设单位应当对永久性测量标志设立明显标记，并委托当地有关单位指派专人负责保管。 -/
def norm_67148e06e594_37 : Norm := ⟨"永久性测量标志的建设单位", "对永久性测量标志设立明显标记，并委托当地有关单位指派专人负责保管", .require⟩
theorem cases_67148e06e594_37 : Cases norm_67148e06e594_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府自然资源主管部门应当按照规定检查、维护永久性测量标志。 -/
def norm_67148e06e594_38 : Norm := ⟨"县级以上人民政府自然资源主管部门", "按照规定检查、维护永久性测量标志", .require⟩
theorem cases_67148e06e594_38 : Cases norm_67148e06e594_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府自然资源主管部门应当会同其他有关部门，加强对卫星导航定位基准站建设和运行维护的规范和指导。 -/
def norm_67148e06e594_43 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同其他有关部门，加强对卫星导航定位基准站建设和运行维护的规范和指导", .require⟩
theorem cases_67148e06e594_43 : Cases norm_67148e06e594_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府自然资源主管部门应当会同其他有关部门建立地理信息安全管理制度和技术防控体系，加强对地理信息安全监督管理。 -/
def norm_67148e06e594_45 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同其他有关部门建立地理信息安全管理制度和技术防控体系，加强对地理信息安全监督管理", .require⟩
theorem cases_67148e06e594_45 : Cases norm_67148e06e594_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府自然资源主管部门应当会同国家安全、市场监管、新闻出版、保密、海关等部门和单位，建立联合执法工作机制，定期开展测绘地理信息市场和保密监督检查。 -/
def norm_67148e06e594_46 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同国家安全、市场监管、新闻出版、保密、海关等部门和单位，建立联合执法工作机制，定期开展测绘地理信息市场和保密监督检查", .require⟩
theorem cases_67148e06e594_46 : Cases norm_67148e06e594_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府自然资源主管部门应当建立健全测绘成果质量监督检查制度，组织开展监督检查，随机抽检测绘成果质量，并向社会公布检查结果。 -/
def norm_67148e06e594_47 : Norm := ⟨"县级以上人民政府自然资源主管部门", "建立健全测绘成果质量监督检查制度，组织开展监督检查，随机抽检测绘成果质量，并向社会公布检查结果", .require⟩
theorem cases_67148e06e594_47 : Cases norm_67148e06e594_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府自然资源主管部门应当对测绘单位实行信用管理，并依法定期将其信用信息予以公示。 -/
def norm_67148e06e594_48 : Norm := ⟨"县级以上人民政府自然资源主管部门", "对测绘单位实行信用管理，并依法定期将其信用信息予以公示", .require⟩
theorem cases_67148e06e594_48 : Cases norm_67148e06e594_48 .aligned .opposed := obligation _ _

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
-/
/- 原文节选　第六条　各级人民政府应当加强领导，组织、协调、督促有关行政部门做好保护消费者合法权益的工作，落实保护消费者合法权益的职责。 -/
def norm_e89378e5bdcf_6 : Norm := ⟨"各级人民政府", "加强领导，组织、协调、督促有关行政部门做好保护消费者合法权益的工作，落实保护消费者合法权益的职责", .require⟩
theorem cases_e89378e5bdcf_6 : Cases norm_e89378e5bdcf_6 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　演出业经营者应当保证演出的主要演员、节目、时间、场地与广告宣传相符，在消费者购票时以显著方式告知消费者退票方式、退票截止时间、退票费用的收取规则以及不能退票的情形。 -/
def norm_e89378e5bdcf_41 : Norm := ⟨"演出业经营者", "保证演出的主要演员、节目、时间、场地与广告宣传相符，在消费者购票时以显著方式告知消费者退票方式、退票截止时间、退票费用的收取规则以及不能退票的情形", .require⟩
theorem cases_e89378e5bdcf_41 : Cases norm_e89378e5bdcf_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　快递服务经营者应当按照快递服务标准规范快递业务经营活动，保障服务质量，确保快件及时、安全送达。 -/
def norm_e89378e5bdcf_43 : Norm := ⟨"快递服务经营者", "按照快递服务标准规范快递业务经营活动，保障服务质量，确保快件及时、安全送达", .require⟩
theorem cases_e89378e5bdcf_43 : Cases norm_e89378e5bdcf_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市场监管部门和其他有关行政部门应当加强消费者权益保护工作的协同配合和信息共享，依照法律、法规的规定，在各自的职责范围内，对经营者提供的商品和服务实施抽查检验等监管措施，及时查处侵害消费者合法权益的行为。 -/
def norm_e89378e5bdcf_45 : Norm := ⟨"市场监管部门和其他有关行政部门", "加强消费者权益保护工作的协同配合和信息共享，依照法律、法规的规定，在各自的职责范围内，对经营者提供的商品和服务实施抽查检验等监管措施，及时查处侵害消费者合法权益的行为", .require⟩
theorem cases_e89378e5bdcf_45 : Cases norm_e89378e5bdcf_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当加强消费者协会组织建设，对消费者协会履行职责予以必要的经费等支持。 -/
def norm_e89378e5bdcf_50 : Norm := ⟨"各级人民政府", "加强消费者协会组织建设，对消费者协会履行职责予以必要的经费等支持", .require⟩
theorem cases_e89378e5bdcf_50 : Cases norm_e89378e5bdcf_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　消费者应当文明、理性消费，提高自我保护意识，依法维护自身的合法权益，在发生消费争议时依法维权。 -/
def norm_e89378e5bdcf_52 : Norm := ⟨"消费者", "文明、理性消费，提高自我保护意识，依法维护自身的合法权益，在发生消费争议时依法维权", .require⟩
theorem cases_e89378e5bdcf_52 : Cases norm_e89378e5bdcf_52 .aligned .opposed := obligation _ _

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
-/
/- 原文节选　第二十条　县级以上人民政府消防救援机构应当将发生火灾可能性较大以及发生火灾可能造成重大的人身伤亡或者财产损失的单位，确定为本行政区域内的消防安全重点单位，并由应急管理部门报本级人民政府备案。 -/
def norm_662daf1c56b6_20 : Norm := ⟨"县级以上人民政府消防救援机构", "将发生火灾可能性较大以及发生火灾可能造成重大的人身伤亡或者财产损失的单位，确定为本行政区域内的消防安全重点单位，并由应急管理部门报本级人民政府备案", .require⟩
theorem cases_662daf1c56b6_20 : Cases norm_662daf1c56b6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当统筹规划、合理布局、因地制宜配套建立多种形式的消防组织，加强消防技术人才培养，增强火灾预防、扑救和应急救援的能力。 -/
def norm_662daf1c56b6_23 : Norm := ⟨"各级人民政府", "统筹规划、合理布局、因地制宜配套建立多种形式的消防组织，加强消防技术人才培养，增强火灾预防、扑救和应急救援的能力", .require⟩
theorem cases_662daf1c56b6_23 : Cases norm_662daf1c56b6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当按照国家规定建立国家综合性消防救援队，根据需要建设消防救援指挥中心、物资储备库和训练基地。 -/
def norm_662daf1c56b6_24 : Norm := ⟨"县级以上人民政府", "按照国家规定建立国家综合性消防救援队，根据需要建设消防救援指挥中心、物资储备库和训练基地", .require⟩
theorem cases_662daf1c56b6_24 : Cases norm_662daf1c56b6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当按照国家和省有关规定建立政府专职消防队，并按照国家标准配备消防装备。 -/
def norm_662daf1c56b6_25 : Norm := ⟨"县级以上人民政府", "按照国家和省有关规定建立政府专职消防队，并按照国家标准配备消防装备", .require⟩
theorem cases_662daf1c56b6_25 : Cases norm_662daf1c56b6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当制定覆盖城乡的消防规划，将消防专项规划纳入国土空间专项规划目录清单，并组织实施。 -/
def norm_662daf1c56b6_29 : Norm := ⟨"各级人民政府", "制定覆盖城乡的消防规划，将消防专项规划纳入国土空间专项规划目录清单，并组织实施", .require⟩
theorem cases_662daf1c56b6_29 : Cases norm_662daf1c56b6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关部门和单位应当对消防供水、消防车通道、消防通信等公共消防设施进行管理维护，确保完好有效。 -/
def norm_662daf1c56b6_30 : Norm := ⟨"有关部门和单位", "对消防供水、消防车通道、消防通信等公共消防设施进行管理维护，确保完好有效", .require⟩
theorem cases_662daf1c56b6_30 : Cases norm_662daf1c56b6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　自动消防系统的管理者应当对自动消防系统进行维护、保养，并每年至少进行一次全面检测。 -/
def norm_662daf1c56b6_33 : Norm := ⟨"自动消防系统的管理者", "对自动消防系统进行维护、保养，并每年至少进行一次全面检测", .require⟩
theorem cases_662daf1c56b6_33 : Cases norm_662daf1c56b6_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当加强历史文化名城、名镇、名村、街区，传统村落和民族文化村寨的消防安全保护，有计划地对木结构房屋密集的村寨进行消防安全维护和改造，开辟防火线，设置消火栓，修建防火墙、消防水池（水塘），配备消防装备，提高建筑耐火等级，改善用火、用电消防安全条件。 -/
def norm_662daf1c56b6_44 : Norm := ⟨"各级人民政府", "加强历史文化名城、名镇、名村、街区，传统村落和民族文化村寨的消防安全保护，有计划地对木结构房屋密集的村寨进行消防安全维护和改造，开辟防火线，设置消火栓，修建防火墙、消防水池（水塘），配备消防装备，提高建筑耐火等级，改善用火、用电消防安全条件", .require⟩
theorem cases_662daf1c56b6_44 : Cases norm_662daf1c56b6_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当采取措施加强农村消防水源、道路等公共消防设施建设，在村庄配备必要的消防装备。 -/
def norm_662daf1c56b6_45 : Norm := ⟨"各级人民政府", "采取措施加强农村消防水源、道路等公共消防设施建设，在村庄配备必要的消防装备", .require⟩
theorem cases_662daf1c56b6_45 : Cases norm_662daf1c56b6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　消防技术服务机构应当依照法律、行政法规、国家标准、行业标准和执业准则提供消防技术服务，接受消防救援机构监督管理。 -/
def norm_662daf1c56b6_49 : Norm := ⟨"消防技术服务机构", "依照法律、行政法规、国家标准、行业标准和执业准则提供消防技术服务，接受消防救援机构监督管理", .require⟩
theorem cases_662daf1c56b6_49 : Cases norm_662daf1c56b6_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当组织有关部门针对本行政区域内的火灾特点制定应急预案，并定期对重大危险源的火灾风险和火灾危害进行评估，根据评估结果修订、完善应急预案。 -/
def norm_662daf1c56b6_50 : Norm := ⟨"县级以上人民政府", "组织有关部门针对本行政区域内的火灾特点制定应急预案，并定期对重大危险源的火灾风险和火灾危害进行评估，根据评估结果修订、完善应急预案", .require⟩
theorem cases_662daf1c56b6_50 : Cases norm_662daf1c56b6_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级人民政府应当对本级人民政府有关部门履行消防安全职责的情况进行监督检查。 -/
def norm_662daf1c56b6_58 : Norm := ⟨"各级人民政府", "对本级人民政府有关部门履行消防安全职责的情况进行监督检查", .require⟩
theorem cases_662daf1c56b6_58 : Cases norm_662daf1c56b6_58 .aligned .opposed := obligation _ _

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
-/
/- 原文节选　第三条　县级以上人民政府应当将渔业生产纳入国民经济和社会发展规划，充分利用资源，积极发展养殖，合理安排捕捞，多渠道筹集资金，逐步增加投入，促进渔业的可持续发展。 -/
def norm_b1f26de35566_3 : Norm := ⟨"县级以上人民政府", "将渔业生产纳入国民经济和社会发展规划，充分利用资源，积极发展养殖，合理安排捕捞，多渠道筹集资金，逐步增加投入，促进渔业的可持续发展", .require⟩
theorem cases_b1f26de35566_3 : Cases norm_b1f26de35566_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当采取措施，鼓励发展优质、生态、安全水产品养殖，保护和合理利用有经济价值的水生生物资源。 -/
def norm_b1f26de35566_5 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励发展优质、生态、安全水产品养殖，保护和合理利用有经济价值的水生生物资源", .require⟩
theorem cases_b1f26de35566_5 : Cases norm_b1f26de35566_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府渔业行政主管部门应当加强对水产养殖生产中使用渔药的指导和监督检查。 -/
def norm_b1f26de35566_9 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "加强对水产养殖生产中使用渔药的指导和监督检查", .require⟩
theorem cases_b1f26de35566_9 : Cases norm_b1f26de35566_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府渔业行政主管部门应当根据渔业生产发展和种质资源特点，对全省水产苗种生产进行科学规划。 -/
def norm_b1f26de35566_10 : Norm := ⟨"省人民政府渔业行政主管部门", "根据渔业生产发展和种质资源特点，对全省水产苗种生产进行科学规划", .require⟩
theorem cases_b1f26de35566_10 : Cases norm_b1f26de35566_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当定期组织有关部门对本行政区域内渔业资源进行调查和评估，加强对渔业资源的保护，对开发过度的渔业资源实行禁捕或者限捕。 -/
def norm_b1f26de35566_15 : Norm := ⟨"县级以上人民政府", "定期组织有关部门对本行政区域内渔业资源进行调查和评估，加强对渔业资源的保护，对开发过度的渔业资源实行禁捕或者限捕", .require⟩
theorem cases_b1f26de35566_15 : Cases norm_b1f26de35566_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府渔业行政主管部门应当在鱼类及其他水生动物重要产卵场、越冬场、索饵场、洄游通道划定禁渔区或者划段设置常年禁渔区，并设立禁渔标志。 -/
def norm_b1f26de35566_17 : Norm := ⟨"县级以上人民政府渔业行政主管部门", "在鱼类及其他水生动物重要产卵场、越冬场、索饵场、洄游通道划定禁渔区或者划段设置常年禁渔区，并设立禁渔标志", .require⟩
theorem cases_b1f26de35566_17 : Cases norm_b1f26de35566_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当采取措施，保护和改善渔业水域生态环境，防治水域污染，并在重要渔业水域及相应的陆域范围内建立渔业生态保护区。 -/
def norm_b1f26de35566_23 : Norm := ⟨"县级以上人民政府", "采取措施，保护和改善渔业水域生态环境，防治水域污染，并在重要渔业水域及相应的陆域范围内建立渔业生态保护区", .require⟩
theorem cases_b1f26de35566_23 : Cases norm_b1f26de35566_23 .aligned .opposed := obligation _ _

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
-/
/- 原文节选　第二十三条　各级人民政府应当按照职责对退化的湿地采取封育、禁牧、限牧、禁渔、限渔、截污、补水等措施进行恢复。 -/
def norm_e9596a42e5c3_23 : Norm := ⟨"各级人民政府", "按照职责对退化的湿地采取封育、禁牧、限牧、禁渔、限渔、截污、补水等措施进行恢复", .require⟩
theorem cases_e9596a42e5c3_23 : Cases norm_e9596a42e5c3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府自然资源主管部门应当会同林业等有关部门对湿地资源进行调查评价，建立湿地资源档案及资源数据库，发布湿地资源状况公告，开展湿地监测、评估工作，并将评估结果向本级人民政府报告。 -/
def norm_e9596a42e5c3_25 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同林业等有关部门对湿地资源进行调查评价，建立湿地资源档案及资源数据库，发布湿地资源状况公告，开展湿地监测、评估工作，并将评估结果向本级人民政府报告", .require⟩
theorem cases_e9596a42e5c3_25 : Cases norm_e9596a42e5c3_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　湿地保护管理机构应当建立湿地生态预警和预报机制，根据湿地承载能力和对湿地资源的监测评估结果，采取措施控制湿地资源利用强度。 -/
def norm_e9596a42e5c3_30 : Norm := ⟨"湿地保护管理机构", "建立湿地生态预警和预报机制，根据湿地承载能力和对湿地资源的监测评估结果，采取措施控制湿地资源利用强度", .require⟩
theorem cases_e9596a42e5c3_30 : Cases norm_e9596a42e5c3_30 .aligned .opposed := obligation _ _

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
-/
/- 原文节选　第四条　县级以上人民政府应当加强对物业管理的领导，推动物业管理纳入基层社会治理体系，健全物业管理矛盾纠纷多元化解机制，统筹解决物业管理中的重大问题。 -/
def norm_6294190bf7d2_4 : Norm := ⟨"县级以上人民政府", "加强对物业管理的领导，推动物业管理纳入基层社会治理体系，健全物业管理矛盾纠纷多元化解机制，统筹解决物业管理中的重大问题", .require⟩
theorem cases_6294190bf7d2_4 : Cases norm_6294190bf7d2_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　物业服务行业协会应当加强行业自律，规范行业行为、编制团体标准、组织业务培训，促进物业服务人依法经营、诚信服务，推动物业服务行业健康发展。 -/
def norm_6294190bf7d2_8 : Norm := ⟨"物业服务行业协会", "加强行业自律，规范行业行为、编制团体标准、组织业务培训，促进物业服务人依法经营、诚信服务，推动物业服务行业健康发展", .require⟩
theorem cases_6294190bf7d2_8 : Cases norm_6294190bf7d2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府住房和城乡建设主管部门应当建立物业管理区域档案。 -/
def norm_6294190bf7d2_11 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "建立物业管理区域档案", .require⟩
theorem cases_6294190bf7d2_11 : Cases norm_6294190bf7d2_11 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　业主应当按照物业服务合同的约定支付物业费。 -/
def norm_6294190bf7d2_56 : Norm := ⟨"业主", "按照物业服务合同的约定支付物业费", .require⟩
theorem cases_6294190bf7d2_56 : Cases norm_6294190bf7d2_56 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　建设单位应当按照国家规定及合同约定的保修期限和保修范围承担保修责任。 -/
def norm_6294190bf7d2_70 : Norm := ⟨"建设单位", "按照国家规定及合同约定的保修期限和保修范围承担保修责任", .require⟩
theorem cases_6294190bf7d2_70 : Cases norm_6294190bf7d2_70 .aligned .opposed := obligation _ _

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
-/
/- 原文节选　第五条　各级人民政府应当广泛宣传献血的意义，普及献血科学知识，开展预防和控制经血液途径传播疾病的教育。 -/
def norm_fc22918bcd9f_5 : Norm := ⟨"各级人民政府", "广泛宣传献血的意义，普及献血科学知识，开展预防和控制经血液途径传播疾病的教育", .require⟩
theorem cases_fc22918bcd9f_5 : Cases norm_fc22918bcd9f_5 .aligned .opposed := obligation _ _

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
-/
/- 原文节选　第八条　各级人民政府应当通过开展世界地球日、环境日、湿地日、节水日以及全国生态日、低碳日、节能宣传周等主题宣传活动，加强生态文明宣传，普及生态文明知识，倡导生态文明行为，提高全社会的生态文明意识。 -/
def norm_7dcdcdea39ef_8 : Norm := ⟨"各级人民政府", "通过开展世界地球日、环境日、湿地日、节水日以及全国生态日、低碳日、节能宣传周等主题宣传活动，加强生态文明宣传，普及生态文明知识，倡导生态文明行为，提高全社会的生态文明意识", .require⟩
theorem cases_7dcdcdea39ef_8 : Cases norm_7dcdcdea39ef_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当对建设生态文明成绩显著的单位和个人予以表彰和奖励。 -/
def norm_7dcdcdea39ef_9 : Norm := ⟨"各级人民政府", "对建设生态文明成绩显著的单位和个人予以表彰和奖励", .require⟩
theorem cases_7dcdcdea39ef_9 : Cases norm_7dcdcdea39ef_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当根据本省国土空间规划和生态文明建设规划以及相关技术规范划定生态保护红线，确定生态保护红线区域、自然资源使用上线和环境质量安全底线并向社会公布。 -/
def norm_7dcdcdea39ef_11 : Norm := ⟨"省人民政府", "根据本省国土空间规划和生态文明建设规划以及相关技术规范划定生态保护红线，确定生态保护红线区域、自然资源使用上线和环境质量安全底线并向社会公布", .require⟩
theorem cases_7dcdcdea39ef_11 : Cases norm_7dcdcdea39ef_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当编制生态文明建设指标体系。 -/
def norm_7dcdcdea39ef_12 : Norm := ⟨"县级以上人民政府", "编制生态文明建设指标体系", .require⟩
theorem cases_7dcdcdea39ef_12 : Cases norm_7dcdcdea39ef_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当逐步建立自然生态空间规划体系，划定生产、生活、生态空间开发管制界限，落实用途管制。 -/
def norm_7dcdcdea39ef_13 : Norm := ⟨"县级以上人民政府", "逐步建立自然生态空间规划体系，划定生产、生活、生态空间开发管制界限，落实用途管制", .require⟩
theorem cases_7dcdcdea39ef_13 : Cases norm_7dcdcdea39ef_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府有关部门应当根据本级人民政府或者上级人民政府生态文明建设规划制定清洁生产、循环经济发展、应对气候变化、生态农业和生态林业发展、城乡绿色交通建设、生态旅游发展、绿色建筑和绿色生态城区发展等规划或者行动方案，报同级人民政府批准后实施。 -/
def norm_7dcdcdea39ef_14 : Norm := ⟨"县级以上人民政府有关部门", "根据本级人民政府或者上级人民政府生态文明建设规划制定清洁生产、循环经济发展、应对气候变化、生态农业和生态林业发展、城乡绿色交通建设、生态旅游发展、绿色建筑和绿色生态城区发展等规划或者行动方案，报同级人民政府批准后实施", .require⟩
theorem cases_7dcdcdea39ef_14 : Cases norm_7dcdcdea39ef_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当积极发展生态工业、生态农业、现代种业、设施农业、生态林业、生态服务业等产业，将低碳、节能、节水、节地、节材、新能源、资源合理开发和综合利用、主要污染物减排、环保基础设施建设、固体废物处置和危险废物安全处置等项目列为重点投资领域。 -/
def norm_7dcdcdea39ef_15 : Norm := ⟨"县级以上人民政府", "积极发展生态工业、生态农业、现代种业、设施农业、生态林业、生态服务业等产业，将低碳、节能、节水、节地、节材、新能源、资源合理开发和综合利用、主要污染物减排、环保基础设施建设、固体废物处置和危险废物安全处置等项目列为重点投资领域", .require⟩
theorem cases_7dcdcdea39ef_15 : Cases norm_7dcdcdea39ef_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当按照减量化、再利用、资源化的要求，逐步构建覆盖全社会的资源循环利用体系、再生资源回收体系，积极推进循环经济发展，推动资源利用节约化和集约化，降低资源消耗强度，提高资源产出率。 -/
def norm_7dcdcdea39ef_16 : Norm := ⟨"县级以上人民政府", "按照减量化、再利用、资源化的要求，逐步构建覆盖全社会的资源循环利用体系、再生资源回收体系，积极推进循环经济发展，推动资源利用节约化和集约化，降低资源消耗强度，提高资源产出率", .require⟩
theorem cases_7dcdcdea39ef_16 : Cases norm_7dcdcdea39ef_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当发展生态农业，构建新型农业生产体系，推行生态循环种养模式，科学合理使用农业投入品，保障农业安全。 -/
def norm_7dcdcdea39ef_19 : Norm := ⟨"县级以上人民政府及其有关部门", "发展生态农业，构建新型农业生产体系，推行生态循环种养模式，科学合理使用农业投入品，保障农业安全", .require⟩
theorem cases_7dcdcdea39ef_19 : Cases norm_7dcdcdea39ef_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当加强森林、林地、湿地、绿地的规划和建设，发挥森林、湿地等自然生态系统在应对气候变化、改善生态环境、维护生态安全、抵御自然灾害中的重要作用。 -/
def norm_7dcdcdea39ef_20 : Norm := ⟨"县级以上人民政府及其有关部门", "加强森林、林地、湿地、绿地的规划和建设，发挥森林、湿地等自然生态系统在应对气候变化、改善生态环境、维护生态安全、抵御自然灾害中的重要作用", .require⟩
theorem cases_7dcdcdea39ef_20 : Cases norm_7dcdcdea39ef_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关部门应当合理规划生态旅游资源，加大旅游资源整合与产业融合力度，鼓励有条件的地区发展生态旅游。 -/
def norm_7dcdcdea39ef_21 : Norm := ⟨"县级以上人民政府及其有关部门", "合理规划生态旅游资源，加大旅游资源整合与产业融合力度，鼓励有条件的地区发展生态旅游", .require⟩
theorem cases_7dcdcdea39ef_21 : Cases norm_7dcdcdea39ef_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其有关部门应当完善城市公共交通体系，构建便捷通畅的城乡交通网络，鼓励绿色出行，减少机动车污染物排放。 -/
def norm_7dcdcdea39ef_22 : Norm := ⟨"县级以上人民政府及其有关部门", "完善城市公共交通体系，构建便捷通畅的城乡交通网络，鼓励绿色出行，减少机动车污染物排放", .require⟩
theorem cases_7dcdcdea39ef_22 : Cases norm_7dcdcdea39ef_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当将生态文明建设内容纳入国民教育体系和培训机构教学计划，推进生态文明宣传教育示范基地建设。 -/
def norm_7dcdcdea39ef_23 : Norm := ⟨"县级以上人民政府及其有关部门", "将生态文明建设内容纳入国民教育体系和培训机构教学计划，推进生态文明宣传教育示范基地建设", .require⟩
theorem cases_7dcdcdea39ef_23 : Cases norm_7dcdcdea39ef_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当做好土壤环境状况调查，建立严格的耕地和集中式饮用水水源地周边土壤环境保护制度，划定优先保护区域，提高土壤环境综合监管能力，建立土壤环境保护体系。 -/
def norm_7dcdcdea39ef_30 : Norm := ⟨"各级人民政府", "做好土壤环境状况调查，建立严格的耕地和集中式饮用水水源地周边土壤环境保护制度，划定优先保护区域，提高土壤环境综合监管能力，建立土壤环境保护体系", .require⟩
theorem cases_7dcdcdea39ef_30 : Cases norm_7dcdcdea39ef_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当加强大气污染防治，严格执行国家和地方大气污染物排放标准。 -/
def norm_7dcdcdea39ef_31 : Norm := ⟨"各级人民政府", "加强大气污染防治，严格执行国家和地方大气污染物排放标准", .require⟩
theorem cases_7dcdcdea39ef_31 : Cases norm_7dcdcdea39ef_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立本行政区域内的矿山地质环境监测工作体系，加强矿山地质环境的保护和矿山废弃地的生态修复，加强山体保护。 -/
def norm_7dcdcdea39ef_32 : Norm := ⟨"县级以上人民政府", "建立本行政区域内的矿山地质环境监测工作体系，加强矿山地质环境的保护和矿山废弃地的生态修复，加强山体保护", .require⟩
theorem cases_7dcdcdea39ef_32 : Cases norm_7dcdcdea39ef_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强水污染防治，建立目标责任制，对本行政区域的水环境质量负责，确保水质安全，定期公布出入境断面水质状况。 -/
def norm_7dcdcdea39ef_33 : Norm := ⟨"县级以上人民政府", "加强水污染防治，建立目标责任制，对本行政区域的水环境质量负责，确保水质安全，定期公布出入境断面水质状况", .require⟩
theorem cases_7dcdcdea39ef_33 : Cases norm_7dcdcdea39ef_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当加强固体废物污染防治工作，加强固体废物分类收集、综合利用和无害化处理体系建设。 -/
def norm_7dcdcdea39ef_35 : Norm := ⟨"各级人民政府", "加强固体废物污染防治工作，加强固体废物分类收集、综合利用和无害化处理体系建设", .require⟩
theorem cases_7dcdcdea39ef_35 : Cases norm_7dcdcdea39ef_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当加强城乡环境综合治理，改善城乡生态系统，推动绿色生态城区建设，完善公共服务设施，提高城乡人居环境质量。 -/
def norm_7dcdcdea39ef_36 : Norm := ⟨"县级以上人民政府", "加强城乡环境综合治理，改善城乡生态系统，推动绿色生态城区建设，完善公共服务设施，提高城乡人居环境质量", .require⟩
theorem cases_7dcdcdea39ef_36 : Cases norm_7dcdcdea39ef_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府有关部门应当采取措施加强对具有自然生态系统代表性、民族特色、重要观赏价值的山峰、喀斯特地貌、森林景观资源、稻作梯田、古大珍稀树木等自然标志物和古城镇、古村落、古文化等历史遗迹的保护。 -/
def norm_7dcdcdea39ef_38 : Norm := ⟨"县级以上人民政府有关部门", "采取措施加强对具有自然生态系统代表性、民族特色、重要观赏价值的山峰、喀斯特地貌、森林景观资源、稻作梯田、古大珍稀树木等自然标志物和古城镇、古村落、古文化等历史遗迹的保护", .require⟩
theorem cases_7dcdcdea39ef_38 : Cases norm_7dcdcdea39ef_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府有关部门应当向同级人民政府报告职责范围内的生态文明建设工作情况，由同级生态文明建设机构对报告进行评估，评估结果作为生态文明建设目标考核的重要依据。 -/
def norm_7dcdcdea39ef_43 : Norm := ⟨"县级以上人民政府有关部门", "向同级人民政府报告职责范围内的生态文明建设工作情况，由同级生态文明建设机构对报告进行评估，评估结果作为生态文明建设目标考核的重要依据", .require⟩
theorem cases_7dcdcdea39ef_43 : Cases norm_7dcdcdea39ef_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当将生态文明建设作为公共财政支出的重要内容，在年度财政预算中统筹安排，逐步加大投入。 -/
def norm_7dcdcdea39ef_46 : Norm := ⟨"县级以上人民政府", "将生态文明建设作为公共财政支出的重要内容，在年度财政预算中统筹安排，逐步加大投入", .require⟩
theorem cases_7dcdcdea39ef_46 : Cases norm_7dcdcdea39ef_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当安排资金，用于支持有关生态文明建设的科学技术研究开发和有利于生态文明建设的科技创新和管理创新，推动资源节约型、环境友好型技术和产品的示范、推广与应用，提高自主创新能力。 -/
def norm_7dcdcdea39ef_50 : Norm := ⟨"县级以上人民政府", "安排资金，用于支持有关生态文明建设的科学技术研究开发和有利于生态文明建设的科技创新和管理创新，推动资源节约型、环境友好型技术和产品的示范、推广与应用，提高自主创新能力", .require⟩
theorem cases_7dcdcdea39ef_50 : Cases norm_7dcdcdea39ef_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　法律援助机构应当为符合法律援助条件的环境污染受害人提供法律援助。 -/
def norm_7dcdcdea39ef_55 : Norm := ⟨"法律援助机构", "为符合法律援助条件的环境污染受害人提供法律援助", .require⟩
theorem cases_7dcdcdea39ef_55 : Cases norm_7dcdcdea39ef_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　省人民政府环境保护主管部门应当定期发布生态环境状况公报。 -/
def norm_7dcdcdea39ef_58 : Norm := ⟨"省人民政府环境保护主管部门", "定期发布生态环境状况公报", .require⟩
theorem cases_7dcdcdea39ef_58 : Cases norm_7dcdcdea39ef_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民代表大会及其常务委员会应当加强生态文明建设的监督，定期听取和审议同级人民政府有关生态文明建设的报告，检查督促生态文明建设实施情况。 -/
def norm_7dcdcdea39ef_62 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "加强生态文明建设的监督，定期听取和审议同级人民政府有关生态文明建设的报告，检查督促生态文明建设实施情况", .require⟩
theorem cases_7dcdcdea39ef_62 : Cases norm_7dcdcdea39ef_62 .aligned .opposed := obligation _ _

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
-/
/- 原文节选　第四条　各级人民政府应当加强对生态环境保护工作的组织领导，坚持科学民主依法决策，统筹研究处理重大问题，组织制定和实施有利于生态环境保护的政策措施，推进经济发展方式转变和产业结构调整。 -/
def norm_99ecb89ee271_4 : Norm := ⟨"各级人民政府", "加强对生态环境保护工作的组织领导，坚持科学民主依法决策，统筹研究处理重大问题，组织制定和实施有利于生态环境保护的政策措施，推进经济发展方式转变和产业结构调整", .require⟩
theorem cases_99ecb89ee271_4 : Cases norm_99ecb89ee271_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当加强生态环境保护宣传和知识普及工作，定期组织开展生态环境科学知识和相关法律、法规教育，为基层群众性自治组织、社会组织、环境保护志愿者开展生态环境保护法律、法规和生态环境保护知识的宣传提供便利条件。 -/
def norm_99ecb89ee271_8 : Norm := ⟨"各级人民政府及有关部门", "加强生态环境保护宣传和知识普及工作，定期组织开展生态环境科学知识和相关法律、法规教育，为基层群众性自治组织、社会组织、环境保护志愿者开展生态环境保护法律、法规和生态环境保护知识的宣传提供便利条件", .require⟩
theorem cases_99ecb89ee271_8 : Cases norm_99ecb89ee271_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据不同区域功能和经济社会发展需要，划定生态功能区划并执行相应的环境质量标准和污染物排放标准。 -/
def norm_99ecb89ee271_10 : Norm := ⟨"县级以上人民政府", "根据不同区域功能和经济社会发展需要，划定生态功能区划并执行相应的环境质量标准和污染物排放标准", .require⟩
theorem cases_99ecb89ee271_10 : Cases norm_99ecb89ee271_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府生态环境主管部门应当加强生态环境管理信息化建设，建立健全统一的生态环境数据管理系统，依托全省统一的数据共享交换平台，为本省生态环境保护工作提供数据支撑，推动生态环境保护工作信息化、数字化和智能化管理。 -/
def norm_99ecb89ee271_11 : Norm := ⟨"省人民政府生态环境主管部门", "加强生态环境管理信息化建设，建立健全统一的生态环境数据管理系统，依托全省统一的数据共享交换平台，为本省生态环境保护工作提供数据支撑，推动生态环境保护工作信息化、数字化和智能化管理", .require⟩
theorem cases_99ecb89ee271_11 : Cases norm_99ecb89ee271_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　实行排污许可重点管理的企业事业单位和其他生产经营者应当开展排污状况自行监测，并按规定保存原始监测记录。 -/
def norm_99ecb89ee271_16 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "开展排污状况自行监测，并按规定保存原始监测记录", .require⟩
theorem cases_99ecb89ee271_16 : Cases norm_99ecb89ee271_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门应当及时采集企业事业单位和其他生产经营者的生态环境信用信息，建立生态环境信用档案，实施生态环境信用评价制度和严重生态环境违法失信名单制度。 -/
def norm_99ecb89ee271_24 : Norm := ⟨"生态环境主管部门", "及时采集企业事业单位和其他生产经营者的生态环境信用信息，建立生态环境信用档案，实施生态环境信用评价制度和严重生态环境违法失信名单制度", .require⟩
theorem cases_99ecb89ee271_24 : Cases norm_99ecb89ee271_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府应当以改善生态环境质量和保障生态环境安全为目标，确定生态保护红线、生态环境质量底线、资源利用上线，制定实施生态环境准入清单，构建生态环境分区管控体系。 -/
def norm_99ecb89ee271_28 : Norm := ⟨"省人民政府", "以改善生态环境质量和保障生态环境安全为目标，确定生态保护红线、生态环境质量底线、资源利用上线，制定实施生态环境准入清单，构建生态环境分区管控体系", .require⟩
theorem cases_99ecb89ee271_28 : Cases norm_99ecb89ee271_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府应当将生态保护补偿纳入地方政府财政转移支付体系，建立健全生态保护补偿机制。 -/
def norm_99ecb89ee271_29 : Norm := ⟨"省人民政府", "将生态保护补偿纳入地方政府财政转移支付体系，建立健全生态保护补偿机制", .require⟩
theorem cases_99ecb89ee271_29 : Cases norm_99ecb89ee271_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强生物安全管理，防止有害生物物种入侵。 -/
def norm_99ecb89ee271_32 : Norm := ⟨"县级以上人民政府", "加强生物安全管理，防止有害生物物种入侵", .require⟩
theorem cases_99ecb89ee271_32 : Cases norm_99ecb89ee271_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　矿山企业应当采取有效措施防止环境污染和生态破坏，对采矿活动造成的环境污染和生态破坏承担恢复治理责任。 -/
def norm_99ecb89ee271_33 : Norm := ⟨"矿山企业", "采取有效措施防止环境污染和生态破坏，对采矿活动造成的环境污染和生态破坏承担恢复治理责任", .require⟩
theorem cases_99ecb89ee271_33 : Cases norm_99ecb89ee271_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当引导居民开展生活垃圾分类，组织有关部门制定生活垃圾分类指南和指导目录，建立健全生活垃圾分类的投放、收集、运输和处理的长效管理机制。 -/
def norm_99ecb89ee271_34 : Norm := ⟨"县级以上人民政府", "引导居民开展生活垃圾分类，组织有关部门制定生活垃圾分类指南和指导目录，建立健全生活垃圾分类的投放、收集、运输和处理的长效管理机制", .require⟩
theorem cases_99ecb89ee271_34 : Cases norm_99ecb89ee271_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当推进乡村绿色发展，改善农村人居环境。 -/
def norm_99ecb89ee271_35 : Norm := ⟨"县级以上人民政府", "推进乡村绿色发展，改善农村人居环境", .require⟩
theorem cases_99ecb89ee271_35 : Cases norm_99ecb89ee271_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当加强农村环境监督管理能力建设，推进农村环境综合整治。 -/
def norm_99ecb89ee271_36 : Norm := ⟨"县级以上人民政府", "加强农村环境监督管理能力建设，推进农村环境综合整治", .require⟩
theorem cases_99ecb89ee271_36 : Cases norm_99ecb89ee271_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府及其有关部门应当严格执行国家对严重污染环境、破坏生态等的技术、工艺、设备、材料和产品淘汰制度。 -/
def norm_99ecb89ee271_41 : Norm := ⟨"各级人民政府及其有关部门", "严格执行国家对严重污染环境、破坏生态等的技术、工艺、设备、材料和产品淘汰制度", .require⟩
theorem cases_99ecb89ee271_41 : Cases norm_99ecb89ee271_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府生态环境主管部门应当根据核定的重点污染物排放总量控制指标，结合本行政区域生态环境质量状况和重点污染物削减要求，按照公平原则核定分配重点污染物排放总量控制指标。 -/
def norm_99ecb89ee271_42 : Norm := ⟨"县级以上人民政府生态环境主管部门", "根据核定的重点污染物排放总量控制指标，结合本行政区域生态环境质量状况和重点污染物削减要求，按照公平原则核定分配重点污染物排放总量控制指标", .require⟩
theorem cases_99ecb89ee271_42 : Cases norm_99ecb89ee271_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　排污单位应当按照国家和本省的规定设置排污口，并安装标志牌。 -/
def norm_99ecb89ee271_44 : Norm := ⟨"排污单位", "按照国家和本省的规定设置排污口，并安装标志牌", .require⟩
theorem cases_99ecb89ee271_44 : Cases norm_99ecb89ee271_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府及其有关部门应当依法加强生态环境风险管理，开展应急演练，做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作。 -/
def norm_99ecb89ee271_45 : Norm := ⟨"各级人民政府及其有关部门", "依法加强生态环境风险管理，开展应急演练，做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作", .require⟩
theorem cases_99ecb89ee271_45 : Cases norm_99ecb89ee271_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　企业事业单位和其他生产经营者应当定期开展生态环境风险隐患排查及调查评估，依法编制突发环境事件应急预案，报所在地县级以上人民政府生态环境主管部门备案，定期开展演练。 -/
def norm_99ecb89ee271_46 : Norm := ⟨"企业事业单位和其他生产经营者", "定期开展生态环境风险隐患排查及调查评估，依法编制突发环境事件应急预案，报所在地县级以上人民政府生态环境主管部门备案，定期开展演练", .require⟩
theorem cases_99ecb89ee271_46 : Cases norm_99ecb89ee271_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府及其农业农村等有关部门和机构应当指导农业生产经营者科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、化肥等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染。 -/
def norm_99ecb89ee271_47 : Norm := ⟨"各级人民政府及其农业农村等有关部门和机构", "指导农业生产经营者科学种植和养殖，科学合理安全使用农药、兽药、饲料和饲料添加剂、化肥等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染", .require⟩
theorem cases_99ecb89ee271_47 : Cases norm_99ecb89ee271_47 .aligned .opposed := obligation _ _

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
-/
/- 原文节选　第三条　各级人民政府应当将生活饮用水卫生工作纳入经济社会发展规划，开展生活饮用水卫生宣传教育，普及生活饮用水卫生知识。 -/
def norm_801b24a25628_3 : Norm := ⟨"各级人民政府", "将生活饮用水卫生工作纳入经济社会发展规划，开展生活饮用水卫生宣传教育，普及生活饮用水卫生知识", .require⟩
theorem cases_801b24a25628_3 : Cases norm_801b24a25628_3 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府卫生行政部门应当每年定期对供水单位的卫生安全工作以及生产经营场所或者设备、设施等进行监督监测和检验评价。 -/
def norm_801b24a25628_16 : Norm := ⟨"县级以上人民政府卫生行政部门", "每年定期对供水单位的卫生安全工作以及生产经营场所或者设备、设施等进行监督监测和检验评价", .require⟩
theorem cases_801b24a25628_16 : Cases norm_801b24a25628_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府卫生行政部门应当定期向社会公布生活饮用水卫生安全状况和生活饮用水卫生监督抽检情况。 -/
def norm_801b24a25628_23 : Norm := ⟨"省人民政府卫生行政部门", "定期向社会公布生活饮用水卫生安全状况和生活饮用水卫生监督抽检情况", .require⟩
theorem cases_801b24a25628_23 : Cases norm_801b24a25628_23 .aligned .opposed := obligation _ _

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
-/
/- 原文节选　第四条　县级以上人民政府应当加强对电梯管理工作的领导，督促相关部门依法履行电梯监督管理职责，建立健全电梯管理工作协调机制，协调解决电梯管理中的重大问题。 -/
def norm_66b9ba44518c_4 : Norm := ⟨"县级以上人民政府", "加强对电梯管理工作的领导，督促相关部门依法履行电梯监督管理职责，建立健全电梯管理工作协调机制，协调解决电梯管理中的重大问题", .require⟩
theorem cases_66b9ba44518c_4 : Cases norm_66b9ba44518c_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市场监管部门和有关部门应当加强特种设备法律、法规和电梯安全知识宣传普及工作，倡导文明乘梯，增强社会公众的安全意识。 -/
def norm_66b9ba44518c_6 : Norm := ⟨"市场监管部门和有关部门", "加强特种设备法律、法规和电梯安全知识宣传普及工作，倡导文明乘梯，增强社会公众的安全意识", .require⟩
theorem cases_66b9ba44518c_6 : Cases norm_66b9ba44518c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，组织开展电梯安全宣传等活动。 -/
def norm_66b9ba44518c_8 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，组织开展电梯安全宣传等活动", .require⟩
theorem cases_66b9ba44518c_8 : Cases norm_66b9ba44518c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建筑设计单位应当严格按照有关规定、规范、标准的要求，设计电梯的数量、参数，设置井道和轿厢移动通信设施装设空间，保证电梯选型、配置、通信装置与建筑结构、使用要求相适应，并综合考虑安全、急救、消防、无障碍通行等功能需求。 -/
def norm_66b9ba44518c_10 : Norm := ⟨"建筑设计单位", "严格按照有关规定、规范、标准的要求，设计电梯的数量、参数，设置井道和轿厢移动通信设施装设空间，保证电梯选型、配置、通信装置与建筑结构、使用要求相适应，并综合考虑安全、急救、消防、无障碍通行等功能需求", .require⟩
theorem cases_66b9ba44518c_10 : Cases norm_66b9ba44518c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当按照相关安全技术规范、标准及电梯工程设计文件和合同约定的要求选型配置和购置电梯，为电梯轿厢通信网络建设预留所需管孔、设施装设空间。 -/
def norm_66b9ba44518c_11 : Norm := ⟨"建设单位", "按照相关安全技术规范、标准及电梯工程设计文件和合同约定的要求选型配置和购置电梯，为电梯轿厢通信网络建设预留所需管孔、设施装设空间", .require⟩
theorem cases_66b9ba44518c_11 : Cases norm_66b9ba44518c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　电梯生产单位不得通过设置密码等技术屏障影响电梯正常运行和维护保养。 -/
def norm_66b9ba44518c_13 : Norm := ⟨"电梯生产单位", "通过设置密码等技术屏障影响电梯正常运行和维护保养", .forbid⟩
theorem cases_66b9ba44518c_13 : Cases norm_66b9ba44518c_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　电梯生产单位应当对电梯作业人员进行电梯安全教育和技能培训，并进行考核，保证电梯作业人员具备必要的电梯安全知识和作业技能。 -/
def norm_66b9ba44518c_14 : Norm := ⟨"电梯生产单位", "对电梯作业人员进行电梯安全教育和技能培训，并进行考核，保证电梯作业人员具备必要的电梯安全知识和作业技能", .require⟩
theorem cases_66b9ba44518c_14 : Cases norm_66b9ba44518c_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　电梯使用单位应当在电梯投入使用前到当地县级人民政府市场监管部门办理使用登记手续。 -/
def norm_66b9ba44518c_22 : Norm := ⟨"电梯使用单位", "在电梯投入使用前到当地县级人民政府市场监管部门办理使用登记手续", .require⟩
theorem cases_66b9ba44518c_22 : Cases norm_66b9ba44518c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各基础电信运营企业及信息基础设施服务企业应当根据建设单位或者电梯使用单位的申请，及时装设通信设施，确保电梯轿厢内移动通信信号全覆盖。 -/
def norm_66b9ba44518c_24 : Norm := ⟨"各基础电信运营企业及信息基础设施服务企业", "根据建设单位或者电梯使用单位的申请，及时装设通信设施，确保电梯轿厢内移动通信信号全覆盖", .require⟩
theorem cases_66b9ba44518c_24 : Cases norm_66b9ba44518c_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　电梯使用单位应当对每台电梯分别建立安全技术档案。 -/
def norm_66b9ba44518c_30 : Norm := ⟨"电梯使用单位", "对每台电梯分别建立安全技术档案", .require⟩
theorem cases_66b9ba44518c_30 : Cases norm_66b9ba44518c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　电梯维护保养单位应当定期对作业人员进行安全教育和技术培训，并记录教育和培训情况。 -/
def norm_66b9ba44518c_39 : Norm := ⟨"电梯维护保养单位", "定期对作业人员进行安全教育和技术培训，并记录教育和培训情况", .require⟩
theorem cases_66b9ba44518c_39 : Cases norm_66b9ba44518c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市场监管部门应当对首次办理使用登记之日起满十五年的电梯实施重点监督检查，增加检查频次。 -/
def norm_66b9ba44518c_46 : Norm := ⟨"市场监管部门", "对首次办理使用登记之日起满十五年的电梯实施重点监督检查，增加检查频次", .require⟩
theorem cases_66b9ba44518c_46 : Cases norm_66b9ba44518c_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市场监管部门应当会同有关部门、社会组织建立对生产、经营、使用、维护保养单位的质量信誉考核和失信企业惩戒制度，强化信用管理，按规定及时上传、公布不良行为记录。 -/
def norm_66b9ba44518c_47 : Norm := ⟨"市场监管部门", "会同有关部门、社会组织建立对生产、经营、使用、维护保养单位的质量信誉考核和失信企业惩戒制度，强化信用管理，按规定及时上传、公布不良行为记录", .require⟩
theorem cases_66b9ba44518c_47 : Cases norm_66b9ba44518c_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市场监管部门应当会同应急、公安、住房城乡建设和通信管理等部门，建立电梯应急处置与救援体系，完善电梯应急处置与救援机制。 -/
def norm_66b9ba44518c_48 : Norm := ⟨"市场监管部门", "会同应急、公安、住房城乡建设和通信管理等部门，建立电梯应急处置与救援体系，完善电梯应急处置与救援机制", .require⟩
theorem cases_66b9ba44518c_48 : Cases norm_66b9ba44518c_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当建立健全政府主导、部门协同、企业主体、社会共同参与的住宅电梯多元共治机制。 -/
def norm_66b9ba44518c_49 : Norm := ⟨"县级以上人民政府", "建立健全政府主导、部门协同、企业主体、社会共同参与的住宅电梯多元共治机制", .require⟩
theorem cases_66b9ba44518c_49 : Cases norm_66b9ba44518c_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级人民政府市场监管部门应当加强电梯隐患排查及综合整治，督促各级管理网格履行职责，组织开展电梯协管员和义务监督员的培训。 -/
def norm_66b9ba44518c_51 : Norm := ⟨"县级人民政府市场监管部门", "加强电梯隐患排查及综合整治，督促各级管理网格履行职责，组织开展电梯协管员和义务监督员的培训", .require⟩
theorem cases_66b9ba44518c_51 : Cases norm_66b9ba44518c_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　房屋销售单位应当将电梯的品牌、数量、额定速度、额定载重量等配置信息向购房者公示，并写入购房合同，住房城乡建设部门负责监督实施。 -/
def norm_66b9ba44518c_53 : Norm := ⟨"房屋销售单位", "将电梯的品牌、数量、额定速度、额定载重量等配置信息向购房者公示，并写入购房合同，住房城乡建设部门负责监督实施", .require⟩
theorem cases_66b9ba44518c_53 : Cases norm_66b9ba44518c_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　住宅电梯所在地的村（居）民委员会应当配合政府及其有关部门做好住宅电梯管理工作，参与隐患协调处理和协助救援，配备电梯协管员。 -/
def norm_66b9ba44518c_55 : Norm := ⟨"住宅电梯所在地的村（居）民委员会", "配合政府及其有关部门做好住宅电梯管理工作，参与隐患协调处理和协助救援，配备电梯协管员", .require⟩
theorem cases_66b9ba44518c_55 : Cases norm_66b9ba44518c_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　业主应当支持电梯使用单位管理工作，发现电梯安全隐患及时向相关部门反映。 -/
def norm_66b9ba44518c_57 : Norm := ⟨"业主", "支持电梯使用单位管理工作，发现电梯安全隐患及时向相关部门反映", .require⟩
theorem cases_66b9ba44518c_57 : Cases norm_66b9ba44518c_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级人民政府应当加强对无物业管理、无维护保养、无维修资金以及存在重大事故隐患的住宅电梯的管理和统筹协调，落实整改责任和资金安排，消除事故隐患和风险，促进多元共治。 -/
def norm_66b9ba44518c_60 : Norm := ⟨"县级人民政府", "加强对无物业管理、无维护保养、无维修资金以及存在重大事故隐患的住宅电梯的管理和统筹协调，落实整改责任和资金安排，消除事故隐患和风险，促进多元共治", .require⟩
theorem cases_66b9ba44518c_60 : Cases norm_66b9ba44518c_60 .aligned .opposed := obligation _ _

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
-/
/- 原文节选　第四条　县级以上人民政府应当加强对畜禽屠宰管理工作的领导，强化畜禽屠宰管理队伍建设，建立完善畜禽产品质量安全追溯体系，协调解决畜禽屠宰管理工作中的重大问题，将畜禽屠宰管理工作所需经费列入本级财政预算。 -/
def norm_a05095de9da9_4 : Norm := ⟨"县级以上人民政府", "加强对畜禽屠宰管理工作的领导，强化畜禽屠宰管理队伍建设，建立完善畜禽产品质量安全追溯体系，协调解决畜禽屠宰管理工作中的重大问题，将畜禽屠宰管理工作所需经费列入本级财政预算", .require⟩
theorem cases_a05095de9da9_4 : Cases norm_a05095de9da9_4 .aligned .opposed := obligation _ _

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
-/
/- 原文节选　第四条　县级以上人民政府应当加强本行政区域内的畜禽遗传资源保护利用工作的领导，协调解决畜禽遗传资源保护利用中的重大问题，统筹安排资金用于畜禽遗传资源保护、创新攻关、品种选育、良种推广等工作，并将畜禽遗传资源保护经费列入同级财政预算。 -/
def norm_41498039b0bb_4 : Norm := ⟨"县级以上人民政府", "加强本行政区域内的畜禽遗传资源保护利用工作的领导，协调解决畜禽遗传资源保护利用中的重大问题，统筹安排资金用于畜禽遗传资源保护、创新攻关、品种选育、良种推广等工作，并将畜禽遗传资源保护经费列入同级财政预算", .require⟩
theorem cases_41498039b0bb_4 : Cases norm_41498039b0bb_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及有关部门应当加强畜禽遗传资源有关法律、法规和知识宣传普及工作。 -/
def norm_41498039b0bb_6 : Norm := ⟨"各级人民政府及有关部门", "加强畜禽遗传资源有关法律、法规和知识宣传普及工作", .require⟩
theorem cases_41498039b0bb_6 : Cases norm_41498039b0bb_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府农业农村主管部门应当建立畜禽遗传资源动态监测机制，组织省级畜禽遗传资源保种场、保护区和基因库及时更新数据，推进畜禽遗传资源保护信息化建设。 -/
def norm_41498039b0bb_18 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建立畜禽遗传资源动态监测机制，组织省级畜禽遗传资源保种场、保护区和基因库及时更新数据，推进畜禽遗传资源保护信息化建设", .require⟩
theorem cases_41498039b0bb_18 : Cases norm_41498039b0bb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当加强特色畜禽品种原产地保护，支持开发优质畜禽产品，推进畜禽产业市场化、标准化、规模化、品牌化，促进畜禽产业发展。 -/
def norm_41498039b0bb_20 : Norm := ⟨"县级以上人民政府", "加强特色畜禽品种原产地保护，支持开发优质畜禽产品，推进畜禽产业市场化、标准化、规模化、品牌化，促进畜禽产业发展", .require⟩
theorem cases_41498039b0bb_20 : Cases norm_41498039b0bb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关部门应当推进畜禽遗传资源相关重点学科建设，开展畜禽遗传资源保护利用的基础研究和应用研究，加强关键核心技术、前沿技术等的研发和创新，组织重大技术攻关和成果应用示范活动。 -/
def norm_41498039b0bb_21 : Norm := ⟨"县级以上人民政府及其有关部门", "推进畜禽遗传资源相关重点学科建设，开展畜禽遗传资源保护利用的基础研究和应用研究，加强关键核心技术、前沿技术等的研发和创新，组织重大技术攻关和成果应用示范活动", .require⟩
theorem cases_41498039b0bb_21 : Cases norm_41498039b0bb_21 .aligned .opposed := obligation _ _

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
-/
/- 原文节选　第十三条　县级以上人民政府应当加强矛盾纠纷多元化解能力建设，定期研究部署相关工作，督促各有关部门和单位落实矛盾纠纷多元化解责任，组织动员各方面力量参与矛盾纠纷化解。 -/
def norm_5c30ecbae853_13 : Norm := ⟨"县级以上人民政府", "加强矛盾纠纷多元化解能力建设，定期研究部署相关工作，督促各有关部门和单位落实矛盾纠纷多元化解责任，组织动员各方面力量参与矛盾纠纷化解", .require⟩
theorem cases_5c30ecbae853_13 : Cases norm_5c30ecbae853_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，对符合和解、调解条件的，依法协调当事人和解、调解。 -/
def norm_5c30ecbae853_17 : Norm := ⟨"公安机关", "建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，对符合和解、调解条件的，依法协调当事人和解、调解", .require⟩
theorem cases_5c30ecbae853_17 : Cases norm_5c30ecbae853_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府其他有关主管部门应当按照各自职责，指导有关行业、专业领域设立相应的行业性专业性调解组织，对特定行业、专业领域的矛盾纠纷进行调解。 -/
def norm_5c30ecbae853_18 : Norm := ⟨"县级以上人民政府其他有关主管部门", "按照各自职责，指导有关行业、专业领域设立相应的行业性专业性调解组织，对特定行业、专业领域的矛盾纠纷进行调解", .require⟩
theorem cases_5c30ecbae853_18 : Cases norm_5c30ecbae853_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　信访部门应当及时受理、转送、交办信访事项。 -/
def norm_5c30ecbae853_19 : Norm := ⟨"信访部门", "及时受理、转送、交办信访事项", .require⟩
theorem cases_5c30ecbae853_19 : Cases norm_5c30ecbae853_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级国家机关及有关部门应当提升工作质量和水平，依法行政、公正司法、规范文明执法，预防和减少矛盾纠纷。 -/
def norm_5c30ecbae853_27 : Norm := ⟨"各级国家机关及有关部门", "提升工作质量和水平，依法行政、公正司法、规范文明执法，预防和减少矛盾纠纷", .require⟩
theorem cases_5c30ecbae853_27 : Cases norm_5c30ecbae853_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　矛盾纠纷多元化解领导机构应当将矛盾纠纷多元化解工作纳入有关责任制考核和工作考评。 -/
def norm_5c30ecbae853_28 : Norm := ⟨"矛盾纠纷多元化解领导机构", "将矛盾纠纷多元化解工作纳入有关责任制考核和工作考评", .require⟩
theorem cases_5c30ecbae853_28 : Cases norm_5c30ecbae853_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当为矛盾纠纷多元化解工作提供必要的经费支持，建立与经济发展相适应的矛盾纠纷多元化解工作经费保障机制，按照预算管理的规定将矛盾纠纷多元化解工作经费纳入财政预算，并及时足额拨付。 -/
def norm_5c30ecbae853_29 : Norm := ⟨"县级以上人民政府", "为矛盾纠纷多元化解工作提供必要的经费支持，建立与经济发展相适应的矛盾纠纷多元化解工作经费保障机制，按照预算管理的规定将矛盾纠纷多元化解工作经费纳入财政预算，并及时足额拨付", .require⟩
theorem cases_5c30ecbae853_29 : Cases norm_5c30ecbae853_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当鼓励、支持人民调解工作，推动人民调解委员会队伍建设。 -/
def norm_5c30ecbae853_32 : Norm := ⟨"各级人民政府", "鼓励、支持人民调解工作，推动人民调解委员会队伍建设", .require⟩
theorem cases_5c30ecbae853_32 : Cases norm_5c30ecbae853_32 .aligned .opposed := obligation _ _

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
-/
/- 原文节选　第四条　县级以上人民政府应当加强管道建设和保护工作的领导，建立健全管道建设和保护工作协调机制，督促、检查有关部门和下级人民政府依法履行管道建设和保护职责，组织排除管道建设和保护中的重大外部安全隐患。 -/
def norm_6e85c9b5517a_4 : Norm := ⟨"县级以上人民政府", "加强管道建设和保护工作的领导，建立健全管道建设和保护工作协调机制，督促、检查有关部门和下级人民政府依法履行管道建设和保护职责，组织排除管道建设和保护中的重大外部安全隐患", .require⟩
theorem cases_6e85c9b5517a_4 : Cases norm_6e85c9b5517a_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得实施危害管道安全的行为。 -/
def norm_6e85c9b5517a_9 : Norm := ⟨"任何单位和个人", "实施危害管道安全的行为", .forbid⟩
theorem cases_6e85c9b5517a_9 : Cases norm_6e85c9b5517a_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　管道企业应当根据全省管道发展规划编制本企业管道建设规划。 -/
def norm_6e85c9b5517a_11 : Norm := ⟨"管道企业", "根据全省管道发展规划编制本企业管道建设规划", .require⟩
theorem cases_6e85c9b5517a_11 : Cases norm_6e85c9b5517a_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府能源主管部门应当依托省政府数据共享平台，加强全省管道信息系统建设，健全管道信息数据采集、管理、共享机制，为国土空间规划、交通运输、工程建设、防洪抢险以及应急处置提供信息服务。 -/
def norm_6e85c9b5517a_22 : Norm := ⟨"省人民政府能源主管部门", "依托省政府数据共享平台，加强全省管道信息系统建设，健全管道信息数据采集、管理、共享机制，为国土空间规划、交通运输、工程建设、防洪抢险以及应急处置提供信息服务", .require⟩
theorem cases_6e85c9b5517a_22 : Cases norm_6e85c9b5517a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　管道企业应当在管道全生命周期推行管道完整性管理，配备管道保护所必需的人员和具有管道全生命周期监测预警、调度管理等功能的管道保护技术装备及系统，研究开发和使用先进适用的管道保护技术，保证管道保护所必需的经费投入。 -/
def norm_6e85c9b5517a_23 : Norm := ⟨"管道企业", "在管道全生命周期推行管道完整性管理，配备管道保护所必需的人员和具有管道全生命周期监测预警、调度管理等功能的管道保护技术装备及系统，研究开发和使用先进适用的管道保护技术，保证管道保护所必需的经费投入", .require⟩
theorem cases_6e85c9b5517a_23 : Cases norm_6e85c9b5517a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　管道企业应当建立、健全管道巡护制度，配备相应的专门护线队伍，负责管道的日常巡护。 -/
def norm_6e85c9b5517a_24 : Norm := ⟨"管道企业", "建立、健全管道巡护制度，配备相应的专门护线队伍，负责管道的日常巡护", .require⟩
theorem cases_6e85c9b5517a_24 : Cases norm_6e85c9b5517a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　管道企业应当建立健全安全风险分级管控和隐患排查治理双重预防机制，确保安全风险和隐患及时发现、及时处置。 -/
def norm_6e85c9b5517a_25 : Norm := ⟨"管道企业", "建立健全安全风险分级管控和隐患排查治理双重预防机制，确保安全风险和隐患及时发现、及时处置", .require⟩
theorem cases_6e85c9b5517a_25 : Cases norm_6e85c9b5517a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　管道沿线县级以上人民政府应当加强对管道行业生产安全事故应急救援队伍建设的统一规划、组织和指导。 -/
def norm_6e85c9b5517a_29 : Norm := ⟨"管道沿线县级以上人民政府", "加强对管道行业生产安全事故应急救援队伍建设的统一规划、组织和指导", .require⟩
theorem cases_6e85c9b5517a_29 : Cases norm_6e85c9b5517a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府应当建立健全与管道企业的高后果区风险防控联动机制，督促管道保护工作，协调解决高后果区的重要事项。 -/
def norm_6e85c9b5517a_30 : Norm := ⟨"县级人民政府", "建立健全与管道企业的高后果区风险防控联动机制，督促管道保护工作，协调解决高后果区的重要事项", .require⟩
theorem cases_6e85c9b5517a_30 : Cases norm_6e85c9b5517a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府管道保护主管部门应当将高后果区作为重点监督管理区域，加强所在地管道高后果区监督检查，指导督促管道企业采取必要技术防护措施、落实巡护要求，保障管道安全。 -/
def norm_6e85c9b5517a_31 : Norm := ⟨"县级以上人民政府管道保护主管部门", "将高后果区作为重点监督管理区域，加强所在地管道高后果区监督检查，指导督促管道企业采取必要技术防护措施、落实巡护要求，保障管道安全", .require⟩
theorem cases_6e85c9b5517a_31 : Cases norm_6e85c9b5517a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府管道保护主管部门应当组织管道企业每半年进行一次高后果区的安全宣传。 -/
def norm_6e85c9b5517a_32 : Norm := ⟨"县级以上人民政府管道保护主管部门", "组织管道企业每半年进行一次高后果区的安全宣传", .require⟩
theorem cases_6e85c9b5517a_32 : Cases norm_6e85c9b5517a_32 .aligned .opposed := obligation _ _

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
-/
/- 原文节选　第五条　县级以上人民政府应当建立健全矿产资源管理工作机制，统筹解决矿产资源开发利用和保护工作中的重大问题。 -/
def norm_7d8b127ab40a_5 : Norm := ⟨"县级以上人民政府", "建立健全矿产资源管理工作机制，统筹解决矿产资源开发利用和保护工作中的重大问题", .require⟩
theorem cases_7d8b127ab40a_5 : Cases norm_7d8b127ab40a_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当加强矿产资源领域人才队伍建设，培养和引进专业技术人才，强化教育和培训，提升从业人员素质。 -/
def norm_7d8b127ab40a_9 : Norm := ⟨"县级以上人民政府及其有关部门", "加强矿产资源领域人才队伍建设，培养和引进专业技术人才，强化教育和培训，提升从业人员素质", .require⟩
theorem cases_7d8b127ab40a_9 : Cases norm_7d8b127ab40a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府自然资源主管部门应当会同发展改革、应急管理、生态环境、工业和信息化、水行政、能源、交通运输、林业等有关主管部门做好矿业权出让前期工作，确保矿业权出让与用地用林用草等审批事项有效衔接，符合生态环境保护、安全生产等相关要求。 -/
def norm_7d8b127ab40a_13 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同发展改革、应急管理、生态环境、工业和信息化、水行政、能源、交通运输、林业等有关主管部门做好矿业权出让前期工作，确保矿业权出让与用地用林用草等审批事项有效衔接，符合生态环境保护、安全生产等相关要求", .require⟩
theorem cases_7d8b127ab40a_13 : Cases norm_7d8b127ab40a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府自然资源主管部门应当按照国务院规定的权限组织矿业权出让，科学编制矿业权出让计划，加强对矿业权出让工作的统筹安排。 -/
def norm_7d8b127ab40a_14 : Norm := ⟨"县级以上人民政府自然资源主管部门", "按照国务院规定的权限组织矿业权出让，科学编制矿业权出让计划，加强对矿业权出让工作的统筹安排", .require⟩
theorem cases_7d8b127ab40a_14 : Cases norm_7d8b127ab40a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　矿业权出让部门应当按照矿业权出让合同的约定全面履行自己的义务。 -/
def norm_7d8b127ab40a_19 : Norm := ⟨"矿业权出让部门", "按照矿业权出让合同的约定全面履行自己的义务", .require⟩
theorem cases_7d8b127ab40a_19 : Cases norm_7d8b127ab40a_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　采矿权人应当按照国家有关规定将闭坑地质报告报送县级以上人民政府自然资源主管部门。 -/
def norm_7d8b127ab40a_31 : Norm := ⟨"采矿权人", "按照国家有关规定将闭坑地质报告报送县级以上人民政府自然资源主管部门", .require⟩
theorem cases_7d8b127ab40a_31 : Cases norm_7d8b127ab40a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当加强对矿区生态修复工作的统筹和监督，保障矿区生态修复与污染防治、水土保持、植被恢复等协同实施，提升矿区生态环境保护和恢复效果。 -/
def norm_7d8b127ab40a_36 : Norm := ⟨"县级以上人民政府", "加强对矿区生态修复工作的统筹和监督，保障矿区生态修复与污染防治、水土保持、植被恢复等协同实施，提升矿区生态环境保护和恢复效果", .require⟩
theorem cases_7d8b127ab40a_36 : Cases norm_7d8b127ab40a_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府应当按照国家有关规定加强战略性矿产资源储备设施建设，组织实施矿产品储备，建立灵活高效的收储、轮换、动用机制。 -/
def norm_7d8b127ab40a_42 : Norm := ⟨"省人民政府", "按照国家有关规定加强战略性矿产资源储备设施建设，组织实施矿产品储备，建立灵活高效的收储、轮换、动用机制", .require⟩
theorem cases_7d8b127ab40a_42 : Cases norm_7d8b127ab40a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　开采战略性矿产资源的采矿权人应当按照国家有关规定，落实产能储备责任，合理规划生产能力，确保应急增产需要。 -/
def norm_7d8b127ab40a_44 : Norm := ⟨"开采战略性矿产资源的采矿权人", "按照国家有关规定，落实产能储备责任，合理规划生产能力，确保应急增产需要", .require⟩
theorem cases_7d8b127ab40a_44 : Cases norm_7d8b127ab40a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府自然资源主管部门和其他有关部门应当按照职责分工，加强对矿产资源勘查、开采和矿区生态修复等活动的监督检查，依法及时查处违法行为，维护矿产资源国家所有者权益和矿业权人合法权益，维护矿产资源勘查、开采区域的生产秩序、工作秩序。 -/
def norm_7d8b127ab40a_46 : Norm := ⟨"县级以上人民政府自然资源主管部门和其他有关部门", "按照职责分工，加强对矿产资源勘查、开采和矿区生态修复等活动的监督检查，依法及时查处违法行为，维护矿产资源国家所有者权益和矿业权人合法权益，维护矿产资源勘查、开采区域的生产秩序、工作秩序", .require⟩
theorem cases_7d8b127ab40a_46 : Cases norm_7d8b127ab40a_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府自然资源主管部门和其他有关部门应当加强信息化建设和数据信息共享，运用卫星遥感、无人机航摄等手段，加强矿产资源开发利用智慧监管。 -/
def norm_7d8b127ab40a_51 : Norm := ⟨"县级以上人民政府自然资源主管部门和其他有关部门", "加强信息化建设和数据信息共享，运用卫星遥感、无人机航摄等手段，加强矿产资源开发利用智慧监管", .require⟩
theorem cases_7d8b127ab40a_51 : Cases norm_7d8b127ab40a_51 .aligned .opposed := obligation _ _

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
-/
/- 原文节选　第五条　县级以上人民政府应当加强对社会信用工作的领导，将社会信用体系建设纳入国民经济和社会发展规划，建立议事协调机制，统筹推进本行政区域社会信用体系建设工作，编制社会信用体系建设规划或者实施方案，明确工作机构，充实专职人员，保障工作经费。 -/
def norm_12718b360098_5 : Norm := ⟨"县级以上人民政府", "加强对社会信用工作的领导，将社会信用体系建设纳入国民经济和社会发展规划，建立议事协调机制，统筹推进本行政区域社会信用体系建设工作，编制社会信用体系建设规划或者实施方案，明确工作机构，充实专职人员，保障工作经费", .require⟩
theorem cases_12718b360098_5 : Cases norm_12718b360098_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府发展改革部门应当加强省级信用信息共享平台建设和应用，整合社会信用信息资源，建立跨部门、跨领域、跨地区的社会信用信息共享机制，提供信用查询、区域信用监测、信用风险预警等信用服务。 -/
def norm_12718b360098_7 : Norm := ⟨"省人民政府发展改革部门", "加强省级信用信息共享平台建设和应用，整合社会信用信息资源，建立跨部门、跨领域、跨地区的社会信用信息共享机制，提供信用查询、区域信用监测、信用风险预警等信用服务", .require⟩
theorem cases_12718b360098_7 : Cases norm_12718b360098_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府发展改革部门应当按照国家标准，依托本省统一的数据共享开放平台，建设、运行和维护省级信用信息共享平台，实现省级信用信息共享平台与各行业信用信息系统的开放共享。 -/
def norm_12718b360098_12 : Norm := ⟨"省人民政府发展改革部门", "按照国家标准，依托本省统一的数据共享开放平台，建设、运行和维护省级信用信息共享平台，实现省级信用信息共享平台与各行业信用信息系统的开放共享", .require⟩
theorem cases_12718b360098_12 : Cases norm_12718b360098_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公共信用信息提供单位应当按照公共信用信息目录，及时向省信用信息共享平台或者分平台报送公共信用信息，并对报送信息的合法性、真实性、完整性负责。 -/
def norm_12718b360098_15 : Norm := ⟨"公共信用信息提供单位", "按照公共信用信息目录，及时向省信用信息共享平台或者分平台报送公共信用信息，并对报送信息的合法性、真实性、完整性负责", .require⟩
theorem cases_12718b360098_15 : Cases norm_12718b360098_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　企业应当按照法律、法规的规定，通过国家企业信用信息公示系统主动填报并公示企业年度报告，并对信息的真实性、有效性负责。 -/
def norm_12718b360098_19 : Norm := ⟨"企业", "按照法律、法规的规定，通过国家企业信用信息公示系统主动填报并公示企业年度报告，并对信息的真实性、有效性负责", .require⟩
theorem cases_12718b360098_19 : Cases norm_12718b360098_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府发展改革部门应当会同有关部门建立健全信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，保护信用主体合法权益。 -/
def norm_12718b360098_35 : Norm := ⟨"省人民政府发展改革部门", "会同有关部门建立健全信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，保护信用主体合法权益", .require⟩
theorem cases_12718b360098_35 : Cases norm_12718b360098_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　信用服务机构应当率先开展信用承诺并公示，加强信用服务机构从业人员信用建设。 -/
def norm_12718b360098_46 : Norm := ⟨"信用服务机构", "率先开展信用承诺并公示，加强信用服务机构从业人员信用建设", .require⟩
theorem cases_12718b360098_46 : Cases norm_12718b360098_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　行业主管部门应当建立健全本行业信用信息记录，实现与信用信息共享平台信息共享。 -/
def norm_12718b360098_48 : Norm := ⟨"行业主管部门", "建立健全本行业信用信息记录，实现与信用信息共享平台信息共享", .require⟩
theorem cases_12718b360098_48 : Cases norm_12718b360098_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　有关部门应当结合精神文明建设、道德模范评选和诚信示范企业创建等活动，开展社会公德、职业道德、家庭美德和个人品德教育，树立诚信典范，弘扬诚实守信的传统文化。 -/
def norm_12718b360098_50 : Norm := ⟨"有关部门", "结合精神文明建设、道德模范评选和诚信示范企业创建等活动，开展社会公德、职业道德、家庭美德和个人品德教育，树立诚信典范，弘扬诚实守信的传统文化", .require⟩
theorem cases_12718b360098_50 : Cases norm_12718b360098_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府及其有关部门应当履行向信用主体依法作出的政策承诺以及依法订立的各类合同。 -/
def norm_12718b360098_51 : Norm := ⟨"各级人民政府及其有关部门", "履行向信用主体依法作出的政策承诺以及依法订立的各类合同", .require⟩
theorem cases_12718b360098_51 : Cases norm_12718b360098_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当加强政府采购、政府和社会资本合作、招标投标、招商引资、政府债务等重点领域和乡镇（街道）政务诚信建设，发挥政府在社会信用体系建设工作中的引领和表率作用。 -/
def norm_12718b360098_52 : Norm := ⟨"县级以上人民政府", "加强政府采购、政府和社会资本合作、招标投标、招商引资、政府债务等重点领域和乡镇（街道）政务诚信建设，发挥政府在社会信用体系建设工作中的引领和表率作用", .require⟩
theorem cases_12718b360098_52 : Cases norm_12718b360098_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　省人民政府应当建立健全政务诚信治理体系和监督体系，加大政府失信责任追究力度。 -/
def norm_12718b360098_55 : Norm := ⟨"省人民政府", "建立健全政务诚信治理体系和监督体系，加大政府失信责任追究力度", .require⟩
theorem cases_12718b360098_55 : Cases norm_12718b360098_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府及其有关部门应当加强食品安全、安全生产、生态环境等领域信用建设，依法建立信用档案，将各领域信用评价信息纳入信用信息共享平台，建立完善信用监管制度，健全守信激励和失信惩戒机制。 -/
def norm_12718b360098_56 : Norm := ⟨"县级以上人民政府及其有关部门", "加强食品安全、安全生产、生态环境等领域信用建设，依法建立信用档案，将各领域信用评价信息纳入信用信息共享平台，建立完善信用监管制度，健全守信激励和失信惩戒机制", .require⟩
theorem cases_12718b360098_56 : Cases norm_12718b360098_56 .aligned .opposed := obligation _ _

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
-/
/- 原文节选　第十六条　企业应当结合各自文化建设的实际，将社会科学知识作为职工教育培训内容，开展以职业道德、心理健康、安全生产、绿色低碳等为重点的社会科学普及活动。 -/
def norm_fe6b11dfd193_16 : Norm := ⟨"企业", "结合各自文化建设的实际，将社会科学知识作为职工教育培训内容，开展以职业道德、心理健康、安全生产、绿色低碳等为重点的社会科学普及活动", .require⟩
theorem cases_fe6b11dfd193_16 : Cases norm_fe6b11dfd193_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各类学校及其他培训机构应当根据教育对象的特点、工作性质和职业要求，开展社会科学普及活动。 -/
def norm_fe6b11dfd193_17 : Norm := ⟨"各类学校及其他培训机构", "根据教育对象的特点、工作性质和职业要求，开展社会科学普及活动", .require⟩
theorem cases_fe6b11dfd193_17 : Cases norm_fe6b11dfd193_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当将社会科学普及经费纳入本级预算，建立与社会科学普及发展需求相适应的财政投入增长机制，保障社会科学普及所需资金。 -/
def norm_fe6b11dfd193_23 : Norm := ⟨"县级以上人民政府", "将社会科学普及经费纳入本级预算，建立与社会科学普及发展需求相适应的财政投入增长机制，保障社会科学普及所需资金", .require⟩
theorem cases_fe6b11dfd193_23 : Cases norm_fe6b11dfd193_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加强社会科学普及公共场馆及设施建设，并将其纳入城乡建设规划。 -/
def norm_fe6b11dfd193_24 : Norm := ⟨"县级以上人民政府", "加强社会科学普及公共场馆及设施建设，并将其纳入城乡建设规划", .require⟩
theorem cases_fe6b11dfd193_24 : Cases norm_fe6b11dfd193_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当加强社会科学普及队伍建设，选拔、培养和储备社会科学普及人才，建立社会科学普及人才库，建设专兼职相结合的社会科学普及队伍。 -/
def norm_fe6b11dfd193_26 : Norm := ⟨"县级以上人民政府", "加强社会科学普及队伍建设，选拔、培养和储备社会科学普及人才，建立社会科学普及人才库，建设专兼职相结合的社会科学普及队伍", .require⟩
theorem cases_fe6b11dfd193_26 : Cases norm_fe6b11dfd193_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当建立健全社会科学普及志愿者组织管理制度，开展社会科学普及志愿者培训工作，鼓励符合条件的人员参加社会科学普及志愿活动。 -/
def norm_fe6b11dfd193_27 : Norm := ⟨"县级以上人民政府", "建立健全社会科学普及志愿者组织管理制度，开展社会科学普及志愿者培训工作，鼓励符合条件的人员参加社会科学普及志愿活动", .require⟩
theorem cases_fe6b11dfd193_27 : Cases norm_fe6b11dfd193_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当按照国家和省有关规定，建立健全社会科学普及成果评价机制，将社会科学普及成果纳入哲学社会科学优秀成果评奖范围，组织实施社会科学普及成果的展示、转化、推荐和奖励。 -/
def norm_fe6b11dfd193_28 : Norm := ⟨"县级以上人民政府", "按照国家和省有关规定，建立健全社会科学普及成果评价机制，将社会科学普及成果纳入哲学社会科学优秀成果评奖范围，组织实施社会科学普及成果的展示、转化、推荐和奖励", .require⟩
theorem cases_fe6b11dfd193_28 : Cases norm_fe6b11dfd193_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当从经费安排、设施建设、服务提供、人员配备、素质培训等方面扶持民族地区、农村地区社会科学普及工作。 -/
def norm_fe6b11dfd193_29 : Norm := ⟨"县级以上人民政府", "从经费安排、设施建设、服务提供、人员配备、素质培训等方面扶持民族地区、农村地区社会科学普及工作", .require⟩
theorem cases_fe6b11dfd193_29 : Cases norm_fe6b11dfd193_29 .aligned .opposed := obligation _ _

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
-/
/- 原文节选　第四条　县级以上人民政府应当把禁毒工作纳入国民经济和社会发展规划，将禁毒经费列入本级财政预算。 -/
def norm_e776f1680922_4 : Norm := ⟨"县级以上人民政府", "把禁毒工作纳入国民经济和社会发展规划，将禁毒经费列入本级财政预算", .require⟩
theorem cases_e776f1680922_4 : Cases norm_e776f1680922_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当加强禁毒工作信息化建设，运用大数据、人工智能、云计算等技术开展禁毒宣传教育、缉毒执法、禁毒管理、戒毒康复、毒情分析等工作。 -/
def norm_e776f1680922_9 : Norm := ⟨"县级以上人民政府", "加强禁毒工作信息化建设，运用大数据、人工智能、云计算等技术开展禁毒宣传教育、缉毒执法、禁毒管理、戒毒康复、毒情分析等工作", .require⟩
theorem cases_e776f1680922_9 : Cases norm_e776f1680922_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当加强社区戒毒、社区康复人员阳光工程建设，采取措施促进社区戒毒、社区康复人员就业，对吸纳社区戒毒、社区康复人员就业的企业给予政策优惠。 -/
def norm_e776f1680922_11 : Norm := ⟨"县级以上人民政府", "加强社区戒毒、社区康复人员阳光工程建设，采取措施促进社区戒毒、社区康复人员就业，对吸纳社区戒毒、社区康复人员就业的企业给予政策优惠", .require⟩
theorem cases_e776f1680922_11 : Cases norm_e776f1680922_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关对吸毒人员应当开展吸毒成瘾认定，查清吸毒史，追查毒品来源，查找贩毒线索。 -/
def norm_e776f1680922_15 : Norm := ⟨"公安机关对吸毒人员", "开展吸毒成瘾认定，查清吸毒史，追查毒品来源，查找贩毒线索", .require⟩
theorem cases_e776f1680922_15 : Cases norm_e776f1680922_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府应当根据社区戒毒、社区康复工作的实际需要，配备社区禁毒专职工作人员。 -/
def norm_e776f1680922_16 : Norm := ⟨"县级人民政府", "根据社区戒毒、社区康复工作的实际需要，配备社区禁毒专职工作人员", .require⟩
theorem cases_e776f1680922_16 : Cases norm_e776f1680922_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　戒毒医疗机构应当与戒毒人员签订知情同意书。 -/
def norm_e776f1680922_20 : Norm := ⟨"戒毒医疗机构", "与戒毒人员签订知情同意书", .require⟩
theorem cases_e776f1680922_20 : Cases norm_e776f1680922_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生健康部门应当在符合条件的社区戒毒、社区康复人员阳光工程安置基地（点）和社区建立戒毒药物维持治疗门诊或者延伸服药点，为符合条件的社区戒毒、社区康复人员提供戒毒药物维持治疗。 -/
def norm_e776f1680922_25 : Norm := ⟨"卫生健康部门", "在符合条件的社区戒毒、社区康复人员阳光工程安置基地（点）和社区建立戒毒药物维持治疗门诊或者延伸服药点，为符合条件的社区戒毒、社区康复人员提供戒毒药物维持治疗", .require⟩
theorem cases_e776f1680922_25 : Cases norm_e776f1680922_25 .aligned .opposed := obligation _ _

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
-/
/- 原文节选　第四条　县级以上人民政府应当将本级科协工作纳入国民经济与社会发展有关规划，制定促进科[协发展的政策措施，统筹解决公民科学素质建设、科协发展中的重大问题。 -/
def norm_bd5939e331e1_4 : Norm := ⟨"县级以上人民政府", "将本级科协工作纳入国民经济与社会发展有关规划，制定促进科[协发展的政策措施，统筹解决公民科学素质建设、科协发展中的重大问题", .require⟩
theorem cases_bd5939e331e1_4 : Cases norm_bd5939e331e1_4 .aligned .opposed := obligation _ _

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
-/
/- 原文节选　第四条　县级以上人民政府应当将科学技术进步工作纳入国民经济和社会发展规划，保障科学技术进步与经济建设和社会发展相协调。 -/
def norm_48c96caf5639_4 : Norm := ⟨"县级以上人民政府", "将科学技术进步工作纳入国民经济和社会发展规划，保障科学技术进步与经济建设和社会发展相协调", .require⟩
theorem cases_48c96caf5639_4 : Cases norm_48c96caf5639_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当聚焦构建富有贵州特色的现代化产业体系、人民生命健康、生态环保等重点领域需求，结合当地实际，建立和完善基础研究、应用研究和成果转化体系。 -/
def norm_48c96caf5639_6 : Norm := ⟨"县级以上人民政府", "聚焦构建富有贵州特色的现代化产业体系、人民生命健康、生态环保等重点领域需求，结合当地实际，建立和完善基础研究、应用研究和成果转化体系", .require⟩
theorem cases_48c96caf5639_6 : Cases norm_48c96caf5639_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府科学技术行政部门应当管理、指导和协调本行政区域内的科技成果转化工作，促进科技成果中试、工程化和产业化开发及应用，推动开展新技术、新产品、新服务、新模式应用试验，为新技术、新产品应用创造条件，加快科技成果转化为现实生产力。 -/
def norm_48c96caf5639_12 : Norm := ⟨"县级以上人民政府科学技术行政部门", "管理、指导和协调本行政区域内的科技成果转化工作，促进科技成果中试、工程化和产业化开发及应用，推动开展新技术、新产品、新服务、新模式应用试验，为新技术、新产品应用创造条件，加快科技成果转化为现实生产力", .require⟩
theorem cases_48c96caf5639_12 : Cases norm_48c96caf5639_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府及有关部门应当采取措施，促进农业科学技术研究开发与应用，优化农业产业结构，发展高产、优质、高效、生态、安全农业。 -/
def norm_48c96caf5639_14 : Norm := ⟨"各级人民政府及有关部门", "采取措施，促进农业科学技术研究开发与应用，优化农业产业结构，发展高产、优质、高效、生态、安全农业", .require⟩
theorem cases_48c96caf5639_14 : Cases norm_48c96caf5639_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府科学技术行政部门应当建立健全技术交易和科技成果转移转化服务体系，培育、发展技术市场和市场服务，鼓励、支持创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，常态化组织科技成果供需对接活动。 -/
def norm_48c96caf5639_15 : Norm := ⟨"省人民政府科学技术行政部门", "建立健全技术交易和科技成果转移转化服务体系，培育、发展技术市场和市场服务，鼓励、支持创办从事技术评估、技术经纪和创新创业服务等活动的中介服务机构，常态化组织科技成果供需对接活动", .require⟩
theorem cases_48c96caf5639_15 : Cases norm_48c96caf5639_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府科学技术行政部门应当建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，构建政府、社会组织、企业等共同参与的多元评价体系。 -/
def norm_48c96caf5639_17 : Norm := ⟨"省人民政府科学技术行政部门", "建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，构建政府、社会组织、企业等共同参与的多元评价体系", .require⟩
theorem cases_48c96caf5639_17 : Cases norm_48c96caf5639_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当制定政策，鼓励企业开展科学技术研究开发和技术创新，引导、支持企业与高等学校、科学技术研究开发机构联合研究开发技术、开发产品，按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，建立以企业为主体、以市场为导向的技术创新体系。 -/
def norm_48c96caf5639_19 : Norm := ⟨"县级以上人民政府", "制定政策，鼓励企业开展科学技术研究开发和技术创新，引导、支持企业与高等学校、科学技术研究开发机构联合研究开发技术、开发产品，按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，建立以企业为主体、以市场为导向的技术创新体系", .require⟩
theorem cases_48c96caf5639_19 : Cases norm_48c96caf5639_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当将企业的创新投入、创新能力建设、创新成效等情况纳入对国有企业负责人的考核范围。 -/
def norm_48c96caf5639_23 : Norm := ⟨"县级以上人民政府", "将企业的创新投入、创新能力建设、创新成效等情况纳入对国有企业负责人的考核范围", .require⟩
theorem cases_48c96caf5639_23 : Cases norm_48c96caf5639_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府及其有关部门应当建立健全省际科技创新合作机制，加强与粤港澳大湾区国际科技创新中心、成渝区域科技创新中心的对接，深化东西部科技创新合作，促进人才共育、平台共建、资源共享。 -/
def norm_48c96caf5639_33 : Norm := ⟨"省人民政府及其有关部门", "建立健全省际科技创新合作机制，加强与粤港澳大湾区国际科技创新中心、成渝区域科技创新中心的对接，深化东西部科技创新合作，促进人才共育、平台共建、资源共享", .require⟩
theorem cases_48c96caf5639_33 : Cases norm_48c96caf5639_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及其有关部门应当建立和完善多渠道的科学技术经费投入体系，鼓励、引导社会资金投入，使全社会科学技术研究开发投入占全省地区生产总值的比例逐年提高。 -/
def norm_48c96caf5639_36 : Norm := ⟨"县级以上人民政府及其有关部门", "建立和完善多渠道的科学技术经费投入体系，鼓励、引导社会资金投入，使全社会科学技术研究开发投入占全省地区生产总值的比例逐年提高", .require⟩
theorem cases_48c96caf5639_36 : Cases norm_48c96caf5639_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当将战略性新兴产业以及重大科技基础设施、重大创新平台及中试基地等项目纳入国土空间规划，依法保障其用地需要。 -/
def norm_48c96caf5639_37 : Norm := ⟨"县级以上人民政府", "将战略性新兴产业以及重大科技基础设施、重大创新平台及中试基地等项目纳入国土空间规划，依法保障其用地需要", .require⟩
theorem cases_48c96caf5639_37 : Cases norm_48c96caf5639_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　省人民政府科学技术行政部门应当建立健全科学技术进步统计制度，对科学技术进步工作状况进行统计调查，开展监测、分析和评价，为决策提供科学依据。 -/
def norm_48c96caf5639_40 : Norm := ⟨"省人民政府科学技术行政部门", "建立健全科学技术进步统计制度，对科学技术进步工作状况进行统计调查，开展监测、分析和评价，为决策提供科学依据", .require⟩
theorem cases_48c96caf5639_40 : Cases norm_48c96caf5639_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　省人民政府科学技术行政部门应当建立科技战略决策咨询机制，推进高水平科技智库建设，为政府科技战略决策提供服务。 -/
def norm_48c96caf5639_41 : Norm := ⟨"省人民政府科学技术行政部门", "建立科技战略决策咨询机制，推进高水平科技智库建设，为政府科技战略决策提供服务", .require⟩
theorem cases_48c96caf5639_41 : Cases norm_48c96caf5639_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府科学技术行政部门应当建立科研诚信管理信息系统，建立完善对科研失信行为的预防、调查、处理机制。 -/
def norm_48c96caf5639_42 : Norm := ⟨"省人民政府科学技术行政部门", "建立科研诚信管理信息系统，建立完善对科研失信行为的预防、调查、处理机制", .require⟩
theorem cases_48c96caf5639_42 : Cases norm_48c96caf5639_42 .aligned .opposed := obligation _ _

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
-/
/- 原文节选　第五条　县级以上人民政府应当倡导科学用粮，鼓励节约用粮，增强单位和个人的爱粮节粮意识，避免损失浪费，提高粮食综合利用率。 -/
def norm_4955515a8833_5 : Norm := ⟨"县级以上人民政府", "倡导科学用粮，鼓励节约用粮，增强单位和个人的爱粮节粮意识，避免损失浪费，提高粮食综合利用率", .require⟩
theorem cases_4955515a8833_5 : Cases norm_4955515a8833_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当组织有关部门根据国民经济和社会发展规划，制定粮食生产发展规划及计划，并组织实施。 -/
def norm_4955515a8833_7 : Norm := ⟨"县级以上人民政府", "组织有关部门根据国民经济和社会发展规划，制定粮食生产发展规划及计划，并组织实施", .require⟩
theorem cases_4955515a8833_7 : Cases norm_4955515a8833_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当执行最严格的耕地保护制度，依法对基本农田实行保护，确保耕地保有量，提高耕地质量和利用率。 -/
def norm_4955515a8833_8 : Norm := ⟨"县级以上人民政府", "执行最严格的耕地保护制度，依法对基本农田实行保护，确保耕地保有量，提高耕地质量和利用率", .require⟩
theorem cases_4955515a8833_8 : Cases norm_4955515a8833_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当采取措施，加快农田水利基础设施建设，加大对粮食生产的科技投入，鼓励研究和推广应用先进的科学技术，培养粮食科技推广人员，稳定、提高粮食综合生产能力。 -/
def norm_4955515a8833_9 : Norm := ⟨"县级以上人民政府", "采取措施，加快农田水利基础设施建设，加大对粮食生产的科技投入，鼓励研究和推广应用先进的科学技术，培养粮食科技推广人员，稳定、提高粮食综合生产能力", .require⟩
theorem cases_4955515a8833_9 : Cases norm_4955515a8833_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当采取发布信息、给予种粮者种粮补贴等方式，引导和鼓励粮食生产，稳定粮食播种面积。 -/
def norm_4955515a8833_10 : Norm := ⟨"县级以上人民政府", "采取发布信息、给予种粮者种粮补贴等方式，引导和鼓励粮食生产，稳定粮食播种面积", .require⟩
theorem cases_4955515a8833_10 : Cases norm_4955515a8833_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当采取措施，扶持种粮大户、粮食生产合作社和有关企业，发展优质粮食订单种植。 -/
def norm_4955515a8833_11 : Norm := ⟨"县级以上人民政府", "采取措施，扶持种粮大户、粮食生产合作社和有关企业，发展优质粮食订单种植", .require⟩
theorem cases_4955515a8833_11 : Cases norm_4955515a8833_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当建立一定规模的成品粮及食用植物油储备，以保障应急调控。 -/
def norm_4955515a8833_16 : Norm := ⟨"县级以上人民政府", "建立一定规模的成品粮及食用植物油储备，以保障应急调控", .require⟩
theorem cases_4955515a8833_16 : Cases norm_4955515a8833_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府粮食行政管理部门应当建立健全政府储备粮管理制度，加强政府储备粮数量、质量以及收购、储存、轮换、动用的监督检查，确保政府储备粮规模落实、数量真实、质量合格和储存安全。 -/
def norm_4955515a8833_19 : Norm := ⟨"县级以上人民政府粮食行政管理部门", "建立健全政府储备粮管理制度，加强政府储备粮数量、质量以及收购、储存、轮换、动用的监督检查，确保政府储备粮规模落实、数量真实、质量合格和储存安全", .require⟩
theorem cases_4955515a8833_19 : Cases norm_4955515a8833_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加强粮食流通基础设施建设，统筹规划、合理布局、科学管理，支持和鼓励发展现代化粮食物流。 -/
def norm_4955515a8833_24 : Norm := ⟨"县级以上人民政府", "加强粮食流通基础设施建设，统筹规划、合理布局、科学管理，支持和鼓励发展现代化粮食物流", .require⟩
theorem cases_4955515a8833_24 : Cases norm_4955515a8833_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当安排资金支持粮食流通产业发展，并由同级人民政府发展改革、财政、粮食等部门负责落实。 -/
def norm_4955515a8833_25 : Norm := ⟨"县级以上人民政府", "安排资金支持粮食流通产业发展，并由同级人民政府发展改革、财政、粮食等部门负责落实", .require⟩
theorem cases_4955515a8833_25 : Cases norm_4955515a8833_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当鼓励多种所有制主体发展粮食产业化经营，提高粮食生产和经营的组织化程度，逐步实现区域化布局、专业化生产、社会化服务、企业化管理，推动粮食生产经营一体化。 -/
def norm_4955515a8833_26 : Norm := ⟨"县级以上人民政府", "鼓励多种所有制主体发展粮食产业化经营，提高粮食生产和经营的组织化程度，逐步实现区域化布局、专业化生产、社会化服务、企业化管理，推动粮食生产经营一体化", .require⟩
theorem cases_4955515a8833_26 : Cases norm_4955515a8833_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府粮食行政管理部门应当建立健全粮食流通统计和信息发布、粮食供需平衡调查体系制度，对粮食生产、储备、流通和消费环节进行统计调查和分析。 -/
def norm_4955515a8833_30 : Norm := ⟨"县级以上人民政府粮食行政管理部门", "建立健全粮食流通统计和信息发布、粮食供需平衡调查体系制度，对粮食生产、储备、流通和消费环节进行统计调查和分析", .require⟩
theorem cases_4955515a8833_30 : Cases norm_4955515a8833_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府粮食行政管理部门应当会同价格等有关部门对本行政区域内的粮食市场进行监测、分析和预警，及时提出粮食市场调控措施。 -/
def norm_4955515a8833_31 : Norm := ⟨"县级以上人民政府粮食行政管理部门", "会同价格等有关部门对本行政区域内的粮食市场进行监测、分析和预警，及时提出粮食市场调控措施", .require⟩
theorem cases_4955515a8833_31 : Cases norm_4955515a8833_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立粮食风险基金，并列入同级财政预算。 -/
def norm_4955515a8833_32 : Norm := ⟨"县级以上人民政府", "建立粮食风险基金，并列入同级财政预算", .require⟩
theorem cases_4955515a8833_32 : Cases norm_4955515a8833_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当建立农村低保季节性缺粮户和受灾村（居）民粮食救助保障制度。 -/
def norm_4955515a8833_33 : Norm := ⟨"县级以上人民政府", "建立农村低保季节性缺粮户和受灾村（居）民粮食救助保障制度", .require⟩
theorem cases_4955515a8833_33 : Cases norm_4955515a8833_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当建立粮食监督检查综合协调机制。 -/
def norm_4955515a8833_34 : Norm := ⟨"县级以上人民政府", "建立粮食监督检查综合协调机制", .require⟩
theorem cases_4955515a8833_34 : Cases norm_4955515a8833_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府粮食行政管理部门应当会同有关部门制定本行政区域内的粮食应急预案，报本级人民政府批准，并报上一级人民政府粮食行政管理部门备案。 -/
def norm_4955515a8833_35 : Norm := ⟨"县级以上人民政府粮食行政管理部门", "会同有关部门制定本行政区域内的粮食应急预案，报本级人民政府批准，并报上一级人民政府粮食行政管理部门备案", .require⟩
theorem cases_4955515a8833_35 : Cases norm_4955515a8833_35 .aligned .opposed := obligation _ _

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
-/
/- 原文节选　第四条　县级以上人民政府应当加强对精神卫生工作的领导，将精神卫生工作纳入国民经济和社会发展规划，建立完善精神障碍预防、治疗和康复服务体系，建立健全精神卫生工作协调机制和工作责任制，对有关部门承担的精神卫生工作进行考核、监督。 -/
def norm_5022c4c628c6_4 : Norm := ⟨"县级以上人民政府", "加强对精神卫生工作的领导，将精神卫生工作纳入国民经济和社会发展规划，建立完善精神障碍预防、治疗和康复服务体系，建立健全精神卫生工作协调机制和工作责任制，对有关部门承担的精神卫生工作进行考核、监督", .require⟩
theorem cases_5022c4c628c6_4 : Cases norm_5022c4c628c6_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其相关部门应当在每年10月10日世界精神卫生日，组织开展精神卫生宣传教育活动。 -/
def norm_5022c4c628c6_8 : Norm := ⟨"县级以上人民政府及其相关部门", "在每年10月10日世界精神卫生日，组织开展精神卫生宣传教育活动", .require⟩
theorem cases_5022c4c628c6_8 : Cases norm_5022c4c628c6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当加强心理健康促进和精神障碍预防能力建设，建立健全心理健康教育、心理咨询、心理治疗、精神科治疗等有效衔接的心理健康促进与服务机制，完善心理健康服务体系，提高公众心理健康水平。 -/
def norm_5022c4c628c6_10 : Norm := ⟨"县级以上人民政府", "加强心理健康促进和精神障碍预防能力建设，建立健全心理健康教育、心理咨询、心理治疗、精神科治疗等有效衔接的心理健康促进与服务机制，完善心理健康服务体系，提高公众心理健康水平", .require⟩
theorem cases_5022c4c628c6_10 : Cases norm_5022c4c628c6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当加强社会心理服务体系建设，依托城乡社区综合服务设施或者基层综合治理工作平台设置心理咨询室或者社会工作室，开展心理健康知识宣传，提供心理健康服务。 -/
def norm_5022c4c628c6_11 : Norm := ⟨"各级人民政府", "加强社会心理服务体系建设，依托城乡社区综合服务设施或者基层综合治理工作平台设置心理咨询室或者社会工作室，开展心理健康知识宣传，提供心理健康服务", .require⟩
theorem cases_5022c4c628c6_11 : Cases norm_5022c4c628c6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将心理危机干预和心理援助纳入突发事件应急预案，根据突发事件具体情况开展心理危机干预应急处置工作，预防精神障碍的发生。 -/
def norm_5022c4c628c6_12 : Norm := ⟨"县级以上人民政府", "将心理危机干预和心理援助纳入突发事件应急预案，根据突发事件具体情况开展心理危机干预应急处置工作，预防精神障碍的发生", .require⟩
theorem cases_5022c4c628c6_12 : Cases norm_5022c4c628c6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府卫生健康主管部门应当会同民政、公安、司法行政、教育等有关部门和残疾人联合会等团体加强对抑郁症、焦虑症等常见精神障碍和心理行为问题的干预，重点关爱未成年人、老年人等心理健康。 -/
def norm_5022c4c628c6_13 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "会同民政、公安、司法行政、教育等有关部门和残疾人联合会等团体加强对抑郁症、焦虑症等常见精神障碍和心理行为问题的干预，重点关爱未成年人、老年人等心理健康", .require⟩
theorem cases_5022c4c628c6_13 : Cases norm_5022c4c628c6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学前教育机构应当加强教师心理健康教育能力建设，科学开展保育和教育工作，面向家长开展科学育儿指导，促进幼儿身心健康发展。 -/
def norm_5022c4c628c6_14 : Norm := ⟨"学前教育机构", "加强教师心理健康教育能力建设，科学开展保育和教育工作，面向家长开展科学育儿指导，促进幼儿身心健康发展", .require⟩
theorem cases_5022c4c628c6_14 : Cases norm_5022c4c628c6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级各类学校应当将心理健康教育纳入教学内容，建立健全学生心理健康评估、预警和干预工作机制，定期评估学生心理健康状况，建立学生心理健康档案，对评估筛查结果异常的学生给予重点关注，开展相应的干预指导并及时告知其父母或者其他监护人。 -/
def norm_5022c4c628c6_15 : Norm := ⟨"各级各类学校", "将心理健康教育纳入教学内容，建立健全学生心理健康评估、预警和干预工作机制，定期评估学生心理健康状况，建立学生心理健康档案，对评估筛查结果异常的学生给予重点关注，开展相应的干预指导并及时告知其父母或者其他监护人", .require⟩
theorem cases_5022c4c628c6_15 : Cases norm_5022c4c628c6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用人单位应当关注职工心理健康，创造有益职工身心健康的工作环境。 -/
def norm_5022c4c628c6_17 : Norm := ⟨"用人单位", "关注职工心理健康，创造有益职工身心健康的工作环境", .require⟩
theorem cases_5022c4c628c6_17 : Cases norm_5022c4c628c6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府卫生健康主管部门应当加强精神卫生机构医疗质量管理，建立完善与精神障碍特点相适应的分级诊疗和转诊机制，并组织实施。 -/
def norm_5022c4c628c6_20 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "加强精神卫生机构医疗质量管理，建立完善与精神障碍特点相适应的分级诊疗和转诊机制，并组织实施", .require⟩
theorem cases_5022c4c628c6_20 : Cases norm_5022c4c628c6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　精神卫生医疗机构应当执行住院管理制度，保护精神障碍患者的人身安全，并为其创造尽可能接近正常生活的环境和条件。 -/
def norm_5022c4c628c6_23 : Norm := ⟨"精神卫生医疗机构", "执行住院管理制度，保护精神障碍患者的人身安全，并为其创造尽可能接近正常生活的环境和条件", .require⟩
theorem cases_5022c4c628c6_23 : Cases norm_5022c4c628c6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　精神卫生医疗机构应当及时对住院精神障碍患者进行病情评估。 -/
def norm_5022c4c628c6_24 : Norm := ⟨"精神卫生医疗机构", "及时对住院精神障碍患者进行病情评估", .require⟩
theorem cases_5022c4c628c6_24 : Cases norm_5022c4c628c6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当整合精神障碍康复服务资源，建立健全精神卫生医疗机构、精神障碍社区康复机构以及社会组织、家庭相互衔接的精神障碍社区康复与照护服务体系。 -/
def norm_5022c4c628c6_25 : Norm := ⟨"县级以上人民政府", "整合精神障碍康复服务资源，建立健全精神卫生医疗机构、精神障碍社区康复机构以及社会组织、家庭相互衔接的精神障碍社区康复与照护服务体系", .require⟩
theorem cases_5022c4c628c6_25 : Cases norm_5022c4c628c6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级人民政府应当根据本行政区域实际情况，按照有关规定统筹规划和设立政府举办的精神障碍社区康复机构。 -/
def norm_5022c4c628c6_26 : Norm := ⟨"县级人民政府", "根据本行政区域实际情况，按照有关规定统筹规划和设立政府举办的精神障碍社区康复机构", .require⟩
theorem cases_5022c4c628c6_26 : Cases norm_5022c4c628c6_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　精神障碍社区康复机构应当配备康复专业人员，通过提供服药技能训练、生活技能训练、社交技能训练、职业能力训练、居家康复指导等方式，为接受治疗的精神障碍患者提供康复服务，帮助精神障碍患者进行自我管理能力和社会适应能力的训练，并向精神障碍患者及其监护人传授康复方法。 -/
def norm_5022c4c628c6_28 : Norm := ⟨"精神障碍社区康复机构", "配备康复专业人员，通过提供服药技能训练、生活技能训练、社交技能训练、职业能力训练、居家康复指导等方式，为接受治疗的精神障碍患者提供康复服务，帮助精神障碍患者进行自我管理能力和社会适应能力的训练，并向精神障碍患者及其监护人传授康复方法", .require⟩
theorem cases_5022c4c628c6_28 : Cases norm_5022c4c628c6_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其有关部门应当采取措施，扶持有劳动能力的精神障碍患者从事力所能及的劳动，对有就业需求的已康复人员按照规定提供职业技能培训和就业指导服务，拓宽就业渠道，创造就业条件。 -/
def norm_5022c4c628c6_29 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施，扶持有劳动能力的精神障碍患者从事力所能及的劳动，对有就业需求的已康复人员按照规定提供职业技能培训和就业指导服务，拓宽就业渠道，创造就业条件", .require⟩
theorem cases_5022c4c628c6_29 : Cases norm_5022c4c628c6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级人民政府应当组织卫生健康、公安、民政等有关部门和残疾人联合会等团体按照国家严重精神障碍患者服务管理工作规范，明确患者筛查和看护照料、救治救助工作流程、职责分工以及保障措施等内容。 -/
def norm_5022c4c628c6_31 : Norm := ⟨"县级人民政府", "组织卫生健康、公安、民政等有关部门和残疾人联合会等团体按照国家严重精神障碍患者服务管理工作规范，明确患者筛查和看护照料、救治救助工作流程、职责分工以及保障措施等内容", .require⟩
theorem cases_5022c4c628c6_31 : Cases norm_5022c4c628c6_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级人民政府应当通过看护补贴等方式，对生活困难的严重精神障碍患者家庭和履行监护职责的严重精神障碍患者监护人给予补助。 -/
def norm_5022c4c628c6_34 : Norm := ⟨"县级人民政府", "通过看护补贴等方式，对生活困难的严重精神障碍患者家庭和履行监护职责的严重精神障碍患者监护人给予补助", .require⟩
theorem cases_5022c4c628c6_34 : Cases norm_5022c4c628c6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当根据精神卫生工作需要，加大财政投入力度，将精神卫生工作经费列入本级财政预算，保障公立精神卫生机构精神专科建设、人才培养，严重精神障碍患者免费服药、医疗救助费用和公立精神卫生机构人员经费补助。 -/
def norm_5022c4c628c6_35 : Norm := ⟨"县级以上人民政府", "根据精神卫生工作需要，加大财政投入力度，将精神卫生工作经费列入本级财政预算，保障公立精神卫生机构精神专科建设、人才培养，严重精神障碍患者免费服药、医疗救助费用和公立精神卫生机构人员经费补助", .require⟩
theorem cases_5022c4c628c6_35 : Cases norm_5022c4c628c6_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当采取措施，鼓励和支持开展精神卫生科学研究和专业人才的培养，采取按需规划、定向培养等措施保障精神科专业人才供给。 -/
def norm_5022c4c628c6_37 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励和支持开展精神卫生科学研究和专业人才的培养，采取按需规划、定向培养等措施保障精神科专业人才供给", .require⟩
theorem cases_5022c4c628c6_37 : Cases norm_5022c4c628c6_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府中医药管理部门应当支持精神专科医院中医科建设，鼓励中医医疗机构加强神志病科、中医心理科、心身医学科等精神类临床科室建设，推进中西医临床协作。 -/
def norm_5022c4c628c6_44 : Norm := ⟨"县级以上人民政府中医药管理部门", "支持精神专科医院中医科建设，鼓励中医医疗机构加强神志病科、中医心理科、心身医学科等精神类临床科室建设，推进中西医临床协作", .require⟩
theorem cases_5022c4c628c6_44 : Cases norm_5022c4c628c6_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　心理咨询行业协会应当加强行业自律，规范行业行为，促进心理咨询从业人员依法经营、诚信服务，推动心理咨询行业健康发展。 -/
def norm_5022c4c628c6_45 : Norm := ⟨"心理咨询行业协会", "加强行业自律，规范行业行为，促进心理咨询从业人员依法经营、诚信服务，推动心理咨询行业健康发展", .require⟩
theorem cases_5022c4c628c6_45 : Cases norm_5022c4c628c6_45 .aligned .opposed := obligation _ _

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
-/
/- 原文节选　第九条　省人民政府水行政主管部门应当会同贵阳市、安顺市人民政府及有关部门划定两湖最低水位控制线，报省人民政府批准。 -/
def norm_cc8208665eda_9 : Norm := ⟨"省人民政府水行政主管部门", "会同贵阳市、安顺市人民政府及有关部门划定两湖最低水位控制线，报省人民政府批准", .require⟩
theorem cases_cc8208665eda_9 : Cases norm_cc8208665eda_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　两湖流域县级以上人民政府应当制定农业、农村面源污染防治和乡、镇、村环境综合整治规划，并组织实施。 -/
def norm_cc8208665eda_18 : Norm := ⟨"两湖流域县级以上人民政府", "制定农业、农村面源污染防治和乡、镇、村环境综合整治规划，并组织实施", .require⟩
theorem cases_cc8208665eda_18 : Cases norm_cc8208665eda_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
