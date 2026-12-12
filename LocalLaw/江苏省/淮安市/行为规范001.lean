import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
-/
/- 原文节选　第四条　本市各级人民政府应当加强优化营商环境工作的组织领导，持续完善优化营商环境政策措施，健全监督和协调机制，解决影响营商环境的重点、难点问题。 -/
def norm_86e46b5115c1_4 : Norm := ⟨"本市各级人民政府", "加强优化营商环境工作的组织领导，持续完善优化营商环境政策措施，健全监督和协调机制，解决影响营商环境的重点、难点问题", .require⟩
theorem cases_86e46b5115c1_4 : Cases norm_86e46b5115c1_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　行政审批部门应当会同有关部门完善中介服务机构超市平台，编制行政审批中介服务事项清单并实行动态管理。 -/
def norm_86e46b5115c1_17 : Norm := ⟨"行政审批部门", "会同有关部门完善中介服务机构超市平台，编制行政审批中介服务事项清单并实行动态管理", .require⟩
theorem cases_86e46b5115c1_17 : Cases norm_86e46b5115c1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　行业主管部门应当按照各自职责，建立健全市场主体信息库，向市场主体分类推送相关的法律、法规、规章和其他政策措施。 -/
def norm_86e46b5115c1_24 : Norm := ⟨"行业主管部门", "按照各自职责，建立健全市场主体信息库，向市场主体分类推送相关的法律、法规、规章和其他政策措施", .require⟩
theorem cases_86e46b5115c1_24 : Cases norm_86e46b5115c1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立涉及市场主体经济活动政策评估制度。 -/
def norm_86e46b5115c1_25 : Norm := ⟨"市人民政府", "建立涉及市场主体经济活动政策评估制度", .require⟩
theorem cases_86e46b5115c1_25 : Cases norm_86e46b5115c1_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　行政执法部门应当优先采取说服教育、劝导示范、警示提醒等行政指导手段纠正违法行为。 -/
def norm_86e46b5115c1_36 : Norm := ⟨"行政执法部门", "优先采取说服教育、劝导示范、警示提醒等行政指导手段纠正违法行为", .require⟩
theorem cases_86e46b5115c1_36 : Cases norm_86e46b5115c1_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　审判机关应当加强一站式诉讼服务中心建设，提升综合诉讼服务平台的运行效能。 -/
def norm_86e46b5115c1_38 : Norm := ⟨"审判机关", "加强一站式诉讼服务中心建设，提升综合诉讼服务平台的运行效能", .require⟩
theorem cases_86e46b5115c1_38 : Cases norm_86e46b5115c1_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　检察机关应当综合运用公诉、不起诉、抗诉、检察建议、公益诉讼等方式维护市场主体的合法权益，促进其依法、规范生产经营。 -/
def norm_86e46b5115c1_39 : Norm := ⟨"检察机关", "综合运用公诉、不起诉、抗诉、检察建议、公益诉讼等方式维护市场主体的合法权益，促进其依法、规范生产经营", .require⟩
theorem cases_86e46b5115c1_39 : Cases norm_86e46b5115c1_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　司法行政部门应当加强公共法律服务体系建设，优化律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务资源配置，为市场主体提供专业化的法律服务。 -/
def norm_86e46b5115c1_40 : Norm := ⟨"司法行政部门", "加强公共法律服务体系建设，优化律师、公证、司法鉴定、调解、仲裁、法律援助等法律服务资源配置，为市场主体提供专业化的法律服务", .require⟩
theorem cases_86e46b5115c1_40 : Cases norm_86e46b5115c1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　监察机关应当畅通市场主体反映问题的渠道，严肃查处损害营商环境的违法违规行为。 -/
def norm_86e46b5115c1_41 : Norm := ⟨"监察机关", "畅通市场主体反映问题的渠道，严肃查处损害营商环境的违法违规行为", .require⟩
theorem cases_86e46b5115c1_41 : Cases norm_86e46b5115c1_41 .aligned .opposed := obligation _ _

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
-/
/- 原文节选　第二十二条　淮安区人民政府应当组织开展国家历史文化名城的日常巡查工作，及时处置或者劝阻、制止危害保护对象的行为。 -/
def norm_97295f9ae7d5_22 : Norm := ⟨"淮安区人民政府", "组织开展国家历史文化名城的日常巡查工作，及时处置或者劝阻、制止危害保护对象的行为", .require⟩
theorem cases_97295f9ae7d5_22 : Cases norm_97295f9ae7d5_22 .aligned .opposed := obligation _ _

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
-/
/- 原文节选　第十二条　县（区）人民政府应当组织开展农村电力线、通信线、广播电视线等维护梳理工作，推动线路违规搭挂治理，清理废弃杆线、基站。 -/
def norm_cea68238e033_12 : Norm := ⟨"县（区）人民政府", "组织开展农村电力线、通信线、广播电视线等维护梳理工作，推动线路违规搭挂治理，清理废弃杆线、基站", .require⟩
theorem cases_cea68238e033_12 : Cases norm_cea68238e033_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当采取控源截污、清淤疏浚、水系连通、生态修复、水体净化等措施恢复乡村水生态，改善乡村水生态环境质量。 -/
def norm_cea68238e033_13 : Norm := ⟨"各级人民政府", "采取控源截污、清淤疏浚、水系连通、生态修复、水体净化等措施恢复乡村水生态，改善乡村水生态环境质量", .require⟩
theorem cases_cea68238e033_13 : Cases norm_cea68238e033_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市管理部门应当指导镇、街道合理规划建设农村公共厕所，推动、指导镇、街道做好厕所保洁、粪污清运和设施维护等工作。 -/
def norm_cea68238e033_18 : Norm := ⟨"城市管理部门", "指导镇、街道合理规划建设农村公共厕所，推动、指导镇、街道做好厕所保洁、粪污清运和设施维护等工作", .require⟩
theorem cases_cea68238e033_18 : Cases norm_cea68238e033_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县（区）人民政府应当根据乡村的人口密度、自然环境、污水产生规模，科学确定农村生活污水处理模式，鼓励支持应用新技术、新工艺处理生活污水。 -/
def norm_cea68238e033_19 : Norm := ⟨"县（区）人民政府", "根据乡村的人口密度、自然环境、污水产生规模，科学确定农村生活污水处理模式，鼓励支持应用新技术、新工艺处理生活污水", .require⟩
theorem cases_cea68238e033_19 : Cases norm_cea68238e033_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府应当建立健全定点投放、定时收集、规范转运、集中处置的生活垃圾收运处置体系。 -/
def norm_cea68238e033_20 : Norm := ⟨"县（区）人民政府", "建立健全定点投放、定时收集、规范转运、集中处置的生活垃圾收运处置体系", .require⟩
theorem cases_cea68238e033_20 : Cases norm_cea68238e033_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理部门应当指导督促农村生活垃圾源头减量、分类投放，推行符合农村特点、简便易行的分类投放、有机垃圾生态处理模式。 -/
def norm_cea68238e033_23 : Norm := ⟨"城市管理部门", "指导督促农村生活垃圾源头减量、分类投放，推行符合农村特点、简便易行的分类投放、有机垃圾生态处理模式", .require⟩
theorem cases_cea68238e033_23 : Cases norm_cea68238e033_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　农业农村部门应当指导并统筹安排秸秆机械化还田和离田收储利用工作。 -/
def norm_cea68238e033_29 : Norm := ⟨"农业农村部门", "指导并统筹安排秸秆机械化还田和离田收储利用工作", .require⟩
theorem cases_cea68238e033_29 : Cases norm_cea68238e033_29 .aligned .opposed := obligation _ _

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
-/
/- 原文节选　第二十二条　筹备组中的业主成员应当从具有完全民事行为能力、遵守临时管理规约、履行业主义务的业主中产生。 -/
def norm_103ab5ba880e_22 : Norm := ⟨"筹备组中的业主成员", "从具有完全民事行为能力、遵守临时管理规约、履行业主义务的业主中产生", .require⟩
theorem cases_103ab5ba880e_22 : Cases norm_103ab5ba880e_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市物业管理主管部门应当会同城市管理等相关主管部门制定住宅物业管理区域临时管理规约示范文本。 -/
def norm_103ab5ba880e_41 : Norm := ⟨"市物业管理主管部门", "会同城市管理等相关主管部门制定住宅物业管理区域临时管理规约示范文本", .require⟩
theorem cases_103ab5ba880e_41 : Cases norm_103ab5ba880e_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　建设单位应当通过招投标方式选聘物业服务企业，并将招标和中标有关资料报物业所在地县（区）物业管理主管部门备案。 -/
def norm_103ab5ba880e_42 : Norm := ⟨"建设单位", "通过招投标方式选聘物业服务企业，并将招标和中标有关资料报物业所在地县（区）物业管理主管部门备案", .require⟩
theorem cases_103ab5ba880e_42 : Cases norm_103ab5ba880e_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　建设单位应当按照国家有关规定和商品房买卖合同的约定，交付权属明确、资料完整、质量合格、功能完备、配套齐全的物业。 -/
def norm_103ab5ba880e_44 : Norm := ⟨"建设单位", "按照国家有关规定和商品房买卖合同的约定，交付权属明确、资料完整、质量合格、功能完备、配套齐全的物业", .require⟩
theorem cases_103ab5ba880e_44 : Cases norm_103ab5ba880e_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　物业服务企业应当自物业交接后三十日内，持有关材料到物业所在地县（区）物业管理主管部门备案。 -/
def norm_103ab5ba880e_47 : Norm := ⟨"物业服务企业", "自物业交接后三十日内，持有关材料到物业所在地县（区）物业管理主管部门备案", .require⟩
theorem cases_103ab5ba880e_47 : Cases norm_103ab5ba880e_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县（区）物业管理主管部门应当按照自愿、公平、择优的原则建立物业服务企业应急备选库。 -/
def norm_103ab5ba880e_55 : Norm := ⟨"县（区）物业管理主管部门", "按照自愿、公平、择优的原则建立物业服务企业应急备选库", .require⟩
theorem cases_103ab5ba880e_55 : Cases norm_103ab5ba880e_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　建设单位应当按照国家规定的保修期限、保修范围，承担物业保修责任。 -/
def norm_103ab5ba880e_68 : Norm := ⟨"建设单位", "按照国家规定的保修期限、保修范围，承担物业保修责任", .require⟩
theorem cases_103ab5ba880e_68 : Cases norm_103ab5ba880e_68 .aligned .opposed := obligation _ _

