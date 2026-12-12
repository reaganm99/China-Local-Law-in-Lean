import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
-/
/- 原文节选　第十二条　市人民政府应当定期组织县级人民政府开展历史文化资源普查工作。 -/
def norm_336cf44b95eb_12 : Norm := ⟨"市人民政府", "定期组织县级人民政府开展历史文化资源普查工作", .require⟩
theorem cases_336cf44b95eb_12 : Cases norm_336cf44b95eb_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级人民政府应当对本辖区内的历史文化街区、历史文化名镇、历史文化名村、传统村落、历史建筑、工业遗产、红色资源、古树名木等设置保护标志。 -/
def norm_336cf44b95eb_26 : Norm := ⟨"县级人民政府", "对本辖区内的历史文化街区、历史文化名镇、历史文化名村、传统村落、历史建筑、工业遗产、红色资源、古树名木等设置保护标志", .require⟩
theorem cases_336cf44b95eb_26 : Cases norm_336cf44b95eb_26 .aligned .opposed := obligation _ _

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
-/
/- 原文节选　第八条　市人民政府自然资源主管部门应当会同生态环境、住房城乡建设、水行政等主管部门编制中心城区山体保护规划（以下简称保护规划）。 -/
def norm_4fb45ad8b517_8 : Norm := ⟨"市人民政府自然资源主管部门", "会同生态环境、住房城乡建设、水行政等主管部门编制中心城区山体保护规划（以下简称保护规划）", .require⟩
theorem cases_4fb45ad8b517_8 : Cases norm_4fb45ad8b517_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　区人民政府应当根据保护规划确定的山体保护范围，设置保护标识，标明保护界线、责任人和举报方式等。 -/
def norm_4fb45ad8b517_14 : Norm := ⟨"区人民政府", "根据保护规划确定的山体保护范围，设置保护标识，标明保护界线、责任人和举报方式等", .require⟩
theorem cases_4fb45ad8b517_14 : Cases norm_4fb45ad8b517_14 .aligned .opposed := obligation _ _

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
-/
/- 原文节选　第十一条　县级文化行政主管部门应当根据保护需要，结合自贡市历史文化名城保护规划、城乡建设和发展规划、旅游发展规划，制定井盐历史文化资源的具体保护措施，并公告施行。 -/
def norm_15d61d2c412f_11 : Norm := ⟨"县级文化行政主管部门", "根据保护需要，结合自贡市历史文化名城保护规划、城乡建设和发展规划、旅游发展规划，制定井盐历史文化资源的具体保护措施，并公告施行", .require⟩
theorem cases_15d61d2c412f_11 : Cases norm_15d61d2c412f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级文化行政主管部门应当确定井盐历史文化资源的保护管理责任人。 -/
def norm_15d61d2c412f_12 : Norm := ⟨"县级文化行政主管部门", "确定井盐历史文化资源的保护管理责任人", .require⟩
theorem cases_15d61d2c412f_12 : Cases norm_15d61d2c412f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级人民政府应当为本行政区域内井盐历史文化资源设立保护标识，作出标识说明。 -/
def norm_15d61d2c412f_14 : Norm := ⟨"县级人民政府", "为本行政区域内井盐历史文化资源设立保护标识，作出标识说明", .require⟩
theorem cases_15d61d2c412f_14 : Cases norm_15d61d2c412f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级人民政府应当为本行政区域内井盐历史文化资源建立记录档案。 -/
def norm_15d61d2c412f_15 : Norm := ⟨"县级人民政府", "为本行政区域内井盐历史文化资源建立记录档案", .require⟩
theorem cases_15d61d2c412f_15 : Cases norm_15d61d2c412f_15 .aligned .opposed := obligation _ _

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对地方立法工作的组织协调。 -/
def norm_ae10cae5e257_9 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对地方立法工作的组织协调", .require⟩
theorem cases_ae10cae5e257_9 : Cases norm_ae10cae5e257_9 .aligned .opposed := obligation _ _

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
-/
/- 原文节选　第十五条　建设单位与施工单位应当在施工合同中明确安全文明施工措施总费用以及费用预付计划、支付计划、使用要求、调整方式等条款。 -/
def norm_873902405857_15 : Norm := ⟨"建设单位与施工单位", "在施工合同中明确安全文明施工措施总费用以及费用预付计划、支付计划、使用要求、调整方式等条款", .require⟩
theorem cases_873902405857_15 : Cases norm_873902405857_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建设单位应当在建设工程开工前，按照规定对场地内的深基坑作业、高边坡作业进行专项设计，并委托相应机构进行监测。 -/
def norm_873902405857_27 : Norm := ⟨"建设单位", "在建设工程开工前，按照规定对场地内的深基坑作业、高边坡作业进行专项设计，并委托相应机构进行监测", .require⟩
theorem cases_873902405857_27 : Cases norm_873902405857_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　建设单位应当将扬尘污染防治费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任。 -/
def norm_873902405857_37 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价，在施工合同中明确施工单位的扬尘污染防治责任", .require⟩
theorem cases_873902405857_37 : Cases norm_873902405857_37 .aligned .opposed := obligation _ _

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
-/
/- 原文节选　第四条　市人民政府应当统筹全市彩灯文化保护工作，协调解决彩灯文化保护中的重要事项。 -/
def norm_0c4a4018ba94_4 : Norm := ⟨"市人民政府", "统筹全市彩灯文化保护工作，协调解决彩灯文化保护中的重要事项", .require⟩
theorem cases_0c4a4018ba94_4 : Cases norm_0c4a4018ba94_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　彩灯相关行业组织应当完善行业规范，促进行业公平竞争，维护会员合法权益，推动行业自律和品牌建设，促进彩灯文化交流，服务彩灯产业健康发展。 -/
def norm_0c4a4018ba94_6 : Norm := ⟨"彩灯相关行业组织", "完善行业规范，促进行业公平竞争，维护会员合法权益，推动行业自律和品牌建设，促进彩灯文化交流，服务彩灯产业健康发展", .require⟩
theorem cases_0c4a4018ba94_6 : Cases norm_0c4a4018ba94_6 .aligned .opposed := obligation _ _

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
-/
/- 原文节选　第五条　市人民政府应当加强对恐龙地质遗迹保护工作的领导，建立保护管理协调监督和专家咨询工作机制，组织编制专项规划和保护名录。 -/
def norm_270f8c71081a_5 : Norm := ⟨"市人民政府", "加强对恐龙地质遗迹保护工作的领导，建立保护管理协调监督和专家咨询工作机制，组织编制专项规划和保护名录", .require⟩
theorem cases_270f8c71081a_5 : Cases norm_270f8c71081a_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府自然资源主管部门应当在全市范围内组织开展恐龙地质遗迹资源调查，查明赋存的地理范围、地质层位，开展保护等级评价，建立恐龙地质遗迹档案和数据库。 -/
def norm_270f8c71081a_9 : Norm := ⟨"市人民政府自然资源主管部门", "在全市范围内组织开展恐龙地质遗迹资源调查，查明赋存的地理范围、地质层位，开展保护等级评价，建立恐龙地质遗迹档案和数据库", .require⟩
theorem cases_270f8c71081a_9 : Cases norm_270f8c71081a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府自然资源主管部门应当编制恐龙地质遗迹保护名录。 -/
def norm_270f8c71081a_10 : Norm := ⟨"市人民政府自然资源主管部门", "编制恐龙地质遗迹保护名录", .require⟩
theorem cases_270f8c71081a_10 : Cases norm_270f8c71081a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府自然资源主管部门应当编制恐龙地质遗迹保护专项规划，制定分区、分级、分类保护管理措施。 -/
def norm_270f8c71081a_11 : Norm := ⟨"市人民政府自然资源主管部门", "编制恐龙地质遗迹保护专项规划，制定分区、分级、分类保护管理措施", .require⟩
theorem cases_270f8c71081a_11 : Cases norm_270f8c71081a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　恐龙化石收藏单位应当依照国家有关规定对恐龙化石藏品进行管理，建立恐龙化石档案和数据库，推进藏品数字化保护。 -/
def norm_270f8c71081a_16 : Norm := ⟨"恐龙化石收藏单位", "依照国家有关规定对恐龙化石藏品进行管理，建立恐龙化石档案和数据库，推进藏品数字化保护", .require⟩
theorem cases_270f8c71081a_16 : Cases norm_270f8c71081a_16 .aligned .opposed := obligation _ _

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
-/
/- 原文节选　第六条　广告协会等行业组织应当加强行业自律，引导会员依法从事广告活动，营造公平竞争和诚信经营的市场环境。 -/
def norm_fc82d0858a7d_6 : Norm := ⟨"广告协会等行业组织", "加强行业自律，引导会员依法从事广告活动，营造公平竞争和诚信经营的市场环境", .require⟩
theorem cases_fc82d0858a7d_6 : Cases norm_fc82d0858a7d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级人民政府城市管理和综合执法主管部门应当根据户外广告设置规划编制本辖区内城市干道、重点地段、重点区域户外广告设置详细方案。 -/
def norm_fc82d0858a7d_9 : Norm := ⟨"县级人民政府城市管理和综合执法主管部门", "根据户外广告设置规划编制本辖区内城市干道、重点地段、重点区域户外广告设置详细方案", .require⟩
theorem cases_fc82d0858a7d_9 : Cases norm_fc82d0858a7d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市管理和综合执法主管部门应当建立巡查、检查制度，督促户外广告和招牌设置人履行维护和管理责任。 -/
def norm_fc82d0858a7d_25 : Norm := ⟨"城市管理和综合执法主管部门", "建立巡查、检查制度，督促户外广告和招牌设置人履行维护和管理责任", .require⟩
theorem cases_fc82d0858a7d_25 : Cases norm_fc82d0858a7d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理和综合执法主管部门应当建立户外广告和招牌设置管理信息系统，将技术标准、行业规范、户外广告设置规划、户外广告设置详细方案、户外广告设置许可或者备案、招牌设置备案等有关信息和办理程序纳入系统，并向公众开放，方便公众使用和监督。 -/
def norm_fc82d0858a7d_27 : Norm := ⟨"城市管理和综合执法主管部门", "建立户外广告和招牌设置管理信息系统，将技术标准、行业规范、户外广告设置规划、户外广告设置详细方案、户外广告设置许可或者备案、招牌设置备案等有关信息和办理程序纳入系统，并向公众开放，方便公众使用和监督", .require⟩
theorem cases_fc82d0858a7d_27 : Cases norm_fc82d0858a7d_27 .aligned .opposed := obligation _ _

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
-/
/- 原文节选　第八条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，强化理想信念，遵守法律法规、公序良俗及其他文明行为规范。 -/
def norm_268e43b731d9_8 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，强化理想信念，遵守法律法规、公序良俗及其他文明行为规范", .require⟩
theorem cases_268e43b731d9_8 : Cases norm_268e43b731d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　窗口服务行业和单位应当根据服务对象、服务范围等制定管理办法，规范文明服务行为，开展具有行业特色的文明行为促进活动，教育和督促工作人员做到文明用语、礼貌待人、规范服务。 -/
def norm_268e43b731d9_14 : Norm := ⟨"窗口服务行业和单位", "根据服务对象、服务范围等制定管理办法，规范文明服务行为，开展具有行业特色的文明行为促进活动，教育和督促工作人员做到文明用语、礼貌待人、规范服务", .require⟩
theorem cases_268e43b731d9_14 : Cases norm_268e43b731d9_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校和其他教育机构应当加强师德师风校风建设，强化感恩文化、劳动观念、法治意识教育，防治校园欺凌。 -/
def norm_268e43b731d9_28 : Norm := ⟨"学校和其他教育机构", "加强师德师风校风建设，强化感恩文化、劳动观念、法治意识教育，防治校园欺凌", .require⟩
theorem cases_268e43b731d9_28 : Cases norm_268e43b731d9_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　行政执法部门应当规范执法行为，推进文明执法，提高执法效能。 -/
def norm_268e43b731d9_30 : Norm := ⟨"行政执法部门", "规范执法行为，推进文明执法，提高执法效能", .require⟩
theorem cases_268e43b731d9_30 : Cases norm_268e43b731d9_30 .aligned .opposed := obligation _ _

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
-/
/- 原文节选　第八条　市人民政府及其有关部门应当加强文明停车宣传教育，鼓励开展维护停车秩序等志愿活动。 -/
def norm_dea53478dd04_8 : Norm := ⟨"市人民政府及其有关部门", "加强文明停车宣传教育，鼓励开展维护停车秩序等志愿活动", .require⟩
theorem cases_dea53478dd04_8 : Cases norm_dea53478dd04_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府住房城乡建设主管部门应当会同自然资源和规划、公安机关交通管理、城市管理和综合执法、交通运输、文化广电旅游等部门，根据国土空间规划和城市综合交通体系规划，组织编制机动车公共停车场专项规划，报本级人民政府批准后公布实施。 -/
def norm_dea53478dd04_9 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同自然资源和规划、公安机关交通管理、城市管理和综合执法、交通运输、文化广电旅游等部门，根据国土空间规划和城市综合交通体系规划，组织编制机动车公共停车场专项规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_dea53478dd04_9 : Cases norm_dea53478dd04_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住房城乡建设主管部门应当根据机动车公共停车场专项规划，制定机动车公共停车场年度建设计划和实施方案。 -/
def norm_dea53478dd04_10 : Norm := ⟨"住房城乡建设主管部门", "根据机动车公共停车场专项规划，制定机动车公共停车场年度建设计划和实施方案", .require⟩
theorem cases_dea53478dd04_10 : Cases norm_dea53478dd04_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市管理和综合执法主管部门应当会同发展改革、公安机关交通管理、住房城乡建设、交通运输等部门，建设智慧化城市停车信息综合管理服务系统，收集并向社会公布机动车公共停车场分布位置、使用状况、收费标准、泊位数量和余量等信息，实时更新数据，提供智能化、便捷化停车信息服务。 -/
def norm_dea53478dd04_17 : Norm := ⟨"城市管理和综合执法主管部门", "会同发展改革、公安机关交通管理、住房城乡建设、交通运输等部门，建设智慧化城市停车信息综合管理服务系统，收集并向社会公布机动车公共停车场分布位置、使用状况、收费标准、泊位数量和余量等信息，实时更新数据，提供智能化、便捷化停车信息服务", .require⟩
theorem cases_dea53478dd04_17 : Cases norm_dea53478dd04_17 .aligned .opposed := obligation _ _

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
-/
/- 原文节选　第八条　物业管理行业协会应当接受登记管理机关和行业管理部门的指导和监督，依法加强行业自律管理，规范行业服务行为，促进行业持续健康发展。 -/
def norm_7e556fc8ed1b_8 : Norm := ⟨"物业管理行业协会", "接受登记管理机关和行业管理部门的指导和监督，依法加强行业自律管理，规范行业服务行为，促进行业持续健康发展", .require⟩
theorem cases_7e556fc8ed1b_8 : Cases norm_7e556fc8ed1b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　住宅物业的建设单位应当按照国家有关规定通过招投标方式选聘前期物业服务人。 -/
def norm_7e556fc8ed1b_23 : Norm := ⟨"住宅物业的建设单位", "按照国家有关规定通过招投标方式选聘前期物业服务人", .require⟩
theorem cases_7e556fc8ed1b_23 : Cases norm_7e556fc8ed1b_23 .aligned .opposed := obligation _ _

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
-/
/- 原文节选　第十四条　区县人民政府应当按照国家有关规定在集中式饮用水水源地设立界标、警示牌和宣传牌。 -/
def norm_82603b88909e_14 : Norm := ⟨"区县人民政府", "按照国家有关规定在集中式饮用水水源地设立界标、警示牌和宣传牌", .require⟩
theorem cases_82603b88909e_14 : Cases norm_82603b88909e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　区县人民政府应当在集中式饮用水水源地一级保护区的陆域边界设置隔离设施，实行封闭式管理。 -/
def norm_82603b88909e_15 : Norm := ⟨"区县人民政府", "在集中式饮用水水源地一级保护区的陆域边界设置隔离设施，实行封闭式管理", .require⟩
theorem cases_82603b88909e_15 : Cases norm_82603b88909e_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　负有巡查责任的单位应当采取定期巡查、突击巡查、专项巡查和重点巡查等方式，监视和掌握其所管辖的集中式饮用水水源地的土地、水源、水域、林草以及保护与治理工程设施的变化，及时发现、制止危及集中式饮用水水源地安全的情形，并向所在地乡镇人民政府、区县人民政府有关部门以及行业主管部门通报情况。 -/
def norm_82603b88909e_24 : Norm := ⟨"负有巡查责任的单位", "采取定期巡查、突击巡查、专项巡查和重点巡查等方式，监视和掌握其所管辖的集中式饮用水水源地的土地、水源、水域、林草以及保护与治理工程设施的变化，及时发现、制止危及集中式饮用水水源地安全的情形，并向所在地乡镇人民政府、区县人民政府有关部门以及行业主管部门通报情况", .require⟩
theorem cases_82603b88909e_24 : Cases norm_82603b88909e_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
