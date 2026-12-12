import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
-/
/- 原文节选　第七条　各级人民政府及其相关部门应当加强生活垃圾源头减量、全程分类管理、资源化利用的宣传教育，采用多种方式普及生活垃圾分类知识，引导市民养成生活垃圾分类习惯。 -/
def norm_5792722dfe78_7 : Norm := ⟨"各级人民政府及其相关部门", "加强生活垃圾源头减量、全程分类管理、资源化利用的宣传教育，采用多种方式普及生活垃圾分类知识，引导市民养成生活垃圾分类习惯", .require⟩
theorem cases_5792722dfe78_7 : Cases norm_5792722dfe78_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当按照国家和省有关规定，对在生活垃圾源头减量与分类工作中做出突出贡献的单位和个人给予奖励。 -/
def norm_5792722dfe78_9 : Norm := ⟨"各级人民政府", "按照国家和省有关规定，对在生活垃圾源头减量与分类工作中做出突出贡献的单位和个人给予奖励", .require⟩
theorem cases_5792722dfe78_9 : Cases norm_5792722dfe78_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　企业应当遵守国家标准的强制性要求和清洁生产的规定，优先选择使用易回收、易拆解、易降解、无毒无害的材料和设计方案，生产废弃物少、可循环利用的产品。 -/
def norm_5792722dfe78_11 : Norm := ⟨"企业", "遵守国家标准的强制性要求和清洁生产的规定，优先选择使用易回收、易拆解、易降解、无毒无害的材料和设计方案，生产废弃物少、可循环利用的产品", .require⟩
theorem cases_5792722dfe78_11 : Cases norm_5792722dfe78_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　使用财政资金的单位应当带头使用有利于环境保护的产品、设备和设施，提高再生纸的使用比例，减少使用一次性办公用品。 -/
def norm_5792722dfe78_15 : Norm := ⟨"使用财政资金的单位", "带头使用有利于环境保护的产品、设备和设施，提高再生纸的使用比例，减少使用一次性办公用品", .require⟩
theorem cases_5792722dfe78_15 : Cases norm_5792722dfe78_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　餐饮经营者应当将制止餐饮浪费纳入餐饮生产、加工、服务全过程，在明显位置设置提示牌，提示消费者适量点餐、剩餐打包，减少餐饮垃圾产生量。 -/
def norm_5792722dfe78_17 : Norm := ⟨"餐饮经营者", "将制止餐饮浪费纳入餐饮生产、加工、服务全过程，在明显位置设置提示牌，提示消费者适量点餐、剩餐打包，减少餐饮垃圾产生量", .require⟩
theorem cases_5792722dfe78_17 : Cases norm_5792722dfe78_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　再生资源回收经营者应当通过固定站点、定时定点、上门服务等方式依法开展回收业务。 -/
def norm_5792722dfe78_19 : Norm := ⟨"再生资源回收经营者", "通过固定站点、定时定点、上门服务等方式依法开展回收业务", .require⟩
theorem cases_5792722dfe78_19 : Cases norm_5792722dfe78_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市城市管理部门应当会同有关部门制定生活垃圾分类技术规范，编制分类操作指南，明确生活垃圾分类的标识、投放规则、收集容器设置要求等内容，并向社会公布。 -/
def norm_5792722dfe78_20 : Norm := ⟨"市城市管理部门", "会同有关部门制定生活垃圾分类技术规范，编制分类操作指南，明确生活垃圾分类的标识、投放规则、收集容器设置要求等内容，并向社会公布", .require⟩
theorem cases_5792722dfe78_20 : Cases norm_5792722dfe78_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当鼓励和支持在公共绿地、单位、社区绿地优先使用厨余垃圾资源化利用产品，支持符合标准的厨余垃圾资源化利用产品在农业生产领域推广。 -/
def norm_5792722dfe78_37 : Norm := ⟨"各级人民政府", "鼓励和支持在公共绿地、单位、社区绿地优先使用厨余垃圾资源化利用产品，支持符合标准的厨余垃圾资源化利用产品在农业生产领域推广", .require⟩
theorem cases_5792722dfe78_37 : Cases norm_5792722dfe78_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市城市管理部门应当构建全市生活垃圾分类信息平台，记录、统计生活垃圾分类投放、收集、运输、处理与资源化利用的类别、数量等信息。 -/
def norm_5792722dfe78_45 : Norm := ⟨"市城市管理部门", "构建全市生活垃圾分类信息平台，记录、统计生活垃圾分类投放、收集、运输、处理与资源化利用的类别、数量等信息", .require⟩
theorem cases_5792722dfe78_45 : Cases norm_5792722dfe78_45 .aligned .opposed := obligation _ _

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
-/
/- 原文节选　第十一条　市发展改革部门应当会同政府有关部门组织编制全市电力发展规划，并纳入全市国民经济和社会发展规划。 -/
def norm_65a54c721f6f_11 : Norm := ⟨"市发展改革部门", "会同政府有关部门组织编制全市电力发展规划，并纳入全市国民经济和社会发展规划", .require⟩
theorem cases_65a54c721f6f_11 : Cases norm_65a54c721f6f_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　电力行政主管部门应当按照国家政策和规定制定发电量计划。 -/
def norm_65a54c721f6f_24 : Norm := ⟨"电力行政主管部门", "按照国家政策和规定制定发电量计划", .require⟩
theorem cases_65a54c721f6f_24 : Cases norm_65a54c721f6f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　电力行政主管部门应当制定并公布有序用电方案，优先保证居民生活和重要用户用电。 -/
def norm_65a54c721f6f_25 : Norm := ⟨"电力行政主管部门", "制定并公布有序用电方案，优先保证居民生活和重要用户用电", .require⟩
theorem cases_65a54c721f6f_25 : Cases norm_65a54c721f6f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　电力供应企业应当与用户依法签订供用电合同，明确双方的权利和义务。 -/
def norm_65a54c721f6f_26 : Norm := ⟨"电力供应企业", "与用户依法签订供用电合同，明确双方的权利和义务", .require⟩
theorem cases_65a54c721f6f_26 : Cases norm_65a54c721f6f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得损毁、改装或者擅自移动用电计量装置及相关装置。 -/
def norm_65a54c721f6f_31 : Norm := ⟨"任何单位和个人", "损毁、改装或者擅自移动用电计量装置及相关装置", .forbid⟩
theorem cases_65a54c721f6f_31 : Cases norm_65a54c721f6f_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　电力供应企业应当按照国家有关用电检查管理的规定对用户用电情况进行检查。 -/
def norm_65a54c721f6f_33 : Norm := ⟨"电力供应企业", "按照国家有关用电检查管理的规定对用户用电情况进行检查", .require⟩
theorem cases_65a54c721f6f_33 : Cases norm_65a54c721f6f_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　电力供应企业应当按照价格行政主管部门核准的电价和国家法定计量检定机构检定的用电计量装置的记录，按照合同约定的期限和方式向用户收取电费。 -/
def norm_65a54c721f6f_49 : Norm := ⟨"电力供应企业", "按照价格行政主管部门核准的电价和国家法定计量检定机构检定的用电计量装置的记录，按照合同约定的期限和方式向用户收取电费", .require⟩
theorem cases_65a54c721f6f_49 : Cases norm_65a54c721f6f_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　电力行政主管部门应当建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱，受理相关的投诉和举报，并及时作出处理。 -/
def norm_65a54c721f6f_53 : Norm := ⟨"电力行政主管部门", "建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱，受理相关的投诉和举报，并及时作出处理", .require⟩
theorem cases_65a54c721f6f_53 : Cases norm_65a54c721f6f_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　电力行政主管部门应当建立健全监督检查机制，依法对电力企业和用户遵守电力法律、法规的情况进行监督检查，协调处理电力设施保护和供用电秩序方面的纠纷，维护公共安全、公共利益以及电力企业和用户的合法权益。 -/
def norm_65a54c721f6f_54 : Norm := ⟨"电力行政主管部门", "建立健全监督检查机制，依法对电力企业和用户遵守电力法律、法规的情况进行监督检查，协调处理电力设施保护和供用电秩序方面的纠纷，维护公共安全、公共利益以及电力企业和用户的合法权益", .require⟩
theorem cases_65a54c721f6f_54 : Cases norm_65a54c721f6f_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　电力行政主管部门应当建立与发展改革、规划、城乡建设、价格、林业、公安等相关部门的配合协作机制，就电力管理中的重大问题及时会商处理。 -/
def norm_65a54c721f6f_57 : Norm := ⟨"电力行政主管部门", "建立与发展改革、规划、城乡建设、价格、林业、公安等相关部门的配合协作机制，就电力管理中的重大问题及时会商处理", .require⟩
theorem cases_65a54c721f6f_57 : Cases norm_65a54c721f6f_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　公安机关应当依法查处破坏电力设施、哄抢或者盗窃电力设施器材设备，非法出售、收购废旧电力设施器材设备和盗窃电能的违法行为。 -/
def norm_65a54c721f6f_58 : Norm := ⟨"公安机关", "依法查处破坏电力设施、哄抢或者盗窃电力设施器材设备，非法出售、收购废旧电力设施器材设备和盗窃电能的违法行为", .require⟩
theorem cases_65a54c721f6f_58 : Cases norm_65a54c721f6f_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　电力供应企业应当依法取得供电营业许可证后从事供电业务，并接受电力行政主管部门的监督管理。 -/
def norm_65a54c721f6f_59 : Norm := ⟨"电力供应企业", "依法取得供电营业许可证后从事供电业务，并接受电力行政主管部门的监督管理", .require⟩
theorem cases_65a54c721f6f_59 : Cases norm_65a54c721f6f_59 .aligned .opposed := obligation _ _

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
-/
/- 原文节选　第七条　市人民政府及其相关部门应当支持建立电动自行车废旧蓄电池回收利用体系，加强对废旧蓄电池回收、储存、运输和综合利用的监督管理。 -/
def norm_34e99ad760b3_7 : Norm := ⟨"市人民政府及其相关部门", "支持建立电动自行车废旧蓄电池回收利用体系，加强对废旧蓄电池回收、储存、运输和综合利用的监督管理", .require⟩
theorem cases_34e99ad760b3_7 : Cases norm_34e99ad760b3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　电动自行车集中充电设施运营单位应当建立消防安全管理制度，依法做好电动自行车集中充电设施的日常安全维护工作，确保配电、充电、消防等设施完整、使用正常。 -/
def norm_34e99ad760b3_14 : Norm := ⟨"电动自行车集中充电设施运营单位", "建立消防安全管理制度，依法做好电动自行车集中充电设施的日常安全维护工作，确保配电、充电、消防等设施完整、使用正常", .require⟩
theorem cases_34e99ad760b3_14 : Cases norm_34e99ad760b3_14 .aligned .opposed := obligation _ _

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
-/
/- 原文节选　第九条　本市各级人民政府及其部门应当对事关群众切身利益、可能引发影响社会稳定问题的重大改革举措出台、重大政策制定调整、重大工程项目建设、重大活动举办等事项进行风险评估。 -/
def norm_dab875d950e5_9 : Norm := ⟨"本市各级人民政府及其部门", "对事关群众切身利益、可能引发影响社会稳定问题的重大改革举措出台、重大政策制定调整、重大工程项目建设、重大活动举办等事项进行风险评估", .require⟩
theorem cases_dab875d950e5_9 : Cases norm_dab875d950e5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　本市各级人民政府及其有关部门应当坚持严格执法与包容审慎监管相结合，建立健全行政裁量基准制度，推行行政执法公示、行政执法全过程记录、重大执法决定法制审核制度，落实依法不予处罚、从轻或者减轻处罚相关规定。 -/
def norm_dab875d950e5_12 : Norm := ⟨"本市各级人民政府及其有关部门", "坚持严格执法与包容审慎监管相结合，建立健全行政裁量基准制度，推行行政执法公示、行政执法全过程记录、重大执法决定法制审核制度，落实依法不予处罚、从轻或者减轻处罚相关规定", .require⟩
theorem cases_dab875d950e5_12 : Cases norm_dab875d950e5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公证机构应当根据自然人、法人或者其他组织的申请，依法办理合同、遗嘱、继承、亲属关系、财产分割、证据保全等公证事项以及提存、出具法律文书等公证事务，预防和减少矛盾纠纷的产生。 -/
def norm_dab875d950e5_15 : Norm := ⟨"公证机构", "根据自然人、法人或者其他组织的申请，依法办理合同、遗嘱、继承、亲属关系、财产分割、证据保全等公证事项以及提存、出具法律文书等公证事务，预防和减少矛盾纠纷的产生", .require⟩
theorem cases_dab875d950e5_15 : Cases norm_dab875d950e5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　卫生健康部门应当会同相关部门加强社会心理服务体系建设，健全社会心理疏导和危机干预机制，建立健全社会心理服务网络，有针对性地为青少年、农村留守人员、失业、重病、受灾、残疾孤寡等人群开展心理健康服务。 -/
def norm_dab875d950e5_17 : Norm := ⟨"卫生健康部门", "会同相关部门加强社会心理服务体系建设，健全社会心理疏导和危机干预机制，建立健全社会心理服务网络，有针对性地为青少年、农村留守人员、失业、重病、受灾、残疾孤寡等人群开展心理健康服务", .require⟩
theorem cases_dab875d950e5_17 : Cases norm_dab875d950e5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　司法行政部门和行业主管部门应当指导行业协会、商会或者其他组织，根据需要依法设立行业性专业性调解组织。 -/
def norm_dab875d950e5_24 : Norm := ⟨"司法行政部门和行业主管部门", "指导行业协会、商会或者其他组织，根据需要依法设立行业性专业性调解组织", .require⟩
theorem cases_dab875d950e5_24 : Cases norm_dab875d950e5_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　信访工作机构应当建立健全信访事项办理与其他矛盾纠纷化解途径相衔接的工作制度，指导、督促和协调有关部门单位开展矛盾纠纷化解工作。 -/
def norm_dab875d950e5_37 : Norm := ⟨"信访工作机构", "建立健全信访事项办理与其他矛盾纠纷化解途径相衔接的工作制度，指导、督促和协调有关部门单位开展矛盾纠纷化解工作", .require⟩
theorem cases_dab875d950e5_37 : Cases norm_dab875d950e5_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当对矛盾纠纷预防化解工作所需经费给予支持和保障，鼓励社会各界为矛盾纠纷预防化解工作提供捐赠、资助或者志愿服务。 -/
def norm_dab875d950e5_42 : Norm := ⟨"各级人民政府", "对矛盾纠纷预防化解工作所需经费给予支持和保障，鼓励社会各界为矛盾纠纷预防化解工作提供捐赠、资助或者志愿服务", .require⟩
theorem cases_dab875d950e5_42 : Cases norm_dab875d950e5_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当将人民调解工作指导经费、人民调解委员会补助经费、人民调解员补贴经费、人民调解办案补贴列入同级财政预算。 -/
def norm_dab875d950e5_43 : Norm := ⟨"各级人民政府", "将人民调解工作指导经费、人民调解委员会补助经费、人民调解员补贴经费、人民调解办案补贴列入同级财政预算", .require⟩
theorem cases_dab875d950e5_43 : Cases norm_dab875d950e5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　司法行政部门应当加强对调解工作的指导和管理，建立调解组织和调解员名册并向社会公开，方便当事人查询。 -/
def norm_dab875d950e5_46 : Norm := ⟨"司法行政部门", "加强对调解工作的指导和管理，建立调解组织和调解员名册并向社会公开，方便当事人查询", .require⟩
theorem cases_dab875d950e5_46 : Cases norm_dab875d950e5_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　司法行政部门应当会同有关部门加强调解员职业道德建设，组织开展行政裁决、行政复议等业务培训，提高从业人员专业水平。 -/
def norm_dab875d950e5_47 : Norm := ⟨"司法行政部门", "会同有关部门加强调解员职业道德建设，组织开展行政裁决、行政复议等业务培训，提高从业人员专业水平", .require⟩
theorem cases_dab875d950e5_47 : Cases norm_dab875d950e5_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　平安建设组织领导机构应当将矛盾纠纷预防化解工作纳入平安建设考核，制定科学合理的考核评价标准和指标体系。 -/
def norm_dab875d950e5_50 : Norm := ⟨"平安建设组织领导机构", "将矛盾纠纷预防化解工作纳入平安建设考核，制定科学合理的考核评价标准和指标体系", .require⟩
theorem cases_dab875d950e5_50 : Cases norm_dab875d950e5_50 .aligned .opposed := obligation _ _

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
-/
/- 原文节选　第六条　探矿权人应当在勘查作业完毕后一个月内,向市国土资源主管部门报告工作,并按照国家有关规定报送地质矿产资料。 -/
def norm_beff04350110_6 : Norm := ⟨"探矿权人", "在勘查作业完毕后一个月内,向市国土资源主管部门报告工作,并按照国家有关规定报送地质矿产资料", .require⟩
theorem cases_beff04350110_6 : Cases norm_beff04350110_6 .aligned .opposed := obligation _ _

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
-/
/- 原文节选　第九条　绩效责任单位应当根据全市经济社会发展计划和本单位主要职责制定年度绩效目标。 -/
def norm_183554a0a20c_9 : Norm := ⟨"绩效责任单位", "根据全市经济社会发展计划和本单位主要职责制定年度绩效目标", .require⟩
theorem cases_183554a0a20c_9 : Cases norm_183554a0a20c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　绩效责任单位应当按照经审定的年度绩效目标实施绩效管理，定期分析影响绩效目标实现的制约因素并采取措施，建立和完善内部责任体系和奖惩机制，推进年度绩效目标的实现。 -/
def norm_183554a0a20c_13 : Norm := ⟨"绩效责任单位", "按照经审定的年度绩效目标实施绩效管理，定期分析影响绩效目标实现的制约因素并采取措施，建立和完善内部责任体系和奖惩机制，推进年度绩效目标的实现", .require⟩
theorem cases_183554a0a20c_13 : Cases norm_183554a0a20c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　绩效管理专项考核部门应当按照各自职责，对专项绩效目标的执行情况实施监督检查，并将监督检查情况报告绩效管理工作机构。 -/
def norm_183554a0a20c_16 : Norm := ⟨"绩效管理专项考核部门", "按照各自职责，对专项绩效目标的执行情况实施监督检查，并将监督检查情况报告绩效管理工作机构", .require⟩
theorem cases_183554a0a20c_16 : Cases norm_183554a0a20c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　绩效管理工作机构应当将批准的绩效考核结果告知绩效责任单位，并按照有关规定向社会公开。 -/
def norm_183554a0a20c_25 : Norm := ⟨"绩效管理工作机构", "将批准的绩效考核结果告知绩效责任单位，并按照有关规定向社会公开", .require⟩
theorem cases_183554a0a20c_25 : Cases norm_183554a0a20c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　绩效责任单位应当对绩效考核中反映出的问题和社会评价意见进行分析，制定和落实整改措施。 -/
def norm_183554a0a20c_27 : Norm := ⟨"绩效责任单位", "对绩效考核中反映出的问题和社会评价意见进行分析，制定和落实整改措施", .require⟩
theorem cases_183554a0a20c_27 : Cases norm_183554a0a20c_27 .aligned .opposed := obligation _ _

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
-/
/- 原文节选　第二十七条　绿化主管部门应当加强对乡村绿化的资金支持和技术指导，指导村民委员会或者村集体经济组织开展乡村绿化。 -/
def norm_d875caf8823f_27 : Norm := ⟨"绿化主管部门", "加强对乡村绿化的资金支持和技术指导，指导村民委员会或者村集体经济组织开展乡村绿化", .require⟩
theorem cases_d875caf8823f_27 : Cases norm_d875caf8823f_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　绿化主管部门应当推进乡村绿道建设，依托公路、河道等自然要素，将农田、果园、山地、泉水、湿地、古村等特色景观联成一体，构建布局合理、景观多样的乡村绿道网。 -/
def norm_d875caf8823f_31 : Norm := ⟨"绿化主管部门", "推进乡村绿道建设，依托公路、河道等自然要素，将农田、果园、山地、泉水、湿地、古村等特色景观联成一体，构建布局合理、景观多样的乡村绿道网", .require⟩
theorem cases_d875caf8823f_31 : Cases norm_d875caf8823f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_d875caf8823f_36 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_d875caf8823f_36 : Cases norm_d875caf8823f_36 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　任何单位和个人不得擅自砍伐和移植城市树木。 -/
def norm_d875caf8823f_38 : Norm := ⟨"任何单位和个人", "擅自砍伐和移植城市树木", .forbid⟩
theorem cases_d875caf8823f_38 : Cases norm_d875caf8823f_38 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　绿化主管部门应当按照省有关规定，加强对古树名木的保护管理，做好古树名木的认定，实行挂牌保护，及时抢救复壮，落实管护责任单位，建立电子信息数据库。 -/
def norm_d875caf8823f_43 : Norm := ⟨"绿化主管部门", "按照省有关规定，加强对古树名木的保护管理，做好古树名木的认定，实行挂牌保护，及时抢救复壮，落实管护责任单位，建立电子信息数据库", .require⟩
theorem cases_d875caf8823f_43 : Cases norm_d875caf8823f_43 .aligned .opposed := obligation _ _

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
-/
/- 原文节选　第九条　鉴定机构应当按照《许可证》核准的鉴定范围从事鉴定活动并接受市劳动行政部门的监督、指导，按照物价部门核定的标准收取鉴定费用。 -/
def norm_55e8a2cee520_9 : Norm := ⟨"鉴定机构", "按照《许可证》核准的鉴定范围从事鉴定活动并接受市劳动行政部门的监督、指导，按照物价部门核定的标准收取鉴定费用", .require⟩
theorem cases_55e8a2cee520_9 : Cases norm_55e8a2cee520_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市劳动行政部门应当建立职业技能鉴定督导工作制度。 -/
def norm_55e8a2cee520_11 : Norm := ⟨"市劳动行政部门", "建立职业技能鉴定督导工作制度", .require⟩
theorem cases_55e8a2cee520_11 : Cases norm_55e8a2cee520_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　申请鉴定人员应当持有关证明材料到相应的鉴定机构报名，交纳鉴定费、领取准考证。 -/
def norm_55e8a2cee520_20 : Norm := ⟨"申请鉴定人员", "持有关证明材料到相应的鉴定机构报名，交纳鉴定费、领取准考证", .require⟩
theorem cases_55e8a2cee520_20 : Cases norm_55e8a2cee520_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市劳动行政部门应当组织督导员等有关人员到鉴定场所实施现场督考，并对考核鉴定的过程予以记录。 -/
def norm_55e8a2cee520_22 : Norm := ⟨"市劳动行政部门", "组织督导员等有关人员到鉴定场所实施现场督考，并对考核鉴定的过程予以记录", .require⟩
theorem cases_55e8a2cee520_22 : Cases norm_55e8a2cee520_22 .aligned .opposed := obligation _ _

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
-/
/- 原文节选　第八条　城乡水务主管部门应当会同有关部门组织编制本辖区节约用水规划，报同级人民政府批准后组织实施。 -/
def norm_284707f7a9b2_8 : Norm := ⟨"城乡水务主管部门", "会同有关部门组织编制本辖区节约用水规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_284707f7a9b2_8 : Cases norm_284707f7a9b2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城乡水务主管部门应当采用用水计划和用水定额相结合的管理方式，根据行业用水定额、用水单位实际用水需求、区域用水总量控制指标等因素，核定下达用水单位年度用水计划，并对用水计划执行情况进行定期考核。 -/
def norm_284707f7a9b2_11 : Norm := ⟨"城乡水务主管部门", "采用用水计划和用水定额相结合的管理方式，根据行业用水定额、用水单位实际用水需求、区域用水总量控制指标等因素，核定下达用水单位年度用水计划，并对用水计划执行情况进行定期考核", .require⟩
theorem cases_284707f7a9b2_11 : Cases norm_284707f7a9b2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　新增用水单位应当向城乡水务主管部门申请用水计划，由城乡水务主管部门根据许可取水量或者年度用水总量控制核定下达。 -/
def norm_284707f7a9b2_12 : Norm := ⟨"新增用水单位", "向城乡水务主管部门申请用水计划，由城乡水务主管部门根据许可取水量或者年度用水总量控制核定下达", .require⟩
theorem cases_284707f7a9b2_12 : Cases norm_284707f7a9b2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城乡水务主管部门应当建立重点用水单位监控名录，对纳入名录的用水单位的用水计量设施和用水情况等实行重点监控和动态管理。 -/
def norm_284707f7a9b2_15 : Norm := ⟨"城乡水务主管部门", "建立重点用水单位监控名录，对纳入名录的用水单位的用水计量设施和用水情况等实行重点监控和动态管理", .require⟩
theorem cases_284707f7a9b2_15 : Cases norm_284707f7a9b2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城乡水务主管部门应当建立节约用水管理信息系统，会同同级统计部门和有关行业主管部门健全用水节水统计调查制度。 -/
def norm_284707f7a9b2_16 : Norm := ⟨"城乡水务主管部门", "建立节约用水管理信息系统，会同同级统计部门和有关行业主管部门健全用水节水统计调查制度", .require⟩
theorem cases_284707f7a9b2_16 : Cases norm_284707f7a9b2_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用水单位应当定期进行水平衡测试。 -/
def norm_284707f7a9b2_23 : Norm := ⟨"用水单位", "定期进行水平衡测试", .require⟩
theorem cases_284707f7a9b2_23 : Cases norm_284707f7a9b2_23 .aligned .opposed := obligation _ _

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
-/
/- 原文节选　第五条　行政审批服务部门与监督管理部门应当按照“谁审批谁负责，谁主管谁监管”的原则，确定双方职责边界事项，签订行政审批与监督管理衔接备忘录。 -/
def norm_a9954c042f91_5 : Norm := ⟨"行政审批服务部门与监督管理部门", "按照“谁审批谁负责，谁主管谁监管”的原则，确定双方职责边界事项，签订行政审批与监督管理衔接备忘录", .require⟩
theorem cases_a9954c042f91_5 : Cases norm_a9954c042f91_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　行政审批服务部门与监督管理部门应当组织制定行政审批与监督管理互动事项清单，载明互动事项、推送信息内容、推送与接收责任人等信息，并进行动态调整。 -/
def norm_a9954c042f91_11 : Norm := ⟨"行政审批服务部门与监督管理部门", "组织制定行政审批与监督管理互动事项清单，载明互动事项、推送信息内容、推送与接收责任人等信息，并进行动态调整", .require⟩
theorem cases_a9954c042f91_11 : Cases norm_a9954c042f91_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　监督管理部门应当与行政审批服务部门共享第三方评估机构、鉴定机构、行业领域专家等信息资源。 -/
def norm_a9954c042f91_14 : Norm := ⟨"监督管理部门", "与行政审批服务部门共享第三方评估机构、鉴定机构、行业领域专家等信息资源", .require⟩
theorem cases_a9954c042f91_14 : Cases norm_a9954c042f91_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行业管理部门应当会同综合执法部门制定年度行政执法检查计划并向社会公布，开展联动执法。 -/
def norm_a9954c042f91_18 : Norm := ⟨"行业管理部门", "会同综合执法部门制定年度行政执法检查计划并向社会公布，开展联动执法", .require⟩
theorem cases_a9954c042f91_18 : Cases norm_a9954c042f91_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　行政执法监督部门应当依托数字化监督管理平台，对行政审批与监督管理协同联动情况进行监督，并及时处理信息共享及推送认领、共同（委托）实施行政审批、行政审批事项联办、承诺内容核查等工作中的争议。 -/
def norm_a9954c042f91_19 : Norm := ⟨"行政执法监督部门", "依托数字化监督管理平台，对行政审批与监督管理协同联动情况进行监督，并及时处理信息共享及推送认领、共同（委托）实施行政审批、行政审批事项联办、承诺内容核查等工作中的争议", .require⟩
theorem cases_a9954c042f91_19 : Cases norm_a9954c042f91_19 .aligned .opposed := obligation _ _

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
-/
/- 原文节选　第二十条　交通运输主管部门应当在公路穿村路段及陡坡、急弯、连续弯道、视线不良及其他危险路段，合理设置交通护栏、交通标志等道路交通安全设施。 -/
def norm_4e3e1f2a03cc_20 : Norm := ⟨"交通运输主管部门", "在公路穿村路段及陡坡、急弯、连续弯道、视线不良及其他危险路段，合理设置交通护栏、交通标志等道路交通安全设施", .require⟩
theorem cases_4e3e1f2a03cc_20 : Cases norm_4e3e1f2a03cc_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　道路主管部门应当根据道路交通安全需要或者公安机关交通管理部门、安全生产监督管理部门的意见，及时增加、调整道路交通安全设施。 -/
def norm_4e3e1f2a03cc_23 : Norm := ⟨"道路主管部门", "根据道路交通安全需要或者公安机关交通管理部门、安全生产监督管理部门的意见，及时增加、调整道路交通安全设施", .require⟩
theorem cases_4e3e1f2a03cc_23 : Cases norm_4e3e1f2a03cc_23 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　公安机关交通管理部门应当对机动车驾驶人的道路交通安全违法行为、累积记分、处罚的执行和发生交通事故的情况等信息予以记录，并方便查询。 -/
def norm_4e3e1f2a03cc_48 : Norm := ⟨"公安机关交通管理部门", "对机动车驾驶人的道路交通安全违法行为、累积记分、处罚的执行和发生交通事故的情况等信息予以记录，并方便查询", .require⟩
theorem cases_4e3e1f2a03cc_48 : Cases norm_4e3e1f2a03cc_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　与道路交通安全有关的协会组织应当在道路交通安全管理中发挥自管自律作用。 -/
def norm_4e3e1f2a03cc_54 : Norm := ⟨"与道路交通安全有关的协会组织", "在道路交通安全管理中发挥自管自律作用", .require⟩
theorem cases_4e3e1f2a03cc_54 : Cases norm_4e3e1f2a03cc_54 .aligned .opposed := obligation _ _

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
-/
/- 原文节选　第二十六条　法定施工图审查机构应当将抗震设防要求作为建设工程施工图审查的必备内容。 -/
def norm_6130f85cc416_26 : Norm := ⟨"法定施工图审查机构", "将抗震设防要求作为建设工程施工图审查的必备内容", .require⟩
theorem cases_6130f85cc416_26 : Cases norm_6130f85cc416_26 .aligned .opposed := obligation _ _

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
-/
/- 原文节选　第十一条　市人民政府应当组织建立覆盖全市的院前医疗急救网络统一指挥调度信息化平台，实行院前医疗急救集中受理和统一调度。 -/
def norm_cbf5d8cc7190_11 : Norm := ⟨"市人民政府", "组织建立覆盖全市的院前医疗急救网络统一指挥调度信息化平台，实行院前医疗急救集中受理和统一调度", .require⟩
theorem cases_cbf5d8cc7190_11 : Cases norm_cbf5d8cc7190_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　接诊医疗机构应当设置急救车辆通道和专用停靠区域，并保持畅通。 -/
def norm_cbf5d8cc7190_16 : Norm := ⟨"接诊医疗机构", "设置急救车辆通道和专用停靠区域，并保持畅通", .require⟩
theorem cases_cbf5d8cc7190_16 : Cases norm_cbf5d8cc7190_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　急救调度人员应当经过专业知识和技能培训考核，熟悉地理信息、急救站分布等基本情况，具备专业的指挥调度能力。 -/
def norm_cbf5d8cc7190_23 : Norm := ⟨"急救调度人员", "经过专业知识和技能培训考核，熟悉地理信息、急救站分布等基本情况，具备专业的指挥调度能力", .require⟩
theorem cases_cbf5d8cc7190_23 : Cases norm_cbf5d8cc7190_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　院前医疗急救人员应当按照就近、就急以及满足专业治疗需要的原则，将患者送往相应的医疗机构进行救治。 -/
def norm_cbf5d8cc7190_29 : Norm := ⟨"院前医疗急救人员", "按照就近、就急以及满足专业治疗需要的原则，将患者送往相应的医疗机构进行救治", .require⟩
theorem cases_cbf5d8cc7190_29 : Cases norm_cbf5d8cc7190_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市卫生健康行政部门应当组织建立院前与院内急救衔接机制，逐步建立院前急救网络与院内急诊实时交互智能平台。 -/
def norm_cbf5d8cc7190_31 : Norm := ⟨"市卫生健康行政部门", "组织建立院前与院内急救衔接机制，逐步建立院前急救网络与院内急诊实时交互智能平台", .require⟩
theorem cases_cbf5d8cc7190_31 : Cases norm_cbf5d8cc7190_31 .aligned .opposed := obligation _ _

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
-/
/- 原文节选　第四条　市人民政府应当加强对高新区的领导，将高新区的建设和发展纳入本市国民经济和社会发展计划。 -/
def norm_83f3af86cb9d_4 : Norm := ⟨"市人民政府", "加强对高新区的领导，将高新区的建设和发展纳入本市国民经济和社会发展计划", .require⟩
theorem cases_83f3af86cb9d_4 : Cases norm_83f3af86cb9d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　高新技术企业应当按照《中华人民共和国会计法》和国家有关规定设置会计账簿，进行独立核算，按照有关规定报送会计报表和统计报表，并接受高新区管委会的监督。 -/
def norm_83f3af86cb9d_16 : Norm := ⟨"高新技术企业", "按照《中华人民共和国会计法》和国家有关规定设置会计账簿，进行独立核算，按照有关规定报送会计报表和统计报表，并接受高新区管委会的监督", .require⟩
theorem cases_83f3af86cb9d_16 : Cases norm_83f3af86cb9d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　有条件的高新技术企业应当加快建立现代企业制度，完善公司治理结构，增强创新和竞争能力。 -/
def norm_83f3af86cb9d_17 : Norm := ⟨"有条件的高新技术企业", "加快建立现代企业制度，完善公司治理结构，增强创新和竞争能力", .require⟩
theorem cases_83f3af86cb9d_17 : Cases norm_83f3af86cb9d_17 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　中介服务机构及其执业人员应当遵循独立、客观、公正和诚实信用原则，依照法律、法规以及行业规范，开展中介服务活动。 -/
def norm_83f3af86cb9d_40 : Norm := ⟨"中介服务机构及其执业人员", "遵循独立、客观、公正和诚实信用原则，依照法律、法规以及行业规范，开展中介服务活动", .require⟩
theorem cases_83f3af86cb9d_40 : Cases norm_83f3af86cb9d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当根据市城市总体规划，结合高新区的实际，对高新区的建设和发展进行统一规划。 -/
def norm_83f3af86cb9d_45 : Norm := ⟨"市人民政府", "根据市城市总体规划，结合高新区的实际，对高新区的建设和发展进行统一规划", .require⟩
theorem cases_83f3af86cb9d_45 : Cases norm_83f3af86cb9d_45 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市人民政府应当依据本条例，制定配套的规章或者其他规范性文件。 -/
def norm_83f3af86cb9d_61 : Norm := ⟨"市人民政府", "依据本条例，制定配套的规章或者其他规范性文件", .require⟩
theorem cases_83f3af86cb9d_61 : Cases norm_83f3af86cb9d_61 .aligned .opposed := obligation _ _

end LocalLaw.Duty
