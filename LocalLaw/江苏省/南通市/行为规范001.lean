import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
-/
/- 原文节选　第七条　市人民政府应当将人才发展工作纳入综合绩效考核体系，每年对县（市、区）人民政府和市相关行政主管部门进行人才工作目标责任制考核。 -/
def norm_dc288d5eb02b_7 : Norm := ⟨"市人民政府", "将人才发展工作纳入综合绩效考核体系，每年对县（市、区）人民政府和市相关行政主管部门进行人才工作目标责任制考核", .require⟩
theorem cases_dc288d5eb02b_7 : Cases norm_dc288d5eb02b_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人力资源行政主管部门应当制定人才分类标准，定期发布人才开发目录、急需紧缺人才需求等信息。 -/
def norm_dc288d5eb02b_9 : Norm := ⟨"市人力资源行政主管部门", "制定人才分类标准，定期发布人才开发目录、急需紧缺人才需求等信息", .require⟩
theorem cases_dc288d5eb02b_9 : Cases norm_dc288d5eb02b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　企业应当建立完善职工培训制度，支持职工参加各类培训和继续教育学习。 -/
def norm_dc288d5eb02b_17 : Norm := ⟨"企业", "建立完善职工培训制度，支持职工参加各类培训和继续教育学习", .require⟩
theorem cases_dc288d5eb02b_17 : Cases norm_dc288d5eb02b_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人才工作综合主管部门应当定期对人才政策的落实情况、实施绩效等进行评估，根据评估结果对人才政策进行调整、完善或者向有关制定机关提出调整、完善的建议。 -/
def norm_dc288d5eb02b_38 : Norm := ⟨"市人才工作综合主管部门", "定期对人才政策的落实情况、实施绩效等进行评估，根据评估结果对人才政策进行调整、完善或者向有关制定机关提出调整、完善的建议", .require⟩
theorem cases_dc288d5eb02b_38 : Cases norm_dc288d5eb02b_38 .aligned .opposed := obligation _ _

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
-/
/- 原文节选　第七条　代表应当围绕本市经济社会发展中的重大问题和人民群众普遍关心的问题提出议案。 -/
def norm_c2046ba81427_7 : Norm := ⟨"代表", "围绕本市经济社会发展中的重大问题和人民群众普遍关心的问题提出议案", .require⟩
theorem cases_c2046ba81427_7 : Cases norm_c2046ba81427_7 .aligned .opposed := obligation _ _

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
-/
/- 原文节选　第十三条　食品生产经营者应当强化食品安全主体责任。 -/
def norm_e331550be6ae_13 : Norm := ⟨"食品生产经营者", "强化食品安全主体责任", .require⟩
theorem cases_e331550be6ae_13 : Cases norm_e331550be6ae_13 .aligned .opposed := obligation _ _

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
-/
/- 原文节选　第二十一条　有关部门应当实行行政审批中介服务事项清单管理。 -/
def norm_2def7840c361_21 : Norm := ⟨"有关部门", "实行行政审批中介服务事项清单管理", .require⟩
theorem cases_2def7840c361_21 : Cases norm_2def7840c361_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　有关部门应当按照国家和省有关规定，全面推行证明事项告知承诺制。 -/
def norm_2def7840c361_25 : Norm := ⟨"有关部门", "按照国家和省有关规定，全面推行证明事项告知承诺制", .require⟩
theorem cases_2def7840c361_25 : Cases norm_2def7840c361_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　不动产登记机构应当优化不动产登记办理流程，加强与住房城乡建设、税务、财政、公安、民政等部门以及供水、供电、供气、通信、公积金管理、金融机构等单位的信息共享与协作。 -/
def norm_2def7840c361_32 : Norm := ⟨"不动产登记机构", "优化不动产登记办理流程，加强与住房城乡建设、税务、财政、公安、民政等部门以及供水、供电、供气、通信、公积金管理、金融机构等单位的信息共享与协作", .require⟩
theorem cases_2def7840c361_32 : Cases norm_2def7840c361_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　税务部门应当依法精简办税资料和流程，简并申报缴税次数，压减办税时间，减轻办税缴费负担。 -/
def norm_2def7840c361_33 : Norm := ⟨"税务部门", "依法精简办税资料和流程，简并申报缴税次数，压减办税时间，减轻办税缴费负担", .require⟩
theorem cases_2def7840c361_33 : Cases norm_2def7840c361_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当逐步完善、合理布局为外国人提供便利的国际教育、医疗、休闲、文化、商业、交通等配套设施，支持开展教育、医疗等领域的国际交流与合作，提升城市国际化水平。 -/
def norm_2def7840c361_36 : Norm := ⟨"市人民政府", "逐步完善、合理布局为外国人提供便利的国际教育、医疗、休闲、文化、商业、交通等配套设施，支持开展教育、医疗等领域的国际交流与合作，提升城市国际化水平", .require⟩
theorem cases_2def7840c361_36 : Cases norm_2def7840c361_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　知识产权等部门应当完善企业海外知识产权纠纷应对指导机制，组织开展重点产业领域海外知识产权风险防控体系建设。 -/
def norm_2def7840c361_42 : Norm := ⟨"知识产权等部门", "完善企业海外知识产权纠纷应对指导机制，组织开展重点产业领域海外知识产权风险防控体系建设", .require⟩
theorem cases_2def7840c361_42 : Cases norm_2def7840c361_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　司法行政部门应当合理配置律师、公证、仲裁、调解、法律援助等公共法律服务资源，以公共法律服务中心、服务热线、服务网络等为载体，在劳动争议、知识产权、生态环境保护、企业上市、涉外贸易投资、风险防控等领域创新服务内容、形式，为市场主体提供优质、高效和便捷的法律服务。 -/
def norm_2def7840c361_59 : Norm := ⟨"司法行政部门", "合理配置律师、公证、仲裁、调解、法律援助等公共法律服务资源，以公共法律服务中心、服务热线、服务网络等为载体，在劳动争议、知识产权、生态环境保护、企业上市、涉外贸易投资、风险防控等领域创新服务内容、形式，为市场主体提供优质、高效和便捷的法律服务", .require⟩
theorem cases_2def7840c361_59 : Cases norm_2def7840c361_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　监察机关应当结合公职人员的职责，加强对优化营商环境工作的日常监督，督促有关机关、单位强化系统性、行业性的突出问题和群众反映强烈的问题治理，促进公职人员依法用权、秉公用权、廉洁用权，保持为民务实清廉本色。 -/
def norm_2def7840c361_67 : Norm := ⟨"监察机关", "结合公职人员的职责，加强对优化营商环境工作的日常监督，督促有关机关、单位强化系统性、行业性的突出问题和群众反映强烈的问题治理，促进公职人员依法用权、秉公用权、廉洁用权，保持为民务实清廉本色", .require⟩
theorem cases_2def7840c361_67 : Cases norm_2def7840c361_67 .aligned .opposed := obligation _ _

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
-/
/- 原文节选　第六条　市物业管理主管部门应当会同相关部门组织建立物业管理公共服务平台，用于电子投票、信息公开、招投标、纠纷投诉处理等。 -/
def norm_2af68e9d832a_6 : Norm := ⟨"市物业管理主管部门", "会同相关部门组织建立物业管理公共服务平台，用于电子投票、信息公开、招投标、纠纷投诉处理等", .require⟩
theorem cases_2af68e9d832a_6 : Cases norm_2af68e9d832a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　物业管理协会应当建立完善行业诚信和自律机制，协助物业管理主管部门做好信用信息管理，维护业主及物业服务企业合法权益。 -/
def norm_2af68e9d832a_7 : Norm := ⟨"物业管理协会", "建立完善行业诚信和自律机制，协助物业管理主管部门做好信用信息管理，维护业主及物业服务企业合法权益", .require⟩
theorem cases_2af68e9d832a_7 : Cases norm_2af68e9d832a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　业主委员会成员应当由热心公益事业、责任心强，具有一定组织能力的业主担任。 -/
def norm_2af68e9d832a_14 : Norm := ⟨"业主委员会成员", "由热心公益事业、责任心强，具有一定组织能力的业主担任", .require⟩
theorem cases_2af68e9d832a_14 : Cases norm_2af68e9d832a_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建设单位应当提供前期物业管理开办费，用于购买物业办公设备等固定资产。 -/
def norm_2af68e9d832a_26 : Norm := ⟨"建设单位", "提供前期物业管理开办费，用于购买物业办公设备等固定资产", .require⟩
theorem cases_2af68e9d832a_26 : Cases norm_2af68e9d832a_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_2af68e9d832a_30 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_2af68e9d832a_30 : Cases norm_2af68e9d832a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　住宅专项维修资金代管部门应当依法履行维修资金保值增值的责任。 -/
def norm_2af68e9d832a_36 : Norm := ⟨"住宅专项维修资金代管部门", "依法履行维修资金保值增值的责任", .require⟩
theorem cases_2af68e9d832a_36 : Cases norm_2af68e9d832a_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级物业管理主管部门应当为建设单位或者业主大会选聘物业服务企业提供服务和指导。 -/
def norm_2af68e9d832a_39 : Norm := ⟨"县级物业管理主管部门", "为建设单位或者业主大会选聘物业服务企业提供服务和指导", .require⟩
theorem cases_2af68e9d832a_39 : Cases norm_2af68e9d832a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　业主应当按照物业服务合同的约定按时交纳物业费、公共水电费等相关费用。 -/
def norm_2af68e9d832a_45 : Norm := ⟨"业主", "按照物业服务合同的约定按时交纳物业费、公共水电费等相关费用", .require⟩
theorem cases_2af68e9d832a_45 : Cases norm_2af68e9d832a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市物业管理主管部门应当依法制定物业管理领域信用管理制度，对物业服务企业及其项目负责人进行管理。 -/
def norm_2af68e9d832a_49 : Norm := ⟨"市物业管理主管部门", "依法制定物业管理领域信用管理制度，对物业服务企业及其项目负责人进行管理", .require⟩
theorem cases_2af68e9d832a_49 : Cases norm_2af68e9d832a_49 .aligned .opposed := obligation _ _

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
-/
/- 原文节选　第九条　旅游行业组织应当加强行业自律，规范行业竞争，引导旅游经营者和旅游从业人员诚信经营，提升服务质量，为会员提供市场信息发布、市场拓展、产品宣传推广、行业培训交流、依法维权等服务。 -/
def norm_b5ae21e98051_9 : Norm := ⟨"旅游行业组织", "加强行业自律，规范行业竞争，引导旅游经营者和旅游从业人员诚信经营，提升服务质量，为会员提供市场信息发布、市场拓展、产品宣传推广、行业培训交流、依法维权等服务", .require⟩
theorem cases_b5ae21e98051_9 : Cases norm_b5ae21e98051_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当统筹推进狼山风景名胜区提质升级，加强山体景观、滨江岸线以及广教禅寺、摩崖石刻等历史文物资源的保护和利用，丰富生态休闲、特色演艺、运动健身等旅游产品供给，完善住宿、餐饮等配套服务设施，全面提升五山精品旅游品牌影响力。 -/
def norm_b5ae21e98051_14 : Norm := ⟨"市人民政府", "统筹推进狼山风景名胜区提质升级，加强山体景观、滨江岸线以及广教禅寺、摩崖石刻等历史文物资源的保护和利用，丰富生态休闲、特色演艺、运动健身等旅游产品供给，完善住宿、餐饮等配套服务设施，全面提升五山精品旅游品牌影响力", .require⟩
theorem cases_b5ae21e98051_14 : Cases norm_b5ae21e98051_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　崇川区人民政府应当会同有关单位整合、串联濠河水上观光航线和岸上景点，开发实景演出、灯光秀、龙舟竞赛、文创市集等特色项目，培育旅游新业态，丰富旅游者体验，打造濠河精品旅游品牌。 -/
def norm_b5ae21e98051_15 : Norm := ⟨"崇川区人民政府", "会同有关单位整合、串联濠河水上观光航线和岸上景点，开发实景演出、灯光秀、龙舟竞赛、文创市集等特色项目，培育旅游新业态，丰富旅游者体验，打造濠河精品旅游品牌", .require⟩
theorem cases_b5ae21e98051_15 : Cases norm_b5ae21e98051_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　旅游主管部门应当会同有关部门建立健全旅游志愿服务机制，搭建志愿服务平台，引导旅游志愿者为旅游者提供信息咨询、文明引导、翻译讲解、医疗救助等志愿服务。 -/
def norm_b5ae21e98051_45 : Norm := ⟨"旅游主管部门", "会同有关部门建立健全旅游志愿服务机制，搭建志愿服务平台，引导旅游志愿者为旅游者提供信息咨询、文明引导、翻译讲解、医疗救助等志愿服务", .require⟩
theorem cases_b5ae21e98051_45 : Cases norm_b5ae21e98051_45 .aligned .opposed := obligation _ _

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
-/
/- 原文节选　第十二条　自然资源和规划部门应当将出让住宅用地涉及的配套养老服务设施用地布局、建设规模、产权归属在土地出让公告和出让合同中予以明确。 -/
def norm_0b0128ef2a8e_12 : Norm := ⟨"自然资源和规划部门", "将出让住宅用地涉及的配套养老服务设施用地布局、建设规模、产权归属在土地出让公告和出让合同中予以明确", .require⟩
theorem cases_0b0128ef2a8e_12 : Cases norm_0b0128ef2a8e_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　民政部门应当会同发展改革部门建立健全养老服务行业信用评价体系，推动建立完善养老服务组织及其从业人员诚信档案。 -/
def norm_0b0128ef2a8e_48 : Norm := ⟨"民政部门", "会同发展改革部门建立健全养老服务行业信用评价体系，推动建立完善养老服务组织及其从业人员诚信档案", .require⟩
theorem cases_0b0128ef2a8e_48 : Cases norm_0b0128ef2a8e_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　审计机关应当依法对政府投资举办或者接受政府补贴资金的养老服务组织进行审计监督，并依法向社会公布审计结果。 -/
def norm_0b0128ef2a8e_49 : Norm := ⟨"审计机关", "依法对政府投资举办或者接受政府补贴资金的养老服务组织进行审计监督，并依法向社会公布审计结果", .require⟩
theorem cases_0b0128ef2a8e_49 : Cases norm_0b0128ef2a8e_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　民政部门应当建立养老服务质量评估制度，定期对养老服务组织的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等进行综合评估。 -/
def norm_0b0128ef2a8e_50 : Norm := ⟨"民政部门", "建立养老服务质量评估制度，定期对养老服务组织的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等进行综合评估", .require⟩
theorem cases_0b0128ef2a8e_50 : Cases norm_0b0128ef2a8e_50 .aligned .opposed := obligation _ _

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
-/
/- 原文节选　第九条　施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并在工程项目开工前报工程项目所在地的县级人民政府城市管理部门备案。 -/
def norm_3024b1473153_9 : Norm := ⟨"施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并在工程项目开工前报工程项目所在地的县级人民政府城市管理部门备案", .require⟩
theorem cases_3024b1473153_9 : Cases norm_3024b1473153_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　施工单位应当选择经依法核准的运输单位，签订建筑垃圾运输合同，明确建筑垃圾的运输量、运输责任、运输费用以及贮存、利用、处置场所或者地点。 -/
def norm_3024b1473153_12 : Norm := ⟨"施工单位", "选择经依法核准的运输单位，签订建筑垃圾运输合同，明确建筑垃圾的运输量、运输责任、运输费用以及贮存、利用、处置场所或者地点", .require⟩
theorem cases_3024b1473153_12 : Cases norm_3024b1473153_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理等相关部门应当公布举报电话和线上举报等监督方式，受理公众举报和投诉，及时调查并反馈处理结果。 -/
def norm_3024b1473153_37 : Norm := ⟨"城市管理等相关部门", "公布举报电话和线上举报等监督方式，受理公众举报和投诉，及时调查并反馈处理结果", .require⟩
theorem cases_3024b1473153_37 : Cases norm_3024b1473153_37 .aligned .opposed := obligation _ _

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
-/
/- 原文节选　第五条　住房和城乡建设部门应当建立房屋安全管理信息化平台，与各有关部门实现信息互联互通，提高对房屋使用、安全鉴定、危险房屋治理等工作的信息化管理水平，为社会公众查询房屋安全信息提供便利。 -/
def norm_e2a012d66b7d_5 : Norm := ⟨"住房和城乡建设部门", "建立房屋安全管理信息化平台，与各有关部门实现信息互联互通，提高对房屋使用、安全鉴定、危险房屋治理等工作的信息化管理水平，为社会公众查询房屋安全信息提供便利", .require⟩
theorem cases_e2a012d66b7d_5 : Cases norm_e2a012d66b7d_5 .aligned .opposed := obligation _ _

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
-/
/- 原文节选　第七条　行业协会应当加强行业自律，将文明行为要求纳入行业规范，治理行业内不文明行为，促进行业文明建设。 -/
def norm_1aff33edb91e_7 : Norm := ⟨"行业协会", "加强行业自律，将文明行为要求纳入行业规范，治理行业内不文明行为，促进行业文明建设", .require⟩
theorem cases_1aff33edb91e_7 : Cases norm_1aff33edb91e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当遵守文明行为规范。 -/
def norm_1aff33edb91e_21 : Norm := ⟨"公民", "遵守文明行为规范", .require⟩
theorem cases_1aff33edb91e_21 : Cases norm_1aff33edb91e_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　有关部门和单位应当利用公共场所、场地、公共交通工具和公益广告设施等公示文明行为守则、公约，设置文明行为引导标识，宣传、倡导和规范文明行为。 -/
def norm_1aff33edb91e_33 : Norm := ⟨"有关部门和单位", "利用公共场所、场地、公共交通工具和公益广告设施等公示文明行为守则、公约，设置文明行为引导标识，宣传、倡导和规范文明行为", .require⟩
theorem cases_1aff33edb91e_33 : Cases norm_1aff33edb91e_33 .aligned .opposed := obligation _ _

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
-/
/- 原文节选　第八条　市城市管理部门应当会同有关部门和单位，依据国家和省有关信用评价的标准，依法加强信用管理，引导和激励停车场经营管理者规范经营。 -/
def norm_ce0b4a0c23b1_8 : Norm := ⟨"市城市管理部门", "会同有关部门和单位，依据国家和省有关信用评价的标准，依法加强信用管理，引导和激励停车场经营管理者规范经营", .require⟩
theorem cases_ce0b4a0c23b1_8 : Cases norm_ce0b4a0c23b1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　停车服务行业协会应当加强行业自律，建立健全行业自律规范，开展服务质量评价和宣传培训等工作，指导会员规范经营。 -/
def norm_ce0b4a0c23b1_9 : Norm := ⟨"停车服务行业协会", "加强行业自律，建立健全行业自律规范，开展服务质量评价和宣传培训等工作，指导会员规范经营", .require⟩
theorem cases_ce0b4a0c23b1_9 : Cases norm_ce0b4a0c23b1_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自设置、撤除道路临时停车泊位，或者设置影响机动车在道路临时停车泊位内停车的障碍物。 -/
def norm_ce0b4a0c23b1_31 : Norm := ⟨"任何单位和个人", "擅自设置、撤除道路临时停车泊位，或者设置影响机动车在道路临时停车泊位内停车的障碍物", .forbid⟩
theorem cases_ce0b4a0c23b1_31 : Cases norm_ce0b4a0c23b1_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　政府应当投资建设或者依托公共资源设置一定比例的免费公共停车场。 -/
def norm_ce0b4a0c23b1_32 : Norm := ⟨"政府", "投资建设或者依托公共资源设置一定比例的免费公共停车场", .require⟩
theorem cases_ce0b4a0c23b1_32 : Cases norm_ce0b4a0c23b1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　停车场的经营管理者应当依法办理营业执照、税务等相关手续。 -/
def norm_ce0b4a0c23b1_33 : Norm := ⟨"停车场的经营管理者", "依法办理营业执照、税务等相关手续", .require⟩
theorem cases_ce0b4a0c23b1_33 : Cases norm_ce0b4a0c23b1_33 .aligned .opposed := obligation _ _

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
-/
/- 原文节选　第十一条　水行政主管部门应当建立健全水利工程的监督检查制度，坚持科学管理，加强水利工程维修、养护工作。 -/
def norm_39f3af7ad3ce_11 : Norm := ⟨"水行政主管部门", "建立健全水利工程的监督检查制度，坚持科学管理，加强水利工程维修、养护工作", .require⟩
theorem cases_39f3af7ad3ce_11 : Cases norm_39f3af7ad3ce_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　水利工程管理单位应当明确职责，实行规范化、科学化、精细化管理，推进智慧水利建设，保障水利工程完好和运行安全。 -/
def norm_39f3af7ad3ce_13 : Norm := ⟨"水利工程管理单位", "明确职责，实行规范化、科学化、精细化管理，推进智慧水利建设，保障水利工程完好和运行安全", .require⟩
theorem cases_39f3af7ad3ce_13 : Cases norm_39f3af7ad3ce_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　水行政主管部门应当按照规定的权限，加强对水利工程及其管理范围内建设等活动的监督管理。 -/
def norm_39f3af7ad3ce_16 : Norm := ⟨"水行政主管部门", "按照规定的权限，加强对水利工程及其管理范围内建设等活动的监督管理", .require⟩
theorem cases_39f3af7ad3ce_16 : Cases norm_39f3af7ad3ce_16 .aligned .opposed := obligation _ _

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
-/
/- 原文节选　第二十八条　设置消防控制室的单位应当实行二十四小时值班制度，每班值班人员不少于两人。 -/
def norm_499aab650e6e_28 : Norm := ⟨"设置消防控制室的单位", "实行二十四小时值班制度，每班值班人员不少于两人", .require⟩
theorem cases_499aab650e6e_28 : Cases norm_499aab650e6e_28 .aligned .opposed := obligation _ _

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
-/
/- 原文节选　第十一条　风景区管理机构应当参与涉及风景区的各类专项规划的会审。 -/
def norm_a3db6795d574_11 : Norm := ⟨"风景区管理机构", "参与涉及风景区的各类专项规划的会审", .require⟩
theorem cases_a3db6795d574_11 : Cases norm_a3db6795d574_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　风景区管理机构应当会同相关行政主管部门，对风景名胜资源进行调查、登记，报市人民政府确认，建立风景名胜资源档案及相关数据库，并向社会公开。 -/
def norm_a3db6795d574_19 : Norm := ⟨"风景区管理机构", "会同相关行政主管部门，对风景名胜资源进行调查、登记，报市人民政府确认，建立风景名胜资源档案及相关数据库，并向社会公开", .require⟩
theorem cases_a3db6795d574_19 : Cases norm_a3db6795d574_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　风景区管理机构应当会同有关行政主管部门，根据风景区旅游发展专项规划以及风景区的承载能力，科学确定游览接待容量、游览线路、经营服务网点和特色街区业态布局。 -/
def norm_a3db6795d574_22 : Norm := ⟨"风景区管理机构", "会同有关行政主管部门，根据风景区旅游发展专项规划以及风景区的承载能力，科学确定游览接待容量、游览线路、经营服务网点和特色街区业态布局", .require⟩
theorem cases_a3db6795d574_22 : Cases norm_a3db6795d574_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　风景区管理机构应当根据风景名胜资源的自然特点和文化内涵，培育和发展文化产业、特色旅游、体育健身等公益性、大众化服务项目，优化风景区生态旅游、文化休闲功能。 -/
def norm_a3db6795d574_23 : Norm := ⟨"风景区管理机构", "根据风景名胜资源的自然特点和文化内涵，培育和发展文化产业、特色旅游、体育健身等公益性、大众化服务项目，优化风景区生态旅游、文化休闲功能", .require⟩
theorem cases_a3db6795d574_23 : Cases norm_a3db6795d574_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市市政园林主管部门和崇川区人民政府应当完善风景区及其周边雨污分流、污水截流等管网设施。 -/
def norm_a3db6795d574_25 : Norm := ⟨"市市政园林主管部门和崇川区人民政府", "完善风景区及其周边雨污分流、污水截流等管网设施", .require⟩
theorem cases_a3db6795d574_25 : Cases norm_a3db6795d574_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　生态环境行政主管部门应当定期组织监测濠河水质，并向社会公布。 -/
def norm_a3db6795d574_26 : Norm := ⟨"生态环境行政主管部门", "定期组织监测濠河水质，并向社会公布", .require⟩
theorem cases_a3db6795d574_26 : Cases norm_a3db6795d574_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　风景区管理机构应当建立管理制度，落实管理责任，完善风景区管理数字化信息系统，并与城市管理信息系统相融合。 -/
def norm_a3db6795d574_30 : Norm := ⟨"风景区管理机构", "建立管理制度，落实管理责任，完善风景区管理数字化信息系统，并与城市管理信息系统相融合", .require⟩
theorem cases_a3db6795d574_30 : Cases norm_a3db6795d574_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　风景区管理机构应当会同有关行政主管部门完善旅游公共服务，建设旅游基础设施，推进智慧旅游发展，合理设置游览标志和安全警示标牌，建立旅游公共信息和咨询平台，提供必要的信息咨询服务。 -/
def norm_a3db6795d574_31 : Norm := ⟨"风景区管理机构", "会同有关行政主管部门完善旅游公共服务，建设旅游基础设施，推进智慧旅游发展，合理设置游览标志和安全警示标牌，建立旅游公共信息和咨询平台，提供必要的信息咨询服务", .require⟩
theorem cases_a3db6795d574_31 : Cases norm_a3db6795d574_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　风景区管理机构应当加强景区安全管理，制定并公布安全管理规定和应急救援预案，督促和检查有关单位，落实安全责任。 -/
def norm_a3db6795d574_32 : Norm := ⟨"风景区管理机构", "加强景区安全管理，制定并公布安全管理规定和应急救援预案，督促和检查有关单位，落实安全责任", .require⟩
theorem cases_a3db6795d574_32 : Cases norm_a3db6795d574_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　风景区内的单位和个人应当自觉遵守风景区管理规定，服从风景区管理机构的统一管理，保护风景名胜资源和生态环境，爱护公共设施，维护环境卫生和公共秩序。 -/
def norm_a3db6795d574_36 : Norm := ⟨"风景区内的单位和个人", "自觉遵守风景区管理规定，服从风景区管理机构的统一管理，保护风景名胜资源和生态环境，爱护公共设施，维护环境卫生和公共秩序", .require⟩
theorem cases_a3db6795d574_36 : Cases norm_a3db6795d574_36 .aligned .opposed := obligation _ _

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
-/
/- 原文节选　第十二条　县级人民政府应当根据畜禽养殖规模，规划建设畜禽养殖废弃物处理中心，为畜禽养殖单位和个人提供畜禽废弃物处理社会化服务。 -/
def norm_e4888f7058ec_12 : Norm := ⟨"县级人民政府", "根据畜禽养殖规模，规划建设畜禽养殖废弃物处理中心，为畜禽养殖单位和个人提供畜禽废弃物处理社会化服务", .require⟩
theorem cases_e4888f7058ec_12 : Cases norm_e4888f7058ec_12 .aligned .opposed := obligation _ _

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
-/
/- 原文节选　第十一条　市场监督管理（知识产权）部门应当指导企业将知识产权与技术标准有效融合，支持知识产权权利人将自主知识产权转化为国际标准、国家标准、行业标准、地方标准或者团体标准。 -/
def norm_6d630212b1b1_11 : Norm := ⟨"市场监督管理（知识产权）部门", "指导企业将知识产权与技术标准有效融合，支持知识产权权利人将自主知识产权转化为国际标准、国家标准、行业标准、地方标准或者团体标准", .require⟩
theorem cases_6d630212b1b1_11 : Cases norm_6d630212b1b1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　负有知识产权管理职责的部门应当强化知识产权申请注册质量监管，依法制止不以保护创新为目的的非正常专利申请、不以使用为目的的恶意商标注册、作品著作权重复登记和恶意登记等行为。 -/
def norm_6d630212b1b1_16 : Norm := ⟨"负有知识产权管理职责的部门", "强化知识产权申请注册质量监管，依法制止不以保护创新为目的的非正常专利申请、不以使用为目的的恶意商标注册、作品著作权重复登记和恶意登记等行为", .require⟩
theorem cases_6d630212b1b1_16 : Cases norm_6d630212b1b1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市场监督管理（知识产权）等部门应当支持引导企业完善知识产权规范管理体系，鼓励企业建立知识产权总监制度，提升知识产权意识和管理水平。 -/
def norm_6d630212b1b1_17 : Norm := ⟨"市场监督管理（知识产权）等部门", "支持引导企业完善知识产权规范管理体系，鼓励企业建立知识产权总监制度，提升知识产权意识和管理水平", .require⟩
theorem cases_6d630212b1b1_17 : Cases norm_6d630212b1b1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市场监督管理（知识产权）部门应当会同公安机关健全本市商标保护名录，将容易被侵权的注册商标纳入重点保护范围。 -/
def norm_6d630212b1b1_24 : Norm := ⟨"市场监督管理（知识产权）部门", "会同公安机关健全本市商标保护名录，将容易被侵权的注册商标纳入重点保护范围", .require⟩
theorem cases_6d630212b1b1_24 : Cases norm_6d630212b1b1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市场监督管理（知识产权）部门应当完善专利侵权纠纷行政裁决机制，对基本事实清楚、证据确凿、权利义务关系明确的简单专利行政裁决案件，依法探索适用简易程序、独任审理等机制。 -/
def norm_6d630212b1b1_25 : Norm := ⟨"市场监督管理（知识产权）部门", "完善专利侵权纠纷行政裁决机制，对基本事实清楚、证据确凿、权利义务关系明确的简单专利行政裁决案件，依法探索适用简易程序、独任审理等机制", .require⟩
theorem cases_6d630212b1b1_25 : Cases norm_6d630212b1b1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　负有知识产权管理职责的部门应当会同数据部门建立与数据相关的知识产权保护机制，对依法获取的、经过一定规则或者算法加工处理、具有实用价值和智力成果属性的数据进行保护，推动开展数据相关知识产权登记。 -/
def norm_6d630212b1b1_27 : Norm := ⟨"负有知识产权管理职责的部门", "会同数据部门建立与数据相关的知识产权保护机制，对依法获取的、经过一定规则或者算法加工处理、具有实用价值和智力成果属性的数据进行保护，推动开展数据相关知识产权登记", .require⟩
theorem cases_6d630212b1b1_27 : Cases norm_6d630212b1b1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　负有知识产权管理职责的部门应当健全知识产权违法案件协调联动和线上线下快速协查机制，加强对侵权集中领域和易发风险区域的监督检查。 -/
def norm_6d630212b1b1_30 : Norm := ⟨"负有知识产权管理职责的部门", "健全知识产权违法案件协调联动和线上线下快速协查机制，加强对侵权集中领域和易发风险区域的监督检查", .require⟩
theorem cases_6d630212b1b1_30 : Cases norm_6d630212b1b1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　司法行政部门应当鼓励和支持公证机构运用电子签名、数据加密、区块链等技术，创新公证证明和公证服务方式，优化公证流程，为知识产权创造、运用与保护等提供全过程的优质公证服务。 -/
def norm_6d630212b1b1_33 : Norm := ⟨"司法行政部门", "鼓励和支持公证机构运用电子签名、数据加密、区块链等技术，创新公证证明和公证服务方式，优化公证流程，为知识产权创造、运用与保护等提供全过程的优质公证服务", .require⟩
theorem cases_6d630212b1b1_33 : Cases norm_6d630212b1b1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府及其有关部门应当扶持和促进知识产权相关行业协会发展。 -/
def norm_6d630212b1b1_35 : Norm := ⟨"市人民政府及其有关部门", "扶持和促进知识产权相关行业协会发展", .require⟩
theorem cases_6d630212b1b1_35 : Cases norm_6d630212b1b1_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市市场监督管理（知识产权）部门应当会同有关单位建立知识产权专家咨询委员会和专家库，为知识产权工作提供咨询、论证等服务。 -/
def norm_6d630212b1b1_43 : Norm := ⟨"市市场监督管理（知识产权）部门", "会同有关单位建立知识产权专家咨询委员会和专家库，为知识产权工作提供咨询、论证等服务", .require⟩
theorem cases_6d630212b1b1_43 : Cases norm_6d630212b1b1_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市场监督管理（知识产权）部门应当编制发布企业知识产权保护指南，引导企业建立知识产权风险防控机制。 -/
def norm_6d630212b1b1_45 : Norm := ⟨"市场监督管理（知识产权）部门", "编制发布企业知识产权保护指南，引导企业建立知识产权风险防控机制", .require⟩
theorem cases_6d630212b1b1_45 : Cases norm_6d630212b1b1_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市场监督管理（知识产权）部门应当加强对知识产权代理机构的监管，引导代理机构健全内部管理制度和岗位责任制度，提高服务质量。 -/
def norm_6d630212b1b1_46 : Norm := ⟨"市场监督管理（知识产权）部门", "加强对知识产权代理机构的监管，引导代理机构健全内部管理制度和岗位责任制度，提高服务质量", .require⟩
theorem cases_6d630212b1b1_46 : Cases norm_6d630212b1b1_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市人民政府应当鼓励和支持张謇企业家学院、高等学校加强与企业、科研院所、知识产权服务机构等合作，联合培养知识产权实务人才。 -/
def norm_6d630212b1b1_48 : Norm := ⟨"市人民政府", "鼓励和支持张謇企业家学院、高等学校加强与企业、科研院所、知识产权服务机构等合作，联合培养知识产权实务人才", .require⟩
theorem cases_6d630212b1b1_48 : Cases norm_6d630212b1b1_48 .aligned .opposed := obligation _ _

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
-/
/- 原文节选　第十条　市人民政府应当前瞻布局未来产业，重点围绕智能、低碳、健康三个方向，加强对第三代半导体、通用智能、未来网络、新型储能、合成生物、细胞与基因技术、深海空天等前沿领域研究的组织和核心技术攻关。 -/
def norm_84f95c50e780_10 : Norm := ⟨"市人民政府", "前瞻布局未来产业，重点围绕智能、低碳、健康三个方向，加强对第三代半导体、通用智能、未来网络、新型储能、合成生物、细胞与基因技术、深海空天等前沿领域研究的组织和核心技术攻关", .require⟩
theorem cases_84f95c50e780_10 : Cases norm_84f95c50e780_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当积极参与构建区域科技创新合作机制和协同互助机制，建设长江口产业创新协同区，实施区域创新合作，推动要素集聚，促进区域联动、分工协作、协同推进，加快建设具有国际知名度、全国影响力和长三角引领性的区域科技创新中心。 -/
def norm_84f95c50e780_35 : Norm := ⟨"市人民政府", "积极参与构建区域科技创新合作机制和协同互助机制，建设长江口产业创新协同区，实施区域创新合作，推动要素集聚，促进区域联动、分工协作、协同推进，加快建设具有国际知名度、全国影响力和长三角引领性的区域科技创新中心", .require⟩
theorem cases_84f95c50e780_35 : Cases norm_84f95c50e780_35 .aligned .opposed := obligation _ _

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
-/
/- 原文节选　第五条　市人民政府应当加强对轨道交通工作的领导，将发展轨道交通纳入国民经济和社会发展规划，建立轨道交通工作协调机制，及时研究解决轨道交通工作中的重大问题，构建共建共治的轨道交通安全运行治理体系，倡导轨道交通等绿色出行方式。 -/
def norm_512384e65fdf_5 : Norm := ⟨"市人民政府", "加强对轨道交通工作的领导，将发展轨道交通纳入国民经济和社会发展规划，建立轨道交通工作协调机制，及时研究解决轨道交通工作中的重大问题，构建共建共治的轨道交通安全运行治理体系，倡导轨道交通等绿色出行方式", .require⟩
theorem cases_512384e65fdf_5 : Cases norm_512384e65fdf_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自然资源和规划主管部门应当会同相关部门按照批准的轨道交通规划，做好轨道交通沿线及车站周边用地的控制管理。 -/
def norm_512384e65fdf_12 : Norm := ⟨"自然资源和规划主管部门", "会同相关部门按照批准的轨道交通规划，做好轨道交通沿线及车站周边用地的控制管理", .require⟩
theorem cases_512384e65fdf_12 : Cases norm_512384e65fdf_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　轨道交通经营单位应当建立控制保护区日常巡查制度，开展日常巡查，并进行全过程记录。 -/
def norm_512384e65fdf_27 : Norm := ⟨"轨道交通经营单位", "建立控制保护区日常巡查制度，开展日常巡查，并进行全过程记录", .require⟩
theorem cases_512384e65fdf_27 : Cases norm_512384e65fdf_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市交通运输主管部门应当会同相关部门制定、公布轨道交通运营服务规范和乘客守则，建立健全监管制度，依法指导和监督轨道交通运营活动。 -/
def norm_512384e65fdf_28 : Norm := ⟨"市交通运输主管部门", "会同相关部门制定、公布轨道交通运营服务规范和乘客守则，建立健全监管制度，依法指导和监督轨道交通运营活动", .require⟩
theorem cases_512384e65fdf_28 : Cases norm_512384e65fdf_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　轨道交通经营单位应当根据轨道交通沿线乘客出行规律以及网络化运输组织要求，合理编制列车运行图，并报市交通运输主管部门备案。 -/
def norm_512384e65fdf_31 : Norm := ⟨"轨道交通经营单位", "根据轨道交通沿线乘客出行规律以及网络化运输组织要求，合理编制列车运行图，并报市交通运输主管部门备案", .require⟩
theorem cases_512384e65fdf_31 : Cases norm_512384e65fdf_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　轨道交通经营单位应当建立内部服务质量监督、检查、考核机制，每年一月三十一日前向市交通运输主管部门报告上一年度运营服务质量承诺履行情况。 -/
def norm_512384e65fdf_38 : Norm := ⟨"轨道交通经营单位", "建立内部服务质量监督、检查、考核机制，每年一月三十一日前向市交通运输主管部门报告上一年度运营服务质量承诺履行情况", .require⟩
theorem cases_512384e65fdf_38 : Cases norm_512384e65fdf_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　轨道交通经营单位应当按照有关规定建立完善风险分级管控和隐患排查治理双重预防制度。 -/
def norm_512384e65fdf_42 : Norm := ⟨"轨道交通经营单位", "按照有关规定建立完善风险分级管控和隐患排查治理双重预防制度", .require⟩
theorem cases_512384e65fdf_42 : Cases norm_512384e65fdf_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　轨道交通经营单位应当加强轨道交通客流监测。 -/
def norm_512384e65fdf_48 : Norm := ⟨"轨道交通经营单位", "加强轨道交通客流监测", .require⟩
theorem cases_512384e65fdf_48 : Cases norm_512384e65fdf_48 .aligned .opposed := obligation _ _

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
-/
/- 原文节选　第六条　市人民政府应当将森林公园的建设、发展和保护纳入国民经济和社会发展规划，加强对森林公园管理工作的组织领导，协调处理相关事项。 -/
def norm_8ff9306daebf_6 : Norm := ⟨"市人民政府", "将森林公园的建设、发展和保护纳入国民经济和社会发展规划，加强对森林公园管理工作的组织领导，协调处理相关事项", .require⟩
theorem cases_8ff9306daebf_6 : Cases norm_8ff9306daebf_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　森林公园管理机构应当对森林公园的范围标界立桩，并按照规定使用国家森林公园专用标志。 -/
def norm_8ff9306daebf_10 : Norm := ⟨"森林公园管理机构", "对森林公园的范围标界立桩，并按照规定使用国家森林公园专用标志", .require⟩
theorem cases_8ff9306daebf_10 : Cases norm_8ff9306daebf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　森林公园管理机构应当对森林风景资源、古树名木和生物多样性进行调查建档，制定相应的保护措施。 -/
def norm_8ff9306daebf_12 : Norm := ⟨"森林公园管理机构", "对森林风景资源、古树名木和生物多样性进行调查建档，制定相应的保护措施", .require⟩
theorem cases_8ff9306daebf_12 : Cases norm_8ff9306daebf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　森林公园管理机构和有关行政主管部门应当对森林公园内的不可移动文物、历史建筑等进行登记编号和建档，设置保护设施和宣传教育标志。 -/
def norm_8ff9306daebf_13 : Norm := ⟨"森林公园管理机构和有关行政主管部门", "对森林公园内的不可移动文物、历史建筑等进行登记编号和建档，设置保护设施和宣传教育标志", .require⟩
theorem cases_8ff9306daebf_13 : Cases norm_8ff9306daebf_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　森林公园管理机构和有关行政主管部门应当加强对林业有害生物的监测，采取生物防治为主，生物、化学、物理防治相结合的方式，做好林业有害生物防治。 -/
def norm_8ff9306daebf_15 : Norm := ⟨"森林公园管理机构和有关行政主管部门", "加强对林业有害生物的监测，采取生物防治为主，生物、化学、物理防治相结合的方式，做好林业有害生物防治", .require⟩
theorem cases_8ff9306daebf_15 : Cases norm_8ff9306daebf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　森林公园管理机构应当建立健全森林防火责任制度，加强防火宣传和用火管理，建立森林火灾扑救队伍，配备必要的森林防火设施和设备，设置森林防火安全警示标志。 -/
def norm_8ff9306daebf_16 : Norm := ⟨"森林公园管理机构", "建立健全森林防火责任制度，加强防火宣传和用火管理，建立森林火灾扑救队伍，配备必要的森林防火设施和设备，设置森林防火安全警示标志", .require⟩
theorem cases_8ff9306daebf_16 : Cases norm_8ff9306daebf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　森林公园管理机构应当制定安全责任制度和应急预案，组织安全培训、应急演练，设置安全、卫生、环保设施和标志，定期对交通、游乐、安全等设施进行检查、保养和维修。 -/
def norm_8ff9306daebf_18 : Norm := ⟨"森林公园管理机构", "制定安全责任制度和应急预案，组织安全培训、应急演练，设置安全、卫生、环保设施和标志，定期对交通、游乐、安全等设施进行检查、保养和维修", .require⟩
theorem cases_8ff9306daebf_18 : Cases norm_8ff9306daebf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　森林公园管理机构应当优化智能服务和智慧管理系统，建立数字化管理档案，根据森林公园的承载能力对游客流量实施预警管理、预约管理和容量控制。 -/
def norm_8ff9306daebf_20 : Norm := ⟨"森林公园管理机构", "优化智能服务和智慧管理系统，建立数字化管理档案，根据森林公园的承载能力对游客流量实施预警管理、预约管理和容量控制", .require⟩
theorem cases_8ff9306daebf_20 : Cases norm_8ff9306daebf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　森林公园管理机构应当完善日常巡查和检查制度，与有关行政管理部门建立执法联动机制，依法查处违法行为。 -/
def norm_8ff9306daebf_21 : Norm := ⟨"森林公园管理机构", "完善日常巡查和检查制度，与有关行政管理部门建立执法联动机制，依法查处违法行为", .require⟩
theorem cases_8ff9306daebf_21 : Cases norm_8ff9306daebf_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty
