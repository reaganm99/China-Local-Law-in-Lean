import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
-/
/- 原文节选　第六条　县级以上全民普法依法治理工作领导机构应当加强对法治宣传教育工作的领导，负责组织协调、督促检查，研究解决法治宣传教育工作中的重大问题。 -/
def norm_4a81bc7ce7e2_6 : Norm := ⟨"县级以上全民普法依法治理工作领导机构", "加强对法治宣传教育工作的领导，负责组织协调、督促检查，研究解决法治宣传教育工作中的重大问题", .require⟩
theorem cases_4a81bc7ce7e2_6 : Cases norm_4a81bc7ce7e2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府司法行政部门应当会同有关部门完善国家工作人员学法用法制度，定期组织法律知识考试。 -/
def norm_4a81bc7ce7e2_13 : Norm := ⟨"县级以上人民政府司法行政部门", "会同有关部门完善国家工作人员学法用法制度，定期组织法律知识考试", .require⟩
theorem cases_4a81bc7ce7e2_13 : Cases norm_4a81bc7ce7e2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府负责法制工作的机构应当分别对行政机关负责人和行政机关工作人员进行依法行政宣传教育培训，提高法治政府建设能力和水平。 -/
def norm_4a81bc7ce7e2_14 : Norm := ⟨"县级以上人民政府负责法制工作的机构", "分别对行政机关负责人和行政机关工作人员进行依法行政宣传教育培训，提高法治政府建设能力和水平", .require⟩
theorem cases_4a81bc7ce7e2_14 : Cases norm_4a81bc7ce7e2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府公务员主管部门应当将公共法律知识和与履行职责相关的法律知识列入公务员培训计划和考核内容。 -/
def norm_4a81bc7ce7e2_15 : Norm := ⟨"县级以上人民政府公务员主管部门", "将公共法律知识和与履行职责相关的法律知识列入公务员培训计划和考核内容", .require⟩
theorem cases_4a81bc7ce7e2_15 : Cases norm_4a81bc7ce7e2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府教育行政部门应当根据职责分工，将法治教育纳入国民教育体系，推进学校落实法治教育经费、师资、课时和教材，指导、监督学校开展法治教育教学活动。 -/
def norm_4a81bc7ce7e2_16 : Norm := ⟨"县级以上人民政府教育行政部门", "根据职责分工，将法治教育纳入国民教育体系，推进学校落实法治教育经费、师资、课时和教材，指导、监督学校开展法治教育教学活动", .require⟩
theorem cases_4a81bc7ce7e2_16 : Cases norm_4a81bc7ce7e2_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　社会组织登记管理机关和业务主管单位应当对社会组织负责人进行相关法律知识教育，督促其对本组织从业人员开展法治宣传教育。 -/
def norm_4a81bc7ce7e2_20 : Norm := ⟨"社会组织登记管理机关和业务主管单位", "对社会组织负责人进行相关法律知识教育，督促其对本组织从业人员开展法治宣传教育", .require⟩
theorem cases_4a81bc7ce7e2_20 : Cases norm_4a81bc7ce7e2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当建设和完善本辖区内法治文化公园、广场、长廊等公共法治宣传教育场所。 -/
def norm_4a81bc7ce7e2_25 : Norm := ⟨"各级人民政府", "建设和完善本辖区内法治文化公园、广场、长廊等公共法治宣传教育场所", .require⟩
theorem cases_4a81bc7ce7e2_25 : Cases norm_4a81bc7ce7e2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民代表大会及其常务委员会应当通过执法检查、听取和审议专项工作报告、询问和质询等方式，加强对法治宣传教育的监督检查。 -/
def norm_4a81bc7ce7e2_29 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "通过执法检查、听取和审议专项工作报告、询问和质询等方式，加强对法治宣传教育的监督检查", .require⟩
theorem cases_4a81bc7ce7e2_29 : Cases norm_4a81bc7ce7e2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当定期向本级人民代表大会常务委员会和上一级人民政府报告法治宣传教育规划实施情况。 -/
def norm_4a81bc7ce7e2_30 : Norm := ⟨"县级以上人民政府", "定期向本级人民代表大会常务委员会和上一级人民政府报告法治宣传教育规划实施情况", .require⟩
theorem cases_4a81bc7ce7e2_30 : Cases norm_4a81bc7ce7e2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其司法行政部门应当定期组织法治宣传教育评估，通过舆论调查、社会监督和群众评议等方式，检验法治宣传教育规划、计划执行情况。 -/
def norm_4a81bc7ce7e2_31 : Norm := ⟨"县级以上人民政府及其司法行政部门", "定期组织法治宣传教育评估，通过舆论调查、社会监督和群众评议等方式，检验法治宣传教育规划、计划执行情况", .require⟩
theorem cases_4a81bc7ce7e2_31 : Cases norm_4a81bc7ce7e2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当对在法治宣传教育工作中做出突出贡献的组织和个人，按照有关规定给予表彰或者奖励。 -/
def norm_4a81bc7ce7e2_33 : Norm := ⟨"县级以上人民政府及其有关部门", "对在法治宣传教育工作中做出突出贡献的组织和个人，按照有关规定给予表彰或者奖励", .require⟩
theorem cases_4a81bc7ce7e2_33 : Cases norm_4a81bc7ce7e2_33 .aligned .opposed := obligation _ _

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
-/
/- 原文节选　第三条　县级以上人民政府应当加强对测绘地理信息工作的领导，将测绘地理信息事业纳入国民经济和社会发展规划，促进测绘地理信息科技创新和资源共享应用，支持地理信息产业发展。 -/
def norm_c01ec17fe3ce_3 : Norm := ⟨"县级以上人民政府", "加强对测绘地理信息工作的领导，将测绘地理信息事业纳入国民经济和社会发展规划，促进测绘地理信息科技创新和资源共享应用，支持地理信息产业发展", .require⟩
theorem cases_c01ec17fe3ce_3 : Cases norm_c01ec17fe3ce_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及其有关部门应当加强国家版图意识宣传教育，增强公民的国家版图意识。 -/
def norm_c01ec17fe3ce_5 : Norm := ⟨"县级以上人民政府及其有关部门", "加强国家版图意识宣传教育，增强公民的国家版图意识", .require⟩
theorem cases_c01ec17fe3ce_5 : Cases norm_c01ec17fe3ce_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省自然资源主管部门应当会同有关部门，按照统筹建设、资源共享的原则，建立全省统一的卫星导航定位基准服务系统，免费向社会提供实时卫星导航定位基础性服务。 -/
def norm_c01ec17fe3ce_8 : Norm := ⟨"省自然资源主管部门", "会同有关部门，按照统筹建设、资源共享的原则，建立全省统一的卫星导航定位基准服务系统，免费向社会提供实时卫星导航定位基础性服务", .require⟩
theorem cases_c01ec17fe3ce_8 : Cases norm_c01ec17fe3ce_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府自然资源主管部门应当按照规定对永久性测量标志进行管理和维护，其所需经费由本级财政予以保障。 -/
def norm_c01ec17fe3ce_10 : Norm := ⟨"县级以上人民政府自然资源主管部门", "按照规定对永久性测量标志进行管理和维护，其所需经费由本级财政予以保障", .require⟩
theorem cases_c01ec17fe3ce_10 : Cases norm_c01ec17fe3ce_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当组织自然资源、发展改革、财政等部门，根据上一级人民政府的基础测绘规划，结合当地实际，编制本行政区域的基础测绘规划并组织实施。 -/
def norm_c01ec17fe3ce_13 : Norm := ⟨"县级以上人民政府", "组织自然资源、发展改革、财政等部门，根据上一级人民政府的基础测绘规划，结合当地实际，编制本行政区域的基础测绘规划并组织实施", .require⟩
theorem cases_c01ec17fe3ce_13 : Cases norm_c01ec17fe3ce_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省自然资源主管部门应当按照省市县统筹、陆海统筹、城乡统筹的原则，对基础测绘重大项目统一组织实施。 -/
def norm_c01ec17fe3ce_16 : Norm := ⟨"省自然资源主管部门", "按照省市县统筹、陆海统筹、城乡统筹的原则，对基础测绘重大项目统一组织实施", .require⟩
theorem cases_c01ec17fe3ce_16 : Cases norm_c01ec17fe3ce_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府自然资源主管部门应当根据应急管理工作需要，制定应急测绘保障预案，建立应急测绘保障机制，及时提供基础测绘成果。 -/
def norm_c01ec17fe3ce_19 : Norm := ⟨"县级以上人民政府自然资源主管部门", "根据应急管理工作需要，制定应急测绘保障预案，建立应急测绘保障机制，及时提供基础测绘成果", .require⟩
theorem cases_c01ec17fe3ce_19 : Cases norm_c01ec17fe3ce_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省自然资源主管部门应当建立测绘地理信息综合监管服务平台。 -/
def norm_c01ec17fe3ce_24 : Norm := ⟨"省自然资源主管部门", "建立测绘地理信息综合监管服务平台", .require⟩
theorem cases_c01ec17fe3ce_24 : Cases norm_c01ec17fe3ce_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府自然资源主管部门应当推进公众版测绘成果的加工和编制工作，通过提供公众版测绘成果、保密技术处理等方式，促进测绘成果的社会化应用。 -/
def norm_c01ec17fe3ce_27 : Norm := ⟨"县级以上人民政府自然资源主管部门", "推进公众版测绘成果的加工和编制工作，通过提供公众版测绘成果、保密技术处理等方式，促进测绘成果的社会化应用", .require⟩
theorem cases_c01ec17fe3ce_27 : Cases norm_c01ec17fe3ce_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府自然资源主管部门应当按照国家和省有关规定向社会提供基础测绘成果。 -/
def norm_c01ec17fe3ce_28 : Norm := ⟨"县级以上人民政府自然资源主管部门", "按照国家和省有关规定向社会提供基础测绘成果", .require⟩
theorem cases_c01ec17fe3ce_28 : Cases norm_c01ec17fe3ce_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　测绘单位应当建立健全测绘成果质量管理体系，对其完成的测绘成果质量负责。 -/
def norm_c01ec17fe3ce_31 : Norm := ⟨"测绘单位", "建立健全测绘成果质量管理体系，对其完成的测绘成果质量负责", .require⟩
theorem cases_c01ec17fe3ce_31 : Cases norm_c01ec17fe3ce_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强对地理信息资源共享和交换工作的领导与协调，完善共建共享机制，促进数字山东建设。 -/
def norm_c01ec17fe3ce_32 : Norm := ⟨"县级以上人民政府", "加强对地理信息资源共享和交换工作的领导与协调，完善共建共享机制，促进数字山东建设", .require⟩
theorem cases_c01ec17fe3ce_32 : Cases norm_c01ec17fe3ce_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府自然资源主管部门应当运用互联网技术和信息化手段，提高地理信息资源供给能力，加强地理信息公共服务平台和网络安全防护能力建设，落实网络安全等级保护制度，提升测绘地理信息公共服务水平。 -/
def norm_c01ec17fe3ce_33 : Norm := ⟨"县级以上人民政府自然资源主管部门", "运用互联网技术和信息化手段，提高地理信息资源供给能力，加强地理信息公共服务平台和网络安全防护能力建设，落实网络安全等级保护制度，提升测绘地理信息公共服务水平", .require⟩
theorem cases_c01ec17fe3ce_33 : Cases norm_c01ec17fe3ce_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府自然资源主管部门应当会同其他有关部门，创新服务方式，推动地理信息应用，为各级人民政府履行经济调节、市场监管、社会管理、公共服务和生态环境保护等职能提供服务。 -/
def norm_c01ec17fe3ce_34 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同其他有关部门，创新服务方式，推动地理信息应用，为各级人民政府履行经济调节、市场监管、社会管理、公共服务和生态环境保护等职能提供服务", .require⟩
theorem cases_c01ec17fe3ce_34 : Cases norm_c01ec17fe3ce_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府自然资源主管部门应当向社会公布本行政区域的标准样图，并及时更新，无偿提供使用。 -/
def norm_c01ec17fe3ce_42 : Norm := ⟨"县级以上人民政府自然资源主管部门", "向社会公布本行政区域的标准样图，并及时更新，无偿提供使用", .require⟩
theorem cases_c01ec17fe3ce_42 : Cases norm_c01ec17fe3ce_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府自然资源主管部门应当加强对测绘地理信息活动的日常检查，建立测绘资质、质量管理、成果保密监督制度，健全随机抽取检查对象、随机选派检查人员的抽查机制，对发现的违法行为，及时依法查处。 -/
def norm_c01ec17fe3ce_46 : Norm := ⟨"县级以上人民政府自然资源主管部门", "加强对测绘地理信息活动的日常检查，建立测绘资质、质量管理、成果保密监督制度，健全随机抽取检查对象、随机选派检查人员的抽查机制，对发现的违法行为，及时依法查处", .require⟩
theorem cases_c01ec17fe3ce_46 : Cases norm_c01ec17fe3ce_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府自然资源主管部门应当会同保密、国家安全、公安等有关部门，加强对卫星导航定位基准站建设和运行维护的监督管理，并对卫星导航定位基准站的备案信息进行核查。 -/
def norm_c01ec17fe3ce_48 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同保密、国家安全、公安等有关部门，加强对卫星导航定位基准站建设和运行维护的监督管理，并对卫星导航定位基准站的备案信息进行核查", .require⟩
theorem cases_c01ec17fe3ce_48 : Cases norm_c01ec17fe3ce_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府自然资源主管部门应当加强测绘单位的信用管理，推进行业信用体系建设，完善信用奖惩机制，向社会公布信用信息，并提供查询服务。 -/
def norm_c01ec17fe3ce_49 : Norm := ⟨"县级以上人民政府自然资源主管部门", "加强测绘单位的信用管理，推进行业信用体系建设，完善信用奖惩机制，向社会公布信用信息，并提供查询服务", .require⟩
theorem cases_c01ec17fe3ce_49 : Cases norm_c01ec17fe3ce_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府自然资源主管部门应当会同国家安全、市场监管、新闻出版、保密、海关等部门和单位，建立联合执法工作机制，定期开展测绘地理信息市场和保密监督检查，依法查处违法行为。 -/
def norm_c01ec17fe3ce_50 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同国家安全、市场监管、新闻出版、保密、海关等部门和单位，建立联合执法工作机制，定期开展测绘地理信息市场和保密监督检查，依法查处违法行为", .require⟩
theorem cases_c01ec17fe3ce_50 : Cases norm_c01ec17fe3ce_50 .aligned .opposed := obligation _ _

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
-/
/- 原文节选　第七条　沿海各级人民政府应当加强海上搜寻救助的宣传教育，普及海上避险与求生知识，增强公众海上风险防范意识，提高公众海上避险救助能力。 -/
def norm_b778c354ebb3_7 : Norm := ⟨"沿海各级人民政府", "加强海上搜寻救助的宣传教育，普及海上避险与求生知识，增强公众海上风险防范意识，提高公众海上避险救助能力", .require⟩
theorem cases_b778c354ebb3_7 : Cases norm_b778c354ebb3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　海上搜救中心各成员单位应当按照本级人民政府确定的职责和海上搜寻救助应急预案的规定，共同做好海上搜寻救助工作。 -/
def norm_b778c354ebb3_12 : Norm := ⟨"海上搜救中心各成员单位", "按照本级人民政府确定的职责和海上搜寻救助应急预案的规定，共同做好海上搜寻救助工作", .require⟩
theorem cases_b778c354ebb3_12 : Cases norm_b778c354ebb3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　海上搜救中心及其成员单位应当建立健全海上突发事件的预防、预警制度，积极做好预防、预警工作。 -/
def norm_b778c354ebb3_17 : Norm := ⟨"海上搜救中心及其成员单位", "建立健全海上突发事件的预防、预警制度，积极做好预防、预警工作", .require⟩
theorem cases_b778c354ebb3_17 : Cases norm_b778c354ebb3_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　海上搜救中心成员单位应当根据海上风险预警信息，做好预防和应急救援准备。 -/
def norm_b778c354ebb3_19 : Norm := ⟨"海上搜救中心成员单位", "根据海上风险预警信息，做好预防和应急救援准备", .require⟩
theorem cases_b778c354ebb3_19 : Cases norm_b778c354ebb3_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府卫生健康主管部门应当指定本行政区域内具备相应医疗技术和条件的医疗机构承担远程海上医疗咨询、海上医疗救援、收治伤病人员等救援任务。 -/
def norm_b778c354ebb3_36 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "指定本行政区域内具备相应医疗技术和条件的医疗机构承担远程海上医疗咨询、海上医疗救援、收治伤病人员等救援任务", .require⟩
theorem cases_b778c354ebb3_36 : Cases norm_b778c354ebb3_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当组织民政、公安、农业农村、外事、文化旅游、应急管理、交通运输等部门，按照国家和省有关规定，做好获救人员安置和遇难人员的善后工作，妥善解决因处置海上突发事件引发的矛盾和纠纷。 -/
def norm_b778c354ebb3_37 : Norm := ⟨"县级以上人民政府", "组织民政、公安、农业农村、外事、文化旅游、应急管理、交通运输等部门，按照国家和省有关规定，做好获救人员安置和遇难人员的善后工作，妥善解决因处置海上突发事件引发的矛盾和纠纷", .require⟩
theorem cases_b778c354ebb3_37 : Cases norm_b778c354ebb3_37 .aligned .opposed := obligation _ _

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
-/
/- 原文节选　第三条　相关县级以上人民政府应当加强对海上牧场发展的组织领导，统筹协调海上牧场管理，解决海上牧场发展中的重大问题。 -/
def norm_76ff1c197754_3 : Norm := ⟨"相关县级以上人民政府", "加强对海上牧场发展的组织领导，统筹协调海上牧场管理，解决海上牧场发展中的重大问题", .require⟩
theorem cases_76ff1c197754_3 : Cases norm_76ff1c197754_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　海上牧场经营者应当按照批准的海域用途，依法有序开展增殖养殖、捕捞生产等开发利用活动，节约集约高效使用海域，避免海域闲置。 -/
def norm_76ff1c197754_6 : Norm := ⟨"海上牧场经营者", "按照批准的海域用途，依法有序开展增殖养殖、捕捞生产等开发利用活动，节约集约高效使用海域，避免海域闲置", .require⟩
theorem cases_76ff1c197754_6 : Cases norm_76ff1c197754_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　相关县级以上人民政府渔业渔政主管部门应当加强海上牧场管理信息化建设，提升海上牧场管理水平。 -/
def norm_76ff1c197754_10 : Norm := ⟨"相关县级以上人民政府渔业渔政主管部门", "加强海上牧场管理信息化建设，提升海上牧场管理水平", .require⟩
theorem cases_76ff1c197754_10 : Cases norm_76ff1c197754_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　相关县级以上人民政府应当加强海上牧场跨区域执法沟通协调，建立重大事件通报制度，提高执法质量和效率。 -/
def norm_76ff1c197754_18 : Norm := ⟨"相关县级以上人民政府", "加强海上牧场跨区域执法沟通协调，建立重大事件通报制度，提高执法质量和效率", .require⟩
theorem cases_76ff1c197754_18 : Cases norm_76ff1c197754_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　相关县级以上人民政府及相关单位应当建立健全海上牧场技术创新体系，加强基础性、前沿性研究和应用技术研究，开发关键核心技术、共性基础技术和前沿交叉技术，推广优良水产品种、先进生产模式和新型设施装备等，提高海上牧场发展科学技术水平。 -/
def norm_76ff1c197754_19 : Norm := ⟨"相关县级以上人民政府及相关单位", "建立健全海上牧场技术创新体系，加强基础性、前沿性研究和应用技术研究，开发关键核心技术、共性基础技术和前沿交叉技术，推广优良水产品种、先进生产模式和新型设施装备等，提高海上牧场发展科学技术水平", .require⟩
theorem cases_76ff1c197754_19 : Cases norm_76ff1c197754_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　相关县级以上人民政府应当结合本地资源禀赋，构建结构合理、特色鲜明的海上牧场全产业链，统筹布局水产品生产、加工、流通等，打造有竞争力的产业集群，培育区域公用品牌，推动渔业产业融合发展。 -/
def norm_76ff1c197754_20 : Norm := ⟨"相关县级以上人民政府", "结合本地资源禀赋，构建结构合理、特色鲜明的海上牧场全产业链，统筹布局水产品生产、加工、流通等，打造有竞争力的产业集群，培育区域公用品牌，推动渔业产业融合发展", .require⟩
theorem cases_76ff1c197754_20 : Cases norm_76ff1c197754_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　相关县级以上人民政府应当建立健全海上牧场多元化投入机制，鼓励社会资本参与海上牧场建设和经营。 -/
def norm_76ff1c197754_21 : Norm := ⟨"相关县级以上人民政府", "建立健全海上牧场多元化投入机制，鼓励社会资本参与海上牧场建设和经营", .require⟩
theorem cases_76ff1c197754_21 : Cases norm_76ff1c197754_21 .aligned .opposed := obligation _ _

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
-/
/- 原文节选　第十一条　海洋行政主管部门应当根据经批准的海洋功能区划以及当地经济和社会发展状况、海洋环境保护和海上交通安全的要求，编制海域使用规划。 -/
def norm_26f07fd0c6c7_11 : Norm := ⟨"海洋行政主管部门", "根据经批准的海洋功能区划以及当地经济和社会发展状况、海洋环境保护和海上交通安全的要求，编制海域使用规划", .require⟩
theorem cases_26f07fd0c6c7_11 : Cases norm_26f07fd0c6c7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当鼓励有利于海洋资源和生态环境保护的开发利用活动，严格控制改变海域自然属性或者影响海洋生态环境的海域使用项目。 -/
def norm_26f07fd0c6c7_12 : Norm := ⟨"县级以上人民政府", "鼓励有利于海洋资源和生态环境保护的开发利用活动，严格控制改变海域自然属性或者影响海洋生态环境的海域使用项目", .require⟩
theorem cases_26f07fd0c6c7_12 : Cases norm_26f07fd0c6c7_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　海域使用权人必须依法缴纳海域使用金。 -/
def norm_26f07fd0c6c7_32 : Norm := ⟨"海域使用权人", "依法缴纳海域使用金", .require⟩
theorem cases_26f07fd0c6c7_32 : Cases norm_26f07fd0c6c7_32 .aligned .opposed := obligation _ _

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
-/
/- 原文节选　第四条　各级人民政府应当加强对消费者权益保护工作的领导，规范生产经营秩序，组织、协调、督促有关部门和机构做好保护消费者合法权益工作。 -/
def norm_4ff885f9e29d_4 : Norm := ⟨"各级人民政府", "加强对消费者权益保护工作的领导，规范生产经营秩序，组织、协调、督促有关部门和机构做好保护消费者合法权益工作", .require⟩
theorem cases_4ff885f9e29d_4 : Cases norm_4ff885f9e29d_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　食品经营者应当严格执行法律、法规和食品安全标准，健全和落实食品安全管理制度，保证食品安全。 -/
def norm_4ff885f9e29d_35 : Norm := ⟨"食品经营者", "严格执行法律、法规和食品安全标准，健全和落实食品安全管理制度，保证食品安全", .require⟩
theorem cases_4ff885f9e29d_35 : Cases norm_4ff885f9e29d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　药品经营者应当具备与其经营药品相适应的营业场所、设备、仓储设施、卫生环境和专业技术人员，并按照国家规定制定和执行保证药品质量的规章制度。 -/
def norm_4ff885f9e29d_36 : Norm := ⟨"药品经营者", "具备与其经营药品相适应的营业场所、设备、仓储设施、卫生环境和专业技术人员，并按照国家规定制定和执行保证药品质量的规章制度", .require⟩
theorem cases_4ff885f9e29d_36 : Cases norm_4ff885f9e29d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　农业生产资料经营者应当对其经营的农业生产资料的质量负责，如实介绍使用效果、使用条件和使用方法等，提示使用风险，并提供书面说明。 -/
def norm_4ff885f9e29d_38 : Norm := ⟨"农业生产资料经营者", "对其经营的农业生产资料的质量负责，如实介绍使用效果、使用条件和使用方法等，提示使用风险，并提供书面说明", .require⟩
theorem cases_4ff885f9e29d_38 : Cases norm_4ff885f9e29d_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　装饰装修业经营者应当与消费者订立书面合同，约定施工时限、施工材料、施工质量、保修内容和期限、费用结算、违约责任等内容。 -/
def norm_4ff885f9e29d_41 : Norm := ⟨"装饰装修业经营者", "与消费者订立书面合同，约定施工时限、施工材料、施工质量、保修内容和期限、费用结算、违约责任等内容", .require⟩
theorem cases_4ff885f9e29d_41 : Cases norm_4ff885f9e29d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　物业服务经营者应当与业主或者业主委员会订立物业服务合同，书面约定物业服务等级、服务内容、服务标准、收费标准、长期空置物业的管理、违约责任等内容。 -/
def norm_4ff885f9e29d_42 : Norm := ⟨"物业服务经营者", "与业主或者业主委员会订立物业服务合同，书面约定物业服务等级、服务内容、服务标准、收费标准、长期空置物业的管理、违约责任等内容", .require⟩
theorem cases_4ff885f9e29d_42 : Cases norm_4ff885f9e29d_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　汽车经营者应当在向消费者交付汽车的同时交付车辆合格证等资料，并按照国家规定或者与消费者的约定严格履行退货、更换、修理义务。 -/
def norm_4ff885f9e29d_44 : Norm := ⟨"汽车经营者", "在向消费者交付汽车的同时交付车辆合格证等资料，并按照国家规定或者与消费者的约定严格履行退货、更换、修理义务", .require⟩
theorem cases_4ff885f9e29d_44 : Cases norm_4ff885f9e29d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　生活美容服务经营者应当使用符合国家质量、卫生标准的材料和器具，并事先向消费者明示服务效果、注意事项等内容。 -/
def norm_4ff885f9e29d_45 : Norm := ⟨"生活美容服务经营者", "使用符合国家质量、卫生标准的材料和器具，并事先向消费者明示服务效果、注意事项等内容", .require⟩
theorem cases_4ff885f9e29d_45 : Cases norm_4ff885f9e29d_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　洗染业经营者应当与消费者共同确认洗染前的衣物状况，并在服务单据中注明。 -/
def norm_4ff885f9e29d_49 : Norm := ⟨"洗染业经营者", "与消费者共同确认洗染前的衣物状况，并在服务单据中注明", .require⟩
theorem cases_4ff885f9e29d_49 : Cases norm_4ff885f9e29d_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　惊险性娱乐项目经营者应当具备保障消费者人身和财产安全的技术条件，设置明显的安全警示标志，告知消费者安全注意事项，配备符合要求的安全防护设施、必要的救护人员和设备，并制定相应的安全管理制度和应急预案。 -/
def norm_4ff885f9e29d_50 : Norm := ⟨"惊险性娱乐项目经营者", "具备保障消费者人身和财产安全的技术条件，设置明显的安全警示标志，告知消费者安全注意事项，配备符合要求的安全防护设施、必要的救护人员和设备，并制定相应的安全管理制度和应急预案", .require⟩
theorem cases_4ff885f9e29d_50 : Cases norm_4ff885f9e29d_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　快递服务业经营者应当按照快递服务标准规范快递业务经营活动，保障服务质量，确保货物及时、安全送达。 -/
def norm_4ff885f9e29d_56 : Norm := ⟨"快递服务业经营者", "按照快递服务标准规范快递业务经营活动，保障服务质量，确保货物及时、安全送达", .require⟩
theorem cases_4ff885f9e29d_56 : Cases norm_4ff885f9e29d_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府应当建立健全消费者合法权益保护工作责任制度，整合优化投诉举报平台，完善消费维权处理机制和投诉举报处理程序，方便消费者反映诉求。 -/
def norm_4ff885f9e29d_59 : Norm := ⟨"县级以上人民政府", "建立健全消费者合法权益保护工作责任制度，整合优化投诉举报平台，完善消费维权处理机制和投诉举报处理程序，方便消费者反映诉求", .require⟩
theorem cases_4ff885f9e29d_59 : Cases norm_4ff885f9e29d_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府有关部门应当在各自职责范围内，依法对经营者提供的商品或者服务进行抽查检验，并及时向社会公布抽查检验结果。 -/
def norm_4ff885f9e29d_62 : Norm := ⟨"县级以上人民政府有关部门", "在各自职责范围内，依法对经营者提供的商品或者服务进行抽查检验，并及时向社会公布抽查检验结果", .require⟩
theorem cases_4ff885f9e29d_62 : Cases norm_4ff885f9e29d_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府有关部门应当建立经营者守法诚信褒奖和违法失信惩戒机制，记录经营者守法诚信经营行为和违法失信经营以及其他损害消费者权益的行为，并与企业信用信息公示系统、公共信用信息平台相对接，完善信用信息资源共享和查询制度。 -/
def norm_4ff885f9e29d_64 : Norm := ⟨"县级以上人民政府有关部门", "建立经营者守法诚信褒奖和违法失信惩戒机制，记录经营者守法诚信经营行为和违法失信经营以及其他损害消费者权益的行为，并与企业信用信息公示系统、公共信用信息平台相对接，完善信用信息资源共享和查询制度", .require⟩
theorem cases_4ff885f9e29d_64 : Cases norm_4ff885f9e29d_64 .aligned .opposed := obligation _ _

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
-/
/- 原文节选　第九条　各级人民政府应当依法落实消防安全责任制。 -/
def norm_ca9dd422bfcd_9 : Norm := ⟨"各级人民政府", "依法落实消防安全责任制", .require⟩
theorem cases_ca9dd422bfcd_9 : Cases norm_ca9dd422bfcd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当根据国土空间规划，优化消防安全布局，保障消防站、消防车通道等公共消防设施用地。 -/
def norm_ca9dd422bfcd_14 : Norm := ⟨"各级人民政府", "根据国土空间规划，优化消防安全布局，保障消防站、消防车通道等公共消防设施用地", .require⟩
theorem cases_ca9dd422bfcd_14 : Cases norm_ca9dd422bfcd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　通信业务经营单位应当为消防通信建设和维护提供技术支持和服务，确保消防通信畅通。 -/
def norm_ca9dd422bfcd_17 : Norm := ⟨"通信业务经营单位", "为消防通信建设和维护提供技术支持和服务，确保消防通信畅通", .require⟩
theorem cases_ca9dd422bfcd_17 : Cases norm_ca9dd422bfcd_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　单位应当落实消防安全责任，配备并定期检查、维护更新消防设施和器材，加强内部消防安全管理，改善消防安全条件。 -/
def norm_ca9dd422bfcd_28 : Norm := ⟨"单位", "落实消防安全责任，配备并定期检查、维护更新消防设施和器材，加强内部消防安全管理，改善消防安全条件", .require⟩
theorem cases_ca9dd422bfcd_28 : Cases norm_ca9dd422bfcd_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　设有建筑消防设施的单位应当按照消防技术标准定期对建筑消防设施进行检测和维护保养。 -/
def norm_ca9dd422bfcd_32 : Norm := ⟨"设有建筑消防设施的单位", "按照消防技术标准定期对建筑消防设施进行检测和维护保养", .require⟩
theorem cases_ca9dd422bfcd_32 : Cases norm_ca9dd422bfcd_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　道路运输经营者应当在交通运输工具上配备消防器材和逃生救助工具，并保持完好有效。 -/
def norm_ca9dd422bfcd_41 : Norm := ⟨"道路运输经营者", "在交通运输工具上配备消防器材和逃生救助工具，并保持完好有效", .require⟩
theorem cases_ca9dd422bfcd_41 : Cases norm_ca9dd422bfcd_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当按照国家规定建立国家综合性消防救援队、政府专职消防队，并完善相应保障措施，发挥其在火灾扑救、重大灾害事故应急救援等方面的骨干作用。 -/
def norm_ca9dd422bfcd_46 : Norm := ⟨"县级以上人民政府", "按照国家规定建立国家综合性消防救援队、政府专职消防队，并完善相应保障措施，发挥其在火灾扑救、重大灾害事故应急救援等方面的骨干作用", .require⟩
theorem cases_ca9dd422bfcd_46 : Cases norm_ca9dd422bfcd_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当建立灭火救援应急反应和处置机制，加强消防指挥平台建设，完善一体化综合指挥调度职能，提高火灾扑救和应急救援能力。 -/
def norm_ca9dd422bfcd_53 : Norm := ⟨"县级以上人民政府", "建立灭火救援应急反应和处置机制，加强消防指挥平台建设，完善一体化综合指挥调度职能，提高火灾扑救和应急救援能力", .require⟩
theorem cases_ca9dd422bfcd_53 : Cases norm_ca9dd422bfcd_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府消防救援机构应当与有关部门和单位建立灭火和应急救援所需信息资料共享机制。 -/
def norm_ca9dd422bfcd_54 : Norm := ⟨"县级以上人民政府消防救援机构", "与有关部门和单位建立灭火和应急救援所需信息资料共享机制", .require⟩
theorem cases_ca9dd422bfcd_54 : Cases norm_ca9dd422bfcd_54 .aligned .opposed := obligation _ _

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
-/
/- 原文节选　第七条　县级以上人民政府价格主管部门应当建立价格认定人员岗位管理制度，明确岗位职责，健全考核奖惩机制。 -/
def norm_34e1f9b0d3fe_7 : Norm := ⟨"县级以上人民政府价格主管部门", "建立价格认定人员岗位管理制度，明确岗位职责，健全考核奖惩机制", .require⟩
theorem cases_34e1f9b0d3fe_7 : Cases norm_34e1f9b0d3fe_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　价格认定机构应当依法自主进行价格认定。 -/
def norm_34e1f9b0d3fe_10 : Norm := ⟨"价格认定机构", "依法自主进行价格认定", .require⟩
theorem cases_34e1f9b0d3fe_10 : Cases norm_34e1f9b0d3fe_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　价格认定机构应当根据价格认定标的和认定目的，全面、客观、公正地收集材料，按照价格认定工作规则、程序和方法进行综合分析测算，作出价格认定结论。 -/
def norm_34e1f9b0d3fe_17 : Norm := ⟨"价格认定机构", "根据价格认定标的和认定目的，全面、客观、公正地收集材料，按照价格认定工作规则、程序和方法进行综合分析测算，作出价格认定结论", .require⟩
theorem cases_34e1f9b0d3fe_17 : Cases norm_34e1f9b0d3fe_17 .aligned .opposed := obligation _ _

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
-/
/- 原文节选　第四条　港口所在地的县级以上人民政府应当将港口建设发展纳入当地国民经济和社会发展规划，加大对港口公用基础设施的投入，统筹港口物流、仓储和临港工业布局，依法保护和合理开发利用港口资源。 -/
def norm_4d5da570eeed_4 : Norm := ⟨"港口所在地的县级以上人民政府", "将港口建设发展纳入当地国民经济和社会发展规划，加大对港口公用基础设施的投入，统筹港口物流、仓储和临港工业布局，依法保护和合理开发利用港口资源", .require⟩
theorem cases_4d5da570eeed_4 : Cases norm_4d5da570eeed_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　设区的市人民政府应当根据全省港口布局规划确定的港口功能和规模，划定港口陆域和水域规划控制区。 -/
def norm_4d5da570eeed_8 : Norm := ⟨"设区的市人民政府", "根据全省港口布局规划确定的港口功能和规模，划定港口陆域和水域规划控制区", .require⟩
theorem cases_4d5da570eeed_8 : Cases norm_4d5da570eeed_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　设区的市人民政府交通港口管理部门应当根据港口总体规划编制港区控制性详细规划，经本级人民政府依照法定程序批准后公布实施，并报省人民政府交通港口管理部门备案。 -/
def norm_4d5da570eeed_10 : Norm := ⟨"设区的市人民政府交通港口管理部门", "根据港口总体规划编制港区控制性详细规划，经本级人民政府依照法定程序批准后公布实施，并报省人民政府交通港口管理部门备案", .require⟩
theorem cases_4d5da570eeed_10 : Cases norm_4d5da570eeed_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当按照港口规划，严格保护和合理利用港口岸线资源。 -/
def norm_4d5da570eeed_13 : Norm := ⟨"县级以上人民政府", "按照港口规划，严格保护和合理利用港口岸线资源", .require⟩
theorem cases_4d5da570eeed_13 : Cases norm_4d5da570eeed_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　港口经营人应当依法经营、公平竞争，为社会提供安全、公平、便捷、优质的服务。 -/
def norm_4d5da570eeed_30 : Norm := ⟨"港口经营人", "依法经营、公平竞争，为社会提供安全、公平、便捷、优质的服务", .require⟩
theorem cases_4d5da570eeed_30 : Cases norm_4d5da570eeed_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　港口经营人应当遵守国家和省有关港口经营价格和收费的规定，在其经营场所公布经营服务的收费项目和收费标准，并使用国家和省规定的港口经营票据。 -/
def norm_4d5da570eeed_34 : Norm := ⟨"港口经营人", "遵守国家和省有关港口经营价格和收费的规定，在其经营场所公布经营服务的收费项目和收费标准，并使用国家和省规定的港口经营票据", .require⟩
theorem cases_4d5da570eeed_34 : Cases norm_4d5da570eeed_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　交通港口管理部门应当会同有关部门推动港口信息化建设，科学整合与共享信息，定期发布港口公用信息，并为港口经营人、旅客等提供信息咨询服务。 -/
def norm_4d5da570eeed_35 : Norm := ⟨"交通港口管理部门", "会同有关部门推动港口信息化建设，科学整合与共享信息，定期发布港口公用信息，并为港口经营人、旅客等提供信息咨询服务", .require⟩
theorem cases_4d5da570eeed_35 : Cases norm_4d5da570eeed_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　港口经营人应当按照有关环境保护法律、法规的规定，采取有效措施，防止对环境的污染和危害。 -/
def norm_4d5da570eeed_36 : Norm := ⟨"港口经营人", "按照有关环境保护法律、法规的规定，采取有效措施，防止对环境的污染和危害", .require⟩
theorem cases_4d5da570eeed_36 : Cases norm_4d5da570eeed_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当加强港口安全管理工作，及时协调、解决港口安全管理工作中的重大问题。 -/
def norm_4d5da570eeed_38 : Norm := ⟨"县级以上人民政府", "加强港口安全管理工作，及时协调、解决港口安全管理工作中的重大问题", .require⟩
theorem cases_4d5da570eeed_38 : Cases norm_4d5da570eeed_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　交通港口管理部门应当依法制定应急预案，建立健全港口重大生产安全事故的应急救援体系。 -/
def norm_4d5da570eeed_39 : Norm := ⟨"交通港口管理部门", "依法制定应急预案，建立健全港口重大生产安全事故的应急救援体系", .require⟩
theorem cases_4d5da570eeed_39 : Cases norm_4d5da570eeed_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　港口经营人应当按规定在码头、仓库、货场、候船厅、停车场等场所配备消防器材和安全检查设施。 -/
def norm_4d5da570eeed_41 : Norm := ⟨"港口经营人", "按规定在码头、仓库、货场、候船厅、停车场等场所配备消防器材和安全检查设施", .require⟩
theorem cases_4d5da570eeed_41 : Cases norm_4d5da570eeed_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　港口经营人应当依法制定危险货物事故应急预案、环境污染事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，并按规定报当地人民政府安全生产监督管理部门、交通港口管理部门和海事管理机构备案。 -/
def norm_4d5da570eeed_42 : Norm := ⟨"港口经营人", "依法制定危险货物事故应急预案、环境污染事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，并按规定报当地人民政府安全生产监督管理部门、交通港口管理部门和海事管理机构备案", .require⟩
theorem cases_4d5da570eeed_42 : Cases norm_4d5da570eeed_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　港口经营人应当按照国家有关规定，对石油化工码头、罐（库）区、危险货物装卸码头和库场、港区内加油站以及生产用燃料油储存库等场所，进行专项安全评价，制定安全措施。 -/
def norm_4d5da570eeed_43 : Norm := ⟨"港口经营人", "按照国家有关规定，对石油化工码头、罐（库）区、危险货物装卸码头和库场、港区内加油站以及生产用燃料油储存库等场所，进行专项安全评价，制定安全措施", .require⟩
theorem cases_4d5da570eeed_43 : Cases norm_4d5da570eeed_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　港口经营人应当在车辆进港处、售票大厅、码头停车场等场所的显著位置公告船舶禁运、限运的车辆和物品，并按照规定对装载的车辆、货物和乘客实施安全检查，及时排除安全隐患。 -/
def norm_4d5da570eeed_50 : Norm := ⟨"港口经营人", "在车辆进港处、售票大厅、码头停车场等场所的显著位置公告船舶禁运、限运的车辆和物品，并按照规定对装载的车辆、货物和乘客实施安全检查，及时排除安全隐患", .require⟩
theorem cases_4d5da570eeed_50 : Cases norm_4d5da570eeed_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　交通港口管理部门应当依法做好港口的统计调查工作。 -/
def norm_4d5da570eeed_54 : Norm := ⟨"交通港口管理部门", "依法做好港口的统计调查工作", .require⟩
theorem cases_4d5da570eeed_54 : Cases norm_4d5da570eeed_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　交通港口管理部门应当建立港口经营人经营诚信档案，对港口经营人经营守信情况、遵守有关法律、法规情况进行记录，并定期进行科学合理的评价，向社会公布评价结果。 -/
def norm_4d5da570eeed_55 : Norm := ⟨"交通港口管理部门", "建立港口经营人经营诚信档案，对港口经营人经营守信情况、遵守有关法律、法规情况进行记录，并定期进行科学合理的评价，向社会公布评价结果", .require⟩
theorem cases_4d5da570eeed_55 : Cases norm_4d5da570eeed_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　交通港口管理部门应当设立举报电话、信箱或者电子邮箱，接受公民、法人和其他组织的举报。 -/
def norm_4d5da570eeed_56 : Norm := ⟨"交通港口管理部门", "设立举报电话、信箱或者电子邮箱，接受公民、法人和其他组织的举报", .require⟩
theorem cases_4d5da570eeed_56 : Cases norm_4d5da570eeed_56 .aligned .opposed := obligation _ _

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
-/
/- 原文节选　第七条　各级人民政府以及有关部门应当加强湿地保护宣传教育和科学知识普及工作，将湿地保护知识纳入国民素质教育和中小学教育内容，增强全民湿地保护意识。 -/
def norm_e416b85a7b66_7 : Norm := ⟨"各级人民政府以及有关部门", "加强湿地保护宣传教育和科学知识普及工作，将湿地保护知识纳入国民素质教育和中小学教育内容，增强全民湿地保护意识", .require⟩
theorem cases_e416b85a7b66_7 : Cases norm_e416b85a7b66_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府自然资源主管部门应当会同有关部门，按照国家有关规定定期开展本行政区域内湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查。 -/
def norm_e416b85a7b66_11 : Norm := ⟨"县级以上人民政府自然资源主管部门", "会同有关部门，按照国家有关规定定期开展本行政区域内湿地资源调查评价工作，对湿地类型、分布、面积、生物多样性、保护与利用情况等进行调查", .require⟩
theorem cases_e416b85a7b66_11 : Cases norm_e416b85a7b66_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当采取有效措施，落实湿地面积总量管控制度，将湿地面积总量管控目标纳入湿地保护目标责任制。 -/
def norm_e416b85a7b66_12 : Norm := ⟨"县级以上人民政府", "采取有效措施，落实湿地面积总量管控制度，将湿地面积总量管控目标纳入湿地保护目标责任制", .require⟩
theorem cases_e416b85a7b66_12 : Cases norm_e416b85a7b66_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当根据生态功能修复需要，规划建设必要的人工湿地，增加湿地面积。 -/
def norm_e416b85a7b66_18 : Norm := ⟨"县级以上人民政府", "根据生态功能修复需要，规划建设必要的人工湿地，增加湿地面积", .require⟩
theorem cases_e416b85a7b66_18 : Cases norm_e416b85a7b66_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府林业主管部门应当按照监测技术规范，开展湿地动态监测，及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，对湿地生态状况进行评估，发布预警信息。 -/
def norm_e416b85a7b66_22 : Norm := ⟨"县级以上人民政府林业主管部门", "按照监测技术规范，开展湿地动态监测，及时掌握湿地分布、面积、水量、生物多样性、受威胁状况等变化信息，对湿地生态状况进行评估，发布预警信息", .require⟩
theorem cases_e416b85a7b66_22 : Cases norm_e416b85a7b66_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当按照生态优先、绿色发展的原则，统筹河流、湖泊、海域等湿地保护需要，健全湿地保护管理体系，落实湿地保护目标责任制度，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一。 -/
def norm_e416b85a7b66_23 : Norm := ⟨"县级以上人民政府", "按照生态优先、绿色发展的原则，统筹河流、湖泊、海域等湿地保护需要，健全湿地保护管理体系，落实湿地保护目标责任制度，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一", .require⟩
theorem cases_e416b85a7b66_23 : Cases norm_e416b85a7b66_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　沿海各级人民政府应当加强对滨海湿地的保护和管理，严格管控围填滨海湿地。 -/
def norm_e416b85a7b66_25 : Norm := ⟨"沿海各级人民政府", "加强对滨海湿地的保护和管理，严格管控围填滨海湿地", .require⟩
theorem cases_e416b85a7b66_25 : Cases norm_e416b85a7b66_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　黄河流域县级以上人民政府以及相关部门应当严格执行黄河保护有关法律、法规的规定，加强沿黄湿地保护，重点开展小流域水土流失和土壤盐碱化综合治理，加强水污染防治，做好河湖岸线保护修复、生态公益林建设等工作，增强湿地生态系统稳定性。 -/
def norm_e416b85a7b66_26 : Norm := ⟨"黄河流域县级以上人民政府以及相关部门", "严格执行黄河保护有关法律、法规的规定，加强沿黄湿地保护，重点开展小流域水土流失和土壤盐碱化综合治理，加强水污染防治，做好河湖岸线保护修复、生态公益林建设等工作，增强湿地生态系统稳定性", .require⟩
theorem cases_e416b85a7b66_26 : Cases norm_e416b85a7b66_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府林业主管部门应当对本行政区域湿地范围内的柽柳林资源进行监测，建立柽柳林资源数据档案。 -/
def norm_e416b85a7b66_27 : Norm := ⟨"县级以上人民政府林业主管部门", "对本行政区域湿地范围内的柽柳林资源进行监测，建立柽柳林资源数据档案", .require⟩
theorem cases_e416b85a7b66_27 : Cases norm_e416b85a7b66_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当加强湿地范围内有害生物和外来物种的防治，加强联防联治工作和日常巡护监测工作，组织制定并实施有害生物和外来物种防治方案，及时控制或者消除生态环境危害，维护湿地生态安全。 -/
def norm_e416b85a7b66_29 : Norm := ⟨"县级以上人民政府", "加强湿地范围内有害生物和外来物种的防治，加强联防联治工作和日常巡护监测工作，组织制定并实施有害生物和外来物种防治方案，及时控制或者消除生态环境危害，维护湿地生态安全", .require⟩
theorem cases_e416b85a7b66_29 : Cases norm_e416b85a7b66_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当充分考虑保障重要湿地生态功能的需要，优化重要湿地周边产业布局。 -/
def norm_e416b85a7b66_31 : Norm := ⟨"县级以上人民政府", "充分考虑保障重要湿地生态功能的需要，优化重要湿地周边产业布局", .require⟩
theorem cases_e416b85a7b66_31 : Cases norm_e416b85a7b66_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，采取生态补水、栖息地营造、污染控制、植被恢复、生物防控等措施，加强湿地修复工作，恢复湿地面积，增强湿地生态功能和碳汇功能，提高湿地生态系统质量。 -/
def norm_e416b85a7b66_35 : Norm := ⟨"县级以上人民政府", "坚持自然恢复为主、自然恢复和人工修复相结合的原则，采取生态补水、栖息地营造、污染控制、植被恢复、生物防控等措施，加强湿地修复工作，恢复湿地面积，增强湿地生态功能和碳汇功能，提高湿地生态系统质量", .require⟩
theorem cases_e416b85a7b66_35 : Cases norm_e416b85a7b66_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当充分考虑水资源禀赋条件和承载能力，合理配置水资源。 -/
def norm_e416b85a7b66_36 : Norm := ⟨"县级以上人民政府", "充分考虑水资源禀赋条件和承载能力，合理配置水资源", .require⟩
theorem cases_e416b85a7b66_36 : Cases norm_e416b85a7b66_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当采取措施，防止湿地遭受破坏和生态功能退化。 -/
def norm_e416b85a7b66_37 : Norm := ⟨"县级以上人民政府", "采取措施，防止湿地遭受破坏和生态功能退化", .require⟩
theorem cases_e416b85a7b66_37 : Cases norm_e416b85a7b66_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　沿海县级以上人民政府应当组织有关部门科学论证，采取退围还海、退养还滩、外来入侵物种综合治理等措施，因地制宜对受损的滨海湿地进行恢复修复和综合整治，逐步修复或者改善滨海湿地生态系统的功能，维持滨海湿地生态系统健康。 -/
def norm_e416b85a7b66_39 : Norm := ⟨"沿海县级以上人民政府", "组织有关部门科学论证，采取退围还海、退养还滩、外来入侵物种综合治理等措施，因地制宜对受损的滨海湿地进行恢复修复和综合整治，逐步修复或者改善滨海湿地生态系统的功能，维持滨海湿地生态系统健康", .require⟩
theorem cases_e416b85a7b66_39 : Cases norm_e416b85a7b66_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　黄河流域县级以上人民政府应当加强生态补水工作的统筹协调，组织有关部门和单位完善生态补水配套设施建设，加强水系连通，保障流域内湿地生态用水需求，增强沿黄湿地修复能力。 -/
def norm_e416b85a7b66_40 : Norm := ⟨"黄河流域县级以上人民政府", "加强生态补水工作的统筹协调，组织有关部门和单位完善生态补水配套设施建设，加强水系连通，保障流域内湿地生态用水需求，增强沿黄湿地修复能力", .require⟩
theorem cases_e416b85a7b66_40 : Cases norm_e416b85a7b66_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当采取措施，加强对湿地范围内退化柽柳林的修复，支持耐盐碱柽柳良种培育，科学论证、合理确定湿地范围内适宜柽柳种植的区域。 -/
def norm_e416b85a7b66_41 : Norm := ⟨"县级以上人民政府", "采取措施，加强对湿地范围内退化柽柳林的修复，支持耐盐碱柽柳良种培育，科学论证、合理确定湿地范围内适宜柽柳种植的区域", .require⟩
theorem cases_e416b85a7b66_41 : Cases norm_e416b85a7b66_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当建立健全湿地保护监督检查制度，加强对湿地保护管理的监督，定期组织检查、评估湿地保护规划实施情况，督促有关部门做好湿地保护工作。 -/
def norm_e416b85a7b66_42 : Norm := ⟨"县级以上人民政府", "建立健全湿地保护监督检查制度，加强对湿地保护管理的监督，定期组织检查、评估湿地保护规划实施情况，督促有关部门做好湿地保护工作", .require⟩
theorem cases_e416b85a7b66_42 : Cases norm_e416b85a7b66_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当建立湿地保护目标责任制，将湿地保护、修复和管理情况纳入领导干部自然资源资产离任审计和本级人民政府综合绩效评价、林长制考核内容。 -/
def norm_e416b85a7b66_43 : Norm := ⟨"县级以上人民政府", "建立湿地保护目标责任制，将湿地保护、修复和管理情况纳入领导干部自然资源资产离任审计和本级人民政府综合绩效评价、林长制考核内容", .require⟩
theorem cases_e416b85a7b66_43 : Cases norm_e416b85a7b66_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当按照事权划分原则，加大对重要湿地保护的财政投入和重要湿地所在地的财政转移支付力度。 -/
def norm_e416b85a7b66_45 : Norm := ⟨"省人民政府", "按照事权划分原则，加大对重要湿地保护的财政投入和重要湿地所在地的财政转移支付力度", .require⟩
theorem cases_e416b85a7b66_45 : Cases norm_e416b85a7b66_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当加强对湿地执法工作的统筹协调，根据湿地保护工作需要，组织林业、自然资源、生态环境、住房城乡建设、水行政、农业农村、海洋以及其他有关部门开展湿地保护联合执法，依法实施综合执法，推动建立湿地保护行政执法与刑事司法衔接机制。 -/
def norm_e416b85a7b66_47 : Norm := ⟨"县级以上人民政府", "加强对湿地执法工作的统筹协调，根据湿地保护工作需要，组织林业、自然资源、生态环境、住房城乡建设、水行政、农业农村、海洋以及其他有关部门开展湿地保护联合执法，依法实施综合执法，推动建立湿地保护行政执法与刑事司法衔接机制", .require⟩
theorem cases_e416b85a7b66_47 : Cases norm_e416b85a7b66_47 .aligned .opposed := obligation _ _

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
-/
/- 原文节选　第三条　县级以上人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，明确相关部门职责分工，建立部门协同监督管理机制，统筹解决燃气事业发展、燃气安全监督管理等方面的重大问题。 -/
def norm_ed4cfe40233d_3 : Norm := ⟨"县级以上人民政府", "加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，明确相关部门职责分工，建立部门协同监督管理机制，统筹解决燃气事业发展、燃气安全监督管理等方面的重大问题", .require⟩
theorem cases_ed4cfe40233d_3 : Cases norm_ed4cfe40233d_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　燃气经营企业必须遵守有关安全生产法律、法规，加强安全生产管理，并对用户安全使用燃气进行指导。 -/
def norm_ed4cfe40233d_6 : Norm := ⟨"燃气经营企业", "遵守有关安全生产法律、法规，加强安全生产管理，并对用户安全使用燃气进行指导", .require⟩
theorem cases_ed4cfe40233d_6 : Cases norm_ed4cfe40233d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　燃气经营企业应当建立燃气安全管理责任制，健全安全管理网络。 -/
def norm_ed4cfe40233d_19 : Norm := ⟨"燃气经营企业", "建立燃气安全管理责任制，健全安全管理网络", .require⟩
theorem cases_ed4cfe40233d_19 : Cases norm_ed4cfe40233d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　燃气经营企业应当建立专门的燃气事故抢险抢修队伍，配备专业技术人员、防护用品、消防器材、车辆、通讯设备等，制定各类突发事故的抢险抢修预案。 -/
def norm_ed4cfe40233d_21 : Norm := ⟨"燃气经营企业", "建立专门的燃气事故抢险抢修队伍，配备专业技术人员、防护用品、消防器材、车辆、通讯设备等，制定各类突发事故的抢险抢修预案", .require⟩
theorem cases_ed4cfe40233d_21 : Cases norm_ed4cfe40233d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气经营企业应当向用户公布并履行服务承诺，提高服务水平。 -/
def norm_ed4cfe40233d_23 : Norm := ⟨"燃气经营企业", "向用户公布并履行服务承诺，提高服务水平", .require⟩
theorem cases_ed4cfe40233d_23 : Cases norm_ed4cfe40233d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　管道燃气经营企业应当按照规定的燃气质量、压力和计量标准不间断地供气。 -/
def norm_ed4cfe40233d_24 : Norm := ⟨"管道燃气经营企业", "按照规定的燃气质量、压力和计量标准不间断地供气", .require⟩
theorem cases_ed4cfe40233d_24 : Cases norm_ed4cfe40233d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　燃气经营企业应当按照国家和省有关规定，在燃气设施的所在地、敷设有燃气管道的道路交叉口以及重要燃气设施上设置明显的安全警示标志，并在生产经营场所安装燃气泄漏报警装置。 -/
def norm_ed4cfe40233d_31 : Norm := ⟨"燃气经营企业", "按照国家和省有关规定，在燃气设施的所在地、敷设有燃气管道的道路交叉口以及重要燃气设施上设置明显的安全警示标志，并在生产经营场所安装燃气泄漏报警装置", .require⟩
theorem cases_ed4cfe40233d_31 : Cases norm_ed4cfe40233d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　燃气管理部门应当会同有关部门，按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。 -/
def norm_ed4cfe40233d_32 : Norm := ⟨"燃气管理部门", "会同有关部门，按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_ed4cfe40233d_32 : Cases norm_ed4cfe40233d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　燃气管理部门应当向社会公布本行政区域内的燃气种类和气质成分等信息。 -/
def norm_ed4cfe40233d_34 : Norm := ⟨"燃气管理部门", "向社会公布本行政区域内的燃气种类和气质成分等信息", .require⟩
theorem cases_ed4cfe40233d_34 : Cases norm_ed4cfe40233d_34 .aligned .opposed := obligation _ _

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
-/
/- 原文节选　第七条　各级爱国卫生运动委员会的成员单位应当按照统一规划和部署，依据法律、法规的规定，各司其职，做好相关的爱国卫生工作。 -/
def norm_ed99be269c28_7 : Norm := ⟨"各级爱国卫生运动委员会的成员单位", "按照统一规划和部署，依据法律、法规的规定，各司其职，做好相关的爱国卫生工作", .require⟩
theorem cases_ed99be269c28_7 : Cases norm_ed99be269c28_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级爱国卫生运动委员会应当开展社会健康教育，普及卫生科学知识，提高全民卫生和保健意识。 -/
def norm_ed99be269c28_13 : Norm := ⟨"各级爱国卫生运动委员会", "开展社会健康教育，普及卫生科学知识，提高全民卫生和保健意识", .require⟩
theorem cases_ed99be269c28_13 : Cases norm_ed99be269c28_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城市市区内单位和个人必须建立健全和遵守各项卫生制度，搞好室内卫生和室外环境卫生，自觉维护公共卫生秩序。 -/
def norm_ed99be269c28_16 : Norm := ⟨"城市市区内单位和个人", "建立健全和遵守各项卫生制度，搞好室内卫生和室外环境卫生，自觉维护公共卫生秩序", .require⟩
theorem cases_ed99be269c28_16 : Cases norm_ed99be269c28_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　单位和个人应当采取综合措施，消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孳生地，使病媒生物的密度控制在国家规定的标准之内。 -/
def norm_ed99be269c28_18 : Norm := ⟨"单位和个人", "采取综合措施，消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孳生地，使病媒生物的密度控制在国家规定的标准之内", .require⟩
theorem cases_ed99be269c28_18 : Cases norm_ed99be269c28_18 .aligned .opposed := obligation _ _

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
-/
/- 原文节选　第七条　县级以上人民政府应当制定扶持政策，采取措施，推动住宅区、商业区、工矿区及机关、学校、医院等实行社会化、专业化、市场化的物业服务，促进物业服务行业发展。 -/
def norm_4a45af942e52_7 : Norm := ⟨"县级以上人民政府", "制定扶持政策，采取措施，推动住宅区、商业区、工矿区及机关、学校、医院等实行社会化、专业化、市场化的物业服务，促进物业服务行业发展", .require⟩
theorem cases_4a45af942e52_7 : Cases norm_4a45af942e52_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　住宅物业的建设单位应当依法通过招标的方式选聘前期物业服务人，鼓励非住宅物业通过招标方式选聘前期物业服务人。 -/
def norm_4a45af942e52_14 : Norm := ⟨"住宅物业的建设单位", "依法通过招标的方式选聘前期物业服务人，鼓励非住宅物业通过招标方式选聘前期物业服务人", .require⟩
theorem cases_4a45af942e52_14 : Cases norm_4a45af942e52_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当按照规定，与相关专业经营单位办理专业经营设施设备移交手续，并协助物业买受人与相关专业经营单位分别签订供水、供电、供气、供热等服务合同。 -/
def norm_4a45af942e52_17 : Norm := ⟨"建设单位", "按照规定，与相关专业经营单位办理专业经营设施设备移交手续，并协助物业买受人与相关专业经营单位分别签订供水、供电、供气、供热等服务合同", .require⟩
theorem cases_4a45af942e52_17 : Cases norm_4a45af942e52_17 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　物业主管部门应当加强对物业服务人的监督管理，开展物业服务人信用评价，促进物业服务人提高服务水平。 -/
def norm_4a45af942e52_52 : Norm := ⟨"物业主管部门", "加强对物业服务人的监督管理，开展物业服务人信用评价，促进物业服务人提高服务水平", .require⟩
theorem cases_4a45af942e52_52 : Cases norm_4a45af942e52_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　专业经营单位应当按照与业主签订的服务合同，向最终用户收取费用。 -/
def norm_4a45af942e52_64 : Norm := ⟨"专业经营单位", "按照与业主签订的服务合同，向最终用户收取费用", .require⟩
theorem cases_4a45af942e52_64 : Cases norm_4a45af942e52_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　建设单位应当建立健全物业售后维修服务体系，按照国家和省有关规定的保修期限、范围，承担物业的保修责任。 -/
def norm_4a45af942e52_65 : Norm := ⟨"建设单位", "建立健全物业售后维修服务体系，按照国家和省有关规定的保修期限、范围，承担物业的保修责任", .require⟩
theorem cases_4a45af942e52_65 : Cases norm_4a45af942e52_65 .aligned .opposed := obligation _ _

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
-/
/- 原文节选　第四条　县级以上人民政府应当加强对特殊教育工作的领导，将特殊教育纳入国民经济和社会发展规划，优化特殊教育布局，合理配置特殊教育资源，统筹各学段各类别特殊教育协同发展，保障特殊教育经费投入，不断改善办学条件。 -/
def norm_8055cd1bac91_4 : Norm := ⟨"县级以上人民政府", "加强对特殊教育工作的领导，将特殊教育纳入国民经济和社会发展规划，优化特殊教育布局，合理配置特殊教育资源，统筹各学段各类别特殊教育协同发展，保障特殊教育经费投入，不断改善办学条件", .require⟩
theorem cases_8055cd1bac91_4 : Cases norm_8055cd1bac91_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府教育行政部门应当会同卫生健康、民政、残疾人联合会等部门和单位，建立特殊教育专家委员会并明确其工作职责。 -/
def norm_8055cd1bac91_6 : Norm := ⟨"县级以上人民政府教育行政部门", "会同卫生健康、民政、残疾人联合会等部门和单位，建立特殊教育专家委员会并明确其工作职责", .require⟩
theorem cases_8055cd1bac91_6 : Cases norm_8055cd1bac91_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当充分考虑本地特殊需要儿童、青少年的障碍类型、分布特点，依法将家庭教育指导服务纳入城乡公共服务体系。 -/
def norm_8055cd1bac91_8 : Norm := ⟨"县级以上人民政府", "充分考虑本地特殊需要儿童、青少年的障碍类型、分布特点，依法将家庭教育指导服务纳入城乡公共服务体系", .require⟩
theorem cases_8055cd1bac91_8 : Cases norm_8055cd1bac91_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当根据本行政区域内特殊需要儿童的数量、分布状况和教育需求等，统筹实施多种形式的学前教育，采取措施逐步提高特殊需要儿童接受学前教育的比例。 -/
def norm_8055cd1bac91_13 : Norm := ⟨"县级以上人民政府", "根据本行政区域内特殊需要儿童的数量、分布状况和教育需求等，统筹实施多种形式的学前教育，采取措施逐步提高特殊需要儿童接受学前教育的比例", .require⟩
theorem cases_8055cd1bac91_13 : Cases norm_8055cd1bac91_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当注重对特殊需要儿童的早期发现、早期康复和早期教育，组织卫生健康、教育、残疾人联合会等部门和单位建立儿童筛查、诊断、教育、康复衔接机制，实现信息共享，为其尽早接受医疗、保育、教育、康复等服务提供保障。 -/
def norm_8055cd1bac91_14 : Norm := ⟨"县级以上人民政府", "注重对特殊需要儿童的早期发现、早期康复和早期教育，组织卫生健康、教育、残疾人联合会等部门和单位建立儿童筛查、诊断、教育、康复衔接机制，实现信息共享，为其尽早接受医疗、保育、教育、康复等服务提供保障", .require⟩
theorem cases_8055cd1bac91_14 : Cases norm_8055cd1bac91_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当健全以普通学校随班就读为主体、以特殊教育学校为骨干、以送教上门为补充的特殊教育格局。 -/
def norm_8055cd1bac91_18 : Norm := ⟨"县级以上人民政府", "健全以普通学校随班就读为主体、以特殊教育学校为骨干、以送教上门为补充的特殊教育格局", .require⟩
theorem cases_8055cd1bac91_18 : Cases norm_8055cd1bac91_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当依法保障适龄特殊需要儿童、青少年接受义务教育的权利。 -/
def norm_8055cd1bac91_19 : Norm := ⟨"各级人民政府", "依法保障适龄特殊需要儿童、青少年接受义务教育的权利", .require⟩
theorem cases_8055cd1bac91_19 : Cases norm_8055cd1bac91_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　普通学校应当根据国家义务教育课程方案、课程标准和统一教材要求，结合特殊需要学生的实际情况，合理安排并适时调整学习课程和学习要求，帮助特殊需要学生随班就读。 -/
def norm_8055cd1bac91_23 : Norm := ⟨"普通学校", "根据国家义务教育课程方案、课程标准和统一教材要求，结合特殊需要学生的实际情况，合理安排并适时调整学习课程和学习要求，帮助特殊需要学生随班就读", .require⟩
theorem cases_8055cd1bac91_23 : Cases norm_8055cd1bac91_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　普通学校应当优化融合教育教学环境，对特殊需要学生实行差异教学设计和个别化指导，合理运用信息技术丰富教学资源，帮助特殊需要学生最大限度融入课堂。 -/
def norm_8055cd1bac91_24 : Norm := ⟨"普通学校", "优化融合教育教学环境，对特殊需要学生实行差异教学设计和个别化指导，合理运用信息技术丰富教学资源，帮助特殊需要学生最大限度融入课堂", .require⟩
theorem cases_8055cd1bac91_24 : Cases norm_8055cd1bac91_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当加强特殊需要学生的职业教育，重点发展中等职业教育，加快发展高等职业教育，积极发展普通高级中等教育和高等教育，支持发展继续教育。 -/
def norm_8055cd1bac91_27 : Norm := ⟨"县级以上人民政府", "加强特殊需要学生的职业教育，重点发展中等职业教育，加快发展高等职业教育，积极发展普通高级中等教育和高等教育，支持发展继续教育", .require⟩
theorem cases_8055cd1bac91_27 : Cases norm_8055cd1bac91_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当支持特殊教育学校设置中等职业教育部（班），根据需要合理设置特殊教育职业学校，改善办学条件，科学确定招生规模。 -/
def norm_8055cd1bac91_28 : Norm := ⟨"县级以上人民政府及其有关部门", "支持特殊教育学校设置中等职业教育部（班），根据需要合理设置特殊教育职业学校，改善办学条件，科学确定招生规模", .require⟩
theorem cases_8055cd1bac91_28 : Cases norm_8055cd1bac91_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府及其有关部门应当支持特殊教育学校、特殊教育职业学校与普通职业学校联合实施职业教育，共享师资、课程、实训基地、设备等资源，协同开展教学和实习实训。 -/
def norm_8055cd1bac91_30 : Norm := ⟨"县级以上人民政府及其有关部门", "支持特殊教育学校、特殊教育职业学校与普通职业学校联合实施职业教育，共享师资、课程、实训基地、设备等资源，协同开展教学和实习实训", .require⟩
theorem cases_8055cd1bac91_30 : Cases norm_8055cd1bac91_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当支持普通高级中等学校招收特殊需要学生随班就读。 -/
def norm_8055cd1bac91_31 : Norm := ⟨"县级以上人民政府及其有关部门", "支持普通高级中等学校招收特殊需要学生随班就读", .require⟩
theorem cases_8055cd1bac91_31 : Cases norm_8055cd1bac91_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当支持高等学校扩大适合特殊需要学生学习的相关专业招生规模和招生类别，并根据特殊需要学生身心特点实施单独考试、单独招生，提高特殊需要学生高等教育入学率。 -/
def norm_8055cd1bac91_32 : Norm := ⟨"省人民政府", "支持高等学校扩大适合特殊需要学生学习的相关专业招生规模和招生类别，并根据特殊需要学生身心特点实施单独考试、单独招生，提高特殊需要学生高等教育入学率", .require⟩
theorem cases_8055cd1bac91_32 : Cases norm_8055cd1bac91_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府有关部门应当按照编制标准及时调整、配备特殊教育教职工，合理配置特殊教育资源，保障特殊教育发展需求。 -/
def norm_8055cd1bac91_33 : Norm := ⟨"县级以上人民政府有关部门", "按照编制标准及时调整、配备特殊教育教职工，合理配置特殊教育资源，保障特殊教育发展需求", .require⟩
theorem cases_8055cd1bac91_33 : Cases norm_8055cd1bac91_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府应当根据特殊教育发展需求，有计划地举办特殊教育师范院校，培养特殊教育教师。 -/
def norm_8055cd1bac91_35 : Norm := ⟨"省人民政府", "根据特殊教育发展需求，有计划地举办特殊教育师范院校，培养特殊教育教师", .require⟩
theorem cases_8055cd1bac91_35 : Cases norm_8055cd1bac91_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府及其有关部门应当落实特殊教育教师津贴政策，保障特殊教育教师待遇，吸引优秀人才从事特殊教育事业。 -/
def norm_8055cd1bac91_38 : Norm := ⟨"县级以上人民政府及其有关部门", "落实特殊教育教师津贴政策，保障特殊教育教师待遇，吸引优秀人才从事特殊教育事业", .require⟩
theorem cases_8055cd1bac91_38 : Cases norm_8055cd1bac91_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当统筹安排特殊教育学校建设特殊教育资源中心，在一定区域内提供特殊教育指导和支持服务，并给予相应保障。 -/
def norm_8055cd1bac91_42 : Norm := ⟨"县级以上人民政府", "统筹安排特殊教育学校建设特殊教育资源中心，在一定区域内提供特殊教育指导和支持服务，并给予相应保障", .require⟩
theorem cases_8055cd1bac91_42 : Cases norm_8055cd1bac91_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当优化特殊教育学校招生入学机制，完善入学公示等制度，保障本地特殊需要儿童、青少年的入学需求。 -/
def norm_8055cd1bac91_47 : Norm := ⟨"县级以上人民政府", "优化特殊教育学校招生入学机制，完善入学公示等制度，保障本地特殊需要儿童、青少年的入学需求", .require⟩
theorem cases_8055cd1bac91_47 : Cases norm_8055cd1bac91_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当加强特殊教育教研队伍建设，配备专职教研员，支持聘请优秀教师担任兼职教研员，建立省、市、县、校联动的教科研工作机制，提高特殊教育理论研究与实践水平。 -/
def norm_8055cd1bac91_51 : Norm := ⟨"县级以上人民政府", "加强特殊教育教研队伍建设，配备专职教研员，支持聘请优秀教师担任兼职教研员，建立省、市、县、校联动的教科研工作机制，提高特殊教育理论研究与实践水平", .require⟩
theorem cases_8055cd1bac91_51 : Cases norm_8055cd1bac91_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府及其有关部门应当加强人工智能、大数据等现代科学技术在特殊教育、孤独症干预、康复服务等领域的深入应用，积极推动特殊教育教学改革和融合教育实践创新。 -/
def norm_8055cd1bac91_52 : Norm := ⟨"县级以上人民政府及其有关部门", "加强人工智能、大数据等现代科学技术在特殊教育、孤独症干预、康复服务等领域的深入应用，积极推动特殊教育教学改革和融合教育实践创新", .require⟩
theorem cases_8055cd1bac91_52 : Cases norm_8055cd1bac91_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府负责教育督导的机构应当将特殊教育实施情况纳入督导范围，定期对办学条件、教学质量、课程设置、学生发展、教师专业能力、执行特殊教育法律法规情况以及经费管理和使用情况等实施督导，并对发现的问题及时督促整改。 -/
def norm_8055cd1bac91_54 : Norm := ⟨"县级以上人民政府负责教育督导的机构", "将特殊教育实施情况纳入督导范围，定期对办学条件、教学质量、课程设置、学生发展、教师专业能力、执行特殊教育法律法规情况以及经费管理和使用情况等实施督导，并对发现的问题及时督促整改", .require⟩
theorem cases_8055cd1bac91_54 : Cases norm_8055cd1bac91_54 .aligned .opposed := obligation _ _

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
-/
/- 原文节选　第四条　县级以上人民政府应当将生活垃圾管理工作纳入国民经济和社会发展规划，加强对生活垃圾管理工作的统筹协调。 -/
def norm_199caf521fb5_4 : Norm := ⟨"县级以上人民政府", "将生活垃圾管理工作纳入国民经济和社会发展规划，加强对生活垃圾管理工作的统筹协调", .require⟩
theorem cases_199caf521fb5_4 : Cases norm_199caf521fb5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当做好涵盖生产、流通、消费等领域的生活垃圾源头减量工作，减少生活垃圾的产生，促进资源节约和循环利用。 -/
def norm_199caf521fb5_10 : Norm := ⟨"各级人民政府", "做好涵盖生产、流通、消费等领域的生活垃圾源头减量工作，减少生活垃圾的产生，促进资源节约和循环利用", .require⟩
theorem cases_199caf521fb5_10 : Cases norm_199caf521fb5_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　生活垃圾主管部门应当编制生活垃圾处理应急预案，建立生活垃圾收集、运输、处理应急机制。 -/
def norm_199caf521fb5_38 : Norm := ⟨"生活垃圾主管部门", "编制生活垃圾处理应急预案，建立生活垃圾收集、运输、处理应急机制", .require⟩
theorem cases_199caf521fb5_38 : Cases norm_199caf521fb5_38 .aligned .opposed := obligation _ _

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
-/
/- 原文节选　第四条　县级以上人民政府应当将生物多样性保护内容纳入国民经济和社会发展规划、国土空间规划，采取生态环境保护和污染防治等措施，防止生态破坏和环境污染对生物多样性造成危害，制定、落实有利于生物多样性保护的经济、技术等政策措施，促进经济发展与生态保护协调统一。 -/
def norm_94236d90bf1d_4 : Norm := ⟨"县级以上人民政府", "将生物多样性保护内容纳入国民经济和社会发展规划、国土空间规划，采取生态环境保护和污染防治等措施，防止生态破坏和环境污染对生物多样性造成危害，制定、落实有利于生物多样性保护的经济、技术等政策措施，促进经济发展与生态保护协调统一", .require⟩
theorem cases_94236d90bf1d_4 : Cases norm_94236d90bf1d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立生物多样性保护协调机制，统筹解决生态修复、生态廊道建设、外来入侵物种防控、遗传资源保护等生物多样性保护的重大问题。 -/
def norm_94236d90bf1d_6 : Norm := ⟨"县级以上人民政府", "建立生物多样性保护协调机制，统筹解决生态修复、生态廊道建设、外来入侵物种防控、遗传资源保护等生物多样性保护的重大问题", .require⟩
theorem cases_94236d90bf1d_6 : Cases norm_94236d90bf1d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强生物多样性保护宣传和普及工作，组织开展多种形式的生物多样性保护展示活动，引导公众积极参与生物多样性保护，营造保护生物多样性的良好氛围。 -/
def norm_94236d90bf1d_7 : Norm := ⟨"各级人民政府", "加强生物多样性保护宣传和普及工作，组织开展多种形式的生物多样性保护展示活动，引导公众积极参与生物多样性保护，营造保护生物多样性的良好氛围", .require⟩
theorem cases_94236d90bf1d_7 : Cases norm_94236d90bf1d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　企业事业单位和其他生产经营者应当采取资源利用效率高、对生态安全和生物多样性影响小的绿色生产方式，防止、减少对生物多样性的破坏，对所造成的损害依法承担责任。 -/
def norm_94236d90bf1d_9 : Norm := ⟨"企业事业单位和其他生产经营者", "采取资源利用效率高、对生态安全和生物多样性影响小的绿色生产方式，防止、减少对生物多样性的破坏，对所造成的损害依法承担责任", .require⟩
theorem cases_94236d90bf1d_9 : Cases norm_94236d90bf1d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当增强生物多样性保护意识，采取低碳、循环、节俭的绿色生活方式，自觉履行生物多样性保护义务，对破坏生物多样性的行为有权投诉、举报。 -/
def norm_94236d90bf1d_10 : Norm := ⟨"公民", "增强生物多样性保护意识，采取低碳、循环、节俭的绿色生活方式，自觉履行生物多样性保护义务，对破坏生物多样性的行为有权投诉、举报", .require⟩
theorem cases_94236d90bf1d_10 : Cases norm_94236d90bf1d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府生态环境主管部门应当会同发展改革、财政、自然资源、水利、农业农村、卫生健康等部门，编制省生物多样性保护计划，明确生物多样性保护目标、主要任务、重大工程、保障措施等，报省人民政府批准后公布实施。 -/
def norm_94236d90bf1d_12 : Norm := ⟨"省人民政府生态环境主管部门", "会同发展改革、财政、自然资源、水利、农业农村、卫生健康等部门，编制省生物多样性保护计划，明确生物多样性保护目标、主要任务、重大工程、保障措施等，报省人民政府批准后公布实施", .require⟩
theorem cases_94236d90bf1d_12 : Cases norm_94236d90bf1d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府生态环境主管部门应当会同自然资源、农业农村、卫生健康等部门，建立健全生物多样性观测监测体系，建设定位观测站和观测样区，开展生物多样性观测、监测，利用信息化手段提升监测水平和预警能力。 -/
def norm_94236d90bf1d_14 : Norm := ⟨"省人民政府生态环境主管部门", "会同自然资源、农业农村、卫生健康等部门，建立健全生物多样性观测监测体系，建设定位观测站和观测样区，开展生物多样性观测、监测，利用信息化手段提升监测水平和预警能力", .require⟩
theorem cases_94236d90bf1d_14 : Cases norm_94236d90bf1d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府生态环境主管部门应当会同自然资源、农业农村、卫生健康等部门，制定生物多样性评估技术规范，完善综合评估体系。 -/
def norm_94236d90bf1d_15 : Norm := ⟨"省人民政府生态环境主管部门", "会同自然资源、农业农村、卫生健康等部门，制定生物多样性评估技术规范，完善综合评估体系", .require⟩
theorem cases_94236d90bf1d_15 : Cases norm_94236d90bf1d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府应当组织生态环境、自然资源、农业农村、卫生健康等部门，根据生物多样性调查、监测、评估的结果，编制、调整本行政区域生物多样性红色名录、外来入侵物种名录，并向社会公布。 -/
def norm_94236d90bf1d_16 : Norm := ⟨"省人民政府", "组织生态环境、自然资源、农业农村、卫生健康等部门，根据生物多样性调查、监测、评估的结果，编制、调整本行政区域生物多样性红色名录、外来入侵物种名录，并向社会公布", .require⟩
theorem cases_94236d90bf1d_16 : Cases norm_94236d90bf1d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省人民政府应当综合生态系统类型的代表性、物种丰富程度、特殊生态功能、物种珍稀濒危程度、科学研究价值等因素，划定本省生物多样性保护优先区域，并向社会公布。 -/
def norm_94236d90bf1d_18 : Norm := ⟨"省人民政府", "综合生态系统类型的代表性、物种丰富程度、特殊生态功能、物种珍稀濒危程度、科学研究价值等因素，划定本省生物多样性保护优先区域，并向社会公布", .require⟩
theorem cases_94236d90bf1d_18 : Cases norm_94236d90bf1d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关县级以上人民政府应当采取有效措施，科学构建生态廊道，实施沿海岸带、沿黄河、沿大运河等生态保护和修复工程，保障生物栖息地的连通性。 -/
def norm_94236d90bf1d_19 : Norm := ⟨"有关县级以上人民政府", "采取有效措施，科学构建生态廊道，实施沿海岸带、沿黄河、沿大运河等生态保护和修复工程，保障生物栖息地的连通性", .require⟩
theorem cases_94236d90bf1d_19 : Cases norm_94236d90bf1d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当优化生物多样性保护空间体系，落实生态保护红线制度，加强对自然保护地和优先区域的管理，推进保护空间标准化、规范化建设，对自然生态系统、野生生物及其栖息地等予以就地保护。 -/
def norm_94236d90bf1d_20 : Norm := ⟨"县级以上人民政府", "优化生物多样性保护空间体系，落实生态保护红线制度，加强对自然保护地和优先区域的管理，推进保护空间标准化、规范化建设，对自然生态系统、野生生物及其栖息地等予以就地保护", .require⟩
theorem cases_94236d90bf1d_20 : Cases norm_94236d90bf1d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当组织农业农村、生态环境、自然资源、卫生健康、海洋、林业等部门，开展对外来入侵物种的调查、监测、预警、控制、评估、清除等工作，完善生态风险预警和应急响应机制，依法采取必要的风险防控措施，维护生态安全。 -/
def norm_94236d90bf1d_24 : Norm := ⟨"县级以上人民政府", "组织农业农村、生态环境、自然资源、卫生健康、海洋、林业等部门，开展对外来入侵物种的调查、监测、预警、控制、评估、清除等工作，完善生态风险预警和应急响应机制，依法采取必要的风险防控措施，维护生态安全", .require⟩
theorem cases_94236d90bf1d_24 : Cases norm_94236d90bf1d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　沿海县级以上人民政府应当采取污染防治和生态环境保护、修复等有效措施，保护滨海湿地、海岛、海湾、入海河口、重要渔业水域等具有典型性、代表性的海洋生态系统。 -/
def norm_94236d90bf1d_26 : Norm := ⟨"沿海县级以上人民政府", "采取污染防治和生态环境保护、修复等有效措施，保护滨海湿地、海岛、海湾、入海河口、重要渔业水域等具有典型性、代表性的海洋生态系统", .require⟩
theorem cases_94236d90bf1d_26 : Cases norm_94236d90bf1d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　沿海县级以上人民政府及其有关部门应当实施近岸水环境与水生态一体化修复，加强水生生物产卵场、索饵场、越冬场、洄游通道等重要栖息地的生态保护与修复，推进海洋生物综合保育。 -/
def norm_94236d90bf1d_27 : Norm := ⟨"沿海县级以上人民政府及其有关部门", "实施近岸水环境与水生态一体化修复，加强水生生物产卵场、索饵场、越冬场、洄游通道等重要栖息地的生态保护与修复，推进海洋生物综合保育", .require⟩
theorem cases_94236d90bf1d_27 : Cases norm_94236d90bf1d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当鼓励生物遗传资源应用成果的转化，推动建立生物遗传资源以及相关传统知识的获取与惠益分享制度，开展生物遗传资源以及相关传统知识的调查、登记、价值评估，制定完善生物遗传资源目录，保护和传承相关传统知识，促进生物遗传资源获取、开发利用、知识产权保护，实现利益共享。 -/
def norm_94236d90bf1d_29 : Norm := ⟨"县级以上人民政府", "鼓励生物遗传资源应用成果的转化，推动建立生物遗传资源以及相关传统知识的获取与惠益分享制度，开展生物遗传资源以及相关传统知识的调查、登记、价值评估，制定完善生物遗传资源目录，保护和传承相关传统知识，促进生物遗传资源获取、开发利用、知识产权保护，实现利益共享", .require⟩
theorem cases_94236d90bf1d_29 : Cases norm_94236d90bf1d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当强化生态保护补偿资金投入，因地制宜出台生态保护补偿引导性政策和激励约束措施，推动设区的市、县（市、区）人民政府落实生态保护补偿制度，推进市场化、多元化生态保护补偿机制建设，拓宽生物多样性保护补偿资金渠道。 -/
def norm_94236d90bf1d_30 : Norm := ⟨"省人民政府", "强化生态保护补偿资金投入，因地制宜出台生态保护补偿引导性政策和激励约束措施，推动设区的市、县（市、区）人民政府落实生态保护补偿制度，推进市场化、多元化生态保护补偿机制建设，拓宽生物多样性保护补偿资金渠道", .require⟩
theorem cases_94236d90bf1d_30 : Cases norm_94236d90bf1d_30 .aligned .opposed := obligation _ _

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
-/
/- 原文节选　第五条　县级以上人民政府应当加强对电力设施和电能保护工作的组织领导和行政执法队伍建设，建立健全工作协调机制，解决电力设施和电能保护中的重大问题，并将重要输电通道保护工作纳入当地公共安全管理和防灾减灾救灾体系。 -/
def norm_eb386d22c9e8_5 : Norm := ⟨"县级以上人民政府", "加强对电力设施和电能保护工作的组织领导和行政执法队伍建设，建立健全工作协调机制，解决电力设施和电能保护中的重大问题，并将重要输电通道保护工作纳入当地公共安全管理和防灾减灾救灾体系", .require⟩
theorem cases_eb386d22c9e8_5 : Cases norm_eb386d22c9e8_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电力设施产权人应当加强对电力设施的保护。 -/
def norm_eb386d22c9e8_18 : Norm := ⟨"电力设施产权人", "加强对电力设施的保护", .require⟩
theorem cases_eb386d22c9e8_18 : Cases norm_eb386d22c9e8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得妨碍电力设施产权人巡视、维护、抢修电力设施。 -/
def norm_eb386d22c9e8_27 : Norm := ⟨"任何单位和个人", "妨碍电力设施产权人巡视、维护、抢修电力设施", .forbid⟩
theorem cases_eb386d22c9e8_27 : Cases norm_eb386d22c9e8_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　县级以上人民政府及其有关部门应当优化电能资源配置，推行电力需求侧管理，实行科学用电、安全用电和节约用电。 -/
def norm_eb386d22c9e8_28 : Norm := ⟨"县级以上人民政府及其有关部门", "优化电能资源配置，推行电力需求侧管理，实行科学用电、安全用电和节约用电", .require⟩
theorem cases_eb386d22c9e8_28 : Cases norm_eb386d22c9e8_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府发展改革部门应当制定并公布有序用电方案，优先保证城乡居民生活和关系公共安全、公共利益单位的用电需要。 -/
def norm_eb386d22c9e8_29 : Norm := ⟨"县级以上人民政府发展改革部门", "制定并公布有序用电方案，优先保证城乡居民生活和关系公共安全、公共利益单位的用电需要", .require⟩
theorem cases_eb386d22c9e8_29 : Cases norm_eb386d22c9e8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供电企业应当按照国家规定的电能质量向用户供电，在其营业场所公示用电办理程序、服务规范、收费项目和标准，并公开报修电话，合理设置收费网点，为用户提供方便。 -/
def norm_eb386d22c9e8_31 : Norm := ⟨"供电企业", "按照国家规定的电能质量向用户供电，在其营业场所公示用电办理程序、服务规范、收费项目和标准，并公开报修电话，合理设置收费网点，为用户提供方便", .require⟩
theorem cases_eb386d22c9e8_31 : Cases norm_eb386d22c9e8_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　电力管理部门应当加强电力设施和电能保护执法工作的监督管理，规范电力设施和电能保护执法行为。 -/
def norm_eb386d22c9e8_42 : Norm := ⟨"电力管理部门", "加强电力设施和电能保护执法工作的监督管理，规范电力设施和电能保护执法行为", .require⟩
theorem cases_eb386d22c9e8_42 : Cases norm_eb386d22c9e8_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　电力管理部门应当建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱，受理相关的投诉和举报，并及时作出处理。 -/
def norm_eb386d22c9e8_45 : Norm := ⟨"电力管理部门", "建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱，受理相关的投诉和举报，并及时作出处理", .require⟩
theorem cases_eb386d22c9e8_45 : Cases norm_eb386d22c9e8_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　公安机关应当加强重要输电通道沿线治安管理，依法查处破坏电力设施、哄抢或者盗窃电力设施器材设备、非法出售和收购废旧电力设施器材设备以及盗窃电能的违法行为。 -/
def norm_eb386d22c9e8_46 : Norm := ⟨"公安机关", "加强重要输电通道沿线治安管理，依法查处破坏电力设施、哄抢或者盗窃电力设施器材设备、非法出售和收购废旧电力设施器材设备以及盗窃电能的违法行为", .require⟩
theorem cases_eb386d22c9e8_46 : Cases norm_eb386d22c9e8_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　电力设施产权人应当建立健全电力设施和电能保护制度，依法履行电力设施和电能保护的义务，保障群众生活和经济社会发展安全用电。 -/
def norm_eb386d22c9e8_47 : Norm := ⟨"电力设施产权人", "建立健全电力设施和电能保护制度，依法履行电力设施和电能保护的义务，保障群众生活和经济社会发展安全用电", .require⟩
theorem cases_eb386d22c9e8_47 : Cases norm_eb386d22c9e8_47 .aligned .opposed := obligation _ _

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
-/
/- 原文节选　第五条　省政府应当贯彻执行省人民代表大会关于预算的决议，并组织预算的执行。 -/
def norm_effea198ecce_5 : Norm := ⟨"省政府", "贯彻执行省人民代表大会关于预算的决议，并组织预算的执行", .require⟩
theorem cases_effea198ecce_5 : Cases norm_effea198ecce_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省政府应当根据社会主义市场经济发展的要求，建立公共财政体制框架。 -/
def norm_effea198ecce_6 : Norm := ⟨"省政府", "根据社会主义市场经济发展的要求，建立公共财政体制框架", .require⟩
theorem cases_effea198ecce_6 : Cases norm_effea198ecce_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人大财经委员会应当会同省人民代表大会有关专门委员会对省级预算的初步方案进行审查。 -/
def norm_effea198ecce_11 : Norm := ⟨"省人大财经委员会", "会同省人民代表大会有关专门委员会对省级预算的初步方案进行审查", .require⟩
theorem cases_effea198ecce_11 : Cases norm_effea198ecce_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省财政部门应当在省人大常委会举行会议审查批准的二十日前，向省人大财经委员会提交省级决算草案和完整的决算报表，由省人大财经委员会结合审计工作报告和有关检查、专题调查等情况，进行初步审查。 -/
def norm_effea198ecce_29 : Norm := ⟨"省财政部门", "在省人大常委会举行会议审查批准的二十日前，向省人大财经委员会提交省级决算草案和完整的决算报表，由省人大财经委员会结合审计工作报告和有关检查、专题调查等情况，进行初步审查", .require⟩
theorem cases_effea198ecce_29 : Cases norm_effea198ecce_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省政府应当在省人大常委会举行会议审查批准省级决算的三十日前，责成省审计部门向省人大财经委员会提交对省级预算执行和其他财政收支的审计工作报告，并如实提交有关情况和资料。 -/
def norm_effea198ecce_33 : Norm := ⟨"省政府", "在省人大常委会举行会议审查批准省级决算的三十日前，责成省审计部门向省人大财经委员会提交对省级预算执行和其他财政收支的审计工作报告，并如实提交有关情况和资料", .require⟩
theorem cases_effea198ecce_33 : Cases norm_effea198ecce_33 .aligned .opposed := obligation _ _

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
-/
/- 原文节选　第五条　县级以上人民政府应当加强对管道保护工作的领导，完善管道保护工作协调机制，督促、检查有关部门依法履行管道保护职责，协调解决管道保护工作中的重大问题，建立健全社会公众参与管道保护的奖惩机制。 -/
def norm_f8adb0b432aa_5 : Norm := ⟨"县级以上人民政府", "加强对管道保护工作的领导，完善管道保护工作协调机制，督促、检查有关部门依法履行管道保护职责，协调解决管道保护工作中的重大问题，建立健全社会公众参与管道保护的奖惩机制", .require⟩
theorem cases_f8adb0b432aa_5 : Cases norm_f8adb0b432aa_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得实施危害管道安全的行为。 -/
def norm_f8adb0b432aa_8 : Norm := ⟨"任何单位和个人", "实施危害管道安全的行为", .forbid⟩
theorem cases_f8adb0b432aa_8 : Cases norm_f8adb0b432aa_8 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　省人民政府应当组织有关部门，根据全国管道发展规划和全省能源规划，编制全省管道发展规划，并与全省土地利用总体规划、城乡规划以及有关专项规划相协调。 -/
def norm_f8adb0b432aa_9 : Norm := ⟨"省人民政府", "组织有关部门，根据全国管道发展规划和全省能源规划，编制全省管道发展规划，并与全省土地利用总体规划、城乡规划以及有关专项规划相协调", .require⟩
theorem cases_f8adb0b432aa_9 : Cases norm_f8adb0b432aa_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　管道企业应当依照法律、法规有关建设工程质量管理的规定，选择具备相应资质的勘察、设计、施工、监理单位进行管道建设，并按照国家管道工程建设有关技术规范和质量标准进行勘察、设计、施工和监理，确保工程质量。 -/
def norm_f8adb0b432aa_14 : Norm := ⟨"管道企业", "依照法律、法规有关建设工程质量管理的规定，选择具备相应资质的勘察、设计、施工、监理单位进行管道建设，并按照国家管道工程建设有关技术规范和质量标准进行勘察、设计、施工和监理，确保工程质量", .require⟩
theorem cases_f8adb0b432aa_14 : Cases norm_f8adb0b432aa_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　管道企业应当按照国家相关技术规范要求，在管道沿线设置标志桩、里程桩、加密桩和警示牌等管道标志。 -/
def norm_f8adb0b432aa_16 : Norm := ⟨"管道企业", "按照国家相关技术规范要求，在管道沿线设置标志桩、里程桩、加密桩和警示牌等管道标志", .require⟩
theorem cases_f8adb0b432aa_16 : Cases norm_f8adb0b432aa_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管道企业应当遵守管道运输技术操作规程，建立健全管道安全保护制度，配备智能化数据采集、监控系统和管道监测检漏等技术装备，完善维修保养措施，确保管道安全运行。 -/
def norm_f8adb0b432aa_20 : Norm := ⟨"管道企业", "遵守管道运输技术操作规程，建立健全管道安全保护制度，配备智能化数据采集、监控系统和管道监测检漏等技术装备，完善维修保养措施，确保管道安全运行", .require⟩
theorem cases_f8adb0b432aa_20 : Cases norm_f8adb0b432aa_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　管道企业应当建立健全管道巡护制度，根据需要配置相应的专职护线队伍，负责管道的日常巡护。 -/
def norm_f8adb0b432aa_21 : Norm := ⟨"管道企业", "建立健全管道巡护制度，根据需要配置相应的专职护线队伍，负责管道的日常巡护", .require⟩
theorem cases_f8adb0b432aa_21 : Cases norm_f8adb0b432aa_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　管道企业应当建立健全安全隐患排查治理工作制度，形成常态化、规范化管道保护工作机制，及时发现并处置管道安全隐患。 -/
def norm_f8adb0b432aa_23 : Norm := ⟨"管道企业", "建立健全安全隐患排查治理工作制度，形成常态化、规范化管道保护工作机制，及时发现并处置管道安全隐患", .require⟩
theorem cases_f8adb0b432aa_23 : Cases norm_f8adb0b432aa_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当依照有关法律、法规的规定，组织有关部门制定本行政区域内的管道事故应急预案，健全应急救援体系。 -/
def norm_f8adb0b432aa_31 : Norm := ⟨"县级以上人民政府", "依照有关法律、法规的规定，组织有关部门制定本行政区域内的管道事故应急预案，健全应急救援体系", .require⟩
theorem cases_f8adb0b432aa_31 : Cases norm_f8adb0b432aa_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　管道沿线县级以上人民政府应当建立或者依托有条件的管道企业、社会组织建立应急救援基地和专业应急救援队伍，增强应急救援处置能力。 -/
def norm_f8adb0b432aa_32 : Norm := ⟨"管道沿线县级以上人民政府", "建立或者依托有条件的管道企业、社会组织建立应急救援基地和专业应急救援队伍，增强应急救援处置能力", .require⟩
theorem cases_f8adb0b432aa_32 : Cases norm_f8adb0b432aa_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　管道企业应当依照有关法律、法规的规定，制定企业管道事故应急预案，配备应急救援人员和必要的应急救援器材、设备，并定期开展应急救援演练。 -/
def norm_f8adb0b432aa_33 : Norm := ⟨"管道企业", "依照有关法律、法规的规定，制定企业管道事故应急预案，配备应急救援人员和必要的应急救援器材、设备，并定期开展应急救援演练", .require⟩
theorem cases_f8adb0b432aa_33 : Cases norm_f8adb0b432aa_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当加强管道保护执法机构和队伍建设，督促有关部门和下级人民政府依法履行管道保护职责，组织排除管道外部重大安全隐患。 -/
def norm_f8adb0b432aa_37 : Norm := ⟨"县级以上人民政府", "加强管道保护执法机构和队伍建设，督促有关部门和下级人民政府依法履行管道保护职责，组织排除管道外部重大安全隐患", .require⟩
theorem cases_f8adb0b432aa_37 : Cases norm_f8adb0b432aa_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府管道保护主管部门应当依法履行管道保护的监督管理职责，负责管道保护的指导协调和监督检查，督促管道企业履行管道保护主体责任。 -/
def norm_f8adb0b432aa_38 : Norm := ⟨"县级以上人民政府管道保护主管部门", "依法履行管道保护的监督管理职责，负责管道保护的指导协调和监督检查，督促管道企业履行管道保护主体责任", .require⟩
theorem cases_f8adb0b432aa_38 : Cases norm_f8adb0b432aa_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省管道保护主管部门应当组织建立全省管道信息综合管理系统平台，健全管道信息数据采集、共享和管理机制，为城乡规划、交通运输、工程建设、防洪抢险以及应急处置提供信息服务，提高管道保护信息化管理水平。 -/
def norm_f8adb0b432aa_39 : Norm := ⟨"省管道保护主管部门", "组织建立全省管道信息综合管理系统平台，健全管道信息数据采集、共享和管理机制，为城乡规划、交通运输、工程建设、防洪抢险以及应急处置提供信息服务，提高管道保护信息化管理水平", .require⟩
theorem cases_f8adb0b432aa_39 : Cases norm_f8adb0b432aa_39 .aligned .opposed := obligation _ _

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
-/
/- 原文节选　第四条　县级以上人民政府应当加强对社会信用工作的领导，将社会信用体系建设纳入国民经济和社会发展规划，保障工作经费，统筹推进本行政区域社会信用体系建设。 -/
def norm_f9a29fdd18d4_4 : Norm := ⟨"县级以上人民政府", "加强对社会信用工作的领导，将社会信用体系建设纳入国民经济和社会发展规划，保障工作经费，统筹推进本行政区域社会信用体系建设", .require⟩
theorem cases_f9a29fdd18d4_4 : Cases norm_f9a29fdd18d4_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省和设区的市人民政府发展改革部门应当统筹建设公共信用信息平台，汇集公共信用信息，推进信用信息跨部门、跨领域、跨地区互联互通、共享共用。 -/
def norm_f9a29fdd18d4_9 : Norm := ⟨"省和设区的市人民政府发展改革部门", "统筹建设公共信用信息平台，汇集公共信用信息，推进信用信息跨部门、跨领域、跨地区互联互通、共享共用", .require⟩
theorem cases_f9a29fdd18d4_9 : Cases norm_f9a29fdd18d4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公共信用信息提供单位应当根据公共信用信息数据清单的要求，依法采集、客观记录信用主体的公共信用信息。 -/
def norm_f9a29fdd18d4_11 : Norm := ⟨"公共信用信息提供单位", "根据公共信用信息数据清单的要求，依法采集、客观记录信用主体的公共信用信息", .require⟩
theorem cases_f9a29fdd18d4_11 : Cases norm_f9a29fdd18d4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公共信用信息提供单位应当按照公共信用信息数据清单及时、客观、完整地采集本行业、本领域公共信用信息，并通过政务信息资源共享交换平台向公共信用信息平台报送。 -/
def norm_f9a29fdd18d4_15 : Norm := ⟨"公共信用信息提供单位", "按照公共信用信息数据清单及时、客观、完整地采集本行业、本领域公共信用信息，并通过政务信息资源共享交换平台向公共信用信息平台报送", .require⟩
theorem cases_f9a29fdd18d4_15 : Cases norm_f9a29fdd18d4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公共信用信息提供单位应当建立公共信用信息审查机制，在向公共信用信息平台报送信息前按照有关规定核实采集的公共信用信息，并对提供的信息的真实性、准确性负责。 -/
def norm_f9a29fdd18d4_16 : Norm := ⟨"公共信用信息提供单位", "建立公共信用信息审查机制，在向公共信用信息平台报送信息前按照有关规定核实采集的公共信用信息，并对提供的信息的真实性、准确性负责", .require⟩
theorem cases_f9a29fdd18d4_16 : Cases norm_f9a29fdd18d4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省和设区的市人民政府应当加强组织协调，运用互联网、大数据、人工智能等技术手段进行信用管理，促进社会信用体系与大数据融合发展，推动公共信用信息平台与政务服务系统、企业信用信息公示系统以及其他重要业务应用系统实现互联互通、信息共享。 -/
def norm_f9a29fdd18d4_19 : Norm := ⟨"省和设区的市人民政府", "加强组织协调，运用互联网、大数据、人工智能等技术手段进行信用管理，促进社会信用体系与大数据融合发展，推动公共信用信息平台与政务服务系统、企业信用信息公示系统以及其他重要业务应用系统实现互联互通、信息共享", .require⟩
theorem cases_f9a29fdd18d4_19 : Cases norm_f9a29fdd18d4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府应当建立健全跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制,依法加强对守信行为的褒扬和激励、对失信行为的约束和惩戒。 -/
def norm_f9a29fdd18d4_25 : Norm := ⟨"省人民政府", "建立健全跨部门、跨领域、跨地区的守信联合激励和失信联合惩戒机制,依法加强对守信行为的褒扬和激励、对失信行为的约束和惩戒", .require⟩
theorem cases_f9a29fdd18d4_25 : Cases norm_f9a29fdd18d4_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　有关部门和单位应当建立健全信用承诺制度，构建以信用为基础的新型监督管理机制。 -/
def norm_f9a29fdd18d4_32 : Norm := ⟨"有关部门和单位", "建立健全信用承诺制度，构建以信用为基础的新型监督管理机制", .require⟩
theorem cases_f9a29fdd18d4_32 : Cases norm_f9a29fdd18d4_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府发展改革部门应当会同有关部门建立健全信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，保护信用主体合法权益。 -/
def norm_f9a29fdd18d4_35 : Norm := ⟨"省人民政府发展改革部门", "会同有关部门建立健全信用主体权益保护制度，完善社会信用信息异议处理、信用修复、责任追究等机制，保护信用主体合法权益", .require⟩
theorem cases_f9a29fdd18d4_35 : Cases norm_f9a29fdd18d4_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当将信用服务行业规范发展纳入社会信用体系建设规划，支持信用服务机构为社会提供信用产品与服务，规范和培育信用服务市场。 -/
def norm_f9a29fdd18d4_43 : Norm := ⟨"县级以上人民政府", "将信用服务行业规范发展纳入社会信用体系建设规划，支持信用服务机构为社会提供信用产品与服务，规范和培育信用服务市场", .require⟩
theorem cases_f9a29fdd18d4_43 : Cases norm_f9a29fdd18d4_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府发展改革部门应当会同有关部门加强对信用服务机构的监督管理，建立信用服务机构信用承诺制度，健全信用服务机构及其从业人员信用记录机制，规范和支持信用服务行业健康有序发展。 -/
def norm_f9a29fdd18d4_44 : Norm := ⟨"县级以上人民政府发展改革部门", "会同有关部门加强对信用服务机构的监督管理，建立信用服务机构信用承诺制度，健全信用服务机构及其从业人员信用记录机制，规范和支持信用服务行业健康有序发展", .require⟩
theorem cases_f9a29fdd18d4_44 : Cases norm_f9a29fdd18d4_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　信用服务行业协会应当加强行业自律管理，组织制定行业标准和技术规范，开展宣传培训和行业信息发布等活动，提升行业服务能力和公信力。 -/
def norm_f9a29fdd18d4_47 : Norm := ⟨"信用服务行业协会", "加强行业自律管理，组织制定行业标准和技术规范，开展宣传培训和行业信息发布等活动，提升行业服务能力和公信力", .require⟩
theorem cases_f9a29fdd18d4_47 : Cases norm_f9a29fdd18d4_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当加强政务诚信建设，坚持依法行政、政务公开、守信践诺，在社会信用体系建设中发挥表率导向和示范引领作用。 -/
def norm_f9a29fdd18d4_48 : Norm := ⟨"各级人民政府", "加强政务诚信建设，坚持依法行政、政务公开、守信践诺，在社会信用体系建设中发挥表率导向和示范引领作用", .require⟩
theorem cases_f9a29fdd18d4_48 : Cases norm_f9a29fdd18d4_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府及其有关部门应当加强政府采购、政府与社会资本合作、招商引资、招标投标等领域的政务诚信建设，严格履行依法作出的政策承诺和依法订立的各类合同。 -/
def norm_f9a29fdd18d4_49 : Norm := ⟨"县级以上人民政府及其有关部门", "加强政府采购、政府与社会资本合作、招商引资、招标投标等领域的政务诚信建设，严格履行依法作出的政策承诺和依法订立的各类合同", .require⟩
theorem cases_f9a29fdd18d4_49 : Cases norm_f9a29fdd18d4_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　司法机关应当加强司法公信建设，强化内部监督，完善制约机制，推进司法公开，维护公平正义，提高司法公信力。 -/
def norm_f9a29fdd18d4_50 : Norm := ⟨"司法机关", "加强司法公信建设，强化内部监督，完善制约机制，推进司法公开，维护公平正义，提高司法公信力", .require⟩
theorem cases_f9a29fdd18d4_50 : Cases norm_f9a29fdd18d4_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府应当完善信用示范城市、信用乡镇（街道）、信用村居（社区）、信用家庭等创建标准，组织开展示范创建活动，营造知信、用信、守信的社会环境。 -/
def norm_f9a29fdd18d4_51 : Norm := ⟨"各级人民政府", "完善信用示范城市、信用乡镇（街道）、信用村居（社区）、信用家庭等创建标准，组织开展示范创建活动，营造知信、用信、守信的社会环境", .require⟩
theorem cases_f9a29fdd18d4_51 : Cases norm_f9a29fdd18d4_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府教育行政部门应当组织各类学校结合思想教育课程，开展诚信教育，提高青少年的诚信意识。 -/
def norm_f9a29fdd18d4_52 : Norm := ⟨"县级以上人民政府教育行政部门", "组织各类学校结合思想教育课程，开展诚信教育，提高青少年的诚信意识", .require⟩
theorem cases_f9a29fdd18d4_52 : Cases norm_f9a29fdd18d4_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当加强诚信文化宣传，结合精神文明建设、道德模范评选等活动,树立诚信典范,弘扬诚实守信的社会主义核心价值观。 -/
def norm_f9a29fdd18d4_53 : Norm := ⟨"各级人民政府", "加强诚信文化宣传，结合精神文明建设、道德模范评选等活动,树立诚信典范,弘扬诚实守信的社会主义核心价值观", .require⟩
theorem cases_f9a29fdd18d4_53 : Cases norm_f9a29fdd18d4_53 .aligned .opposed := obligation _ _

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
-/
/- 原文节选　第六条　各级人民政府应当加强对社会科学普及工作的领导，将其纳入国民经济与社会发展规划以及年度计划，制定繁荣发展社会科学普及事业的政策措施。 -/
def norm_43925676c8d7_6 : Norm := ⟨"各级人民政府", "加强对社会科学普及工作的领导，将其纳入国民经济与社会发展规划以及年度计划，制定繁荣发展社会科学普及事业的政策措施", .require⟩
theorem cases_43925676c8d7_6 : Cases norm_43925676c8d7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加强区域合作和城乡统筹，推动人才、成果、场馆、设施等社会科学普及资源的整合共享。 -/
def norm_43925676c8d7_12 : Norm := ⟨"县级以上人民政府", "加强区域合作和城乡统筹，推动人才、成果、场馆、设施等社会科学普及资源的整合共享", .require⟩
theorem cases_43925676c8d7_12 : Cases norm_43925676c8d7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　教育机构和职业培训机构应当按照素质教育的要求，根据学生成长规律，结合学生身心特点，开展以社会主义核心价值观、理想信念、法治观念、人文修养、安全常识等为重点内容的社会科学普及教育。 -/
def norm_43925676c8d7_16 : Norm := ⟨"教育机构和职业培训机构", "按照素质教育的要求，根据学生成长规律，结合学生身心特点，开展以社会主义核心价值观、理想信念、法治观念、人文修养、安全常识等为重点内容的社会科学普及教育", .require⟩
theorem cases_43925676c8d7_16 : Cases norm_43925676c8d7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用人单位应当结合单位文化建设，将社会科学知识作为职工教育培训内容，开展以职业道德、安全生产和心理健康为重点内容的社会科学普及活动。 -/
def norm_43925676c8d7_17 : Norm := ⟨"用人单位", "结合单位文化建设，将社会科学知识作为职工教育培训内容，开展以职业道德、安全生产和心理健康为重点内容的社会科学普及活动", .require⟩
theorem cases_43925676c8d7_17 : Cases norm_43925676c8d7_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公务员培训机构应当结合公务员培训规划，开展以中国特色社会主义理论体系、理想信念、道德品行、现代科学管理知识等为重点内容的培训活动。 -/
def norm_43925676c8d7_18 : Norm := ⟨"公务员培训机构", "结合公务员培训规划，开展以中国特色社会主义理论体系、理想信念、道德品行、现代科学管理知识等为重点内容的培训活动", .require⟩
theorem cases_43925676c8d7_18 : Cases norm_43925676c8d7_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　社会科学研究机构应当结合学科优势，组织、指导、支持本机构社会科学工作者开展社会科学普及和研究成果应用，面向公众举办讲座、提供咨询，发挥示范带动作用。 -/
def norm_43925676c8d7_19 : Norm := ⟨"社会科学研究机构", "结合学科优势，组织、指导、支持本机构社会科学工作者开展社会科学普及和研究成果应用，面向公众举办讲座、提供咨询，发挥示范带动作用", .require⟩
theorem cases_43925676c8d7_19 : Cases norm_43925676c8d7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　社会科学教学和研究人员应当发挥自身优势和专长，积极参与和支持社会科学普及活动。 -/
def norm_43925676c8d7_24 : Norm := ⟨"社会科学教学和研究人员", "发挥自身优势和专长，积极参与和支持社会科学普及活动", .require⟩
theorem cases_43925676c8d7_24 : Cases norm_43925676c8d7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当将社会科学普及经费列入同级财政预算，逐步加大对社会科学普及工作的投入，保障社会科学普及事业的发展。 -/
def norm_43925676c8d7_26 : Norm := ⟨"县级以上人民政府", "将社会科学普及经费列入同级财政预算，逐步加大对社会科学普及工作的投入，保障社会科学普及事业的发展", .require⟩
theorem cases_43925676c8d7_26 : Cases norm_43925676c8d7_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当推动公共社会科学普及场馆、设施的建设，加强对现有公共社会科学普及场馆、设施的利用、维修和改造。 -/
def norm_43925676c8d7_27 : Norm := ⟨"县级以上人民政府", "推动公共社会科学普及场馆、设施的建设，加强对现有公共社会科学普及场馆、设施的利用、维修和改造", .require⟩
theorem cases_43925676c8d7_27 : Cases norm_43925676c8d7_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当利用教育、科技、文化等场馆、设施，推动社会科学普及教育基地建设。 -/
def norm_43925676c8d7_28 : Norm := ⟨"各级人民政府", "利用教育、科技、文化等场馆、设施，推动社会科学普及教育基地建设", .require⟩
theorem cases_43925676c8d7_28 : Cases norm_43925676c8d7_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强社会科学普及专家团、人才队伍和智库建设，培养、储备社会科学普及人才。 -/
def norm_43925676c8d7_30 : Norm := ⟨"县级以上人民政府", "加强社会科学普及专家团、人才队伍和智库建设，培养、储备社会科学普及人才", .require⟩
theorem cases_43925676c8d7_30 : Cases norm_43925676c8d7_30 .aligned .opposed := obligation _ _

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
-/
/- 原文节选　第四条　县级以上人民政府应当加强对社区矫正工作的组织和领导，将社区矫正工作纳入国民经济和社会发展规划，纳入法治建设和平安建设工作内容，健全和完善社区矫正工作体制机制，保障社区矫正工作力量和必要的工作条件。 -/
def norm_510e976a94a3_4 : Norm := ⟨"县级以上人民政府", "加强对社区矫正工作的组织和领导，将社区矫正工作纳入国民经济和社会发展规划，纳入法治建设和平安建设工作内容，健全和完善社区矫正工作体制机制，保障社区矫正工作力量和必要的工作条件", .require⟩
theorem cases_510e976a94a3_4 : Cases norm_510e976a94a3_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　社区矫正决定机关应当依法确定社区矫正对象的居住地或者经常居住地为社区矫正执行地。 -/
def norm_510e976a94a3_14 : Norm := ⟨"社区矫正决定机关", "依法确定社区矫正对象的居住地或者经常居住地为社区矫正执行地", .require⟩
theorem cases_510e976a94a3_14 : Cases norm_510e976a94a3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　社区矫正机构应当统一接收社区矫正对象，并核对法律文书、核实身份、办理接收手续、采集基本信息、建立档案，按照规定对社区矫正对象进行教育，增强其法治观念和悔罪意识。 -/
def norm_510e976a94a3_18 : Norm := ⟨"社区矫正机构", "统一接收社区矫正对象，并核对法律文书、核实身份、办理接收手续、采集基本信息、建立档案，按照规定对社区矫正对象进行教育，增强其法治观念和悔罪意识", .require⟩
theorem cases_510e976a94a3_18 : Cases norm_510e976a94a3_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　社区矫正机构应当依法对矫正期满或者被赦免的社区矫正对象办理解除社区矫正手续，在规定期限内书面通知社区矫正决定机关、执行地人民检察院和公安机关，并做好安置帮教工作衔接。 -/
def norm_510e976a94a3_31 : Norm := ⟨"社区矫正机构", "依法对矫正期满或者被赦免的社区矫正对象办理解除社区矫正手续，在规定期限内书面通知社区矫正决定机关、执行地人民检察院和公安机关，并做好安置帮教工作衔接", .require⟩
theorem cases_510e976a94a3_31 : Cases norm_510e976a94a3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当将社区矫正所需经费列入本级政府预算。 -/
def norm_510e976a94a3_33 : Norm := ⟨"县级以上人民政府", "将社区矫正所需经费列入本级政府预算", .require⟩
theorem cases_510e976a94a3_33 : Cases norm_510e976a94a3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府司法行政部门应当根据社区矫正工作需要，组织协调法律服务机构为社区矫正对象提供法律咨询、法治教育、法律援助等法律服务。 -/
def norm_510e976a94a3_36 : Norm := ⟨"县级以上人民政府司法行政部门", "根据社区矫正工作需要，组织协调法律服务机构为社区矫正对象提供法律咨询、法治教育、法律援助等法律服务", .require⟩
theorem cases_510e976a94a3_36 : Cases norm_510e976a94a3_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府人力资源社会保障部门应当加强对就业困难的社区矫正对象的职业技能培训和职业指导，拓宽其就业渠道，鼓励和扶持其自谋职业、自主创业，积极融入社会。 -/
def norm_510e976a94a3_38 : Norm := ⟨"县级以上人民政府人力资源社会保障部门", "加强对就业困难的社区矫正对象的职业技能培训和职业指导，拓宽其就业渠道，鼓励和扶持其自谋职业、自主创业，积极融入社会", .require⟩
theorem cases_510e976a94a3_38 : Cases norm_510e976a94a3_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府司法行政部门应当建立社区矫正工作培训机制，定期开展岗前培训和履职能力培训，提升从事社区矫正工作的人员的业务能力。 -/
def norm_510e976a94a3_39 : Norm := ⟨"县级以上人民政府司法行政部门", "建立社区矫正工作培训机制，定期开展岗前培训和履职能力培训，提升从事社区矫正工作的人员的业务能力", .require⟩
theorem cases_510e976a94a3_39 : Cases norm_510e976a94a3_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府司法行政部门应当建立社区矫正工作监督机制，对社区矫正机构、受委托的司法所等单位和从事社区矫正工作的人员执行法律法规，以及遵守工作规范、职业道德、职业纪律等情况进行监督检查。 -/
def norm_510e976a94a3_43 : Norm := ⟨"县级以上人民政府司法行政部门", "建立社区矫正工作监督机制，对社区矫正机构、受委托的司法所等单位和从事社区矫正工作的人员执行法律法规，以及遵守工作规范、职业道德、职业纪律等情况进行监督检查", .require⟩
theorem cases_510e976a94a3_43 : Cases norm_510e976a94a3_43 .aligned .opposed := obligation _ _

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
-/
/- 原文节选　第二条　县级以上人民政府应当将保持出生人口正常的性别结构纳入人口发展总体规划，对所属部门和下级人民政府实施本规定的情况进行考核。 -/
def norm_5dbd15b1fc65_2 : Norm := ⟨"县级以上人民政府", "将保持出生人口正常的性别结构纳入人口发展总体规划，对所属部门和下级人民政府实施本规定的情况进行考核", .require⟩
theorem cases_5dbd15b1fc65_2 : Cases norm_5dbd15b1fc65_2 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠。 -/
def norm_5dbd15b1fc65_7 : Norm := ⟨"任何单位和个人", "组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠", .forbid⟩
theorem cases_5dbd15b1fc65_7 : Cases norm_5dbd15b1fc65_7 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　任何单位和个人不得伪造或者出具虚假的施行终止妊娠手术需要的各种证明。 -/
def norm_5dbd15b1fc65_12 : Norm := ⟨"任何单位和个人", "伪造或者出具虚假的施行终止妊娠手术需要的各种证明", .forbid⟩
theorem cases_5dbd15b1fc65_12 : Cases norm_5dbd15b1fc65_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　施行终止妊娠手术的医疗保健机构应当于每季度第一个月十日前将上季度施行终止妊娠手术情况报所在地县级人民政府卫生行政部门，同时抄送同级人民政府人口和计划生育行政部门。 -/
def norm_5dbd15b1fc65_16 : Norm := ⟨"施行终止妊娠手术的医疗保健机构", "于每季度第一个月十日前将上季度施行终止妊娠手术情况报所在地县级人民政府卫生行政部门，同时抄送同级人民政府人口和计划生育行政部门", .require⟩
theorem cases_5dbd15b1fc65_16 : Cases norm_5dbd15b1fc65_16 .aligned .opposed := obligation _ _

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
-/
/- 原文节选　第五条　县级以上人民政府应当加强对禁毒工作的领导，实行禁毒工作责任制，将禁毒工作纳入国民经济和社会发展规划，作为精神文明建设、平安建设等的重要内容，并将禁毒经费列入本级财政预算。 -/
def norm_6858842852fa_5 : Norm := ⟨"县级以上人民政府", "加强对禁毒工作的领导，实行禁毒工作责任制，将禁毒工作纳入国民经济和社会发展规划，作为精神文明建设、平安建设等的重要内容，并将禁毒经费列入本级财政预算", .require⟩
theorem cases_6858842852fa_5 : Cases norm_6858842852fa_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当建立健全禁毒宣传教育体系，将禁毒宣传教育与法治宣传教育、道德教育、健康教育、科普教育、预防艾滋病教育等相结合，组织开展经常性的禁毒宣传教育，增强公民的禁毒意识，提高公民自觉抵制毒品的能力。 -/
def norm_6858842852fa_11 : Norm := ⟨"各级人民政府", "建立健全禁毒宣传教育体系，将禁毒宣传教育与法治宣传教育、道德教育、健康教育、科普教育、预防艾滋病教育等相结合，组织开展经常性的禁毒宣传教育，增强公民的禁毒意识，提高公民自觉抵制毒品的能力", .require⟩
theorem cases_6858842852fa_11 : Cases norm_6858842852fa_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当建设或者确定固定的禁毒教育场所，免费向社会提供禁毒宣传教育服务。 -/
def norm_6858842852fa_12 : Norm := ⟨"县级以上人民政府", "建设或者确定固定的禁毒教育场所，免费向社会提供禁毒宣传教育服务", .require⟩
theorem cases_6858842852fa_12 : Cases norm_6858842852fa_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府公安机关应当会同有关部门加强对国家机关、社会团体、企业事业单位和其他组织从事禁毒工作相关人员的教育培训。 -/
def norm_6858842852fa_14 : Norm := ⟨"县级以上人民政府公安机关", "会同有关部门加强对国家机关、社会团体、企业事业单位和其他组织从事禁毒工作相关人员的教育培训", .require⟩
theorem cases_6858842852fa_14 : Cases norm_6858842852fa_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得使用网络制作、发布、传播、转载、链接吸毒、制毒、贩毒的方法以及技术、工艺、经验、工具等涉毒违法信息。 -/
def norm_6858842852fa_29 : Norm := ⟨"任何单位和个人", "使用网络制作、发布、传播、转载、链接吸毒、制毒、贩毒的方法以及技术、工艺、经验、工具等涉毒违法信息", .forbid⟩
theorem cases_6858842852fa_29 : Cases norm_6858842852fa_29 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　各级人民政府和有关部门应当加强对戒毒康复人员的职业技能培训和就业指导，提供就业信息，拓宽就业渠道，鼓励和扶持戒毒康复人员自谋职业、自主创业，帮助其回归社会。 -/
def norm_6858842852fa_46 : Norm := ⟨"各级人民政府和有关部门", "加强对戒毒康复人员的职业技能培训和就业指导，提供就业信息，拓宽就业渠道，鼓励和扶持戒毒康复人员自谋职业、自主创业，帮助其回归社会", .require⟩
theorem cases_6858842852fa_46 : Cases norm_6858842852fa_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当建立与毒情形势相适应、职能配置完善、岗位设置科学的禁毒机构和队伍，加强禁毒专业力量建设，保障禁毒工作需要。 -/
def norm_6858842852fa_47 : Norm := ⟨"县级以上人民政府", "建立与毒情形势相适应、职能配置完善、岗位设置科学的禁毒机构和队伍，加强禁毒专业力量建设，保障禁毒工作需要", .require⟩
theorem cases_6858842852fa_47 : Cases norm_6858842852fa_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上禁毒委员会应当加强禁毒工作信息化建设，建立禁毒信息综合管理平台，开展毒品监测和禁毒信息的收集、分析、使用、交流工作。 -/
def norm_6858842852fa_48 : Norm := ⟨"县级以上禁毒委员会", "加强禁毒工作信息化建设，建立禁毒信息综合管理平台，开展毒品监测和禁毒信息的收集、分析、使用、交流工作", .require⟩
theorem cases_6858842852fa_48 : Cases norm_6858842852fa_48 .aligned .opposed := obligation _ _

end LocalLaw.Duty
