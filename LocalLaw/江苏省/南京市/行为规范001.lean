import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
-/
/- 原文节选　第七条　财经委员会应当于市人民代表大会会议举行前召开全体委员会议，审议计划草案和预算草案。 -/
def norm_553514854e2c_7 : Norm := ⟨"财经委员会", "于市人民代表大会会议举行前召开全体委员会议，审议计划草案和预算草案", .require⟩
theorem cases_553514854e2c_7 : Cases norm_553514854e2c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当在常务委员会举行会议的十五日前，将计划或者预算调整方案报送常务委员会。 -/
def norm_553514854e2c_19 : Norm := ⟨"市人民政府", "在常务委员会举行会议的十五日前，将计划或者预算调整方案报送常务委员会", .require⟩
theorem cases_553514854e2c_19 : Cases norm_553514854e2c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　财经委员会应当在常务委员会会议举行前，对市人民政府的计划或者预算调整方案进行审查。 -/
def norm_553514854e2c_20 : Norm := ⟨"财经委员会", "在常务委员会会议举行前，对市人民政府的计划或者预算调整方案进行审查", .require⟩
theorem cases_553514854e2c_20 : Cases norm_553514854e2c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　财经委员会应当在常务委员会会议举行前，对市人民政府的决算草案和审计工作报告进行审查。 -/
def norm_553514854e2c_26 : Norm := ⟨"财经委员会", "在常务委员会会议举行前，对市人民政府的决算草案和审计工作报告进行审查", .require⟩
theorem cases_553514854e2c_26 : Cases norm_553514854e2c_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当将下一级人民政府经本级人民代表大会批准的报送备案的计划和预算汇总后，报常务委员会备案。 -/
def norm_553514854e2c_30 : Norm := ⟨"市人民政府", "将下一级人民政府经本级人民代表大会批准的报送备案的计划和预算汇总后，报常务委员会备案", .require⟩
theorem cases_553514854e2c_30 : Cases norm_553514854e2c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当在每年年中和年终向常务委员会报告计划和预算执行情况。 -/
def norm_553514854e2c_31 : Norm := ⟨"市人民政府", "在每年年中和年终向常务委员会报告计划和预算执行情况", .require⟩
theorem cases_553514854e2c_31 : Cases norm_553514854e2c_31 .aligned .opposed := obligation _ _

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
-/
/- 原文节选　第二十二条　代表应当勤勉尽责，按时出席市人民代表大会会议，遵守会议纪律，认真审议各项议案和报告，参加选举和表决。 -/
def norm_7790d977aa8b_22 : Norm := ⟨"代表", "勤勉尽责，按时出席市人民代表大会会议，遵守会议纪律，认真审议各项议案和报告，参加选举和表决", .require⟩
theorem cases_7790d977aa8b_22 : Cases norm_7790d977aa8b_22 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　调查委员会应当向市人民代表大会会议提出调查报告。 -/
def norm_7790d977aa8b_60 : Norm := ⟨"调查委员会", "向市人民代表大会会议提出调查报告", .require⟩
theorem cases_7790d977aa8b_60 : Cases norm_7790d977aa8b_60 .aligned .opposed := obligation _ _

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
-/
/- 原文节选　第七条　国有及国有控股企业应当依照法律、法规和企业章程的规定，建立权责明确、有效制衡的法人治理机制。 -/
def norm_7eb19cb50f17_7 : Norm := ⟨"国有及国有控股企业", "依照法律、法规和企业章程的规定，建立权责明确、有效制衡的法人治理机制", .require⟩
theorem cases_7eb19cb50f17_7 : Cases norm_7eb19cb50f17_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国有及国有控股企业应当建立战略规划、人力资源、财务审计、投资管理、资产管理等管控制度，建立企业经营投资责任管理体系和全面风险管理体系。 -/
def norm_7eb19cb50f17_8 : Norm := ⟨"国有及国有控股企业", "建立战略规划、人力资源、财务审计、投资管理、资产管理等管控制度，建立企业经营投资责任管理体系和全面风险管理体系", .require⟩
theorem cases_7eb19cb50f17_8 : Cases norm_7eb19cb50f17_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　国有及国有控股企业应当建立企业法律顾问制度，明确承担法律事务的内设机构和岗位。 -/
def norm_7eb19cb50f17_9 : Norm := ⟨"国有及国有控股企业", "建立企业法律顾问制度，明确承担法律事务的内设机构和岗位", .require⟩
theorem cases_7eb19cb50f17_9 : Cases norm_7eb19cb50f17_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　国资监管机构应当建立健全企业国有资产经营投资失误和损失责任追究制度。 -/
def norm_7eb19cb50f17_22 : Norm := ⟨"国资监管机构", "建立健全企业国有资产经营投资失误和损失责任追究制度", .require⟩
theorem cases_7eb19cb50f17_22 : Cases norm_7eb19cb50f17_22 .aligned .opposed := obligation _ _

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
-/
/- 原文节选　第五条　本市各级人民政府应当提倡和支持志愿服务活动，将志愿服务纳入社会发展规划，为志愿服务活动提供必要的保障。 -/
def norm_da3237635d9a_5 : Norm := ⟨"本市各级人民政府", "提倡和支持志愿服务活动，将志愿服务纳入社会发展规划，为志愿服务活动提供必要的保障", .require⟩
theorem cases_da3237635d9a_5 : Cases norm_da3237635d9a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　志愿者组织应当建立志愿者注册制度，鼓励志愿者注册。 -/
def norm_da3237635d9a_14 : Norm := ⟨"志愿者组织", "建立志愿者注册制度，鼓励志愿者注册", .require⟩
theorem cases_da3237635d9a_14 : Cases norm_da3237635d9a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　本市各级人民政府应当为志愿服务活动提供必要经费支持。 -/
def norm_da3237635d9a_23 : Norm := ⟨"本市各级人民政府", "为志愿服务活动提供必要经费支持", .require⟩
theorem cases_da3237635d9a_23 : Cases norm_da3237635d9a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　本市各级人民政府应当对表现突出的志愿者、志愿者组织及支持、帮助志愿服务有突出贡献的单位和个人予以表彰和奖励。 -/
def norm_da3237635d9a_27 : Norm := ⟨"本市各级人民政府", "对表现突出的志愿者、志愿者组织及支持、帮助志愿服务有突出贡献的单位和个人予以表彰和奖励", .require⟩
theorem cases_da3237635d9a_27 : Cases norm_da3237635d9a_27 .aligned .opposed := obligation _ _

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
-/
/- 原文节选　第十一条　市级相关部门应当加强与荣誉市民的沟通和联系，通报本市经济社会发展情况，听取荣誉市民的意见和建议。 -/
def norm_09e123a1c40b_11 : Norm := ⟨"市级相关部门", "加强与荣誉市民的沟通和联系，通报本市经济社会发展情况，听取荣誉市民的意见和建议", .require⟩
theorem cases_09e123a1c40b_11 : Cases norm_09e123a1c40b_11 .aligned .opposed := obligation _ _

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
-/
/- 原文节选　第十条　行政执法部门应当制定文明执法规范，加强执法人员的培训和管理，提升执法人员文明执法能力和水平。 -/
def norm_df0d94c62513_10 : Norm := ⟨"行政执法部门", "制定文明执法规范，加强执法人员的培训和管理，提升执法人员文明执法能力和水平", .require⟩
theorem cases_df0d94c62513_10 : Cases norm_df0d94c62513_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　政务服务管理单位应当制定文明服务规范，公开服务承诺，公示办事流程和指南，建立政务服务评价制度和投诉处理机制。 -/
def norm_df0d94c62513_11 : Norm := ⟨"政务服务管理单位", "制定文明服务规范，公开服务承诺，公示办事流程和指南，建立政务服务评价制度和投诉处理机制", .require⟩
theorem cases_df0d94c62513_11 : Cases norm_df0d94c62513_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　司法和行政执法人员应当树立理性、平和、规范的理念，做到着装规范、仪容整洁、语言文明。 -/
def norm_df0d94c62513_12 : Norm := ⟨"司法和行政执法人员", "树立理性、平和、规范的理念，做到着装规范、仪容整洁、语言文明", .require⟩
theorem cases_df0d94c62513_12 : Cases norm_df0d94c62513_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　精神文明建设指导委员会工作机构应当根据重点治理清单，制定重点治理年度工作方案，确定实施重点治理的时段和区域，明确有关行政主管部门的工作任务、期限和工作目标等，并确定专人指导、督促年度工作方案的落实。 -/
def norm_df0d94c62513_27 : Norm := ⟨"精神文明建设指导委员会工作机构", "根据重点治理清单，制定重点治理年度工作方案，确定实施重点治理的时段和区域，明确有关行政主管部门的工作任务、期限和工作目标等，并确定专人指导、督促年度工作方案的落实", .require⟩
theorem cases_df0d94c62513_27 : Cases norm_df0d94c62513_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　精神文明建设指导委员会应当定期组织开展文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等群众性精神文明创建活动。 -/
def norm_df0d94c62513_30 : Norm := ⟨"精神文明建设指导委员会", "定期组织开展文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等群众性精神文明创建活动", .require⟩
theorem cases_df0d94c62513_30 : Cases norm_df0d94c62513_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　精神文明建设指导委员会工作机构和有关部门应当定期组织开展“道德模范”“优秀志愿者”等文明行为先进人物推选活动，举办各类对文明行为促进有示范作用的典型发布会和人物故事分享会等宣传活动。 -/
def norm_df0d94c62513_31 : Norm := ⟨"精神文明建设指导委员会工作机构和有关部门", "定期组织开展“道德模范”“优秀志愿者”等文明行为先进人物推选活动，举办各类对文明行为促进有示范作用的典型发布会和人物故事分享会等宣传活动", .require⟩
theorem cases_df0d94c62513_31 : Cases norm_df0d94c62513_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　精神文明建设指导委员会工作机构应当建立健全文明行为先进人物的礼遇和困难帮扶制度，发挥关爱好人基金、见义勇为基金等功能作用，通过节日慰问、重大疾病补助等方式给予关爱。 -/
def norm_df0d94c62513_32 : Norm := ⟨"精神文明建设指导委员会工作机构", "建立健全文明行为先进人物的礼遇和困难帮扶制度，发挥关爱好人基金、见义勇为基金等功能作用，通过节日慰问、重大疾病补助等方式给予关爱", .require⟩
theorem cases_df0d94c62513_32 : Cases norm_df0d94c62513_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　公共场所经营管理单位应当按照有关规定配备爱心座椅、轮椅、母婴室、自动体外除颤仪等便民设施，保持环境整洁卫生，维护良好秩序，引导、规范文明行为。 -/
def norm_df0d94c62513_42 : Norm := ⟨"公共场所经营管理单位", "按照有关规定配备爱心座椅、轮椅、母婴室、自动体外除颤仪等便民设施，保持环境整洁卫生，维护良好秩序，引导、规范文明行为", .require⟩
theorem cases_df0d94c62513_42 : Cases norm_df0d94c62513_42 .aligned .opposed := obligation _ _

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
-/
/- 原文节选　第十七条　人民调解委员会应当依法开展调解工作。 -/
def norm_5567adcc145b_17 : Norm := ⟨"人民调解委员会", "依法开展调解工作", .require⟩
theorem cases_5567adcc145b_17 : Cases norm_5567adcc145b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建立平安指数公开发布制度，对其中治安风险隐患和重大刑事犯罪进行预警提示，引导基层组织和社会公众开展治安防范工作。 -/
def norm_5567adcc145b_26 : Norm := ⟨"市人民政府", "建立平安指数公开发布制度，对其中治安风险隐患和重大刑事犯罪进行预警提示，引导基层组织和社会公众开展治安防范工作", .require⟩
theorem cases_5567adcc145b_26 : Cases norm_5567adcc145b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关应当加强公安检查站、警务查报站、警务工作站建设，实行重点场所和公共复杂场所屯警街面、动中备勤、武装执勤，落实重点场所安全防范措施和民航、铁路、轨道交通等安全检查制度，构建紧密衔接的地下、地面、空中立体防控体系。 -/
def norm_5567adcc145b_28 : Norm := ⟨"公安机关", "加强公安检查站、警务查报站、警务工作站建设，实行重点场所和公共复杂场所屯警街面、动中备勤、武装执勤，落实重点场所安全防范措施和民航、铁路、轨道交通等安全检查制度，构建紧密衔接的地下、地面、空中立体防控体系", .require⟩
theorem cases_5567adcc145b_28 : Cases norm_5567adcc145b_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市应急管理行政主管部门应当组织编制救灾物资储备规划、品种目录和标准，会同相关行政主管部门确定年度购置计划，并按照法律、行政法规、国家和省有关规定下达动用指令。 -/
def norm_5567adcc145b_41 : Norm := ⟨"市应急管理行政主管部门", "组织编制救灾物资储备规划、品种目录和标准，会同相关行政主管部门确定年度购置计划，并按照法律、行政法规、国家和省有关规定下达动用指令", .require⟩
theorem cases_5567adcc145b_41 : Cases norm_5567adcc145b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　任何组织和个人不得编造、传播有关突发事件或者应急处置工作的虚假信息。 -/
def norm_5567adcc145b_43 : Norm := ⟨"任何组织和个人", "编造、传播有关突发事件或者应急处置工作的虚假信息", .forbid⟩
theorem cases_5567adcc145b_43 : Cases norm_5567adcc145b_43 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　村（居）民委员会应当实行村（居）务公开和民主管理，通过引导村（居）民开展民主协商、共同参与社区公共事务，促进村（居）民自治。 -/
def norm_5567adcc145b_47 : Norm := ⟨"村（居）民委员会", "实行村（居）务公开和民主管理，通过引导村（居）民开展民主协商、共同参与社区公共事务，促进村（居）民自治", .require⟩
theorem cases_5567adcc145b_47 : Cases norm_5567adcc145b_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　人民团体应当发挥联系人民群众的桥梁纽带作用，助推社会治理工作。 -/
def norm_5567adcc145b_55 : Norm := ⟨"人民团体", "发挥联系人民群众的桥梁纽带作用，助推社会治理工作", .require⟩
theorem cases_5567adcc145b_55 : Cases norm_5567adcc145b_55 .aligned .opposed := obligation _ _

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
-/
/- 原文节选　第十一条　各级人民政府应当重视和支持科协的工作，并为其工作提供必要的条件，推动科协事业的发展。 -/
def norm_eadd4a8c392f_11 : Norm := ⟨"各级人民政府", "重视和支持科协的工作，并为其工作提供必要的条件，推动科协事业的发展", .require⟩
theorem cases_eadd4a8c392f_11 : Cases norm_eadd4a8c392f_11 .aligned .opposed := obligation _ _

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
-/
/- 原文节选　第五条　任何单位和个人不得以科普为名从事危害国家安全、损害社会公共利益或者他人合法权益的活动。 -/
def norm_f49981c16bb1_5 : Norm := ⟨"任何单位和个人", "以科普为名从事危害国家安全、损害社会公共利益或者他人合法权益的活动", .forbid⟩
theorem cases_f49981c16bb1_5 : Cases norm_f49981c16bb1_5 .opposed .aligned := prohibition _ _