/- 原文节选　第八十二条　物业管理主管部门应当会同司法行政部门、人民法院建立物业纠纷行政调解、人民调解与司法调解的衔接机制，引导当事人通过调解解决物业纠纷。 -/
def norm_103ab5ba880e_82 : Norm := ⟨"物业管理主管部门", "会同司法行政部门、人民法院建立物业纠纷行政调解、人民调解与司法调解的衔接机制，引导当事人通过调解解决物业纠纷", .require⟩
theorem cases_103ab5ba880e_82 : Cases norm_103ab5ba880e_82 .aligned .opposed := obligation _ _

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
-/
/- 原文节选　第五条　特种设备安全监督管理部门应当加强住宅电梯安全法律、法规和安全知识宣传。 -/
def norm_ff2e9311b668_5 : Norm := ⟨"特种设备安全监督管理部门", "加强住宅电梯安全法律、法规和安全知识宣传", .require⟩
theorem cases_ff2e9311b668_5 : Cases norm_ff2e9311b668_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　电梯行业协会应当建立行业自律机制，制定行业规范，推进行业诚信经营，维护公平竞争，提高行业服务水平。 -/
def norm_ff2e9311b668_6 : Norm := ⟨"电梯行业协会", "建立行业自律机制，制定行业规范，推进行业诚信经营，维护公平竞争，提高行业服务水平", .require⟩
theorem cases_ff2e9311b668_6 : Cases norm_ff2e9311b668_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　住宅电梯使用单位应当对电梯进行维护保养或者委托维护保养单位进行维护保养。 -/
def norm_ff2e9311b668_17 : Norm := ⟨"住宅电梯使用单位", "对电梯进行维护保养或者委托维护保养单位进行维护保养", .require⟩
theorem cases_ff2e9311b668_17 : Cases norm_ff2e9311b668_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　住宅电梯使用单位应当制定电梯困人处置预案并定期演练。 -/
def norm_ff2e9311b668_19 : Norm := ⟨"住宅电梯使用单位", "制定电梯困人处置预案并定期演练", .require⟩
theorem cases_ff2e9311b668_19 : Cases norm_ff2e9311b668_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　住宅电梯使用单位应当在电梯检验合格有效期届满前一个月向电梯检验机构提出定期检验申请。 -/
def norm_ff2e9311b668_28 : Norm := ⟨"住宅电梯使用单位", "在电梯检验合格有效期届满前一个月向电梯检验机构提出定期检验申请", .require⟩
theorem cases_ff2e9311b668_28 : Cases norm_ff2e9311b668_28 .aligned .opposed := obligation _ _

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
-/
/- 原文节选　第七条　城市管理部门应当对公共停车场、非机动车公共停放场所开展定期检查，核实经营性公共停车场备案手续、停车容量、管理服务规范等信息，督促经营者、管理者落实停车场管理责任。 -/
def norm_abb0fd635a27_7 : Norm := ⟨"城市管理部门", "对公共停车场、非机动车公共停放场所开展定期检查，核实经营性公共停车场备案手续、停车容量、管理服务规范等信息，督促经营者、管理者落实停车场管理责任", .require⟩
theorem cases_abb0fd635a27_7 : Cases norm_abb0fd635a27_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市管理部门应当会同自然资源和规划、发展改革、住房和城乡建设、公安机关交通管理、交通运输等部门，编制停车场专项规划，报同级人民政府批准后纳入国土空间控制性详细规划。 -/
def norm_abb0fd635a27_8 : Norm := ⟨"城市管理部门", "会同自然资源和规划、发展改革、住房和城乡建设、公安机关交通管理、交通运输等部门，编制停车场专项规划，报同级人民政府批准后纳入国土空间控制性详细规划", .require⟩
theorem cases_abb0fd635a27_8 : Cases norm_abb0fd635a27_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　住房和城乡建设部门应当根据停车场专项规划，会同发展改革、自然资源和规划、城市管理、公安机关交通管理等部门编制公共停车场年度建设计划，报同级人民政府批准后实施。 -/
def norm_abb0fd635a27_9 : Norm := ⟨"住房和城乡建设部门", "根据停车场专项规划，会同发展改革、自然资源和规划、城市管理、公安机关交通管理等部门编制公共停车场年度建设计划，报同级人民政府批准后实施", .require⟩
theorem cases_abb0fd635a27_9 : Cases norm_abb0fd635a27_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自然资源和规划部门应当定期组织评估、调整建设项目的停车位配建标准，并向社会公布。 -/
def norm_abb0fd635a27_12 : Norm := ⟨"自然资源和规划部门", "定期组织评估、调整建设项目的停车位配建标准，并向社会公布", .require⟩
theorem cases_abb0fd635a27_12 : Cases norm_abb0fd635a27_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市管理部门应当加强对共享单车、公共自行车的监督管理。 -/
def norm_abb0fd635a27_34 : Norm := ⟨"城市管理部门", "加强对共享单车、公共自行车的监督管理", .require⟩
theorem cases_abb0fd635a27_34 : Cases norm_abb0fd635a27_34 .aligned .opposed := obligation _ _

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
-/
/- 原文节选　第八条　本市各级人民政府和相关部门应当通过多种形式加强依法养犬、文明养犬以及狂犬病防治等宣传教育。 -/
def norm_325438a1a8eb_8 : Norm := ⟨"本市各级人民政府和相关部门", "通过多种形式加强依法养犬、文明养犬以及狂犬病防治等宣传教育", .require⟩
theorem cases_325438a1a8eb_8 : Cases norm_325438a1a8eb_8 .aligned .opposed := obligation _ _

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
-/
/- 原文节选　第十二条　市场监督管理部门应当会同大数据管理等部门建立农贸市场管理综合信息平台。 -/
def norm_be9b66173cfc_12 : Norm := ⟨"市场监督管理部门", "会同大数据管理等部门建立农贸市场管理综合信息平台", .require⟩
theorem cases_be9b66173cfc_12 : Cases norm_be9b66173cfc_12 .aligned .opposed := obligation _ _

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
-/
/- 原文节选　第十条　常务委员会应当在每届第一年度内制定本届的立法规划，在每年第四季度制定下一年度的立法计划。 -/
def norm_979ba8366144_10 : Norm := ⟨"常务委员会", "在每届第一年度内制定本届的立法规划，在每年第四季度制定下一年度的立法计划", .require⟩
theorem cases_979ba8366144_10 : Cases norm_979ba8366144_10 .aligned .opposed := obligation _ _

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
-/
/- 原文节选　第六条　市人民政府应当建立古淮河保护工作联席会议制度，统一组织、协调、指导和监督检查古淮河保护工作。 -/
def norm_886a0c835495_6 : Norm := ⟨"市人民政府", "建立古淮河保护工作联席会议制度，统一组织、协调、指导和监督检查古淮河保护工作", .require⟩
theorem cases_886a0c835495_6 : Cases norm_886a0c835495_6 .aligned .opposed := obligation _ _

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
-/
/- 原文节选　第四条　市人民政府应当加强对纪念地保护工作的领导，建立纪念地保护协调机制，协调解决纪念地保护的重要事项。 -/
def norm_82a6b1e7246f_4 : Norm := ⟨"市人民政府", "加强对纪念地保护工作的领导，建立纪念地保护协调机制，协调解决纪念地保护的重要事项", .require⟩
theorem cases_82a6b1e7246f_4 : Cases norm_82a6b1e7246f_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府应当将纪念地保护工作纳入国民经济和社会发展规划。 -/
def norm_82a6b1e7246f_5 : Norm := ⟨"市人民政府", "将纪念地保护工作纳入国民经济和社会发展规划", .require⟩
theorem cases_82a6b1e7246f_5 : Cases norm_82a6b1e7246f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当在纪念地设立保护标志，并确定保护管理责任人。 -/
def norm_82a6b1e7246f_15 : Norm := ⟨"市人民政府", "在纪念地设立保护标志，并确定保护管理责任人", .require⟩
theorem cases_82a6b1e7246f_15 : Cases norm_82a6b1e7246f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　纪念地管理局应当对纪念地保护范围内的本体建筑、藏品、古树名木等进行调查登记，建立档案，制定保护措施。 -/
def norm_82a6b1e7246f_16 : Norm := ⟨"纪念地管理局", "对纪念地保护范围内的本体建筑、藏品、古树名木等进行调查登记，建立档案，制定保护措施", .require⟩
theorem cases_82a6b1e7246f_16 : Cases norm_82a6b1e7246f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　纪念地管理局应当规范设置参观线路和标识系统，合理核定纪念地游客承载量并向社会公布。 -/
def norm_82a6b1e7246f_17 : Norm := ⟨"纪念地管理局", "规范设置参观线路和标识系统，合理核定纪念地游客承载量并向社会公布", .require⟩
theorem cases_82a6b1e7246f_17 : Cases norm_82a6b1e7246f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　纪念地管理局应当建立讲解员服务制度，组织编写规范的讲解词，配备专职讲解员和义务讲解员队伍并加强业务培训。 -/
def norm_82a6b1e7246f_19 : Norm := ⟨"纪念地管理局", "建立讲解员服务制度，组织编写规范的讲解词，配备专职讲解员和义务讲解员队伍并加强业务培训", .require⟩
theorem cases_82a6b1e7246f_19 : Cases norm_82a6b1e7246f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　纪念地管理局应当组织对纪念设施进行普查、登记、建档，并将其列入保护名录。 -/
def norm_82a6b1e7246f_23 : Norm := ⟨"纪念地管理局", "组织对纪念设施进行普查、登记、建档，并将其列入保护名录", .require⟩
theorem cases_82a6b1e7246f_23 : Cases norm_82a6b1e7246f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关交通管理部门应当加强交通秩序的管理，保障纪念地周边交通的安全、畅通。 -/
def norm_82a6b1e7246f_28 : Norm := ⟨"公安机关交通管理部门", "加强交通秩序的管理，保障纪念地周边交通的安全、畅通", .require⟩
theorem cases_82a6b1e7246f_28 : Cases norm_82a6b1e7246f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当合理利用纪念地资源广泛开展传承弘扬周恩来崇高精神的活动，鼓励利用纪念地资源积极发展相关文化事业、文化产业、红色旅游业，培育和践行社会主义核心价值观。 -/
def norm_82a6b1e7246f_31 : Norm := ⟨"各级人民政府", "合理利用纪念地资源广泛开展传承弘扬周恩来崇高精神的活动，鼓励利用纪念地资源积极发展相关文化事业、文化产业、红色旅游业，培育和践行社会主义核心价值观", .require⟩
theorem cases_82a6b1e7246f_31 : Cases norm_82a6b1e7246f_31 .aligned .opposed := obligation _ _

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
-/
/- 原文节选　第二十条　使用综合管廊的单位应当向综合管廊建设运营单位交纳管廊使用及维护费用。 -/
def norm_519bd1f33e7f_20 : Norm := ⟨"使用综合管廊的单位", "向综合管廊建设运营单位交纳管廊使用及维护费用", .require⟩
theorem cases_519bd1f33e7f_20 : Cases norm_519bd1f33e7f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　地下管线建设单位应当按照相关标准和规范，在地下管线本体上附注或者在规定位置设置地下管线相关标识。 -/
def norm_519bd1f33e7f_21 : Norm := ⟨"地下管线建设单位", "按照相关标准和规范，在地下管线本体上附注或者在规定位置设置地下管线相关标识", .require⟩
theorem cases_519bd1f33e7f_21 : Cases norm_519bd1f33e7f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　地下管线建设单位应当向勘察、设计和施工等单位提供建设场地及其毗邻区域地下管线真实、准确和完整的现状资料。 -/
def norm_519bd1f33e7f_22 : Norm := ⟨"地下管线建设单位", "向勘察、设计和施工等单位提供建设场地及其毗邻区域地下管线真实、准确和完整的现状资料", .require⟩
theorem cases_519bd1f33e7f_22 : Cases norm_519bd1f33e7f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地下管线建设单位应当组织地下管线工程勘察、设计、施工、监理等相关单位进行地下管线工程竣工验收。 -/
def norm_519bd1f33e7f_25 : Norm := ⟨"地下管线建设单位", "组织地下管线工程勘察、设计、施工、监理等相关单位进行地下管线工程竣工验收", .require⟩
theorem cases_519bd1f33e7f_25 : Cases norm_519bd1f33e7f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　综合管廊运营单位应当制定综合管廊运营维护管理制度，落实安全监控和安全巡查措施，并负责综合管廊本体及共用附属设施设备的养护和维修。 -/
def norm_519bd1f33e7f_28 : Norm := ⟨"综合管廊运营单位", "制定综合管廊运营维护管理制度，落实安全监控和安全巡查措施，并负责综合管廊本体及共用附属设施设备的养护和维修", .require⟩
theorem cases_519bd1f33e7f_28 : Cases norm_519bd1f33e7f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　自然资源和规划部门应当建立地下管线信息系统，完善信息系统数据收集、录入、更新、维护、使用等管理制度。 -/
def norm_519bd1f33e7f_33 : Norm := ⟨"自然资源和规划部门", "建立地下管线信息系统，完善信息系统数据收集、录入、更新、维护、使用等管理制度", .require⟩
theorem cases_519bd1f33e7f_33 : Cases norm_519bd1f33e7f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　自然资源和规划部门应当组织开展地下管线普查和补测补绘工作，并将成果及时录入信息系统。 -/
def norm_519bd1f33e7f_34 : Norm := ⟨"自然资源和规划部门", "组织开展地下管线普查和补测补绘工作，并将成果及时录入信息系统", .require⟩
theorem cases_519bd1f33e7f_34 : Cases norm_519bd1f33e7f_34 .aligned .opposed := obligation _ _

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
-/
/- 原文节选　第十一条　市知识产权管理部门应当推进地理标志信息服务平台建设，归集本市地理标志的特定品质、特殊工艺、人文历史、产地环境、地理范围、发展状况等基础信息数据，实现全市地理标志信息的统一管理和共建共享。 -/
def norm_c37894ddbe51_11 : Norm := ⟨"市知识产权管理部门", "推进地理标志信息服务平台建设，归集本市地理标志的特定品质、特殊工艺、人文历史、产地环境、地理范围、发展状况等基础信息数据，实现全市地理标志信息的统一管理和共建共享", .require⟩
theorem cases_c37894ddbe51_11 : Cases norm_c37894ddbe51_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　知识产权管理部门应当健全行政监管机制，加强地理标志行政保护和地理标志专用标志使用监管，结合地理标志产品区域性、季节性等特点，组织开展地理标志保护行动。 -/
def norm_c37894ddbe51_15 : Norm := ⟨"知识产权管理部门", "健全行政监管机制，加强地理标志行政保护和地理标志专用标志使用监管，结合地理标志产品区域性、季节性等特点，组织开展地理标志保护行动", .require⟩
theorem cases_c37894ddbe51_15 : Cases norm_c37894ddbe51_15 .aligned .opposed := obligation _ _

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
-/
/- 原文节选　第五条　市人民政府应当根据国家大运河文化保护传承利用规划纲要、江苏省大运河文化保护传承利用规划，编制淮安市大运河文化保护传承利用实施规划，统筹推进大运河沿线文化、生态、经济和社会建设的综合发展。 -/
def norm_6d9eb4f7537e_5 : Norm := ⟨"市人民政府", "根据国家大运河文化保护传承利用规划纲要、江苏省大运河文化保护传承利用规划，编制淮安市大运河文化保护传承利用实施规划，统筹推进大运河沿线文化、生态、经济和社会建设的综合发展", .require⟩
theorem cases_6d9eb4f7537e_5 : Cases norm_6d9eb4f7537e_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文物主管部门应当会同有关部门，根据国家大运河文化遗产保护与管理总体规划、江苏省中国大运河（江苏段）遗产保护规划组织修编淮安市大运河文化遗产保护规划，报市人民政府批准后实施，并报上级文物主管部门备案。 -/
def norm_6d9eb4f7537e_8 : Norm := ⟨"市文物主管部门", "会同有关部门，根据国家大运河文化遗产保护与管理总体规划、江苏省中国大运河（江苏段）遗产保护规划组织修编淮安市大运河文化遗产保护规划，报市人民政府批准后实施，并报上级文物主管部门备案", .require⟩
theorem cases_6d9eb4f7537e_8 : Cases norm_6d9eb4f7537e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市文化主管部门应当制定大运河文化遗产监测管理规范，建立全市统一的大运河文化遗产动态监测预警平台和监测预警制度，在监测预警平台上发布预警信息，对监测信息进行分类处理，按照国家要求提供日常监测报告。 -/
def norm_6d9eb4f7537e_18 : Norm := ⟨"市文化主管部门", "制定大运河文化遗产监测管理规范，建立全市统一的大运河文化遗产动态监测预警平台和监测预警制度，在监测预警平台上发布预警信息，对监测信息进行分类处理，按照国家要求提供日常监测报告", .require⟩
theorem cases_6d9eb4f7537e_18 : Cases norm_6d9eb4f7537e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当对接国家、省大运河文化带建设重大战略，分级分类建立大运河文化遗产保护传承利用项目库，推进大运河国家文化公园建设，培育壮大大运河文化产业，推动大运河文化遗产创造性转化和创新性发展。 -/
def norm_6d9eb4f7537e_25 : Norm := ⟨"市人民政府", "对接国家、省大运河文化带建设重大战略，分级分类建立大运河文化遗产保护传承利用项目库，推进大运河国家文化公园建设，培育壮大大运河文化产业，推动大运河文化遗产创造性转化和创新性发展", .require⟩
theorem cases_6d9eb4f7537e_25 : Cases norm_6d9eb4f7537e_25 .aligned .opposed := obligation _ _

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
-/
/- 原文节选　第五条　市城市管理部门应当会同自然资源和规划、住房和城乡建设等部门，根据国家、省城市容貌标准以及相关国土空间规划，制定本地城市容貌标准，并征求社会各界意见，报市人民政府批准后公布实施。 -/
def norm_3abed9de5f4e_5 : Norm := ⟨"市城市管理部门", "会同自然资源和规划、住房和城乡建设等部门，根据国家、省城市容貌标准以及相关国土空间规划，制定本地城市容貌标准，并征求社会各界意见，报市人民政府批准后公布实施", .require⟩
theorem cases_3abed9de5f4e_5 : Cases norm_3abed9de5f4e_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市管理部门和其他有关行政管理部门应当加强市容管理法律、法规和科学知识的宣传教育，增强公民维护市容的责任意识。 -/
def norm_3abed9de5f4e_7 : Norm := ⟨"城市管理部门和其他有关行政管理部门", "加强市容管理法律、法规和科学知识的宣传教育，增强公民维护市容的责任意识", .require⟩
theorem cases_3abed9de5f4e_7 : Cases norm_3abed9de5f4e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人应当维护市容市貌，爱护公共设施，尊重市容作业人员及其劳动成果，支持市容管理工作人员履行职责。 -/
def norm_3abed9de5f4e_8 : Norm := ⟨"任何单位和个人", "维护市容市貌，爱护公共设施，尊重市容作业人员及其劳动成果，支持市容管理工作人员履行职责", .require⟩
theorem cases_3abed9de5f4e_8 : Cases norm_3abed9de5f4e_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理部门应当合理设置非机动车停放点，加强对非机动车停放的管理。 -/
def norm_3abed9de5f4e_27 : Norm := ⟨"城市管理部门", "合理设置非机动车停放点，加强对非机动车停放的管理", .require⟩
theorem cases_3abed9de5f4e_27 : Cases norm_3abed9de5f4e_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当制定生活垃圾和建筑垃圾的分类、收集、运输、处置的相关制度，统一规划弃置、处置场所，合理布局和建设垃圾收集容器、转运站等收集、转运和处置设施。 -/
def norm_3abed9de5f4e_34 : Norm := ⟨"市人民政府", "制定生活垃圾和建筑垃圾的分类、收集、运输、处置的相关制度，统一规划弃置、处置场所，合理布局和建设垃圾收集容器、转运站等收集、转运和处置设施", .require⟩
theorem cases_3abed9de5f4e_34 : Cases norm_3abed9de5f4e_34 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　城市管理部门应当建立市容管理信用评价制度，对市容责任区责任人进行评价。 -/
def norm_3abed9de5f4e_50 : Norm := ⟨"城市管理部门", "建立市容管理信用评价制度，对市容责任区责任人进行评价", .require⟩
theorem cases_3abed9de5f4e_50 : Cases norm_3abed9de5f4e_50 .aligned .opposed := obligation _ _

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
-/
/- 原文节选　第七条　县（区）人民政府应当建设本行政区域内的建筑垃圾转运调配场所和固定填埋场所。 -/
def norm_34dc7f8cd778_7 : Norm := ⟨"县（区）人民政府", "建设本行政区域内的建筑垃圾转运调配场所和固定填埋场所", .require⟩
theorem cases_34dc7f8cd778_7 : Cases norm_34dc7f8cd778_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。 -/
def norm_34dc7f8cd778_10 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", .forbid⟩
theorem cases_34dc7f8cd778_10 : Cases norm_34dc7f8cd778_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　工程施工单位应当编制建筑垃圾处理方案，在工程开工前报项目所在地县（区）城市管理部门备案。 -/
def norm_34dc7f8cd778_12 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，在工程开工前报项目所在地县（区）城市管理部门备案", .require⟩
theorem cases_34dc7f8cd778_12 : Cases norm_34dc7f8cd778_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　单位和个人应当采取措施，促进建筑垃圾源头减量。 -/
def norm_34dc7f8cd778_20 : Norm := ⟨"单位和个人", "采取措施，促进建筑垃圾源头减量", .require⟩
theorem cases_34dc7f8cd778_20 : Cases norm_34dc7f8cd778_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理部门应当对取得建筑垃圾处置核准的单位进行考核评价。 -/
def norm_34dc7f8cd778_24 : Norm := ⟨"城市管理部门", "对取得建筑垃圾处置核准的单位进行考核评价", .require⟩
theorem cases_34dc7f8cd778_24 : Cases norm_34dc7f8cd778_24 .aligned .opposed := obligation _ _

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
-/
/- 原文节选　第十八条　公民应当文明旅游，服从景区景点引导、管理，保护生态环境，爱护文物古迹，尊重当地宗教信仰、风俗习惯、文化传统。 -/
def norm_da58e444018b_18 : Norm := ⟨"公民", "文明旅游，服从景区景点引导、管理，保护生态环境，爱护文物古迹，尊重当地宗教信仰、风俗习惯、文化传统", .require⟩
theorem cases_da58e444018b_18 : Cases norm_da58e444018b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公民应当文明就医，尊重医务人员，遵守医疗秩序，通过合法途径处理医患矛盾和医疗纠纷。 -/
def norm_da58e444018b_20 : Norm := ⟨"公民", "文明就医，尊重医务人员，遵守医疗秩序，通过合法途径处理医患矛盾和医疗纠纷", .require⟩
theorem cases_da58e444018b_20 : Cases norm_da58e444018b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当文明使用互联网，主动抵制网络谣言，不编造、发布和传播虚假、恐怖、暴力、低俗和损害他人合法权益的信息，不参与涉及色情、赌博、暴力的网络游戏。 -/
def norm_da58e444018b_21 : Norm := ⟨"公民", "文明使用互联网，主动抵制网络谣言，不编造、发布和传播虚假、恐怖、暴力、低俗和损害他人合法权益的信息，不参与涉及色情、赌博、暴力的网络游戏", .require⟩
theorem cases_da58e444018b_21 : Cases norm_da58e444018b_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理部门应当会同城乡规划等部门，加强公共厕所、垃圾存放清运等环卫设施、场所的规划布局和建设。 -/
def norm_da58e444018b_30 : Norm := ⟨"城市管理部门", "会同城乡规划等部门，加强公共厕所、垃圾存放清运等环卫设施、场所的规划布局和建设", .require⟩
theorem cases_da58e444018b_30 : Cases norm_da58e444018b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当会同住房和城乡建设、交通运输等部门，加强交通信号设施的规划、设置和管理，保持交通信号灯、交通标志、交通标线等清晰、醒目、准确、完好。 -/
def norm_da58e444018b_31 : Norm := ⟨"公安机关", "会同住房和城乡建设、交通运输等部门，加强交通信号设施的规划、设置和管理，保持交通信号灯、交通标志、交通标线等清晰、醒目、准确、完好", .require⟩
theorem cases_da58e444018b_31 : Cases norm_da58e444018b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当会同城市管理部门依法合理划定道路临时停车泊位，设立醒目停车引导标识，定期对道路停车泊位设置和使用情况进行评估，并作相应调整。 -/
def norm_da58e444018b_32 : Norm := ⟨"公安机关", "会同城市管理部门依法合理划定道路临时停车泊位，设立醒目停车引导标识，定期对道路停车泊位设置和使用情况进行评估，并作相应调整", .require⟩
theorem cases_da58e444018b_32 : Cases norm_da58e444018b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　住房和城乡建设部门应当会同城乡规划部门，加强城市和建制镇道路的人行道以及盲道、缘石坡道等无障碍设施的规划、建设和管理。 -/
def norm_da58e444018b_33 : Norm := ⟨"住房和城乡建设部门", "会同城乡规划部门，加强城市和建制镇道路的人行道以及盲道、缘石坡道等无障碍设施的规划、建设和管理", .require⟩
theorem cases_da58e444018b_33 : Cases norm_da58e444018b_33 .aligned .opposed := obligation _ _

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
-/
/- 原文节选　第七条　文物行政部门应当建立文物保护专家咨询制度，为文物保护工作提供政策法律咨询和文物价值认定等专业技术支持。 -/
def norm_0cf3cf18efbb_7 : Norm := ⟨"文物行政部门", "建立文物保护专家咨询制度，为文物保护工作提供政策法律咨询和文物价值认定等专业技术支持", .require⟩
theorem cases_0cf3cf18efbb_7 : Cases norm_0cf3cf18efbb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　文物行政部门应当定期对不可移动文物进行认定。 -/
def norm_0cf3cf18efbb_12 : Norm := ⟨"文物行政部门", "定期对不可移动文物进行认定", .require⟩
theorem cases_0cf3cf18efbb_12 : Cases norm_0cf3cf18efbb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　文物行政部门应当会同国土资源、城乡规划部门，根据国民经济和社会发展规划以及文物普查资料，组织编制本区域文物保护专项规划，报本级人民政府批准。 -/
def norm_0cf3cf18efbb_16 : Norm := ⟨"文物行政部门", "会同国土资源、城乡规划部门，根据国民经济和社会发展规划以及文物普查资料，组织编制本区域文物保护专项规划，报本级人民政府批准", .require⟩
theorem cases_0cf3cf18efbb_16 : Cases norm_0cf3cf18efbb_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　国有文物收藏单位应当建立文物信息数据库，与文物行政部门的文物信息数据库实现互联互通，接受文物行政部门的业务指导和监督。 -/
def norm_0cf3cf18efbb_33 : Norm := ⟨"国有文物收藏单位", "建立文物信息数据库，与文物行政部门的文物信息数据库实现互联互通，接受文物行政部门的业务指导和监督", .require⟩
theorem cases_0cf3cf18efbb_33 : Cases norm_0cf3cf18efbb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　国有文物收藏单位应当建立、健全保护管理制度，按照国家有关规定配备防火、防盗、防自然损坏和人为损坏的设施，改善文物保存环境，确保文物的安全。 -/
def norm_0cf3cf18efbb_34 : Norm := ⟨"国有文物收藏单位", "建立、健全保护管理制度，按照国家有关规定配备防火、防盗、防自然损坏和人为损坏的设施，改善文物保存环境，确保文物的安全", .require⟩
theorem cases_0cf3cf18efbb_34 : Cases norm_0cf3cf18efbb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　国有文物保护单位应当尽可能免费向社会开放。 -/
def norm_0cf3cf18efbb_39 : Norm := ⟨"国有文物保护单位", "尽可能免费向社会开放", .require⟩
theorem cases_0cf3cf18efbb_39 : Cases norm_0cf3cf18efbb_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　文物行政部门应当建立业余文物保护工作者队伍，鼓励和指导自然人、法人和非法人组织开展文物保护志愿服务活动。 -/
def norm_0cf3cf18efbb_42 : Norm := ⟨"文物行政部门", "建立业余文物保护工作者队伍，鼓励和指导自然人、法人和非法人组织开展文物保护志愿服务活动", .require⟩
theorem cases_0cf3cf18efbb_42 : Cases norm_0cf3cf18efbb_42 .aligned .opposed := obligation _ _

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
-/
/- 原文节选　第十五条　任何单位和个人不得擅自改变永久性绿地范围和用途。 -/
def norm_9fdb08eda5ed_15 : Norm := ⟨"任何单位和个人", "擅自改变永久性绿地范围和用途", .forbid⟩
theorem cases_9fdb08eda5ed_15 : Cases norm_9fdb08eda5ed_15 .opposed .aligned := prohibition _ _

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
-/
/- 原文节选　第八条　市人民政府应当按照国家和省规定的湿地面积总量管控制度，确定各县（区）湿地面积管控目标。 -/
def norm_bfc91567ae57_8 : Norm := ⟨"市人民政府", "按照国家和省规定的湿地面积总量管控制度，确定各县（区）湿地面积管控目标", .require⟩
theorem cases_bfc91567ae57_8 : Cases norm_bfc91567ae57_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　本市各级人民政府应当按照国家和省有关规定、技术规范因地制宜，加强对小微湿地的保护，开展退化小微湿地修复工作，改善和提升小微湿地生态功能。 -/
def norm_bfc91567ae57_20 : Norm := ⟨"本市各级人民政府", "按照国家和省有关规定、技术规范因地制宜，加强对小微湿地的保护，开展退化小微湿地修复工作，改善和提升小微湿地生态功能", .require⟩
theorem cases_bfc91567ae57_20 : Cases norm_bfc91567ae57_20 .aligned .opposed := obligation _ _

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
-/
/- 原文节选　第六条　餐饮行业协会应当发挥行业自律作用，推广减少餐厨垃圾产生的技术和方法，将餐厨垃圾管理工作纳入餐饮单位等级评定范围。 -/
def norm_98ee892d7c26_6 : Norm := ⟨"餐饮行业协会", "发挥行业自律作用，推广减少餐厨垃圾产生的技术和方法，将餐厨垃圾管理工作纳入餐饮单位等级评定范围", .require⟩
theorem cases_98ee892d7c26_6 : Cases norm_98ee892d7c26_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　产生餐厨垃圾的单位和个人应当依法履行餐厨垃圾源头减量义务。 -/
def norm_98ee892d7c26_7 : Norm := ⟨"产生餐厨垃圾的单位和个人", "依法履行餐厨垃圾源头减量义务", .require⟩
theorem cases_98ee892d7c26_7 : Cases norm_98ee892d7c26_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　产生餐厨垃圾的单位和个人应当与取得服务许可证的企业签订餐厨垃圾收集、运输服务协议，约定双方的权利和义务。 -/
def norm_98ee892d7c26_10 : Norm := ⟨"产生餐厨垃圾的单位和个人", "与取得服务许可证的企业签订餐厨垃圾收集、运输服务协议，约定双方的权利和义务", .require⟩
theorem cases_98ee892d7c26_10 : Cases norm_98ee892d7c26_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城市管理部门应当会同相关部门制定餐厨垃圾收集、运输、处置应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收集、运输、处置。 -/
def norm_98ee892d7c26_15 : Norm := ⟨"城市管理部门", "会同相关部门制定餐厨垃圾收集、运输、处置应急预案，建立餐厨垃圾应急处理系统，确保紧急或者特殊情况下餐厨垃圾的正常收集、运输、处置", .require⟩
theorem cases_98ee892d7c26_15 : Cases norm_98ee892d7c26_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城市管理部门应当建立餐厨垃圾管理信息系统，对餐厨垃圾产生、存放、收集、运输、处置等信息实行动态管理。 -/
def norm_98ee892d7c26_18 : Norm := ⟨"市城市管理部门", "建立餐厨垃圾管理信息系统，对餐厨垃圾产生、存放、收集、运输、处置等信息实行动态管理", .require⟩
theorem cases_98ee892d7c26_18 : Cases norm_98ee892d7c26_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
