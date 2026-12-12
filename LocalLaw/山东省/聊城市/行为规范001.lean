import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
-/
/- 原文节选　第七条　市人民政府应当统筹危险废物贮存、利用、处置等设施建设需求，优化建设布局，保障建设用地，确保危险废物得到及时妥善处置。 -/
def norm_3bbf19720111_7 : Norm := ⟨"市人民政府", "统筹危险废物贮存、利用、处置等设施建设需求，优化建设布局，保障建设用地，确保危险废物得到及时妥善处置", .require⟩
theorem cases_3bbf19720111_7 : Cases norm_3bbf19720111_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　生态环境主管部门应当依托国家危险废物信息管理系统，实现危险废物产生、收集、贮存、运输、利用、处置的全过程跟踪和可追溯，提高智慧化监管水平。 -/
def norm_3bbf19720111_8 : Norm := ⟨"生态环境主管部门", "依托国家危险废物信息管理系统，实现危险废物产生、收集、贮存、运输、利用、处置的全过程跟踪和可追溯，提高智慧化监管水平", .require⟩
theorem cases_3bbf19720111_8 : Cases norm_3bbf19720111_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生态环境主管部门以及其他有关部门应当加强工作协作，建立健全线索通报、案件移送、信息发布和资源共享等工作协作机制。 -/
def norm_3bbf19720111_11 : Norm := ⟨"生态环境主管部门以及其他有关部门", "加强工作协作，建立健全线索通报、案件移送、信息发布和资源共享等工作协作机制", .require⟩
theorem cases_3bbf19720111_11 : Cases norm_3bbf19720111_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　危险废物产生单位应当按照国家有关规定制定危险废物管理计划，并通过国家危险废物信息管理系统报生态环境主管部门备案。 -/
def norm_3bbf19720111_15 : Norm := ⟨"危险废物产生单位", "按照国家有关规定制定危险废物管理计划，并通过国家危险废物信息管理系统报生态环境主管部门备案", .require⟩
theorem cases_3bbf19720111_15 : Cases norm_3bbf19720111_15 .aligned .opposed := obligation _ _

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
-/
/- 原文节选　第七条　公民应当自觉遵守市民文明公约、村规民约、社区居民文明公约以及行业行为规则等社会行为规范，遵循公序良俗，积极参与文明行为促进工作。 -/
def norm_fe26c23acc48_7 : Norm := ⟨"公民", "自觉遵守市民文明公约、村规民约、社区居民文明公约以及行业行为规则等社会行为规范，遵循公序良俗，积极参与文明行为促进工作", .require⟩
theorem cases_fe26c23acc48_7 : Cases norm_fe26c23acc48_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　物业服务企业应当履行好公用设施、公共绿化的维护义务，保障服务区域内设施设备完好。 -/
def norm_fe26c23acc48_38 : Norm := ⟨"物业服务企业", "履行好公用设施、公共绿化的维护义务，保障服务区域内设施设备完好", .require⟩
theorem cases_fe26c23acc48_38 : Cases norm_fe26c23acc48_38 .aligned .opposed := obligation _ _

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
-/
/- 原文节选　第十四条　学校应当每学年至少组织一次学生体质健康测试，每学期至少组织两次学生视力检测，建立学生健康档案，针对有视力不良、肥胖等健康问题的学生制定个性化提升方案。 -/
def norm_b5d95046d618_14 : Norm := ⟨"学校", "每学年至少组织一次学生体质健康测试，每学期至少组织两次学生视力检测，建立学生健康档案，针对有视力不良、肥胖等健康问题的学生制定个性化提升方案", .require⟩
theorem cases_b5d95046d618_14 : Cases norm_b5d95046d618_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当组织开展课外体育活动，将其纳入教学计划，列入作息时间安排，与体育课程内容相衔接。 -/
def norm_b5d95046d618_16 : Norm := ⟨"学校", "组织开展课外体育活动，将其纳入教学计划，列入作息时间安排，与体育课程内容相衔接", .require⟩
theorem cases_b5d95046d618_16 : Cases norm_b5d95046d618_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　有条件的学校应当将足球、篮球、排球列入体育课教学内容，增加学时比重。 -/
def norm_b5d95046d618_17 : Norm := ⟨"有条件的学校", "将足球、篮球、排球列入体育课教学内容，增加学时比重", .require⟩
theorem cases_b5d95046d618_17 : Cases norm_b5d95046d618_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当每学年至少举办一次全校性的综合体育运动会，根据实际情况设置田径、球类等基础项目，趣味体育项目以及学校特色体育项目。 -/
def norm_b5d95046d618_18 : Norm := ⟨"学校", "每学年至少举办一次全校性的综合体育运动会，根据实际情况设置田径、球类等基础项目，趣味体育项目以及学校特色体育项目", .require⟩
theorem cases_b5d95046d618_18 : Cases norm_b5d95046d618_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当按照国家和省有关规定，配足合格的体育教师。 -/
def norm_b5d95046d618_19 : Norm := ⟨"学校", "按照国家和省有关规定，配足合格的体育教师", .require⟩
theorem cases_b5d95046d618_19 : Cases norm_b5d95046d618_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　教育和体育部门应当支持足球、篮球、排球以及其他具备条件的竞技体育项目职业化发展，支持运动员、教练员职业化发展，支持体育俱乐部建立竞技体育后备人才梯队。 -/
def norm_b5d95046d618_22 : Norm := ⟨"教育和体育部门", "支持足球、篮球、排球以及其他具备条件的竞技体育项目职业化发展，支持运动员、教练员职业化发展，支持体育俱乐部建立竞技体育后备人才梯队", .require⟩
theorem cases_b5d95046d618_22 : Cases norm_b5d95046d618_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育和体育部门应当支持体育学校面向全市范围内选拔运动员和组建运动队，加强文化教育的支持和保障。 -/
def norm_b5d95046d618_23 : Norm := ⟨"教育和体育部门", "支持体育学校面向全市范围内选拔运动员和组建运动队，加强文化教育的支持和保障", .require⟩
theorem cases_b5d95046d618_23 : Cases norm_b5d95046d618_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　教育和体育部门应当积极培育体育产业新业态，促进体育与健康、文化、旅游、养老、科技、农业等产业融合发展。 -/
def norm_b5d95046d618_30 : Norm := ⟨"教育和体育部门", "积极培育体育产业新业态，促进体育与健康、文化、旅游、养老、科技、农业等产业融合发展", .require⟩
theorem cases_b5d95046d618_30 : Cases norm_b5d95046d618_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公共体育设施管理责任单位应当使用符合法律法规相关要求的设施，在醒目位置标明设施器材的安全警示标志，并定期检查、维护，保证设施的安全完好和正常使用。 -/
def norm_b5d95046d618_36 : Norm := ⟨"公共体育设施管理责任单位", "使用符合法律法规相关要求的设施，在醒目位置标明设施器材的安全警示标志，并定期检查、维护，保证设施的安全完好和正常使用", .require⟩
theorem cases_b5d95046d618_36 : Cases norm_b5d95046d618_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　教育和体育部门应当推动公共体育场馆数字化升级改造，建设市、县（市、区）全民健身信息服务平台，运用大数据、人工智能等新信息技术，促进体育场馆在场地预定、赛事信息、体质监测、健身指导等方面提供智慧化服务。 -/
def norm_b5d95046d618_38 : Norm := ⟨"教育和体育部门", "推动公共体育场馆数字化升级改造，建设市、县（市、区）全民健身信息服务平台，运用大数据、人工智能等新信息技术，促进体育场馆在场地预定、赛事信息、体质监测、健身指导等方面提供智慧化服务", .require⟩
theorem cases_b5d95046d618_38 : Cases norm_b5d95046d618_38 .aligned .opposed := obligation _ _

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
-/
/- 原文节选　第十五条　供热企业应当实行热源、管网、换热站经营管理一体化。 -/
def norm_4e48627bf47d_15 : Norm := ⟨"供热企业", "实行热源、管网、换热站经营管理一体化", .require⟩
theorem cases_4e48627bf47d_15 : Cases norm_4e48627bf47d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供热企业应当在其供热范围内发展用户，并为供热范围内的用户提供稳定热源。 -/
def norm_4e48627bf47d_17 : Norm := ⟨"供热企业", "在其供热范围内发展用户，并为供热范围内的用户提供稳定热源", .require⟩
theorem cases_4e48627bf47d_17 : Cases norm_4e48627bf47d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供热企业应当在采暖供热期开始前对供用热设施充水试压，并于试压七日前通知用户。 -/
def norm_4e48627bf47d_26 : Norm := ⟨"供热企业", "在采暖供热期开始前对供用热设施充水试压，并于试压七日前通知用户", .require⟩
theorem cases_4e48627bf47d_26 : Cases norm_4e48627bf47d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热主管部门应当建立供热数字化监管平台，对供热系统进行远程监控和数字监管。 -/
def norm_4e48627bf47d_33 : Norm := ⟨"供热主管部门", "建立供热数字化监管平台，对供热系统进行远程监控和数字监管", .require⟩
theorem cases_4e48627bf47d_33 : Cases norm_4e48627bf47d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热企业应当制定供热事故抢险抢修应急预案，并定期进行演练。 -/
def norm_4e48627bf47d_35 : Norm := ⟨"供热企业", "制定供热事故抢险抢修应急预案，并定期进行演练", .require⟩
theorem cases_4e48627bf47d_35 : Cases norm_4e48627bf47d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　供热企业应当实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事流程，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班。 -/
def norm_4e48627bf47d_38 : Norm := ⟨"供热企业", "实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事流程，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班", .require⟩
theorem cases_4e48627bf47d_38 : Cases norm_4e48627bf47d_38 .aligned .opposed := obligation _ _

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
-/
/- 原文节选　第三十二条　公安机关应当组织对流浪犬只进行捕捉，并送至犬只收容救助场所。 -/
def norm_9ff6b7dfdd39_32 : Norm := ⟨"公安机关", "组织对流浪犬只进行捕捉，并送至犬只收容救助场所", .require⟩
theorem cases_9ff6b7dfdd39_32 : Cases norm_9ff6b7dfdd39_32 .aligned .opposed := obligation _ _

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
-/
/- 原文节选　第十四条　行业主管部门应当及时掌握本行业发行预付卡经营者的经营动态，根据投诉举报、风险警示等情况，对经营者实施分类监管，确定重点监管领域、监管情形和监管对象，会同有关部门协同监管、联合执法，督促经营者规范经营。 -/
def norm_e7de2534f5a9_14 : Norm := ⟨"行业主管部门", "及时掌握本行业发行预付卡经营者的经营动态，根据投诉举报、风险警示等情况，对经营者实施分类监管，确定重点监管领域、监管情形和监管对象，会同有关部门协同监管、联合执法，督促经营者规范经营", .require⟩
theorem cases_e7de2534f5a9_14 : Cases norm_e7de2534f5a9_14 .aligned .opposed := obligation _ _

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
-/
/- 原文节选　第四十二条　市（县）人民政府应当在历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落的主要出入口设置标志牌。 -/
def norm_3fcc33cad437_42 : Norm := ⟨"市（县）人民政府", "在历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落的主要出入口设置标志牌", .require⟩
theorem cases_3fcc33cad437_42 : Cases norm_3fcc33cad437_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市（县）人民政府应当建立历史建筑、传统风貌建筑保护档案。 -/
def norm_3fcc33cad437_43 : Norm := ⟨"市（县）人民政府", "建立历史建筑、传统风貌建筑保护档案", .require⟩
theorem cases_3fcc33cad437_43 : Cases norm_3fcc33cad437_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市（县）人民政府住房城乡建设主管部门应当会同同级文物主管部门编制历史建筑、传统风貌建筑保护图则，用于指导历史建筑、传统风貌建筑保护工作。 -/
def norm_3fcc33cad437_44 : Norm := ⟨"市（县）人民政府住房城乡建设主管部门", "会同同级文物主管部门编制历史建筑、传统风貌建筑保护图则，用于指导历史建筑、传统风貌建筑保护工作", .require⟩
theorem cases_3fcc33cad437_44 : Cases norm_3fcc33cad437_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市（县）人民政府应当自历史建筑、传统风貌建筑确定公布之日起三个月内设置保护标牌。 -/
def norm_3fcc33cad437_52 : Norm := ⟨"市（县）人民政府", "自历史建筑、传统风貌建筑确定公布之日起三个月内设置保护标牌", .require⟩
theorem cases_3fcc33cad437_52 : Cases norm_3fcc33cad437_52 .aligned .opposed := obligation _ _

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
-/
/- 原文节选　第二十三条　网格化服务管理机构应当加强网格员队伍建设，建立健全网格员教育培训机制，提升网格员队伍职业素养和能力水平。 -/
def norm_2e5a840703cc_23 : Norm := ⟨"网格化服务管理机构", "加强网格员队伍建设，建立健全网格员教育培训机制，提升网格员队伍职业素养和能力水平", .require⟩
theorem cases_2e5a840703cc_23 : Cases norm_2e5a840703cc_23 .aligned .opposed := obligation _ _

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
-/
/- 原文节选　第九条　负有大气污染防治监督管理职责的部门应当明确受理环保举报、投诉的工作机构，向社会公布举报、投诉方式，对受理的举报、投诉事项及时依法处理。 -/
def norm_f51297b3b9c9_9 : Norm := ⟨"负有大气污染防治监督管理职责的部门", "明确受理环保举报、投诉的工作机构，向社会公布举报、投诉方式，对受理的举报、投诉事项及时依法处理", .require⟩
theorem cases_f51297b3b9c9_9 : Cases norm_f51297b3b9c9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府生态环境主管部门应当完善空气质量监测体系，建设、管理全覆盖的网格化环境空气质量监测站点，并接入生态环境大数据平台系统。 -/
def norm_f51297b3b9c9_12 : Norm := ⟨"市人民政府生态环境主管部门", "完善空气质量监测体系，建设、管理全覆盖的网格化环境空气质量监测站点，并接入生态环境大数据平台系统", .require⟩
theorem cases_f51297b3b9c9_12 : Cases norm_f51297b3b9c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府生态环境主管部门应当统筹协调本市行政区域内的大气污染防治工作，建立信息共享机制，制定环境污染联防联控工作办法。 -/
def norm_f51297b3b9c9_13 : Norm := ⟨"市人民政府生态环境主管部门", "统筹协调本市行政区域内的大气污染防治工作，建立信息共享机制，制定环境污染联防联控工作办法", .require⟩
theorem cases_f51297b3b9c9_13 : Cases norm_f51297b3b9c9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府生态环境主管部门应当按照国家生态环境主管部门制定并公布的排污许可分类管理名录，加强排污许可监督管理。 -/
def norm_f51297b3b9c9_15 : Norm := ⟨"市人民政府生态环境主管部门", "按照国家生态环境主管部门制定并公布的排污许可分类管理名录，加强排污许可监督管理", .require⟩
theorem cases_f51297b3b9c9_15 : Cases norm_f51297b3b9c9_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境主管部门应当会同工业和信息化主管部门、行业协会等采取有效措施，加强挥发性有机物污染防治监督管理。 -/
def norm_f51297b3b9c9_27 : Norm := ⟨"生态环境主管部门", "会同工业和信息化主管部门、行业协会等采取有效措施，加强挥发性有机物污染防治监督管理", .require⟩
theorem cases_f51297b3b9c9_27 : Cases norm_f51297b3b9c9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　生态环境主管部门应当会同交通运输主管部门、公安机关交通管理部门建立机动车排放违法行为联合处置机制，做到相互配合支持。 -/
def norm_f51297b3b9c9_35 : Norm := ⟨"生态环境主管部门", "会同交通运输主管部门、公安机关交通管理部门建立机动车排放违法行为联合处置机制，做到相互配合支持", .require⟩
theorem cases_f51297b3b9c9_35 : Cases norm_f51297b3b9c9_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　产生扬尘的单位应当根据扬尘防治要求和治理扬尘需要，明确扬尘防治措施，制定和实施扬尘防治方案。 -/
def norm_f51297b3b9c9_40 : Norm := ⟨"产生扬尘的单位", "根据扬尘防治要求和治理扬尘需要，明确扬尘防治措施，制定和实施扬尘防治方案", .require⟩
theorem cases_f51297b3b9c9_40 : Cases norm_f51297b3b9c9_40 .aligned .opposed := obligation _ _

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
-/
/- 原文节选　第八条　市人民政府文化和旅游主管部门应当会同有关部门根据国家和省相关规划，编制大运河文化遗产保护规划，报市人民政府批准后实施，并报省人民政府文化和旅游主管部门备案。 -/
def norm_3f97e241c666_8 : Norm := ⟨"市人民政府文化和旅游主管部门", "会同有关部门根据国家和省相关规划，编制大运河文化遗产保护规划，报市人民政府批准后实施，并报省人民政府文化和旅游主管部门备案", .require⟩
theorem cases_3f97e241c666_8 : Cases norm_3f97e241c666_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　文化和旅游主管部门应当会同有关部门加强大运河文化遗产监测工作，开展日常监测、定期监测和反应性监测，完善监测档案，有效监测大运河文化遗产保护情况。 -/
def norm_3f97e241c666_25 : Norm := ⟨"文化和旅游主管部门", "会同有关部门加强大运河文化遗产监测工作，开展日常监测、定期监测和反应性监测，完善监测档案，有效监测大运河文化遗产保护情况", .require⟩
theorem cases_3f97e241c666_25 : Cases norm_3f97e241c666_25 .aligned .opposed := obligation _ _

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
-/
/- 原文节选　第十四条　照护服务机构应当建立健全失能老年人收住制度，并及时向社会公开床位资源信息。 -/
def norm_ce119d5a9910_14 : Norm := ⟨"照护服务机构", "建立健全失能老年人收住制度，并及时向社会公开床位资源信息", .require⟩
theorem cases_ce119d5a9910_14 : Cases norm_ce119d5a9910_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　照护服务机构应当依据相关服务标准和服务规范，建立健全照护服务规章制度，配备与照护服务规模相适应的管理人员和专业技术人员，并按照不同护理需求等级配备不少于规定数量的照护服务人员。 -/
def norm_ce119d5a9910_15 : Norm := ⟨"照护服务机构", "依据相关服务标准和服务规范，建立健全照护服务规章制度，配备与照护服务规模相适应的管理人员和专业技术人员，并按照不同护理需求等级配备不少于规定数量的照护服务人员", .require⟩
theorem cases_ce119d5a9910_15 : Cases norm_ce119d5a9910_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　照护服务机构应当为失能老年人提供不低于相关服务标准和服务规范的照护服务，尊重其人格尊严，保护其个人隐私。 -/
def norm_ce119d5a9910_16 : Norm := ⟨"照护服务机构", "为失能老年人提供不低于相关服务标准和服务规范的照护服务，尊重其人格尊严，保护其个人隐私", .require⟩
theorem cases_ce119d5a9910_16 : Cases norm_ce119d5a9910_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　照护服务机构应当设置康复区或者配备康复设备，为失能老年人提供必要的专业化康复服务。 -/
def norm_ce119d5a9910_17 : Norm := ⟨"照护服务机构", "设置康复区或者配备康复设备，为失能老年人提供必要的专业化康复服务", .require⟩
theorem cases_ce119d5a9910_17 : Cases norm_ce119d5a9910_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　照护服务机构应当设立卫生室、医务室，或者与医疗卫生机构合作为失能老年人提供医疗服务。 -/
def norm_ce119d5a9910_18 : Norm := ⟨"照护服务机构", "设立卫生室、医务室，或者与医疗卫生机构合作为失能老年人提供医疗服务", .require⟩
theorem cases_ce119d5a9910_18 : Cases norm_ce119d5a9910_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　照护服务机构应当根据自身情况，改善照护服务人员工作条件，加强对照护服务人员的劳动保护和职业防护，并建立健全照护服务人员工资正常调整与激励机制，逐步提高照护服务人员的收入水平。 -/
def norm_ce119d5a9910_23 : Norm := ⟨"照护服务机构", "根据自身情况，改善照护服务人员工作条件，加强对照护服务人员的劳动保护和职业防护，并建立健全照护服务人员工资正常调整与激励机制，逐步提高照护服务人员的收入水平", .require⟩
theorem cases_ce119d5a9910_23 : Cases norm_ce119d5a9910_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　照护服务机构应当加强对照护服务人员的职业道德教育，支持其参加职业技能培训。 -/
def norm_ce119d5a9910_24 : Norm := ⟨"照护服务机构", "加强对照护服务人员的职业道德教育，支持其参加职业技能培训", .require⟩
theorem cases_ce119d5a9910_24 : Cases norm_ce119d5a9910_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府民政部门应当建立健全养老机构等级评定制度，每年对养老机构的设施设备、人员配备、管理水平、服务质量等进行综合评定，并对开展失能老年人照护服务的情况进行专项评定。 -/
def norm_ce119d5a9910_28 : Norm := ⟨"市人民政府民政部门", "建立健全养老机构等级评定制度，每年对养老机构的设施设备、人员配备、管理水平、服务质量等进行综合评定，并对开展失能老年人照护服务的情况进行专项评定", .require⟩
theorem cases_ce119d5a9910_28 : Cases norm_ce119d5a9910_28 .aligned .opposed := obligation _ _

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
-/
/- 原文节选　第六条　城市管理（综合行政执法）部门应当利用信息技术平台，对户外广告设施和招牌的设置、巡查维护、安全管理、违规现象治理等情况实行动态管理，向社会提供技术咨询和服务，并与有关部门以及乡镇人民政府、街道办事处实现信息共享。 -/
def norm_6686af0e959d_6 : Norm := ⟨"城市管理（综合行政执法）部门", "利用信息技术平台，对户外广告设施和招牌的设置、巡查维护、安全管理、违规现象治理等情况实行动态管理，向社会提供技术咨询和服务，并与有关部门以及乡镇人民政府、街道办事处实现信息共享", .require⟩
theorem cases_6686af0e959d_6 : Cases norm_6686af0e959d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政审批服务部门应当将申请办理户外广告设施设置许可证所需提交的材料和要求登载于行政审批服务部门网站，便于公众查询。 -/
def norm_6686af0e959d_18 : Norm := ⟨"行政审批服务部门", "将申请办理户外广告设施设置许可证所需提交的材料和要求登载于行政审批服务部门网站，便于公众查询", .require⟩
theorem cases_6686af0e959d_18 : Cases norm_6686af0e959d_18 .aligned .opposed := obligation _ _

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
-/
/- 原文节选　第七条　文物主管部门应当会同教育、退役军人事务等相关部门以及新闻媒体，开展文物保护法律、法规和文物保护知识的宣传、普及，提高全社会文物保护意识。 -/
def norm_306def16cd77_7 : Norm := ⟨"文物主管部门", "会同教育、退役军人事务等相关部门以及新闻媒体，开展文物保护法律、法规和文物保护知识的宣传、普及，提高全社会文物保护意识", .require⟩
theorem cases_306def16cd77_7 : Cases norm_306def16cd77_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　革命文物保护单位和革命文物收藏单位应当加强对革命文物的展示利用，充分展现革命文物蕴含的革命精神、思想内涵和时代价值，发挥革命文物弘扬革命文化、传承红色基因、激发爱国热情、振奋民族精神和促进经济社会高质量发展的作用。 -/
def norm_306def16cd77_34 : Norm := ⟨"革命文物保护单位和革命文物收藏单位", "加强对革命文物的展示利用，充分展现革命文物蕴含的革命精神、思想内涵和时代价值，发挥革命文物弘扬革命文化、传承红色基因、激发爱国热情、振奋民族精神和促进经济社会高质量发展的作用", .require⟩
theorem cases_306def16cd77_34 : Cases norm_306def16cd77_34 .aligned .opposed := obligation _ _

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
-/
/- 原文节选　第八条　各级人民政府应当将水生态环境保护财政经费纳入预算，引导金融机构加大对水生态环境保护项目的支持力度，鼓励社会资本进入水生态环境保护领域，建立水生态环境保护资金投入和保障机制。 -/
def norm_c05b328b2e02_8 : Norm := ⟨"各级人民政府", "将水生态环境保护财政经费纳入预算，引导金融机构加大对水生态环境保护项目的支持力度，鼓励社会资本进入水生态环境保护领域，建立水生态环境保护资金投入和保障机制", .require⟩
theorem cases_c05b328b2e02_8 : Cases norm_c05b328b2e02_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织有关部门建立跨部门的水生态环境监测数据网络，纳入智慧聊城建设平台，实现信息共享。 -/
def norm_c05b328b2e02_11 : Norm := ⟨"市人民政府", "组织有关部门建立跨部门的水生态环境监测数据网络，纳入智慧聊城建设平台，实现信息共享", .require⟩
theorem cases_c05b328b2e02_11 : Cases norm_c05b328b2e02_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当会同相邻市探索建立流域污染联防联控机制和跨界河流统一预警机制，实现上下游联动协作，共同做好流域和跨界河流污染防治工作。 -/
def norm_c05b328b2e02_14 : Norm := ⟨"市人民政府", "会同相邻市探索建立流域污染联防联控机制和跨界河流统一预警机制，实现上下游联动协作，共同做好流域和跨界河流污染防治工作", .require⟩
theorem cases_c05b328b2e02_14 : Cases norm_c05b328b2e02_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　排放工业废水的企业应当采取有效措施，收集产生的全部废水，经处理达标后排放。 -/
def norm_c05b328b2e02_19 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集产生的全部废水，经处理达标后排放", .require⟩
theorem cases_c05b328b2e02_19 : Cases norm_c05b328b2e02_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城镇污水集中处理设施的运营单位应当保障设施的正常运行，保证出水水质达到相关排放标准。 -/
def norm_c05b328b2e02_22 : Norm := ⟨"城镇污水集中处理设施的运营单位", "保障设施的正常运行，保证出水水质达到相关排放标准", .require⟩
theorem cases_c05b328b2e02_22 : Cases norm_c05b328b2e02_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城镇污水集中处理设施运营单位和污泥无害化处理处置单位应当无害化安全处理处置污泥，保证处理处置后的污泥无害化符合国家有关标准，对产生的污泥以及处理处置后的污泥流向、用途、用量等进行跟踪、记录，并向生态环境主管部门和市、县（市、区）人民政府城市管理（综合行政执法）部门报告。 -/
def norm_c05b328b2e02_25 : Norm := ⟨"城镇污水集中处理设施运营单位和污泥无害化处理处置单位", "无害化安全处理处置污泥，保证处理处置后的污泥无害化符合国家有关标准，对产生的污泥以及处理处置后的污泥流向、用途、用量等进行跟踪、记录，并向生态环境主管部门和市、县（市、区）人民政府城市管理（综合行政执法）部门报告", .require⟩
theorem cases_c05b328b2e02_25 : Cases norm_c05b328b2e02_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　供水单位应当按照法律、法规规定的频次和项目对水源水、出厂水、管网水进行检测，建立检测档案。 -/
def norm_c05b328b2e02_38 : Norm := ⟨"供水单位", "按照法律、法规规定的频次和项目对水源水、出厂水、管网水进行检测，建立检测档案", .require⟩
theorem cases_c05b328b2e02_38 : Cases norm_c05b328b2e02_38 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当对本行政区域内黑臭水体组织调查和治理，公布黑臭水体清单，制定治理计划，限期消除。 -/
def norm_c05b328b2e02_52 : Norm := ⟨"各级人民政府", "对本行政区域内黑臭水体组织调查和治理，公布黑臭水体清单，制定治理计划，限期消除", .require⟩
theorem cases_c05b328b2e02_52 : Cases norm_c05b328b2e02_52 .aligned .opposed := obligation _ _

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
-/
/- 原文节选　第六条　本市各级人民政府应当加强消防宣传教育工作，提高全民消防安全意识。 -/
def norm_3c46f8904565_6 : Norm := ⟨"本市各级人民政府", "加强消防宣传教育工作，提高全民消防安全意识", .require⟩
theorem cases_3c46f8904565_6 : Cases norm_3c46f8904565_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　本市各级人民政府应当采取措施推进智慧消防建设，鼓励、支持运用物联网、大数据、云计算等现代信息技术，提升火灾预防、火灾扑救和应急救援水平。 -/
def norm_3c46f8904565_7 : Norm := ⟨"本市各级人民政府", "采取措施推进智慧消防建设，鼓励、支持运用物联网、大数据、云计算等现代信息技术，提升火灾预防、火灾扑救和应急救援水平", .require⟩
theorem cases_3c46f8904565_7 : Cases norm_3c46f8904565_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　消防救援部门应当将属地乡镇专职消防队、企业事业单位专职消防队纳入消防救援指挥体系，根据火灾扑救工作需要统一调度指挥。 -/
def norm_3c46f8904565_33 : Norm := ⟨"消防救援部门", "将属地乡镇专职消防队、企业事业单位专职消防队纳入消防救援指挥体系，根据火灾扑救工作需要统一调度指挥", .require⟩
theorem cases_3c46f8904565_33 : Cases norm_3c46f8904565_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　消防救援部门应当按照国家和省有关规定明确消防监督检查的范围，依法对监督检查对象遵守消防法律、法规的情况进行监督检查。 -/
def norm_3c46f8904565_38 : Norm := ⟨"消防救援部门", "按照国家和省有关规定明确消防监督检查的范围，依法对监督检查对象遵守消防法律、法规的情况进行监督检查", .require⟩
theorem cases_3c46f8904565_38 : Cases norm_3c46f8904565_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　消防救援部门应当会同发展和改革部门建立消防安全信用制度，依法实施守信激励和失信惩戒。 -/
def norm_3c46f8904565_43 : Norm := ⟨"消防救援部门", "会同发展和改革部门建立消防安全信用制度，依法实施守信激励和失信惩戒", .require⟩
theorem cases_3c46f8904565_43 : Cases norm_3c46f8904565_43 .aligned .opposed := obligation _ _

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
-/
/- 原文节选　第六条　物业服务行业协会应当加强行业自律管理，制定行业规范，规范从业行为，促进物业服务行业科学、规范、和谐发展。 -/
def norm_1d5ed61d42c6_6 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，制定行业规范，规范从业行为，促进物业服务行业科学、规范、和谐发展", .require⟩
theorem cases_1d5ed61d42c6_6 : Cases norm_1d5ed61d42c6_6 .aligned .opposed := obligation _ _

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
-/
/- 原文节选　第二十四条　道路管理部门应当根据道路实际通行条件，按照国家标准设置交通标志、交通标线、隔离设施、安全岛等交通安全设施，并合理渠化路口。 -/
def norm_c558358b5288_24 : Norm := ⟨"道路管理部门", "根据道路实际通行条件，按照国家标准设置交通标志、交通标线、隔离设施、安全岛等交通安全设施，并合理渠化路口", .require⟩
theorem cases_c558358b5288_24 : Cases norm_c558358b5288_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供电企业应当为交通信号灯、交通监控和公共交通所需的供电设施提供电源保障。 -/
def norm_c558358b5288_25 : Norm := ⟨"供电企业", "为交通信号灯、交通监控和公共交通所需的供电设施提供电源保障", .require⟩
theorem cases_c558358b5288_25 : Cases norm_c558358b5288_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　公安机关交通管理部门与银行保险监管部门应当加强协调配合，建立交通事故快处快赔工作机制，便于当事人处理交通事故，利于交通安全畅通。 -/
def norm_c558358b5288_48 : Norm := ⟨"公安机关交通管理部门与银行保险监管部门", "加强协调配合，建立交通事故快处快赔工作机制，便于当事人处理交通事故，利于交通安全畅通", .require⟩
theorem cases_c558358b5288_48 : Cases norm_c558358b5288_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　公安机关交通管理部门应当与交通运输、应急管理、消防救援、城市管理（综合行政执法）、人力资源和社会保障等部门建立道路交通安全管理信息共享机制。 -/
def norm_c558358b5288_57 : Norm := ⟨"公安机关交通管理部门", "与交通运输、应急管理、消防救援、城市管理（综合行政执法）、人力资源和社会保障等部门建立道路交通安全管理信息共享机制", .require⟩
theorem cases_c558358b5288_57 : Cases norm_c558358b5288_57 .aligned .opposed := obligation _ _

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
-/
/- 原文节选　第十二条　市人民政府水行政主管部门应当根据大型引黄灌区发展需要，组织编制沉沙池综合利用规划，合理施划清淤弃土范围，科学利用沉沙池土地资源，发挥好输水沉沙、堆放清淤弃土等功能，保障灌区正常运行。 -/
def norm_6f6df8c23dc0_12 : Norm := ⟨"市人民政府水行政主管部门", "根据大型引黄灌区发展需要，组织编制沉沙池综合利用规划，合理施划清淤弃土范围，科学利用沉沙池土地资源，发挥好输水沉沙、堆放清淤弃土等功能，保障灌区正常运行", .require⟩
theorem cases_6f6df8c23dc0_12 : Cases norm_6f6df8c23dc0_12 .aligned .opposed := obligation _ _

end LocalLaw.Duty