/- 原文节选　第十条　教育行政主管部门应当加强未成年人科普工作，制定中小学校科普教育工作规划，建立科技辅导员队伍，组织科普活动，推进科技知识的普及教育。 -/
def norm_f49981c16bb1_10 : Norm := ⟨"教育行政主管部门", "加强未成年人科普工作，制定中小学校科普教育工作规划，建立科技辅导员队伍，组织科普活动，推进科技知识的普及教育", .require⟩
theorem cases_f49981c16bb1_10 : Cases norm_f49981c16bb1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　劳动保障及相关行政主管部门应当加强劳动者科技教育培训的协调和管理，结合在职培训、再就业培训、创业培训，开展科普教育，普及职业病防治、安全生产等知识。 -/
def norm_f49981c16bb1_11 : Norm := ⟨"劳动保障及相关行政主管部门", "加强劳动者科技教育培训的协调和管理，结合在职培训、再就业培训、创业培训，开展科普教育，普及职业病防治、安全生产等知识", .require⟩
theorem cases_f49981c16bb1_11 : Cases norm_f49981c16bb1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　农林行政主管部门应当加强农业科技培训，扶持、建立农业科技试验、示范基地，促进农业先进实用技术的推广、应用和普及，提高农业科技创新和科技成果转化能力。 -/
def norm_f49981c16bb1_12 : Norm := ⟨"农林行政主管部门", "加强农业科技培训，扶持、建立农业科技试验、示范基地，促进农业先进实用技术的推广、应用和普及，提高农业科技创新和科技成果转化能力", .require⟩
theorem cases_f49981c16bb1_12 : Cases norm_f49981c16bb1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公务员主管部门应当将科普教育纳入公务员培训教育规划，开设现代科技知识课程，举办科普讲座，提高公务员科学素质和公共服务能力。 -/
def norm_f49981c16bb1_13 : Norm := ⟨"公务员主管部门", "将科普教育纳入公务员培训教育规划，开设现代科技知识课程，举办科普讲座，提高公务员科学素质和公共服务能力", .require⟩
theorem cases_f49981c16bb1_13 : Cases norm_f49981c16bb1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　中小学校应当把科普教育作为素质教育重要内容，组织学生开展科技制作、科技发明、科技竞赛、科技考察、科普夏（冬）令营和参观科技馆、博物馆、科技活动中心等活动，普及保护环境、节约资源、生理心理健康、安全避险等知识，培养学生学科学、爱科学、用科学的兴趣和精神。 -/
def norm_f49981c16bb1_18 : Norm := ⟨"中小学校", "把科普教育作为素质教育重要内容，组织学生开展科技制作、科技发明、科技竞赛、科技考察、科普夏（冬）令营和参观科技馆、博物馆、科技活动中心等活动，普及保护环境、节约资源、生理心理健康、安全避险等知识，培养学生学科学、爱科学、用科学的兴趣和精神", .require⟩
theorem cases_f49981c16bb1_18 : Cases norm_f49981c16bb1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　企业应当根据行业特点，在组织职工开展技能培训、技术竞赛和技术革新中，普及科技知识，提高创新能力，推动企业技术进步。 -/
def norm_f49981c16bb1_20 : Norm := ⟨"企业", "根据行业特点，在组织职工开展技能培训、技术竞赛和技术革新中，普及科技知识，提高创新能力，推动企业技术进步", .require⟩
theorem cases_f49981c16bb1_20 : Cases norm_f49981c16bb1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农村基层组织应当根据所在地经济和社会发展需要，向农村居民宣传、示范科学的生产方式，倡导文明、健康的生活方式。 -/
def norm_f49981c16bb1_22 : Norm := ⟨"农村基层组织", "根据所在地经济和社会发展需要，向农村居民宣传、示范科学的生产方式，倡导文明、健康的生活方式", .require⟩
theorem cases_f49981c16bb1_22 : Cases norm_f49981c16bb1_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　科普设施管理者应当通过展览、实验、影视播放、培训、讲座等形式开展科普活动，及时更新科普内容，定期检查科普设施，保持设施的完好、整洁。 -/
def norm_f49981c16bb1_30 : Norm := ⟨"科普设施管理者", "通过展览、实验、影视播放、培训、讲座等形式开展科普活动，及时更新科普内容，定期检查科普设施，保持设施的完好、整洁", .require⟩
theorem cases_f49981c16bb1_30 : Cases norm_f49981c16bb1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　科普场馆的管理者应当将服务项目、开放时间、免费或者优惠开放的规定，通过媒体或者在场馆显著位置公告。 -/
def norm_f49981c16bb1_31 : Norm := ⟨"科普场馆的管理者", "将服务项目、开放时间、免费或者优惠开放的规定，通过媒体或者在场馆显著位置公告", .require⟩
theorem cases_f49981c16bb1_31 : Cases norm_f49981c16bb1_31 .aligned .opposed := obligation _ _

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
-/
/- 原文节选　第十一条　市人民政府应当加强与国内、国际其他城市的协同合作，联合开展跨区域重点历史文化遗产保护利用。 -/
def norm_9c6f3c48c5e0_11 : Norm := ⟨"市人民政府", "加强与国内、国际其他城市的协同合作，联合开展跨区域重点历史文化遗产保护利用", .require⟩
theorem cases_9c6f3c48c5e0_11 : Cases norm_9c6f3c48c5e0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织规划和自然资源、文化和旅游（文物）、城乡建设、农业农村、工业和信息化、水务、民政、绿化园林、交通运输等主管部门开展历史文化资源调查，确定推荐的保护名录。 -/
def norm_9c6f3c48c5e0_15 : Norm := ⟨"市人民政府", "组织规划和自然资源、文化和旅游（文物）、城乡建设、农业农村、工业和信息化、水务、民政、绿化园林、交通运输等主管部门开展历史文化资源调查，确定推荐的保护名录", .require⟩
theorem cases_9c6f3c48c5e0_15 : Cases norm_9c6f3c48c5e0_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　住房保障和房产主管部门应当定期组织检查历史建筑的使用和保护状况，对存在安全隐患的历史建筑，书面通知保护责任人履行维护和修缮的义务。 -/
def norm_9c6f3c48c5e0_31 : Norm := ⟨"住房保障和房产主管部门", "定期组织检查历史建筑的使用和保护状况，对存在安全隐患的历史建筑，书面通知保护责任人履行维护和修缮的义务", .require⟩
theorem cases_9c6f3c48c5e0_31 : Cases norm_9c6f3c48c5e0_31 .aligned .opposed := obligation _ _

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
-/
/- 原文节选　第五条　市人民政府应当加强对城墙保护工作的领导，将城墙保护工作纳入国民经济和社会发展规划。 -/
def norm_36ace71d0dac_5 : Norm := ⟨"市人民政府", "加强对城墙保护工作的领导，将城墙保护工作纳入国民经济和社会发展规划", .require⟩
theorem cases_36ace71d0dac_5 : Cases norm_36ace71d0dac_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当按照世界文化遗产相关标准进行保护，组织开展城墙系统性抢救修复、历史文化遗存整理发掘和展示利用，以及沿线环境整治和历史风貌恢复工作，通过建立博物馆、遗址公园等形式，展示城墙沿革及建造工艺等城墙文化。 -/
def norm_36ace71d0dac_7 : Norm := ⟨"市人民政府", "按照世界文化遗产相关标准进行保护，组织开展城墙系统性抢救修复、历史文化遗存整理发掘和展示利用，以及沿线环境整治和历史风貌恢复工作，通过建立博物馆、遗址公园等形式，展示城墙沿革及建造工艺等城墙文化", .require⟩
theorem cases_36ace71d0dac_7 : Cases norm_36ace71d0dac_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　文化遗产保护行政主管部门应当组织开展城墙保护宣传教育，增强公众的城墙保护意识，并做好与城墙有关的知识产权保护工作。 -/
def norm_36ace71d0dac_8 : Norm := ⟨"文化遗产保护行政主管部门", "组织开展城墙保护宣传教育，增强公众的城墙保护意识，并做好与城墙有关的知识产权保护工作", .require⟩
theorem cases_36ace71d0dac_8 : Cases norm_36ace71d0dac_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当组织编制城墙保护规划，报省人民政府批准。 -/
def norm_36ace71d0dac_10 : Norm := ⟨"市人民政府", "组织编制城墙保护规划，报省人民政府批准", .require⟩
theorem cases_36ace71d0dac_10 : Cases norm_36ace71d0dac_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得破坏城墙现存段落及整体走向。 -/
def norm_36ace71d0dac_16 : Norm := ⟨"任何单位和个人", "破坏城墙现存段落及整体走向", .forbid⟩
theorem cases_36ace71d0dac_16 : Cases norm_36ace71d0dac_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　市人民政府应当组织相关部门编制城墙利用方案，明确与城墙保护和发展相适应的利用方式和要求，发掘和合理利用城墙的历史文化资源，发展文化旅游。 -/
def norm_36ace71d0dac_21 : Norm := ⟨"市人民政府", "组织相关部门编制城墙利用方案，明确与城墙保护和发展相适应的利用方式和要求，发掘和合理利用城墙的历史文化资源，发展文化旅游", .require⟩
theorem cases_36ace71d0dac_21 : Cases norm_36ace71d0dac_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城墙保护管理机构应当按照城墙参观游览区游客承载标准控制游客数量，并向社会公布。 -/
def norm_36ace71d0dac_23 : Norm := ⟨"城墙保护管理机构", "按照城墙参观游览区游客承载标准控制游客数量，并向社会公布", .require⟩
theorem cases_36ace71d0dac_23 : Cases norm_36ace71d0dac_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城墙保护管理机构应当在城墙本体设置安全监测系统，监测城墙本体的沉降、膨胀、裂缝裂隙、墙顶位移情况，建立档案，保存安全监测记录。 -/
def norm_36ace71d0dac_29 : Norm := ⟨"城墙保护管理机构", "在城墙本体设置安全监测系统，监测城墙本体的沉降、膨胀、裂缝裂隙、墙顶位移情况，建立档案，保存安全监测记录", .require⟩
theorem cases_36ace71d0dac_29 : Cases norm_36ace71d0dac_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　相关行政主管部门应当规范城墙保护管理行政处罚自由裁量权，根据违法行为的事实、性质、情节和社会危害程度等因素，对行政处罚的幅度进行细化并向社会公布。 -/
def norm_36ace71d0dac_36 : Norm := ⟨"相关行政主管部门", "规范城墙保护管理行政处罚自由裁量权，根据违法行为的事实、性质、情节和社会危害程度等因素，对行政处罚的幅度进行细化并向社会公布", .require⟩
theorem cases_36ace71d0dac_36 : Cases norm_36ace71d0dac_36 .aligned .opposed := obligation _ _

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
-/
/- 原文节选　第七条　市规划行政主管部门应当会同市教育行政主管部门，根据土地利用总体规划、城市总体规划和教育事业发展规划编制中小学、幼儿园用地控制专项规划。 -/
def norm_2b08650ee011_7 : Norm := ⟨"市规划行政主管部门", "会同市教育行政主管部门，根据土地利用总体规划、城市总体规划和教育事业发展规划编制中小学、幼儿园用地控制专项规划", .require⟩
theorem cases_2b08650ee011_7 : Cases norm_2b08650ee011_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　国土资源行政主管部门应当将配套中小学、幼儿园的建设要求和产权归属在土地出让合同中予以明确。 -/
def norm_2b08650ee011_16 : Norm := ⟨"国土资源行政主管部门", "将配套中小学、幼儿园的建设要求和产权归属在土地出让合同中予以明确", .require⟩
theorem cases_2b08650ee011_16 : Cases norm_2b08650ee011_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当按照国家、省规定的设计规范和建设标准进行设计、建设中小学、幼儿园。 -/
def norm_2b08650ee011_18 : Norm := ⟨"建设单位", "按照国家、省规定的设计规范和建设标准进行设计、建设中小学、幼儿园", .require⟩
theorem cases_2b08650ee011_18 : Cases norm_2b08650ee011_18 .aligned .opposed := obligation _ _

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
-/
/- 原文节选　第四条　市人民政府应当加强对风景区保护和管理工作的监督。 -/
def norm_df2e58e35d50_4 : Norm := ⟨"市人民政府", "加强对风景区保护和管理工作的监督", .require⟩
theorem cases_df2e58e35d50_4 : Cases norm_df2e58e35d50_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　风景区内的所有单位和个人应当服从风景区管理机构在规划实施、资源保护和利用以及环境卫生等方面的统一管理。 -/
def norm_df2e58e35d50_5 : Norm := ⟨"风景区内的所有单位和个人", "服从风景区管理机构在规划实施、资源保护和利用以及环境卫生等方面的统一管理", .require⟩
theorem cases_df2e58e35d50_5 : Cases norm_df2e58e35d50_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　风景区管理机构应当会同公安机关交通管理部门制定风景区车辆通行管理办法。 -/
def norm_df2e58e35d50_19 : Norm := ⟨"风景区管理机构", "会同公安机关交通管理部门制定风景区车辆通行管理办法", .require⟩
theorem cases_df2e58e35d50_19 : Cases norm_df2e58e35d50_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　风景区管理机构应当采取有效措施，管理风景区内的环境卫生和饮食服务卫生。 -/
def norm_df2e58e35d50_23 : Norm := ⟨"风景区管理机构", "采取有效措施，管理风景区内的环境卫生和饮食服务卫生", .require⟩
theorem cases_df2e58e35d50_23 : Cases norm_df2e58e35d50_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　风景区管理机构应当合理规划、设置紫金山登山线路，并在登山路口公示登山道示意图，方便登山活动。 -/
def norm_df2e58e35d50_24 : Norm := ⟨"风景区管理机构", "合理规划、设置紫金山登山线路，并在登山路口公示登山道示意图，方便登山活动", .require⟩
theorem cases_df2e58e35d50_24 : Cases norm_df2e58e35d50_24 .aligned .opposed := obligation _ _

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
-/
/- 原文节选　第九条　业主应当按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务。 -/
def norm_0d36b2fd5de1_9 : Norm := ⟨"业主", "按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，行使权利、履行义务", .require⟩
theorem cases_0d36b2fd5de1_9 : Cases norm_0d36b2fd5de1_9 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市物业管理行政主管部门应当建立物业服务企业考核体系和信用评价体系，对物业服务企业、项目负责人实行动态管理，定期对物业服务项目开展专项检查，向社会公布信用信息评价结果。 -/
def norm_0d36b2fd5de1_49 : Norm := ⟨"市物业管理行政主管部门", "建立物业服务企业考核体系和信用评价体系，对物业服务企业、项目负责人实行动态管理，定期对物业服务项目开展专项检查，向社会公布信用信息评价结果", .require⟩
theorem cases_0d36b2fd5de1_49 : Cases norm_0d36b2fd5de1_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　业主应当遵守临时管理规约、管理规约，按照物业服务合同约定履行义务。 -/
def norm_0d36b2fd5de1_52 : Norm := ⟨"业主", "遵守临时管理规约、管理规约，按照物业服务合同约定履行义务", .require⟩
theorem cases_0d36b2fd5de1_52 : Cases norm_0d36b2fd5de1_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　建设单位应当在办理房屋所有权初始登记之前，将首期住宅专项维修资金一次性交存至住宅专项维修资金专户，并在物业交付使用时向业主收取。 -/
def norm_0d36b2fd5de1_62 : Norm := ⟨"建设单位", "在办理房屋所有权初始登记之前，将首期住宅专项维修资金一次性交存至住宅专项维修资金专户，并在物业交付使用时向业主收取", .require⟩
theorem cases_0d36b2fd5de1_62 : Cases norm_0d36b2fd5de1_62 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　物业管理行政主管部门应当建立物业管理电子档案，并将其纳入物业管理信息平台。 -/
def norm_0d36b2fd5de1_73 : Norm := ⟨"物业管理行政主管部门", "建立物业管理电子档案，并将其纳入物业管理信息平台", .require⟩
theorem cases_0d36b2fd5de1_73 : Cases norm_0d36b2fd5de1_73 .aligned .opposed := obligation _ _

/- 原文节选　第八十八条　市人民政府应当根据本条例制定实施细则，就物业服务第三方评估、住宅专项维修资金管理等事项作出具体规定，并报市人民代表大会常务委员会备案。 -/
def norm_0d36b2fd5de1_88 : Norm := ⟨"市人民政府", "根据本条例制定实施细则，就物业服务第三方评估、住宅专项维修资金管理等事项作出具体规定，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_0d36b2fd5de1_88 : Cases norm_0d36b2fd5de1_88 .aligned .opposed := obligation _ _

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
-/
/- 原文节选　第二十八条　单位不得以任何理由阻挠符合住房公积金贷款条件的职工申请住房公积金贷款。 -/
def norm_3bb4f3e4859a_28 : Norm := ⟨"单位", "以任何理由阻挠符合住房公积金贷款条件的职工申请住房公积金贷款", .forbid⟩
theorem cases_3bb4f3e4859a_28 : Cases norm_3bb4f3e4859a_28 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　市人民政府应当加强对住房公积金管理工作的领导，督促管委会、管理中心依法做好住房公积金管理工作。 -/
def norm_3bb4f3e4859a_29 : Norm := ⟨"市人民政府", "加强对住房公积金管理工作的领导，督促管委会、管理中心依法做好住房公积金管理工作", .require⟩
theorem cases_3bb4f3e4859a_29 : Cases norm_3bb4f3e4859a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　财政部门应当加强对本市行政区域内住房公积金归集、提取和使用情况的监督，并向管委会通报。 -/
def norm_3bb4f3e4859a_31 : Norm := ⟨"财政部门", "加强对本市行政区域内住房公积金归集、提取和使用情况的监督，并向管委会通报", .require⟩
theorem cases_3bb4f3e4859a_31 : Cases norm_3bb4f3e4859a_31 .aligned .opposed := obligation _ _

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
-/
/- 原文节选　第四条　市人民政府应当统筹部署体育发展工作，将体育事业纳入国民经济和社会发展规划。 -/
def norm_74cb355ed501_4 : Norm := ⟨"市人民政府", "统筹部署体育发展工作，将体育事业纳入国民经济和社会发展规划", .require⟩
theorem cases_74cb355ed501_4 : Cases norm_74cb355ed501_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　体育行政部门应当按照职责规范体育市场秩序，会同有关部门负责体育经营活动的监督管理。 -/
def norm_74cb355ed501_5 : Norm := ⟨"体育行政部门", "按照职责规范体育市场秩序，会同有关部门负责体育经营活动的监督管理", .require⟩
theorem cases_74cb355ed501_5 : Cases norm_74cb355ed501_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　体育经营者应当依法聘用从业人员，并明确相应岗位职责，加强岗位管理，规范从业人员行为。 -/
def norm_74cb355ed501_10 : Norm := ⟨"体育经营者", "依法聘用从业人员，并明确相应岗位职责，加强岗位管理，规范从业人员行为", .require⟩
theorem cases_74cb355ed501_10 : Cases norm_74cb355ed501_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公共管理和服务机构应当做好体育经营者公共数据的收集归集、目录编制、共享开放、更新维护和安全保障等工作，通过市公共数据平台依法提供相关数据。 -/
def norm_74cb355ed501_16 : Norm := ⟨"公共管理和服务机构", "做好体育经营者公共数据的收集归集、目录编制、共享开放、更新维护和安全保障等工作，通过市公共数据平台依法提供相关数据", .require⟩
theorem cases_74cb355ed501_16 : Cases norm_74cb355ed501_16 .aligned .opposed := obligation _ _

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
-/
/- 原文节选　第十九条　供水单位应当保持不间断供水。 -/
def norm_489c86034bc0_19 : Norm := ⟨"供水单位", "保持不间断供水", .require⟩
theorem cases_489c86034bc0_19 : Cases norm_489c86034bc0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市供节水行政主管部门应当会同市市场监管行政主管部门按照国家、省有关规定制定供用水合同范本，并向社会公布。 -/
def norm_489c86034bc0_20 : Norm := ⟨"市供节水行政主管部门", "会同市市场监管行政主管部门按照国家、省有关规定制定供用水合同范本，并向社会公布", .require⟩
theorem cases_489c86034bc0_20 : Cases norm_489c86034bc0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供节水行政主管部门应当根据国家、省和市用水定额标准，综合用户过往实际用水情况和生活、生产等需要，确定本市非居民用户定额或者计划用水量。 -/
def norm_489c86034bc0_26 : Norm := ⟨"供节水行政主管部门", "根据国家、省和市用水定额标准，综合用户过往实际用水情况和生活、生产等需要，确定本市非居民用户定额或者计划用水量", .require⟩
theorem cases_489c86034bc0_26 : Cases norm_489c86034bc0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供水单位应当加强生产工艺水的回收利用和供水管网的维护管理。 -/
def norm_489c86034bc0_29 : Norm := ⟨"供水单位", "加强生产工艺水的回收利用和供水管网的维护管理", .require⟩
theorem cases_489c86034bc0_29 : Cases norm_489c86034bc0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　供节水行政主管部门应当在公共供水主干管道及其附属设施周围划定安全保护范围。 -/
def norm_489c86034bc0_34 : Norm := ⟨"供节水行政主管部门", "在公共供水主干管道及其附属设施周围划定安全保护范围", .require⟩
theorem cases_489c86034bc0_34 : Cases norm_489c86034bc0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水单位应当按照有关规定和技术标准对其管理的专用水库、引水渠道、取水口、泵站、井群、输（配）水管网、进户总水表、净（配）水厂、公用水站等设施定期检查维修，确保正常安全运行。 -/
def norm_489c86034bc0_39 : Norm := ⟨"供水单位", "按照有关规定和技术标准对其管理的专用水库、引水渠道、取水口、泵站、井群、输（配）水管网、进户总水表、净（配）水厂、公用水站等设施定期检查维修，确保正常安全运行", .require⟩
theorem cases_489c86034bc0_39 : Cases norm_489c86034bc0_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　供节水行政主管部门应当针对洪水、冰冻等自然灾害以及供水设施故障、突发性污染等情形编制供水应急预案，并根据实际需要和情势变化适时进行调整。 -/
def norm_489c86034bc0_41 : Norm := ⟨"供节水行政主管部门", "针对洪水、冰冻等自然灾害以及供水设施故障、突发性污染等情形编制供水应急预案，并根据实际需要和情势变化适时进行调整", .require⟩
theorem cases_489c86034bc0_41 : Cases norm_489c86034bc0_41 .aligned .opposed := obligation _ _

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
-/
/- 原文节选　第七条　市人民政府应当推进南京都市圈、长三角区域中医药协同发展，建立健全跨区域中医药发展合作交流机制，推动中医药资源共建共享、信息互联互通。 -/
def norm_afaf7c9fd468_7 : Norm := ⟨"市人民政府", "推进南京都市圈、长三角区域中医药协同发展，建立健全跨区域中医药发展合作交流机制，推动中医药资源共建共享、信息互联互通", .require⟩
theorem cases_afaf7c9fd468_7 : Cases norm_afaf7c9fd468_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　医疗机构应当支持非中医类别执业医师参加系统的中医药知识和技术培训，在学习时间、薪酬待遇等方面予以保障。 -/
def norm_afaf7c9fd468_15 : Norm := ⟨"医疗机构", "支持非中医类别执业医师参加系统的中医药知识和技术培训，在学习时间、薪酬待遇等方面予以保障", .require⟩
theorem cases_afaf7c9fd468_15 : Cases norm_afaf7c9fd468_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当组织研究金陵医派等地方中医流派传承脉络，挖掘、整理、传承学术思想、临床诊疗经验和传统技术，建立健全著名中医药专家学术传承制度，推进中医流派传承工程，培育金陵医派等中医品牌。 -/
def norm_afaf7c9fd468_18 : Norm := ⟨"市人民政府", "组织研究金陵医派等地方中医流派传承脉络，挖掘、整理、传承学术思想、临床诊疗经验和传统技术，建立健全著名中医药专家学术传承制度，推进中医流派传承工程，培育金陵医派等中医品牌", .require⟩
theorem cases_afaf7c9fd468_18 : Cases norm_afaf7c9fd468_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　中医药主管部门应当会同有关行政主管部门发掘整理、研究、鉴定金陵医派等具有地方特色的古代经典名方、民间验方、秘方、有独特疗效的传统诊疗技术，以及老药工和名老中药专家传统中药鉴定、炮制技术。 -/
def norm_afaf7c9fd468_19 : Norm := ⟨"中医药主管部门", "会同有关行政主管部门发掘整理、研究、鉴定金陵医派等具有地方特色的古代经典名方、民间验方、秘方、有独特疗效的传统诊疗技术，以及老药工和名老中药专家传统中药鉴定、炮制技术", .require⟩
theorem cases_afaf7c9fd468_19 : Cases norm_afaf7c9fd468_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　中医药主管部门应当组织遴选金陵医派等中医药学术传承项目和传承人，支持建设名老中医药专家传承工作室，为传承活动提供必要条件。 -/
def norm_afaf7c9fd468_20 : Norm := ⟨"中医药主管部门", "组织遴选金陵医派等中医药学术传承项目和传承人，支持建设名老中医药专家传承工作室，为传承活动提供必要条件", .require⟩
theorem cases_afaf7c9fd468_20 : Cases norm_afaf7c9fd468_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　中医药主管部门应当会同市场监督管理等行政主管部门指导有关单位和个人通过专利、中药品种保护、商标、地理标志、商业秘密等方式，对中医药特色技术、方法、产品等进行保护，支持中医药知识产权转化运用。 -/
def norm_afaf7c9fd468_39 : Norm := ⟨"中医药主管部门", "会同市场监督管理等行政主管部门指导有关单位和个人通过专利、中药品种保护、商标、地理标志、商业秘密等方式，对中医药特色技术、方法、产品等进行保护，支持中医药知识产权转化运用", .require⟩
theorem cases_afaf7c9fd468_39 : Cases norm_afaf7c9fd468_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市医疗保障行政主管部门应当建立健全中医药服务价格和服务成本动态监测机制，会同卫生健康行政主管部门提出中医医疗服务项目调整建议，动态调整中医医疗服务价格。 -/
def norm_afaf7c9fd468_40 : Norm := ⟨"市医疗保障行政主管部门", "建立健全中医药服务价格和服务成本动态监测机制，会同卫生健康行政主管部门提出中医医疗服务项目调整建议，动态调整中医医疗服务价格", .require⟩
theorem cases_afaf7c9fd468_40 : Cases norm_afaf7c9fd468_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市医疗保障行政主管部门应当按照国家和省有关规定，健全符合中医药特点的医疗保障支付政策，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合条件的中医诊疗等项目、中药饮片和医疗机构中药制剂纳入基本医疗保险基金支付范围。 -/
def norm_afaf7c9fd468_42 : Norm := ⟨"市医疗保障行政主管部门", "按照国家和省有关规定，健全符合中医药特点的医疗保障支付政策，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，将符合条件的中医诊疗等项目、中药饮片和医疗机构中药制剂纳入基本医疗保险基金支付范围", .require⟩
theorem cases_afaf7c9fd468_42 : Cases norm_afaf7c9fd468_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　卫生健康行政主管部门应当完善中医药监督执法体制，合理配备执法人员与装备，开展中医药服务监督检查。 -/
def norm_afaf7c9fd468_46 : Norm := ⟨"卫生健康行政主管部门", "完善中医药监督执法体制，合理配备执法人员与装备，开展中医药服务监督检查", .require⟩
theorem cases_afaf7c9fd468_46 : Cases norm_afaf7c9fd468_46 .aligned .opposed := obligation _ _

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
-/
/- 原文节选　第五十二条　市国有资产监督管理部门应当会同有关部门建立技术产权交易机构，为企业提供技术及与技术相关的产权交易、企业资产置换、并购重组、投融资等服务。 -/
def norm_69fd8b4c0f87_52 : Norm := ⟨"市国有资产监督管理部门", "会同有关部门建立技术产权交易机构，为企业提供技术及与技术相关的产权交易、企业资产置换、并购重组、投融资等服务", .require⟩
theorem cases_69fd8b4c0f87_52 : Cases norm_69fd8b4c0f87_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市知识产权行政部门应当会同有关行政部门完善技术转移中有关知识产权许可、转让等规定，加强知识产权保护。 -/
def norm_69fd8b4c0f87_56 : Norm := ⟨"市知识产权行政部门", "会同有关行政部门完善技术转移中有关知识产权许可、转让等规定，加强知识产权保护", .require⟩
theorem cases_69fd8b4c0f87_56 : Cases norm_69fd8b4c0f87_56 .aligned .opposed := obligation _ _

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
-/
/- 原文节选　第十三条　任何单位和个人不得擅自拆除、迁移、占用公共客运设施。 -/
def norm_ea838167428b_13 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、占用公共客运设施", .forbid⟩
theorem cases_ea838167428b_13 : Cases norm_ea838167428b_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　运输管理机构应当根据公共客运发展规划和城乡发展的实际需要，定期组织客流量调查和客运线路普查，合理调整和适时开辟公共汽车客运线路，优化公共汽车线网。 -/
def norm_ea838167428b_14 : Norm := ⟨"运输管理机构", "根据公共客运发展规划和城乡发展的实际需要，定期组织客流量调查和客运线路普查，合理调整和适时开辟公共汽车客运线路，优化公共汽车线网", .require⟩
theorem cases_ea838167428b_14 : Cases norm_ea838167428b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关交通管理部门应当根据道路条件、交通状况和公共汽车线路走向，设置公共汽车专用车道、优先通行信号，在禁左、禁右和单向行驶路段设立交通标志，保障公共汽车优先通行。 -/
def norm_ea838167428b_15 : Norm := ⟨"公安机关交通管理部门", "根据道路条件、交通状况和公共汽车线路走向，设置公共汽车专用车道、优先通行信号，在禁左、禁右和单向行驶路段设立交通标志，保障公共汽车优先通行", .require⟩
theorem cases_ea838167428b_15 : Cases norm_ea838167428b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公共客运设施日常养护单位应当按照交通运输行政主管部门制定的公共客运设施管理规范，定期维护保养站点设施，保持候车亭、站牌等设施整洁、完好。 -/
def norm_ea838167428b_17 : Norm := ⟨"公共客运设施日常养护单位", "按照交通运输行政主管部门制定的公共客运设施管理规范，定期维护保养站点设施，保持候车亭、站牌等设施整洁、完好", .require⟩
theorem cases_ea838167428b_17 : Cases norm_ea838167428b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市交通运输行政主管部门应当建立出租汽车运力总量调控机制。 -/
def norm_ea838167428b_19 : Norm := ⟨"市交通运输行政主管部门", "建立出租汽车运力总量调控机制", .require⟩
theorem cases_ea838167428b_19 : Cases norm_ea838167428b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　交通运输行政主管部门应当与取得公共客运经营权的经营者签订运营协议，运营协议包括运营方案、客运设施管理、运营车辆及人员、服务水平和质量要求、经营期限、生产安全管理等内容。 -/
def norm_ea838167428b_26 : Norm := ⟨"交通运输行政主管部门", "与取得公共客运经营权的经营者签订运营协议，运营协议包括运营方案、客运设施管理、运营车辆及人员、服务水平和质量要求、经营期限、生产安全管理等内容", .require⟩
theorem cases_ea838167428b_26 : Cases norm_ea838167428b_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　交通运输行政主管部门应当会同有关部门，针对自然灾害、交通事故、公共卫生等突发事件，制定公共客运应急预案，报同级人民政府批准后实施。 -/
def norm_ea838167428b_46 : Norm := ⟨"交通运输行政主管部门", "会同有关部门，针对自然灾害、交通事故、公共卫生等突发事件，制定公共客运应急预案，报同级人民政府批准后实施", .require⟩
theorem cases_ea838167428b_46 : Cases norm_ea838167428b_46 .aligned .opposed := obligation _ _

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
-/
/- 原文节选　第五条　交通部门应当加强公路路产维护，保持公路设施完好和公路平整、畅通。 -/
def norm_62b28c224f87_5 : Norm := ⟨"交通部门", "加强公路路产维护，保持公路设施完好和公路平整、畅通", .require⟩
theorem cases_62b28c224f87_5 : Cases norm_62b28c224f87_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级交通部门及其公路路政管理人员必须忠于职守、文明执法。 -/
def norm_62b28c224f87_35 : Norm := ⟨"各级交通部门及其公路路政管理人员", "忠于职守、文明执法", .require⟩
theorem cases_62b28c224f87_35 : Cases norm_62b28c224f87_35 .aligned .opposed := obligation _ _

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
-/
/- 原文节选　第三十四条　畜牧兽医行政管理部门应当依法对犬只的免疫、检疫以及疫病的预防、控制和扑灭工作进行监督管理，并组织监督对疫犬、犬尸的无害化处理。 -/
def norm_7856588b0f28_34 : Norm := ⟨"畜牧兽医行政管理部门", "依法对犬只的免疫、检疫以及疫病的预防、控制和扑灭工作进行监督管理，并组织监督对疫犬、犬尸的无害化处理", .require⟩
theorem cases_7856588b0f28_34 : Cases norm_7856588b0f28_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　工商行政管理部门应当依法加强对从事犬只经营活动的单位和个人的监督管理。 -/
def norm_7856588b0f28_35 : Norm := ⟨"工商行政管理部门", "依法加强对从事犬只经营活动的单位和个人的监督管理", .require⟩
theorem cases_7856588b0f28_35 : Cases norm_7856588b0f28_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　卫生行政管理部门应当依法对人用狂犬病疫苗注射、狂犬病患者诊治和人患狂犬病疫情预防监控等事项，进行监督管理。 -/
def norm_7856588b0f28_36 : Norm := ⟨"卫生行政管理部门", "依法对人用狂犬病疫苗注射、狂犬病患者诊治和人患狂犬病疫情预防监控等事项，进行监督管理", .require⟩
theorem cases_7856588b0f28_36 : Cases norm_7856588b0f28_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理行政执法（市容）部门应当依法对街巷占道销售犬只等影响市容环境卫生的行为进行查处，及时组织清理或者督促养犬人清理犬只粪便。 -/
def norm_7856588b0f28_37 : Norm := ⟨"城市管理行政执法（市容）部门", "依法对街巷占道销售犬只等影响市容环境卫生的行为进行查处，及时组织清理或者督促养犬人清理犬只粪便", .require⟩
theorem cases_7856588b0f28_37 : Cases norm_7856588b0f28_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养犬行业协会应当按照章程规定，加强行业自律，倡导养犬人规范养犬行为，协助做好养犬管理工作。 -/
def norm_7856588b0f28_39 : Norm := ⟨"养犬行业协会", "按照章程规定，加强行业自律，倡导养犬人规范养犬行为，协助做好养犬管理工作", .require⟩
theorem cases_7856588b0f28_39 : Cases norm_7856588b0f28_39 .aligned .opposed := obligation _ _

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
-/
/- 原文节选　第十一条　市民政行政主管部门应当会同市规划和自然资源行政主管部门，根据本市经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老服务需求等状况，按照人均用地不少于零点二平方米的标准，编制本市养老服务设施布局专项规划，报市人民政府批准后组织实施。 -/
def norm_bec7f38206cb_11 : Norm := ⟨"市民政行政主管部门", "会同市规划和自然资源行政主管部门，根据本市经济社会发展水平、人口老龄化发展趋势、老年人口分布和养老服务需求等状况，按照人均用地不少于零点二平方米的标准，编制本市养老服务设施布局专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_bec7f38206cb_11 : Cases norm_bec7f38206cb_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区人民政府和江北新区管理机构应当根据本市养老服务设施布局专项规划，编制养老服务设施建设计划并组织实施。 -/
def norm_bec7f38206cb_12 : Norm := ⟨"区人民政府和江北新区管理机构", "根据本市养老服务设施布局专项规划，编制养老服务设施建设计划并组织实施", .require⟩
theorem cases_bec7f38206cb_12 : Cases norm_bec7f38206cb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　区人民政府和江北新区管理机构应当加快农村敬老院设施改造，设置护理型床位，开设失智、失能老年人照护单元。 -/
def norm_bec7f38206cb_18 : Norm := ⟨"区人民政府和江北新区管理机构", "加快农村敬老院设施改造，设置护理型床位，开设失智、失能老年人照护单元", .require⟩
theorem cases_bec7f38206cb_18 : Cases norm_bec7f38206cb_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　政府投资举办的养老机构应当保障无劳动能力、无生活来源又无法定赡养、扶养义务人或者其法定赡养、扶养义务人无赡养、扶养能力的老年人养老服务需求。 -/
def norm_bec7f38206cb_31 : Norm := ⟨"政府投资举办的养老机构", "保障无劳动能力、无生活来源又无法定赡养、扶养义务人或者其法定赡养、扶养义务人无赡养、扶养能力的老年人养老服务需求", .require⟩
theorem cases_bec7f38206cb_31 : Cases norm_bec7f38206cb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构应当参照国家统一的养老机构服务合同示范文本，与收住老年人或者其代理人签订服务合同，明确各方权利和义务。 -/
def norm_bec7f38206cb_32 : Norm := ⟨"养老机构", "参照国家统一的养老机构服务合同示范文本，与收住老年人或者其代理人签订服务合同，明确各方权利和义务", .require⟩
theorem cases_bec7f38206cb_32 : Cases norm_bec7f38206cb_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老机构应当根据本市老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级，经本人或者其代理人确认后，在服务合同中予以载明。 -/
def norm_bec7f38206cb_33 : Norm := ⟨"养老机构", "根据本市老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级，经本人或者其代理人确认后，在服务合同中予以载明", .require⟩
theorem cases_bec7f38206cb_33 : Cases norm_bec7f38206cb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，按照照料护理等级配备相应的护理人员。 -/
def norm_bec7f38206cb_34 : Norm := ⟨"养老机构", "配备与服务、运营相适应的管理人员和专业技术人员，按照照料护理等级配备相应的护理人员", .require⟩
theorem cases_bec7f38206cb_34 : Cases norm_bec7f38206cb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养老机构不得以还本付息、给付回报或者约定回购等方式，诱导社会公众购买养老服务产品、养老公寓、预售卡、优惠卡，或者投资养老服务项目。 -/
def norm_bec7f38206cb_37 : Norm := ⟨"养老机构", "以还本付息、给付回报或者约定回购等方式，诱导社会公众购买养老服务产品、养老公寓、预售卡、优惠卡，或者投资养老服务项目", .forbid⟩
theorem cases_bec7f38206cb_37 : Cases norm_bec7f38206cb_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　民政和卫生健康等行政主管部门应当推动养老机构引进医疗资源，支持有条件的养老机构设立医疗机构或者与医疗机构建立合作机制。 -/
def norm_bec7f38206cb_40 : Norm := ⟨"民政和卫生健康等行政主管部门", "推动养老机构引进医疗资源，支持有条件的养老机构设立医疗机构或者与医疗机构建立合作机制", .require⟩
theorem cases_bec7f38206cb_40 : Cases norm_bec7f38206cb_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　本市医疗机构应当开通预约就诊、转诊绿色通道，为老年人提供高效、便捷的康复护理、卫生保健等服务。 -/
def norm_bec7f38206cb_41 : Norm := ⟨"本市医疗机构", "开通预约就诊、转诊绿色通道，为老年人提供高效、便捷的康复护理、卫生保健等服务", .require⟩
theorem cases_bec7f38206cb_41 : Cases norm_bec7f38206cb_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　民政行政主管部门应当会同人力资源和社会保障行政主管部门建立健全养老护理从业人员职业技能标准化培训体系。 -/
def norm_bec7f38206cb_52 : Norm := ⟨"民政行政主管部门", "会同人力资源和社会保障行政主管部门建立健全养老护理从业人员职业技能标准化培训体系", .require⟩
theorem cases_bec7f38206cb_52 : Cases norm_bec7f38206cb_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当加强养老服务标准体系建设，组织相关行政主管部门和单位落实养老服务国家标准、行业标准，根据需要制定养老服务地方标准。 -/
def norm_bec7f38206cb_58 : Norm := ⟨"市人民政府", "加强养老服务标准体系建设，组织相关行政主管部门和单位落实养老服务国家标准、行业标准，根据需要制定养老服务地方标准", .require⟩
theorem cases_bec7f38206cb_58 : Cases norm_bec7f38206cb_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　民政行政主管部门应当加强对养老机构运营和服务的监督管理，定期组织开展监督检查并依法查处违法行为。 -/
def norm_bec7f38206cb_60 : Norm := ⟨"民政行政主管部门", "加强对养老机构运营和服务的监督管理，定期组织开展监督检查并依法查处违法行为", .require⟩
theorem cases_bec7f38206cb_60 : Cases norm_bec7f38206cb_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市场监管行政主管部门应当加强养老服务广告、产品质量、食品药品、价格等领域的监督管理，维护市场秩序和老年人合法权益。 -/
def norm_bec7f38206cb_63 : Norm := ⟨"市场监管行政主管部门", "加强养老服务广告、产品质量、食品药品、价格等领域的监督管理，维护市场秩序和老年人合法权益", .require⟩
theorem cases_bec7f38206cb_63 : Cases norm_bec7f38206cb_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　应急管理行政主管部门应当依法对养老服务安全生产实施综合监督管理。 -/
def norm_bec7f38206cb_65 : Norm := ⟨"应急管理行政主管部门", "依法对养老服务安全生产实施综合监督管理", .require⟩
theorem cases_bec7f38206cb_65 : Cases norm_bec7f38206cb_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　民政行政主管部门应当建立养老服务业信用评价体系，依法记录和归集养老服务组织设立变更、监督检查、违法行为、综合评估等社会信用信息，并通过市公共信用信息平台和智慧养老服务平台向社会公开。 -/
def norm_bec7f38206cb_66 : Norm := ⟨"民政行政主管部门", "建立养老服务业信用评价体系，依法记录和归集养老服务组织设立变更、监督检查、违法行为、综合评估等社会信用信息，并通过市公共信用信息平台和智慧养老服务平台向社会公开", .require⟩
theorem cases_bec7f38206cb_66 : Cases norm_bec7f38206cb_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　民政行政主管部门应当建立健全养老服务组织质量考核和绩效评价制度，定期组织第三方专业机构对养老服务组织的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估。 -/
def norm_bec7f38206cb_67 : Norm := ⟨"民政行政主管部门", "建立健全养老服务组织质量考核和绩效评价制度，定期组织第三方专业机构对养老服务组织的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估", .require⟩
theorem cases_bec7f38206cb_67 : Cases norm_bec7f38206cb_67 .aligned .opposed := obligation _ _

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
-/
/- 原文节选　第五条　市人民政府应当将农村公路发展纳入国民经济和社会发展规划，采取措施促进农村公路的发展。 -/
def norm_a7603b28a18e_5 : Norm := ⟨"市人民政府", "将农村公路发展纳入国民经济和社会发展规划，采取措施促进农村公路的发展", .require⟩
theorem cases_a7603b28a18e_5 : Cases norm_a7603b28a18e_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得破坏、损坏或者非法占用农村公路、公路用地及公路附属设施，并有权举报破坏、损坏或者非法占用农村公路和影响农村公路安全的行为。 -/
def norm_a7603b28a18e_7 : Norm := ⟨"任何单位和个人", "破坏、损坏或者非法占用农村公路、公路用地及公路附属设施，并有权举报破坏、损坏或者非法占用农村公路和影响农村公路安全的行为", .forbid⟩
theorem cases_a7603b28a18e_7 : Cases norm_a7603b28a18e_7 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　市交通主管部门应当加强对农村公路工作的指导，监督检查有关农村公路法律、法规和技术标准的执行情况以及农村公路建设和养护资金的使用情况等。 -/
def norm_a7603b28a18e_29 : Norm := ⟨"市交通主管部门", "加强对农村公路工作的指导，监督检查有关农村公路法律、法规和技术标准的执行情况以及农村公路建设和养护资金的使用情况等", .require⟩
theorem cases_a7603b28a18e_29 : Cases norm_a7603b28a18e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县（区）交通主管部门应当加强辖区内农村公路建管养工作的监督检查，依法实施农村公路市场准入管理、招投标管理和质量监督管理。 -/
def norm_a7603b28a18e_30 : Norm := ⟨"县（区）交通主管部门", "加强辖区内农村公路建管养工作的监督检查，依法实施农村公路市场准入管理、招投标管理和质量监督管理", .require⟩
theorem cases_a7603b28a18e_30 : Cases norm_a7603b28a18e_30 .aligned .opposed := obligation _ _

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
-/
/- 原文节选　第六条　基层水利服务机构应当按照上级水行政主管部门和镇人民政府（街道办事处）的要求，承担农田水利管理和服务的具体工作。 -/
def norm_48671c1c494c_6 : Norm := ⟨"基层水利服务机构", "按照上级水行政主管部门和镇人民政府（街道办事处）的要求，承担农田水利管理和服务的具体工作", .require⟩
theorem cases_48671c1c494c_6 : Cases norm_48671c1c494c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　水行政主管部门应当会同发展和改革、城乡建设、规划和自然资源、农业农村等部门，编制农田水利规划，报本级人民政府批准后公布实施，并按照有关规定报上一级水行政主管部门备案。 -/
def norm_48671c1c494c_7 : Norm := ⟨"水行政主管部门", "会同发展和改革、城乡建设、规划和自然资源、农业农村等部门，编制农田水利规划，报本级人民政府批准后公布实施，并按照有关规定报上一级水行政主管部门备案", .require⟩
theorem cases_48671c1c494c_7 : Cases norm_48671c1c494c_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水行政主管部门应当定期组织基层水利服务人员开展业务培训，提高其参与农田水利建设、运行管理和维护的能力。 -/
def norm_48671c1c494c_24 : Norm := ⟨"水行政主管部门", "定期组织基层水利服务人员开展业务培训，提高其参与农田水利建设、运行管理和维护的能力", .require⟩
theorem cases_48671c1c494c_24 : Cases norm_48671c1c494c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　水行政主管部门应当会同有关部门，组织开展农田水利技术指导，制定农田水利新技术推广目录和培训计划，推广应用农田水利先进、适用技术和新工艺、新材料。 -/
def norm_48671c1c494c_25 : Norm := ⟨"水行政主管部门", "会同有关部门，组织开展农田水利技术指导，制定农田水利新技术推广目录和培训计划，推广应用农田水利先进、适用技术和新工艺、新材料", .require⟩
theorem cases_48671c1c494c_25 : Cases norm_48671c1c494c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　水行政主管部门应当会同有关部门建立健全农田水利信息系统，收集和发布农田水利规划、建设、管理、运行和服务等信息。 -/
def norm_48671c1c494c_28 : Norm := ⟨"水行政主管部门", "会同有关部门建立健全农田水利信息系统，收集和发布农田水利规划、建设、管理、运行和服务等信息", .require⟩
theorem cases_48671c1c494c_28 : Cases norm_48671c1c494c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　水行政主管部门应当对农田水利规划实施和农田水利工程建设、运行和管理等情况开展定期监督检查，并及时将监督检查结果向本级人民政府和上一级水行政主管部门报告。 -/
def norm_48671c1c494c_30 : Norm := ⟨"水行政主管部门", "对农田水利规划实施和农田水利工程建设、运行和管理等情况开展定期监督检查，并及时将监督检查结果向本级人民政府和上一级水行政主管部门报告", .require⟩
theorem cases_48671c1c494c_30 : Cases norm_48671c1c494c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　水行政主管部门应当建立健全农田水利执法巡查制度和违法行为举报制度，依法处理农田水利工作中的违法行为，涉嫌犯罪的，及时移交司法机关。 -/
def norm_48671c1c494c_31 : Norm := ⟨"水行政主管部门", "建立健全农田水利执法巡查制度和违法行为举报制度，依法处理农田水利工作中的违法行为，涉嫌犯罪的，及时移交司法机关", .require⟩
theorem cases_48671c1c494c_31 : Cases norm_48671c1c494c_31 .aligned .opposed := obligation _ _

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
-/
/- 原文节选　第六十七条　常务委员会应当建立市人民代表大会代表参与立法工作机制。 -/
def norm_6e31a4b6b7a9_67 : Norm := ⟨"常务委员会", "建立市人民代表大会代表参与立法工作机制", .require⟩
theorem cases_6e31a4b6b7a9_67 : Cases norm_6e31a4b6b7a9_67 .aligned .opposed := obligation _ _

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
-/
/- 原文节选　第六条　兽医主管部门应当根据国家和省动物强制免疫计划，结合本行政区域内动物疫病情况，组织制定实施方案，报同级人民政府批准后实施。 -/
def norm_7d869faea8dd_6 : Norm := ⟨"兽医主管部门", "根据国家和省动物强制免疫计划，结合本行政区域内动物疫病情况，组织制定实施方案，报同级人民政府批准后实施", .require⟩
theorem cases_7d869faea8dd_6 : Cases norm_7d869faea8dd_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　兽医主管部门应当定期公布国家、省确定的动物强制免疫病种名录，加强有关动物强制免疫权利和义务的宣传工作，提高动物饲养者、销售者和公众的动物强制免疫意识。 -/
def norm_7d869faea8dd_7 : Norm := ⟨"兽医主管部门", "定期公布国家、省确定的动物强制免疫病种名录，加强有关动物强制免疫权利和义务的宣传工作，提高动物饲养者、销售者和公众的动物强制免疫意识", .require⟩
theorem cases_7d869faea8dd_7 : Cases norm_7d869faea8dd_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　基层兽医机构应当根据动物饲养信息，告知动物饲养者按照规定时间实施动物强制免疫，并负责强制免疫疫苗、标识和免疫证明的准备工作。 -/
def norm_7d869faea8dd_10 : Norm := ⟨"基层兽医机构", "根据动物饲养信息，告知动物饲养者按照规定时间实施动物强制免疫，并负责强制免疫疫苗、标识和免疫证明的准备工作", .require⟩
theorem cases_7d869faea8dd_10 : Cases norm_7d869faea8dd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　基层兽医机构应当建立强制免疫档案，记载动物饲养信息和动物强制免疫信息，指导村级防疫员实施动物强制免疫工作。 -/
def norm_7d869faea8dd_19 : Norm := ⟨"基层兽医机构", "建立强制免疫档案，记载动物饲养信息和动物强制免疫信息，指导村级防疫员实施动物强制免疫工作", .require⟩
theorem cases_7d869faea8dd_19 : Cases norm_7d869faea8dd_19 .aligned .opposed := obligation _ _

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
-/
/- 原文节选　第四条　市人民政府应当加强对南朝陵墓石刻保护工作的领导，将保护工作纳入国民经济和社会发展规划，健全南朝陵墓石刻保护管理和监督检查机制，并将南朝陵墓石刻系统保护、展示利用等工作所需经费纳入本级财政预算。 -/
def norm_d871679cdd1c_4 : Norm := ⟨"市人民政府", "加强对南朝陵墓石刻保护工作的领导，将保护工作纳入国民经济和社会发展规划，健全南朝陵墓石刻保护管理和监督检查机制，并将南朝陵墓石刻系统保护、展示利用等工作所需经费纳入本级财政预算", .require⟩
theorem cases_d871679cdd1c_4 : Cases norm_d871679cdd1c_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市文物主管部门应当指导南朝陵墓石刻所在区文物主管部门建立健全南朝陵墓石刻保护智能监测体系，提升南朝陵墓石刻保护的信息化、数字化、智能化水平。 -/
def norm_d871679cdd1c_15 : Norm := ⟨"市文物主管部门", "指导南朝陵墓石刻所在区文物主管部门建立健全南朝陵墓石刻保护智能监测体系，提升南朝陵墓石刻保护的信息化、数字化、智能化水平", .require⟩
theorem cases_d871679cdd1c_15 : Cases norm_d871679cdd1c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　检察机关应当依法履行公益诉讼检察职责，加强南朝陵墓石刻保护。 -/
def norm_d871679cdd1c_22 : Norm := ⟨"检察机关", "依法履行公益诉讼检察职责，加强南朝陵墓石刻保护", .require⟩
theorem cases_d871679cdd1c_22 : Cases norm_d871679cdd1c_22 .aligned .opposed := obligation _ _

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
-/
/- 原文节选　第四条　市人民政府应当将市场建设纳入国民经济和社会发展规划，促进市场发展。 -/
def norm_6b0c94a089c5_4 : Norm := ⟨"市人民政府", "将市场建设纳入国民经济和社会发展规划，促进市场发展", .require⟩
theorem cases_6b0c94a089c5_4 : Cases norm_6b0c94a089c5_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市商务行政主管部门应当会同市规划和自然资源行政主管部门，依据城市总体规划，按照有利生产、方便生活、活跃流通、合理布局的原则，编制城市商业网点规划，报市人民政府批准，并向社会公布。 -/
def norm_6b0c94a089c5_8 : Norm := ⟨"市商务行政主管部门", "会同市规划和自然资源行政主管部门，依据城市总体规划，按照有利生产、方便生活、活跃流通、合理布局的原则，编制城市商业网点规划，报市人民政府批准，并向社会公布", .require⟩
theorem cases_6b0c94a089c5_8 : Cases norm_6b0c94a089c5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市场经营者应当保证市场各类设施、设备的正常运行，保持场内环境整洁和通道畅通，及时消除安全隐患。 -/
def norm_6b0c94a089c5_18 : Norm := ⟨"市场经营者", "保证市场各类设施、设备的正常运行，保持场内环境整洁和通道畅通，及时消除安全隐患", .require⟩
theorem cases_6b0c94a089c5_18 : Cases norm_6b0c94a089c5_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场经营者应当配置符合计量要求、方便消费者复核的计量器具，督促场内经营者使用合格的计量器具。 -/
def norm_6b0c94a089c5_19 : Norm := ⟨"市场经营者", "配置符合计量要求、方便消费者复核的计量器具，督促场内经营者使用合格的计量器具", .require⟩
theorem cases_6b0c94a089c5_19 : Cases norm_6b0c94a089c5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市场经营者应当与场内经营者签订商位出租合同，约定双方权利义务。 -/
def norm_6b0c94a089c5_21 : Norm := ⟨"市场经营者", "与场内经营者签订商位出租合同，约定双方权利义务", .require⟩
theorem cases_6b0c94a089c5_21 : Cases norm_6b0c94a089c5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　场内经营者应当在领取营业执照后开展经营活动。 -/
def norm_6b0c94a089c5_24 : Norm := ⟨"场内经营者", "在领取营业执照后开展经营活动", .require⟩
theorem cases_6b0c94a089c5_24 : Cases norm_6b0c94a089c5_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农副产品市场经营者应当建立和完善农副产品入场和溯源制度，履行农副产品安全责任。 -/
def norm_6b0c94a089c5_30 : Norm := ⟨"农副产品市场经营者", "建立和完善农副产品入场和溯源制度，履行农副产品安全责任", .require⟩
theorem cases_6b0c94a089c5_30 : Cases norm_6b0c94a089c5_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　农副产品市场经营者应当配置质量安全检测设施、配备检测人员，对农副产品质量进行自检，做好检测记录，并公布检测结果。 -/
def norm_6b0c94a089c5_31 : Norm := ⟨"农副产品市场经营者", "配置质量安全检测设施、配备检测人员，对农副产品质量进行自检，做好检测记录，并公布检测结果", .require⟩
theorem cases_6b0c94a089c5_31 : Cases norm_6b0c94a089c5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　农副产品市场经营者应当保持场内及市容环卫责任区容貌的整洁，及时清运处置市场产生的废弃物，及时制止场内占道、搭建、扩摊、流动经营等行为。 -/
def norm_6b0c94a089c5_34 : Norm := ⟨"农副产品市场经营者", "保持场内及市容环卫责任区容貌的整洁，及时清运处置市场产生的废弃物，及时制止场内占道、搭建、扩摊、流动经营等行为", .require⟩
theorem cases_6b0c94a089c5_34 : Cases norm_6b0c94a089c5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　农副产品市场经营者应当划出适当的经营区域，用于农民和农民合作经济组织销售自产的农产品。 -/
def norm_6b0c94a089c5_35 : Norm := ⟨"农副产品市场经营者", "划出适当的经营区域，用于农民和农民合作经济组织销售自产的农产品", .require⟩
theorem cases_6b0c94a089c5_35 : Cases norm_6b0c94a089c5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　区人民政府和江北新区管理机构应当组织、协调和督促有关行政主管部门做好市场服务工作，加强市场监管，查处违法设立市场的行为。 -/
def norm_6b0c94a089c5_37 : Norm := ⟨"区人民政府和江北新区管理机构", "组织、协调和督促有关行政主管部门做好市场服务工作，加强市场监管，查处违法设立市场的行为", .require⟩
theorem cases_6b0c94a089c5_37 : Cases norm_6b0c94a089c5_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市场监管行政主管部门应当会同有关行政主管部门建立市场信用分类监管制度，记录市场经营者和场内经营者诚信经营情况，并向社会公开。 -/
def norm_6b0c94a089c5_39 : Norm := ⟨"市场监管行政主管部门", "会同有关行政主管部门建立市场信用分类监管制度，记录市场经营者和场内经营者诚信经营情况，并向社会公开", .require⟩
theorem cases_6b0c94a089c5_39 : Cases norm_6b0c94a089c5_39 .aligned .opposed := obligation _ _

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
-/
/- 原文节选　第十九条　产生工业固体废物的单位应当建立全过程污染环境防治责任制度，建立工业固体废物管理台账，如实记录产生工业固体废物的种类、数量、流向、贮存、利用、处置等信息，实现工业固体废物可追溯、可查询。 -/
def norm_121b064c85d5_19 : Norm := ⟨"产生工业固体废物的单位", "建立全过程污染环境防治责任制度，建立工业固体废物管理台账，如实记录产生工业固体废物的种类、数量、流向、贮存、利用、处置等信息，实现工业固体废物可追溯、可查询", .require⟩
theorem cases_121b064c85d5_19 : Cases norm_121b064c85d5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　工业和信息化行政主管部门应当会同有关行政主管部门组织研究开发、推广减少工业固体废物产生量和降低工业固体废物危害性的先进生产工艺和设备，提高工业固体废物综合利用水平。 -/
def norm_121b064c85d5_20 : Norm := ⟨"工业和信息化行政主管部门", "会同有关行政主管部门组织研究开发、推广减少工业固体废物产生量和降低工业固体废物危害性的先进生产工艺和设备，提高工业固体废物综合利用水平", .require⟩
theorem cases_121b064c85d5_20 : Cases norm_121b064c85d5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　产生尾矿的单位应当建立健全尾矿产生、贮存、运输、利用等全过程污染环境防治责任制度，确定承担污染防治工作的部门和人员。 -/
def norm_121b064c85d5_24 : Norm := ⟨"产生尾矿的单位", "建立健全尾矿产生、贮存、运输、利用等全过程污染环境防治责任制度，确定承担污染防治工作的部门和人员", .require⟩
theorem cases_121b064c85d5_24 : Cases norm_121b064c85d5_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　水务行政主管部门应当编制污泥处理处置规划，完善污泥处理利用设施布局，推动清淤底泥污染调查评估和分类处理，推进河道清淤底泥减量化、资源化利用。 -/
def norm_121b064c85d5_39 : Norm := ⟨"水务行政主管部门", "编制污泥处理处置规划，完善污泥处理利用设施布局，推动清淤底泥污染调查评估和分类处理，推进河道清淤底泥减量化、资源化利用", .require⟩
theorem cases_121b064c85d5_39 : Cases norm_121b064c85d5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　危险废物环境风险重点管控单位应当实施强制性清洁生产审核，采取有效措施减少危险废物的产生量，促进危险废物的资源化利用，降低危险废物的危害性。 -/
def norm_121b064c85d5_45 : Norm := ⟨"危险废物环境风险重点管控单位", "实施强制性清洁生产审核，采取有效措施减少危险废物的产生量，促进危险废物的资源化利用，降低危险废物的危害性", .require⟩
theorem cases_121b064c85d5_45 : Cases norm_121b064c85d5_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　产生危险废物的单位应当按照国家有关规定制定危险废物管理计划，建立危险废物管理台账，并通过国家、省危险废物信息管理系统依法申报危险废物的种类、产生量、流向、贮存、利用、处置等信息。 -/
def norm_121b064c85d5_47 : Norm := ⟨"产生危险废物的单位", "按照国家有关规定制定危险废物管理计划，建立危险废物管理台账，并通过国家、省危险废物信息管理系统依法申报危险废物的种类、产生量、流向、贮存、利用、处置等信息", .require⟩
theorem cases_121b064c85d5_47 : Cases norm_121b064c85d5_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　产生固体废物的单位应当落实危险废物鉴别的主体责任，按照规定主动开展危险废物鉴别，将鉴别结论在全国危险废物鉴别信息公开服务平台公开，根据鉴别结论依法纳入排污许可管理，并向所在地生态环境行政主管部门报告。 -/
def norm_121b064c85d5_48 : Norm := ⟨"产生固体废物的单位", "落实危险废物鉴别的主体责任，按照规定主动开展危险废物鉴别，将鉴别结论在全国危险废物鉴别信息公开服务平台公开，根据鉴别结论依法纳入排污许可管理，并向所在地生态环境行政主管部门报告", .require⟩
theorem cases_121b064c85d5_48 : Cases norm_121b064c85d5_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　生态环境行政主管部门应当统筹规划危险废物集中收集单位布局。 -/
def norm_121b064c85d5_50 : Norm := ⟨"生态环境行政主管部门", "统筹规划危险废物集中收集单位布局", .require⟩
theorem cases_121b064c85d5_50 : Cases norm_121b064c85d5_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　医疗卫生机构和医疗废物集中处置单位应当建立医疗废物管理台账，记录医疗废物的来源、种类、重量或者数量、交接时间、处置方法、最终去向以及经办人签名等内容。 -/
def norm_121b064c85d5_53 : Norm := ⟨"医疗卫生机构和医疗废物集中处置单位", "建立医疗废物管理台账，记录医疗废物的来源、种类、重量或者数量、交接时间、处置方法、最终去向以及经办人签名等内容", .require⟩
theorem cases_121b064c85d5_53 : Cases norm_121b064c85d5_53 .aligned .opposed := obligation _ _

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
-/
/- 原文节选　第五条　市人民政府应当加强对本市国土空间规划工作的领导，落实主体责任，统筹协调国土空间规划制定、实施和国土空间用途管制中的重大事项。 -/
def norm_569a40208a01_5 : Norm := ⟨"市人民政府", "加强对本市国土空间规划工作的领导，落实主体责任，统筹协调国土空间规划制定、实施和国土空间用途管制中的重大事项", .require⟩
theorem cases_569a40208a01_5 : Cases norm_569a40208a01_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　规划和自然资源行政主管部门应当加强对城市风貌的规划设计和控制引导，从整体平面和立体空间上统筹城市建筑布局。 -/
def norm_569a40208a01_28 : Norm := ⟨"规划和自然资源行政主管部门", "加强对城市风貌的规划设计和控制引导，从整体平面和立体空间上统筹城市建筑布局", .require⟩
theorem cases_569a40208a01_28 : Cases norm_569a40208a01_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　规划和自然资源行政主管部门应当依据详细规划出具规划条件。 -/
def norm_569a40208a01_37 : Norm := ⟨"规划和自然资源行政主管部门", "依据详细规划出具规划条件", .require⟩
theorem cases_569a40208a01_37 : Cases norm_569a40208a01_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　规划和自然资源行政主管部门应当加强对国土空间规划成果编制质量的监管，建立国土空间规划编制单位信用档案。 -/
def norm_569a40208a01_55 : Norm := ⟨"规划和自然资源行政主管部门", "加强对国土空间规划成果编制质量的监管，建立国土空间规划编制单位信用档案", .require⟩
theorem cases_569a40208a01_55 : Cases norm_569a40208a01_55 .aligned .opposed := obligation _ _

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
-/
/- 原文节选　第五条　市人民政府应当将国家公祭保障纳入国民经济和社会发展规划，加强对规划、建设、保护、管理、安全等重大事项的统筹协调。 -/
def norm_b818cb4a569f_5 : Norm := ⟨"市人民政府", "将国家公祭保障纳入国民经济和社会发展规划，加强对规划、建设、保护、管理、安全等重大事项的统筹协调", .require⟩
theorem cases_b818cb4a569f_5 : Cases norm_b818cb4a569f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当加强国家公祭场所的保护和管理，在侵华日军南京大屠杀遇难同胞纪念馆周边划定一定范围作为国家公祭场所管理区并公布。 -/
def norm_b818cb4a569f_19 : Norm := ⟨"市人民政府", "加强国家公祭场所的保护和管理，在侵华日军南京大屠杀遇难同胞纪念馆周边划定一定范围作为国家公祭场所管理区并公布", .require⟩
theorem cases_b818cb4a569f_19 : Cases norm_b818cb4a569f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　南京大屠杀遇难同胞丛葬地所在地的区人民政府应当加强对丛葬地的保护和管理工作，明确保护和管理单位，保持丛葬地庄严、肃穆、清静的环境和氛围。 -/
def norm_b818cb4a569f_22 : Norm := ⟨"南京大屠杀遇难同胞丛葬地所在地的区人民政府", "加强对丛葬地的保护和管理工作，明确保护和管理单位，保持丛葬地庄严、肃穆、清静的环境和氛围", .require⟩
theorem cases_b818cb4a569f_22 : Cases norm_b818cb4a569f_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当通过南京大屠杀史实的国际学术交流、史料巡回展览、民间交流活动等方式，做好对外宣传工作，推动国际和平城市建设，提升南京大屠杀史实的国际影响力，以史为鉴、面向未来，共同为人类和平作出贡献。 -/
def norm_b818cb4a569f_32 : Norm := ⟨"市人民政府", "通过南京大屠杀史实的国际学术交流、史料巡回展览、民间交流活动等方式，做好对外宣传工作，推动国际和平城市建设，提升南京大屠杀史实的国际影响力，以史为鉴、面向未来，共同为人类和平作出贡献", .require⟩
theorem cases_b818cb4a569f_32 : Cases norm_b818cb4a569f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市教育行政主管部门应当将国家公祭主题教育纳入本市中小学地方课程，组织教材编写。 -/
def norm_b818cb4a569f_34 : Norm := ⟨"市教育行政主管部门", "将国家公祭主题教育纳入本市中小学地方课程，组织教材编写", .require⟩
theorem cases_b818cb4a569f_34 : Cases norm_b818cb4a569f_34 .aligned .opposed := obligation _ _

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
-/
/- 原文节选　第六条　市人民政府应当组织文物等行政主管部门在地下文物重点保护区的基础上，对地下文物埋藏情况进行普查，经过勘查核实后划定不宜安排大中型建设项目的地下文物埋藏区，纳入城乡规划，并向社会公布。 -/
def norm_e5fb432bb24b_6 : Norm := ⟨"市人民政府", "组织文物等行政主管部门在地下文物重点保护区的基础上，对地下文物埋藏情况进行普查，经过勘查核实后划定不宜安排大中型建设项目的地下文物埋藏区，纳入城乡规划，并向社会公布", .require⟩
theorem cases_e5fb432bb24b_6 : Cases norm_e5fb432bb24b_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地下文物收藏展示单位应当在保证地下文物安全的前提下，采取适当方式向公众开放展示，普及地下文物保护的相关知识。 -/
def norm_e5fb432bb24b_28 : Norm := ⟨"地下文物收藏展示单位", "在保证地下文物安全的前提下，采取适当方式向公众开放展示，普及地下文物保护的相关知识", .require⟩
theorem cases_e5fb432bb24b_28 : Cases norm_e5fb432bb24b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　发展和改革行政主管部门应当向文物行政主管部门提供年度重大项目计划和政府投资项目计划。 -/
def norm_e5fb432bb24b_30 : Norm := ⟨"发展和改革行政主管部门", "向文物行政主管部门提供年度重大项目计划和政府投资项目计划", .require⟩
theorem cases_e5fb432bb24b_30 : Cases norm_e5fb432bb24b_30 .aligned .opposed := obligation _ _

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
-/
/- 原文节选　第二十九条　地名主管部门应当建立地名档案和地名数据库，按照地名公共服务的技术标准和规范，及时更新地名信息。 -/
def norm_607306b04582_29 : Norm := ⟨"地名主管部门", "建立地名档案和地名数据库，按照地名公共服务的技术标准和规范，及时更新地名信息", .require⟩
theorem cases_607306b04582_29 : Cases norm_607306b04582_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　地名主管部门应当根据社会发展需要组织开发地名公共产品，并向社会提供地名管理、地名问路、地名信息查询等公共服务。 -/
def norm_607306b04582_30 : Norm := ⟨"地名主管部门", "根据社会发展需要组织开发地名公共产品，并向社会提供地名管理、地名问路、地名信息查询等公共服务", .require⟩
theorem cases_607306b04582_30 : Cases norm_607306b04582_30 .aligned .opposed := obligation _ _

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
-/
/- 原文节选　第六条　各级人民政府应当建立健全最低生活保障管理机构及服务网络。 -/
def norm_70a9780dd790_6 : Norm := ⟨"各级人民政府", "建立健全最低生活保障管理机构及服务网络", .require⟩
theorem cases_70a9780dd790_6 : Cases norm_70a9780dd790_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　申请人所在单位和各有关行政管理部门应当配合管理机关和社区居民委员会、村民委员会做好调查工作。 -/
def norm_70a9780dd790_24 : Norm := ⟨"申请人所在单位和各有关行政管理部门", "配合管理机关和社区居民委员会、村民委员会做好调查工作", .require⟩
theorem cases_70a9780dd790_24 : Cases norm_70a9780dd790_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府及有关部门应当采取相关措施鼓励用工单位录用最低生活保障对象，帮助有劳动能力的最低生活保障对象实现就业和再就业。 -/
def norm_70a9780dd790_28 : Norm := ⟨"各级人民政府及有关部门", "采取相关措施鼓励用工单位录用最低生活保障对象，帮助有劳动能力的最低生活保障对象实现就业和再就业", .require⟩
theorem cases_70a9780dd790_28 : Cases norm_70a9780dd790_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　有关部门和单位应当落实最低生活保障对象在医疗、子女教育、住房等方面的社会救助政策，并在从事个体经营和减免有关费用方面给予照顾和扶持。 -/
def norm_70a9780dd790_29 : Norm := ⟨"有关部门和单位", "落实最低生活保障对象在医疗、子女教育、住房等方面的社会救助政策，并在从事个体经营和减免有关费用方面给予照顾和扶持", .require⟩
theorem cases_70a9780dd790_29 : Cases norm_70a9780dd790_29 .aligned .opposed := obligation _ _

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
-/
/- 原文节选　第三条　市人民政府应当加强对城市数字治理工作的组织领导，将其纳入国民经济和社会发展规划，健全和完善财政保障机制，研究部署城市数字治理工作中的重大事项。 -/
def norm_b209d5eb9e30_3 : Norm := ⟨"市人民政府", "加强对城市数字治理工作的组织领导，将其纳入国民经济和社会发展规划，健全和完善财政保障机制，研究部署城市数字治理工作中的重大事项", .require⟩
theorem cases_b209d5eb9e30_3 : Cases norm_b209d5eb9e30_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　市人民政府及其有关部门应当加强与南京都市圈、长三角等区域其他城市数据领域合作，协同建立数据共享机制，共同促进电子证照等跨区域互认互通，强化城市间创新链、产业链、人才链的深度融合，逐步形成数字治理高效协同、数字服务普惠共享、数字产业融合创新的数字生态。 -/
def norm_b209d5eb9e30_4 : Norm := ⟨"市人民政府及其有关部门", "加强与南京都市圈、长三角等区域其他城市数据领域合作，协同建立数据共享机制，共同促进电子证照等跨区域互认互通，强化城市间创新链、产业链、人才链的深度融合，逐步形成数字治理高效协同、数字服务普惠共享、数字产业融合创新的数字生态", .require⟩
theorem cases_b209d5eb9e30_4 : Cases norm_b209d5eb9e30_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市数据主管部门应当按照统一规划、统一架构、统一标准、统一运维的要求，统筹建设城市运行和治理智能中枢，推进算力以及人工智能训练推理平台的集约建设，实现共性组件、算法、模型等统一集成部署，并将智能中枢共性能力纳入数字资源共享清单。 -/
def norm_b209d5eb9e30_6 : Norm := ⟨"市数据主管部门", "按照统一规划、统一架构、统一标准、统一运维的要求，统筹建设城市运行和治理智能中枢，推进算力以及人工智能训练推理平台的集约建设，实现共性组件、算法、模型等统一集成部署，并将智能中枢共性能力纳入数字资源共享清单", .require⟩
theorem cases_b209d5eb9e30_6 : Cases norm_b209d5eb9e30_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市规划和自然资源主管部门应当及时获取、处理、更新基础地理信息数据，通过时空大数据等基础平台向社会提供地理信息公共服务。 -/
def norm_b209d5eb9e30_8 : Norm := ⟨"市规划和自然资源主管部门", "及时获取、处理、更新基础地理信息数据，通过时空大数据等基础平台向社会提供地理信息公共服务", .require⟩
theorem cases_b209d5eb9e30_8 : Cases norm_b209d5eb9e30_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　数据主管部门应当推动公共数据及时汇聚、回流等工作。 -/
def norm_b209d5eb9e30_10 : Norm := ⟨"数据主管部门", "推动公共数据及时汇聚、回流等工作", .require⟩
theorem cases_b209d5eb9e30_10 : Cases norm_b209d5eb9e30_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　数据主管部门应当会同有关部门加强公共数据质量监督管理，对公共数据质量进行动态监测和评价。 -/
def norm_b209d5eb9e30_11 : Norm := ⟨"数据主管部门", "会同有关部门加强公共数据质量监督管理，对公共数据质量进行动态监测和评价", .require⟩
theorem cases_b209d5eb9e30_11 : Cases norm_b209d5eb9e30_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市数据主管部门应当会同有关部门建立自然人、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，市级各行业主管部门负责本行业本领域主题库建设。 -/
def norm_b209d5eb9e30_12 : Norm := ⟨"市数据主管部门", "会同有关部门建立自然人、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，市级各行业主管部门负责本行业本领域主题库建设", .require⟩
theorem cases_b209d5eb9e30_12 : Cases norm_b209d5eb9e30_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当推动建立城市运行重大事件综合指挥调度机制。 -/
def norm_b209d5eb9e30_18 : Norm := ⟨"市人民政府", "推动建立城市运行重大事件综合指挥调度机制", .require⟩
theorem cases_b209d5eb9e30_18 : Cases norm_b209d5eb9e30_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　有关部门应当充分利用数字孪生、人工智能等技术，发布城市各领域运行相关动态，引导和支持社会团体、企业事业单位和社会公众依法参与城市治理活动，形成共建共治共享的城市数字治理新格局。 -/
def norm_b209d5eb9e30_20 : Norm := ⟨"有关部门", "充分利用数字孪生、人工智能等技术，发布城市各领域运行相关动态，引导和支持社会团体、企业事业单位和社会公众依法参与城市治理活动，形成共建共治共享的城市数字治理新格局", .require⟩
theorem cases_b209d5eb9e30_20 : Cases norm_b209d5eb9e30_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市数据主管部门应当会同有关部门统筹发展与安全，按照国家、省有关规定完善落实数据分类分级保护制度，制定本市重要数据目录和数据流通负面清单，构建风险监测、评估、预警和处置等风险控制机制。 -/
def norm_b209d5eb9e30_23 : Norm := ⟨"市数据主管部门", "会同有关部门统筹发展与安全，按照国家、省有关规定完善落实数据分类分级保护制度，制定本市重要数据目录和数据流通负面清单，构建风险监测、评估、预警和处置等风险控制机制", .require⟩
theorem cases_b209d5eb9e30_23 : Cases norm_b209d5eb9e30_23 .aligned .opposed := obligation _ _

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
-/
/- 原文节选　第十五条　事业单位应当在其职责范围内参与社会服务，发挥示范作用，满足社会发展需求。 -/
def norm_d8a6dd6de064_15 : Norm := ⟨"事业单位", "在其职责范围内参与社会服务，发挥示范作用，满足社会发展需求", .require⟩
theorem cases_d8a6dd6de064_15 : Cases norm_d8a6dd6de064_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当为公众参与城市治理提供物质和制度保障。 -/
def norm_d8a6dd6de064_19 : Norm := ⟨"各级人民政府", "为公众参与城市治理提供物质和制度保障", .require⟩
theorem cases_d8a6dd6de064_19 : Cases norm_d8a6dd6de064_19 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　交通运输行政主管部门应当科学、合理设计公交运营线路，方便市民出行。 -/
def norm_d8a6dd6de064_41 : Norm := ⟨"交通运输行政主管部门", "科学、合理设计公交运营线路，方便市民出行", .require⟩
theorem cases_d8a6dd6de064_41 : Cases norm_d8a6dd6de064_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当合理调控机动车规模，通过行政管理、经济杠杆等方式引导机动车停放。 -/
def norm_d8a6dd6de064_43 : Norm := ⟨"市人民政府", "合理调控机动车规模，通过行政管理、经济杠杆等方式引导机动车停放", .require⟩
theorem cases_d8a6dd6de064_43 : Cases norm_d8a6dd6de064_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市管理行政主管部门应当组织建立城市公共停车信息系统，并向社会实时公布停车信息。 -/
def norm_d8a6dd6de064_46 : Norm := ⟨"城市管理行政主管部门", "组织建立城市公共停车信息系统，并向社会实时公布停车信息", .require⟩
theorem cases_d8a6dd6de064_46 : Cases norm_d8a6dd6de064_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　政府及其城市管理相关部门应当根据有关法律、法规、规章、上级人民政府及其有关部门的应急预案以及本地区的实际情况，制定相应的城市管理突发事件应急预案，并组织开展应急知识的宣传普及活动和必要的应急演练。 -/
def norm_d8a6dd6de064_54 : Norm := ⟨"政府及其城市管理相关部门", "根据有关法律、法规、规章、上级人民政府及其有关部门的应急预案以及本地区的实际情况，制定相应的城市管理突发事件应急预案，并组织开展应急知识的宣传普及活动和必要的应急演练", .require⟩
theorem cases_d8a6dd6de064_54 : Cases norm_d8a6dd6de064_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　城市管理行政主管部门应当通过招投标等方式，确定生活垃圾经营性清扫、收集、运输服务单位，并签订相关经营协议。 -/
def norm_d8a6dd6de064_57 : Norm := ⟨"城市管理行政主管部门", "通过招投标等方式，确定生活垃圾经营性清扫、收集、运输服务单位，并签订相关经营协议", .require⟩
theorem cases_d8a6dd6de064_57 : Cases norm_d8a6dd6de064_57 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　城市管理相关部门应当依照法律规定采用直接送达、留置送达、邮寄送达和公告送达等方式送达法律文书。 -/
def norm_d8a6dd6de064_75 : Norm := ⟨"城市管理相关部门", "依照法律规定采用直接送达、留置送达、邮寄送达和公告送达等方式送达法律文书", .require⟩
theorem cases_d8a6dd6de064_75 : Cases norm_d8a6dd6de064_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　各级人民政府应当每年向本级人民代表大会常务委员会或者镇人民代表大会报告城市治理的实施情况，并接受其监督。 -/
def norm_d8a6dd6de064_76 : Norm := ⟨"各级人民政府", "每年向本级人民代表大会常务委员会或者镇人民代表大会报告城市治理的实施情况，并接受其监督", .require⟩
theorem cases_d8a6dd6de064_76 : Cases norm_d8a6dd6de064_76 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　城市管理相关部门应当接受舆论监督，对新闻媒体反映的情况和问题，及时调查核实，依法作出处理，并将调查结果和处理结果向社会公布。 -/
def norm_d8a6dd6de064_79 : Norm := ⟨"城市管理相关部门", "接受舆论监督，对新闻媒体反映的情况和问题，及时调查核实，依法作出处理，并将调查结果和处理结果向社会公布", .require⟩
theorem cases_d8a6dd6de064_79 : Cases norm_d8a6dd6de064_79 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　城市管理相关部门应当主动公开其职责范围、执法依据、执法程序、执法标准和监督方式等，接受社会监督。 -/
def norm_d8a6dd6de064_80 : Norm := ⟨"城市管理相关部门", "主动公开其职责范围、执法依据、执法程序、执法标准和监督方式等，接受社会监督", .require⟩
theorem cases_d8a6dd6de064_80 : Cases norm_d8a6dd6de064_80 .aligned .opposed := obligation _ _

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
-/
/- 原文节选　第十条　规划行政主管部门应当会同绿化行政主管部门，根据控制性详细规划、城市绿地系统规划，确定各类城市绿地范围的控制线（以下称绿线），报市人民政府批准后向社会公布。 -/
def norm_6b6011b9f5ed_10 : Norm := ⟨"规划行政主管部门", "会同绿化行政主管部门，根据控制性详细规划、城市绿地系统规划，确定各类城市绿地范围的控制线（以下称绿线），报市人民政府批准后向社会公布", .require⟩
theorem cases_6b6011b9f5ed_10 : Cases norm_6b6011b9f5ed_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自改变城市绿地性质。 -/
def norm_6b6011b9f5ed_28 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地性质", .forbid⟩
theorem cases_6b6011b9f5ed_28 : Cases norm_6b6011b9f5ed_28 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　市绿化行政主管部门应当制定城市绿化养护技术规范，根据社会发展情况进行修订，并对城市绿化保护和管理工作进行检查、监督和指导。 -/
def norm_6b6011b9f5ed_41 : Norm := ⟨"市绿化行政主管部门", "制定城市绿化养护技术规范，根据社会发展情况进行修订，并对城市绿化保护和管理工作进行检查、监督和指导", .require⟩
theorem cases_6b6011b9f5ed_41 : Cases norm_6b6011b9f5ed_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　绿化行政主管部门应当组织力量加强城市绿化的科学研究，推广先进技术，培育和引进优良品种，优化植物配置，建设总量适宜、分布合理、植物多样、景观优美的城市绿化系统。 -/
def norm_6b6011b9f5ed_42 : Norm := ⟨"绿化行政主管部门", "组织力量加强城市绿化的科学研究，推广先进技术，培育和引进优良品种，优化植物配置，建设总量适宜、分布合理、植物多样、景观优美的城市绿化系统", .require⟩
theorem cases_6b6011b9f5ed_42 : Cases norm_6b6011b9f5ed_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　绿化行政主管部门应当会同相关部门建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警预防控制体系，加强绿化植物的检疫和有害生物防治。 -/
def norm_6b6011b9f5ed_43 : Norm := ⟨"绿化行政主管部门", "会同相关部门建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警预防控制体系，加强绿化植物的检疫和有害生物防治", .require⟩
theorem cases_6b6011b9f5ed_43 : Cases norm_6b6011b9f5ed_43 .aligned .opposed := obligation _ _

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
-/
/- 原文节选　第六条　任何单位和个人不得擅自占用城市道路设施。 -/
def norm_bb4c8abab332_6 : Norm := ⟨"任何单位和个人", "擅自占用城市道路设施", .forbid⟩
theorem cases_bb4c8abab332_6 : Cases norm_bb4c8abab332_6 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　占用单位和个人不得损坏城市道路设施。 -/
def norm_bb4c8abab332_13 : Norm := ⟨"占用单位和个人", "损坏城市道路设施", .forbid⟩
theorem cases_bb4c8abab332_13 : Cases norm_bb4c8abab332_13 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　城市道路设施维修养护单位应当按照国家、省颁发的道路桥梁养护操作规程和技术标准进行日常维护，确保城市道路设施处于完好状态。 -/
def norm_bb4c8abab332_22 : Norm := ⟨"城市道路设施维修养护单位", "按照国家、省颁发的道路桥梁养护操作规程和技术标准进行日常维护，确保城市道路设施处于完好状态", .require⟩
theorem cases_bb4c8abab332_22 : Cases norm_bb4c8abab332_22 .aligned .opposed := obligation _ _

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当履行防治大气污染的法定义务，采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_7be9f2a3a457_6 : Norm := ⟨"企业事业单位和其他生产经营者", "履行防治大气污染的法定义务，采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_7be9f2a3a457_6 : Cases norm_7be9f2a3a457_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当加强与周边地区大气污染联合防控工作，推进大气污染防治区域协作和应急联动。 -/
def norm_7be9f2a3a457_7 : Norm := ⟨"市人民政府", "加强与周边地区大气污染联合防控工作，推进大气污染防治区域协作和应急联动", .require⟩
theorem cases_7be9f2a3a457_7 : Cases norm_7be9f2a3a457_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当根据国家环境空气质量标准和要求，确定本市大气环境质量改善目标，根据国家和省要求编制大气环境质量限期达标规划并按照程序报备。 -/
def norm_7be9f2a3a457_10 : Norm := ⟨"市人民政府", "根据国家环境空气质量标准和要求，确定本市大气环境质量改善目标，根据国家和省要求编制大气环境质量限期达标规划并按照程序报备", .require⟩
theorem cases_7be9f2a3a457_10 : Cases norm_7be9f2a3a457_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境主管部门和有关部门应当依法将大气环境违法信息纳入本市信用信息系统。 -/
def norm_7be9f2a3a457_23 : Norm := ⟨"生态环境主管部门和有关部门", "依法将大气环境违法信息纳入本市信用信息系统", .require⟩
theorem cases_7be9f2a3a457_23 : Cases norm_7be9f2a3a457_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当划定高污染燃料禁燃区，报省生态环境主管部门备案并向社会公布。 -/
def norm_7be9f2a3a457_25 : Norm := ⟨"市人民政府", "划定高污染燃料禁燃区，报省生态环境主管部门备案并向社会公布", .require⟩
theorem cases_7be9f2a3a457_25 : Cases norm_7be9f2a3a457_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　石油化工企业应当加强可燃性气体的回收。 -/
def norm_7be9f2a3a457_27 : Norm := ⟨"石油化工企业", "加强可燃性气体的回收", .require⟩
theorem cases_7be9f2a3a457_27 : Cases norm_7be9f2a3a457_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设单位应当在招标文件和施工承包合同中明确施工单位防治扬尘污染的责任，将防治扬尘污染的费用列入工程造价，并督促施工单位按照生态环境影响报告书、生态环境影响报告表审批决定的要求落实扬尘污染防治措施。 -/
def norm_7be9f2a3a457_39 : Norm := ⟨"建设单位", "在招标文件和施工承包合同中明确施工单位防治扬尘污染的责任，将防治扬尘污染的费用列入工程造价，并督促施工单位按照生态环境影响报告书、生态环境影响报告表审批决定的要求落实扬尘污染防治措施", .require⟩
theorem cases_7be9f2a3a457_39 : Cases norm_7be9f2a3a457_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　绿化园林主管部门应当将扬尘污染防治要求纳入绿化建设和养护技术规范。 -/
def norm_7be9f2a3a457_41 : Norm := ⟨"绿化园林主管部门", "将扬尘污染防治要求纳入绿化建设和养护技术规范", .require⟩
theorem cases_7be9f2a3a457_41 : Cases norm_7be9f2a3a457_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　主要使用财政资金的单位应当采购低挥发性有机物含量的产品。 -/
def norm_7be9f2a3a457_47 : Norm := ⟨"主要使用财政资金的单位", "采购低挥发性有机物含量的产品", .require⟩
theorem cases_7be9f2a3a457_47 : Cases norm_7be9f2a3a457_47 .aligned .opposed := obligation _ _

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
-/
/- 原文节选　第四条　市人民政府应当加强对风景名胜区保护管理工作的领导，依法将风景名胜区保护、利用和管理纳入全市国民经济和社会发展规划，加大要素投入，加强风景名胜区相关工作的组织和协调，研究解决重大事项。 -/
def norm_76c6519fcf02_4 : Norm := ⟨"市人民政府", "加强对风景名胜区保护管理工作的领导，依法将风景名胜区保护、利用和管理纳入全市国民经济和社会发展规划，加大要素投入，加强风景名胜区相关工作的组织和协调，研究解决重大事项", .require⟩
theorem cases_76c6519fcf02_4 : Cases norm_76c6519fcf02_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　秦淮区人民政府应当会同市相关行政主管部门根据风景名胜区总体规划、详细规划，组织编制风景名胜区夜景照明、旅游交通、产业发展等专项规划，保护风景名胜区总体风貌和景观特色。 -/
def norm_76c6519fcf02_11 : Norm := ⟨"秦淮区人民政府", "会同市相关行政主管部门根据风景名胜区总体规划、详细规划，组织编制风景名胜区夜景照明、旅游交通、产业发展等专项规划，保护风景名胜区总体风貌和景观特色", .require⟩
theorem cases_76c6519fcf02_11 : Cases norm_76c6519fcf02_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　秦淮区人民政府应当加强智慧景区建设，利用互联网、大数据、云计算、人工智能等新技术做好客流疏导、智慧停车等景区管理工作，提高旅游服务标准化、智能化水平。 -/
def norm_76c6519fcf02_18 : Norm := ⟨"秦淮区人民政府", "加强智慧景区建设，利用互联网、大数据、云计算、人工智能等新技术做好客流疏导、智慧停车等景区管理工作，提高旅游服务标准化、智能化水平", .require⟩
theorem cases_76c6519fcf02_18 : Cases norm_76c6519fcf02_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　秦淮区人民政府应当设立风景名胜区保护资金。 -/
def norm_76c6519fcf02_20 : Norm := ⟨"秦淮区人民政府", "设立风景名胜区保护资金", .require⟩
theorem cases_76c6519fcf02_20 : Cases norm_76c6519fcf02_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　风景名胜区管理机构应当实施风景名胜资源保护制度，对风景名胜资源进行调查、确认、登记，收集文字、图片、音像等相关资料和实物，并建立档案库、数据库。 -/
def norm_76c6519fcf02_21 : Norm := ⟨"风景名胜区管理机构", "实施风景名胜资源保护制度，对风景名胜资源进行调查、确认、登记，收集文字、图片、音像等相关资料和实物，并建立档案库、数据库", .require⟩
theorem cases_76c6519fcf02_21 : Cases norm_76c6519fcf02_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　风景名胜区管理机构应当以儒学思想与科举文化、民俗文化等传统文化为内涵，以大报恩寺遗址、大成殿、江南贡院等人文资源为载体，挖掘风景名胜区人文资源，拓展本土民间艺术市场发展空间，建设集旅游观光、美食购物、休闲体验、科普教育、节庆活动等功能于一体的城市型风景名胜区。 -/
def norm_76c6519fcf02_29 : Norm := ⟨"风景名胜区管理机构", "以儒学思想与科举文化、民俗文化等传统文化为内涵，以大报恩寺遗址、大成殿、江南贡院等人文资源为载体，挖掘风景名胜区人文资源，拓展本土民间艺术市场发展空间，建设集旅游观光、美食购物、休闲体验、科普教育、节庆活动等功能于一体的城市型风景名胜区", .require⟩
theorem cases_76c6519fcf02_29 : Cases norm_76c6519fcf02_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　风景名胜区管理机构应当根据秦淮河以及河道两岸风景名胜资源分布状况，结合风景名胜区民间传说、历史掌故等，设计风景名胜区水上游览线路，发展水上旅游。 -/
def norm_76c6519fcf02_30 : Norm := ⟨"风景名胜区管理机构", "根据秦淮河以及河道两岸风景名胜资源分布状况，结合风景名胜区民间传说、历史掌故等，设计风景名胜区水上游览线路，发展水上旅游", .require⟩
theorem cases_76c6519fcf02_30 : Cases norm_76c6519fcf02_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　风景名胜区管理机构应当制定符合特色街区历史文化风貌和底蕴的夜景照明旅游路线图，做好夜游灯光亮化，完善夜间标识指引、休闲设施等配套设施建设，组织、支持开展夜间主题商业文化活动。 -/
def norm_76c6519fcf02_34 : Norm := ⟨"风景名胜区管理机构", "制定符合特色街区历史文化风貌和底蕴的夜景照明旅游路线图，做好夜游灯光亮化，完善夜间标识指引、休闲设施等配套设施建设，组织、支持开展夜间主题商业文化活动", .require⟩
theorem cases_76c6519fcf02_34 : Cases norm_76c6519fcf02_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　秦淮区人民政府应当根据风景名胜区特色街区规划，制定特色街区经营管理规定和风景名胜区容貌标准，明确产业导向，优化业态发展环境。 -/
def norm_76c6519fcf02_36 : Norm := ⟨"秦淮区人民政府", "根据风景名胜区特色街区规划，制定特色街区经营管理规定和风景名胜区容貌标准，明确产业导向，优化业态发展环境", .require⟩
theorem cases_76c6519fcf02_36 : Cases norm_76c6519fcf02_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　风景名胜区管理机构应当加强政务服务，会同相关行政主管部门加强对申请人依法依规开展经营活动的宣传、指导和监督，引导业态健康发展。 -/
def norm_76c6519fcf02_37 : Norm := ⟨"风景名胜区管理机构", "加强政务服务，会同相关行政主管部门加强对申请人依法依规开展经营活动的宣传、指导和监督，引导业态健康发展", .require⟩
theorem cases_76c6519fcf02_37 : Cases norm_76c6519fcf02_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　风景名胜区管理机构应当会同有关行政主管部门依法规范房屋租赁市场秩序。 -/
def norm_76c6519fcf02_39 : Norm := ⟨"风景名胜区管理机构", "会同有关行政主管部门依法规范房屋租赁市场秩序", .require⟩
theorem cases_76c6519fcf02_39 : Cases norm_76c6519fcf02_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　秦淮区人民政府应当加强特色街区品牌营销和知识产权保护，建设诚信示范街区。 -/
def norm_76c6519fcf02_41 : Norm := ⟨"秦淮区人民政府", "加强特色街区品牌营销和知识产权保护，建设诚信示范街区", .require⟩
theorem cases_76c6519fcf02_41 : Cases norm_76c6519fcf02_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　秦淮区人民政府应当会同有关部门和单位制定风景名胜区各类突发事件的应急预案。 -/
def norm_76c6519fcf02_45 : Norm := ⟨"秦淮区人民政府", "会同有关部门和单位制定风景名胜区各类突发事件的应急预案", .require⟩
theorem cases_76c6519fcf02_45 : Cases norm_76c6519fcf02_45 .aligned .opposed := obligation _ _

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
-/
/- 原文节选　第二十条　奖励见义勇为人员应当公开进行。 -/
def norm_7f7dfbdd987e_20 : Norm := ⟨"奖励见义勇为人员", "公开进行", .require⟩
theorem cases_7f7dfbdd987e_20 : Cases norm_7f7dfbdd987e_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　住房保障和房产行政主管部门应当按照相关规定帮助符合条件的见义勇为人员家庭解决住房困难。 -/
def norm_7f7dfbdd987e_31 : Norm := ⟨"住房保障和房产行政主管部门", "按照相关规定帮助符合条件的见义勇为人员家庭解决住房困难", .require⟩
theorem cases_7f7dfbdd987e_31 : Cases norm_7f7dfbdd987e_31 .aligned .opposed := obligation _ _

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
-/
/- 原文节选　第六条　统计部门应当建立健全妇女发展状况统计制度，完善分性别统计监测指标体系。 -/
def norm_b4f23f7b5c93_6 : Norm := ⟨"统计部门", "建立健全妇女发展状况统计制度，完善分性别统计监测指标体系", .require⟩
theorem cases_b4f23f7b5c93_6 : Cases norm_b4f23f7b5c93_6 .aligned .opposed := obligation _ _

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
-/
/- 原文节选　第十六条　生产经营单位应当依照相关规定设置安全总监。 -/
def norm_6ccc1caf355f_16 : Norm := ⟨"生产经营单位", "依照相关规定设置安全总监", .require⟩
theorem cases_6ccc1caf355f_16 : Cases norm_6ccc1caf355f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营单位应当根据本单位岗位的性质、特点和具体工作内容建立健全全员安全生产责任制，明确各层级、各岗位的责任人员、责任内容、责任范围和考核要求，建立包括全体人员和全部生产经营活动的责任体系。 -/
def norm_6ccc1caf355f_17 : Norm := ⟨"生产经营单位", "根据本单位岗位的性质、特点和具体工作内容建立健全全员安全生产责任制，明确各层级、各岗位的责任人员、责任内容、责任范围和考核要求，建立包括全体人员和全部生产经营活动的责任体系", .require⟩
theorem cases_6ccc1caf355f_17 : Cases norm_6ccc1caf355f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营单位应当建立健全并落实安全风险分级管控制度，根据生产经营过程中发生生产安全事故的可能性和后果的严重程度，进行安全风险辨识、评估和分级，按照风险等级建立安全风险管控清单，落实管控措施。 -/
def norm_6ccc1caf355f_18 : Norm := ⟨"生产经营单位", "建立健全并落实安全风险分级管控制度，根据生产经营过程中发生生产安全事故的可能性和后果的严重程度，进行安全风险辨识、评估和分级，按照风险等级建立安全风险管控清单，落实管控措施", .require⟩
theorem cases_6ccc1caf355f_18 : Cases norm_6ccc1caf355f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当建立健全并落实生产安全事故隐患排查治理制度，定期组织排查本单位的事故隐患，通过相关信息系统如实记录事故隐患排查治理情况，并向从业人员通报。 -/
def norm_6ccc1caf355f_20 : Norm := ⟨"生产经营单位", "建立健全并落实生产安全事故隐患排查治理制度，定期组织排查本单位的事故隐患，通过相关信息系统如实记录事故隐患排查治理情况，并向从业人员通报", .require⟩
theorem cases_6ccc1caf355f_20 : Cases norm_6ccc1caf355f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　生产经营单位应当按照危险化学品经营许可证载明的经营方式开展生产经营活动。 -/
def norm_6ccc1caf355f_29 : Norm := ⟨"生产经营单位", "按照危险化学品经营许可证载明的经营方式开展生产经营活动", .require⟩
theorem cases_6ccc1caf355f_29 : Cases norm_6ccc1caf355f_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　应急管理行政主管部门应当会同其他负有安全生产监督管理职责的部门建立安全生产联合执法工作机制，按照各自职责和监督检查计划，在安全生产重点领域开展跨部门联合执法，共同确定重点监督检查对象，及时查处安全生产违法行为。 -/
def norm_6ccc1caf355f_43 : Norm := ⟨"应急管理行政主管部门", "会同其他负有安全生产监督管理职责的部门建立安全生产联合执法工作机制，按照各自职责和监督检查计划，在安全生产重点领域开展跨部门联合执法，共同确定重点监督检查对象，及时查处安全生产违法行为", .require⟩
theorem cases_6ccc1caf355f_43 : Cases norm_6ccc1caf355f_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，如实记录生产经营单位及其有关从业人员安全生产违法行为信息，并纳入本市企业信用信息系统。 -/
def norm_6ccc1caf355f_44 : Norm := ⟨"负有安全生产监督管理职责的部门", "建立安全生产违法行为信息库，如实记录生产经营单位及其有关从业人员安全生产违法行为信息，并纳入本市企业信用信息系统", .require⟩
theorem cases_6ccc1caf355f_44 : Cases norm_6ccc1caf355f_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市应急管理行政主管部门应当组织建立全市统一的安全生产监督管理平台，对涉及安全生产的各类基础信息以及风险分级管控、隐患排查治理、重大危险源管理、危险化学品全产业链管理、应急救援、事故调查与处理、行政执法、安全生产信用等信息资源进行优化整合和应用，提升本市安全生产监督管理水平。 -/
def norm_6ccc1caf355f_45 : Norm := ⟨"市应急管理行政主管部门", "组织建立全市统一的安全生产监督管理平台，对涉及安全生产的各类基础信息以及风险分级管控、隐患排查治理、重大危险源管理、危险化学品全产业链管理、应急救援、事故调查与处理、行政执法、安全生产信用等信息资源进行优化整合和应用，提升本市安全生产监督管理水平", .require⟩
theorem cases_6ccc1caf355f_45 : Cases norm_6ccc1caf355f_45 .aligned .opposed := obligation _ _

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
-/
/- 原文节选　第九条　家政服务机构应当建立健全工作档案管理、服务质量跟踪管理、投诉处理等内部管理制度，在其经营场所显著位置公示相关证照，公开服务项目、收费标准和投诉监督电话等服务信息。 -/
def norm_592ed8f3fb06_9 : Norm := ⟨"家政服务机构", "建立健全工作档案管理、服务质量跟踪管理、投诉处理等内部管理制度，在其经营场所显著位置公示相关证照，公开服务项目、收费标准和投诉监督电话等服务信息", .require⟩
theorem cases_592ed8f3fb06_9 : Cases norm_592ed8f3fb06_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　员工制家政服务机构应当依法与招用的家政服务人员订立劳动合同，建立劳动关系，按时足额缴纳城镇职工社会保险费。 -/
def norm_592ed8f3fb06_12 : Norm := ⟨"员工制家政服务机构", "依法与招用的家政服务人员订立劳动合同，建立劳动关系，按时足额缴纳城镇职工社会保险费", .require⟩
theorem cases_592ed8f3fb06_12 : Cases norm_592ed8f3fb06_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　消费者应当按照合同约定为家政服务人员提供工作和生活条件，保障家政服务人员休息的权利，按时足额支付服务报酬。 -/
def norm_592ed8f3fb06_18 : Norm := ⟨"消费者", "按照合同约定为家政服务人员提供工作和生活条件，保障家政服务人员休息的权利，按时足额支付服务报酬", .require⟩
theorem cases_592ed8f3fb06_18 : Cases norm_592ed8f3fb06_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人力资源和社会保障主管部门应当会同教育、商务、工会、共青团、妇联等部门和单位建立适应家政服务业发展的职业培训、技能等级认定和技能提升补贴等机制，制定家政培训项目，并将其纳入培训需求指导目录，结合实际开展家政服务人员职业技能、家政服务经理人等培训，加强对家政职业培训和技能等级认定的监督管理。 -/
def norm_592ed8f3fb06_26 : Norm := ⟨"市人力资源和社会保障主管部门", "会同教育、商务、工会、共青团、妇联等部门和单位建立适应家政服务业发展的职业培训、技能等级认定和技能提升补贴等机制，制定家政培训项目，并将其纳入培训需求指导目录，结合实际开展家政服务人员职业技能、家政服务经理人等培训，加强对家政职业培训和技能等级认定的监督管理", .require⟩
theorem cases_592ed8f3fb06_26 : Cases norm_592ed8f3fb06_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　统计等主管部门应当建立家政服务统计调查机制，加强家政服务统计调查工作，及时统计家政服务总体规模、行业结构、经济社会效益等基础数据，准确反映本市家政服务业发展状况。 -/
def norm_592ed8f3fb06_30 : Norm := ⟨"统计等主管部门", "建立家政服务统计调查机制，加强家政服务统计调查工作，及时统计家政服务总体规模、行业结构、经济社会效益等基础数据，准确反映本市家政服务业发展状况", .require⟩
theorem cases_592ed8f3fb06_30 : Cases norm_592ed8f3fb06_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　家政服务行业组织应当依据章程，培育家政服务领军人才和机构，推荐服务机构和服务人员参与行业评优、评先活动，推进家政服务行业树立良好的社会形象。 -/
def norm_592ed8f3fb06_31 : Norm := ⟨"家政服务行业组织", "依据章程，培育家政服务领军人才和机构，推荐服务机构和服务人员参与行业评优、评先活动，推进家政服务行业树立良好的社会形象", .require⟩
theorem cases_592ed8f3fb06_31 : Cases norm_592ed8f3fb06_31 .aligned .opposed := obligation _ _

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
-/
/- 原文节选　第五条　市司法行政部门应当编制律师行业发展专项规划，指导、监督律师履行社会责任，依法支持律师执业。 -/
def norm_b837f99564d0_5 : Norm := ⟨"市司法行政部门", "编制律师行业发展专项规划，指导、监督律师履行社会责任，依法支持律师执业", .require⟩
theorem cases_b837f99564d0_5 : Cases norm_b837f99564d0_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　律师协会应当加强行业自律管理，制定相关行业规范和惩戒规则，组织、引导律师履行社会责任，保障律师依法执业，维护律师合法权益。 -/
def norm_b837f99564d0_6 : Norm := ⟨"律师协会", "加强行业自律管理，制定相关行业规范和惩戒规则，组织、引导律师履行社会责任，保障律师依法执业，维护律师合法权益", .require⟩
theorem cases_b837f99564d0_6 : Cases norm_b837f99564d0_6 .aligned .opposed := obligation _ _

end LocalLaw.Duty
