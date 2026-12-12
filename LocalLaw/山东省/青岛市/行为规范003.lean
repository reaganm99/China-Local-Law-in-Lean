import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
-/
/- 原文节选　第十三条　市人民政府应当对胶州湾保护范围内的海岸线、建设用地等资源进行战略储备，严格控制开发时序，确保土地、海洋资源的可持续利用。 -/
def norm_d42550b1628a_13 : Norm := ⟨"市人民政府", "对胶州湾保护范围内的海岸线、建设用地等资源进行战略储备，严格控制开发时序，确保土地、海洋资源的可持续利用", .require⟩
theorem cases_d42550b1628a_13 : Cases norm_d42550b1628a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市自然资源和规划主管部门应当根据国土空间规划，组织编制胶州湾沿岸陆域控制性详细规划。 -/
def norm_d42550b1628a_15 : Norm := ⟨"市自然资源和规划主管部门", "根据国土空间规划，组织编制胶州湾沿岸陆域控制性详细规划", .require⟩
theorem cases_d42550b1628a_15 : Cases norm_d42550b1628a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市自然资源和规划主管部门应当在胶州湾保护范围内的重要观景点与被观测点之间，划定视域控制范围线。 -/
def norm_d42550b1628a_16 : Norm := ⟨"市自然资源和规划主管部门", "在胶州湾保护范围内的重要观景点与被观测点之间，划定视域控制范围线", .require⟩
theorem cases_d42550b1628a_16 : Cases norm_d42550b1628a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市排水主管部门应当依据国土空间规划，根据胶州湾保护需要，修订排水专项规划。 -/
def norm_d42550b1628a_18 : Norm := ⟨"市排水主管部门", "依据国土空间规划，根据胶州湾保护需要，修订排水专项规划", .require⟩
theorem cases_d42550b1628a_18 : Cases norm_d42550b1628a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市交通运输主管部门应当根据胶州湾保护和城市发展需要，逐步调整胶州湾内港口功能，减少大宗散货运输和堆放。 -/
def norm_d42550b1628a_19 : Norm := ⟨"市交通运输主管部门", "根据胶州湾保护和城市发展需要，逐步调整胶州湾内港口功能，减少大宗散货运输和堆放", .require⟩
theorem cases_d42550b1628a_19 : Cases norm_d42550b1628a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当建立胶州湾生态补偿制度。 -/
def norm_d42550b1628a_28 : Norm := ⟨"市人民政府", "建立胶州湾生态补偿制度", .require⟩
theorem cases_d42550b1628a_28 : Cases norm_d42550b1628a_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当根据胶州湾实际，组织制定胶州湾重大污染事故应急预案并定期组织演练，编制应急能力建设规划，加强专业应急队伍建设和应急设施、设备、材料储备。 -/
def norm_d42550b1628a_42 : Norm := ⟨"市人民政府", "根据胶州湾实际，组织制定胶州湾重大污染事故应急预案并定期组织演练，编制应急能力建设规划，加强专业应急队伍建设和应急设施、设备、材料储备", .require⟩
theorem cases_d42550b1628a_42 : Cases norm_d42550b1628a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当组织编制胶州湾生态修复规划，确定修复目标和主要措施。 -/
def norm_d42550b1628a_43 : Norm := ⟨"市人民政府", "组织编制胶州湾生态修复规划，确定修复目标和主要措施", .require⟩
theorem cases_d42550b1628a_43 : Cases norm_d42550b1628a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市住房城乡建设主管部门应当组织编制胶州湾岸线整理工程实施方案。 -/
def norm_d42550b1628a_44 : Norm := ⟨"市住房城乡建设主管部门", "组织编制胶州湾岸线整理工程实施方案", .require⟩
theorem cases_d42550b1628a_44 : Cases norm_d42550b1628a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市海洋发展部门应当加强对胶州湾底部典型断面的冲淤监测，分析冲淤态势，并定期向市人民政府报告。 -/
def norm_d42550b1628a_45 : Norm := ⟨"市海洋发展部门", "加强对胶州湾底部典型断面的冲淤监测，分析冲淤态势，并定期向市人民政府报告", .require⟩
theorem cases_d42550b1628a_45 : Cases norm_d42550b1628a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市海洋发展部门应当加强胶州湾海洋生物监测，采取增殖放流等救护和繁育养护措施，保护和修复水生野生动物的自然产卵场、繁殖场、索饵场、洄游通道，维护胶州湾海洋生物多样性。 -/
def norm_d42550b1628a_46 : Norm := ⟨"市海洋发展部门", "加强胶州湾海洋生物监测，采取增殖放流等救护和繁育养护措施，保护和修复水生野生动物的自然产卵场、繁殖场、索饵场、洄游通道，维护胶州湾海洋生物多样性", .require⟩
theorem cases_d42550b1628a_46 : Cases norm_d42550b1628a_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当组织环胶州湾有关区（市）人民政府对胶州湾海域内的养殖池塘、养殖网箱、养殖筏架等渔业养殖设施进行清理。 -/
def norm_d42550b1628a_49 : Norm := ⟨"市人民政府", "组织环胶州湾有关区（市）人民政府对胶州湾海域内的养殖池塘、养殖网箱、养殖筏架等渔业养殖设施进行清理", .require⟩
theorem cases_d42550b1628a_49 : Cases norm_d42550b1628a_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当每年向市人民代表大会常务委员会报告胶州湾保护、管理情况。 -/
def norm_d42550b1628a_50 : Norm := ⟨"市人民政府", "每年向市人民代表大会常务委员会报告胶州湾保护、管理情况", .require⟩
theorem cases_d42550b1628a_50 : Cases norm_d42550b1628a_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当建立胶州湾保护目标责任、评估考核、终身责任追究等制度，并加强监督检查。 -/
def norm_d42550b1628a_51 : Norm := ⟨"市人民政府", "建立胶州湾保护目标责任、评估考核、终身责任追究等制度，并加强监督检查", .require⟩
theorem cases_d42550b1628a_51 : Cases norm_d42550b1628a_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民政府胶州湾保护委员会应当组织市相关管理部门、相关区（市）人民政府以及经济功能区管理机构建立胶州湾保护信息共享机制，实现胶州湾调查、监视、监测信息和监督管理资料的共享，并组织建立违法行为查处协调配合机制。 -/
def norm_d42550b1628a_54 : Norm := ⟨"市人民政府胶州湾保护委员会", "组织市相关管理部门、相关区（市）人民政府以及经济功能区管理机构建立胶州湾保护信息共享机制，实现胶州湾调查、监视、监测信息和监督管理资料的共享，并组织建立违法行为查处协调配合机制", .require⟩
theorem cases_d42550b1628a_54 : Cases norm_d42550b1628a_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当组织成立由人大代表、政协委员、专家学者和其他方面代表组成的胶州湾保护社会监督委员会，对胶州湾保护工作进行监督。 -/
def norm_d42550b1628a_58 : Norm := ⟨"市人民政府", "组织成立由人大代表、政协委员、专家学者和其他方面代表组成的胶州湾保护社会监督委员会，对胶州湾保护工作进行监督", .require⟩
theorem cases_d42550b1628a_58 : Cases norm_d42550b1628a_58 .aligned .opposed := obligation _ _

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
-/
/- 原文节选　第八条　表彰和奖励见义勇为的公民应当公开进行。 -/
def norm_e96743a807c9_8 : Norm := ⟨"表彰和奖励见义勇为的公民", "公开进行", .require⟩
theorem cases_e96743a807c9_8 : Cases norm_e96743a807c9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　有关部门和单位应当妥善安置因见义勇为而负伤、致残、牺牲公民的家属的工作和生活。 -/
def norm_e96743a807c9_12 : Norm := ⟨"有关部门和单位", "妥善安置因见义勇为而负伤、致残、牺牲公民的家属的工作和生活", .require⟩
theorem cases_e96743a807c9_12 : Cases norm_e96743a807c9_12 .aligned .opposed := obligation _ _

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
-/
/- 原文节选　第四条　市人民政府应当建立轨道交通组织协调机制,协调解决轨道交通涉及的重大问题，由轨道交通管理机构负责日常工作和本条例规定的职责。 -/
def norm_b80a31a8a63a_4 : Norm := ⟨"市人民政府", "建立轨道交通组织协调机制,协调解决轨道交通涉及的重大问题，由轨道交通管理机构负责日常工作和本条例规定的职责", .require⟩
theorem cases_b80a31a8a63a_4 : Cases norm_b80a31a8a63a_4 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市交通运输行政主管部门应当组织制定轨道交通运营服务规范。 -/
def norm_b80a31a8a63a_19 : Norm := ⟨"市交通运输行政主管部门", "组织制定轨道交通运营服务规范", .require⟩
theorem cases_b80a31a8a63a_19 : Cases norm_b80a31a8a63a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　轨道交通经营单位应当建立公共卫生管理制度，落实卫生管理措施，保持沿线和车厢卫生。 -/
def norm_b80a31a8a63a_20 : Norm := ⟨"轨道交通经营单位", "建立公共卫生管理制度，落实卫生管理措施，保持沿线和车厢卫生", .require⟩
theorem cases_b80a31a8a63a_20 : Cases norm_b80a31a8a63a_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　轨道交通经营单位应当做好轨道交通客运量、营运里程、营运班次、客运服务指标等营运数据的统计和分析，定期向市交通运输行政主管部门和轨道交通管理机构报告。 -/
def norm_b80a31a8a63a_31 : Norm := ⟨"轨道交通经营单位", "做好轨道交通客运量、营运里程、营运班次、客运服务指标等营运数据的统计和分析，定期向市交通运输行政主管部门和轨道交通管理机构报告", .require⟩
theorem cases_b80a31a8a63a_31 : Cases norm_b80a31a8a63a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市交通运输行政主管部门应当建立运营服务社会评估机制，监督轨道交通经营单位规范运营。 -/
def norm_b80a31a8a63a_32 : Norm := ⟨"市交通运输行政主管部门", "建立运营服务社会评估机制，监督轨道交通经营单位规范运营", .require⟩
theorem cases_b80a31a8a63a_32 : Cases norm_b80a31a8a63a_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　轨道交通经营单位应当按照有关规定在车站和车厢内配置灭火、防爆、防毒、报警、救援、照明、逃生、防护监视等设备，并定期检查、维护、更新。 -/
def norm_b80a31a8a63a_41 : Norm := ⟨"轨道交通经营单位", "按照有关规定在车站和车厢内配置灭火、防爆、防毒、报警、救援、照明、逃生、防护监视等设备，并定期检查、维护、更新", .require⟩
theorem cases_b80a31a8a63a_41 : Cases norm_b80a31a8a63a_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　轨道交通经营单位应当建立巡查制度，对轨道交通设施设备和保护区进行安全巡查。 -/
def norm_b80a31a8a63a_42 : Norm := ⟨"轨道交通经营单位", "建立巡查制度，对轨道交通设施设备和保护区进行安全巡查", .require⟩
theorem cases_b80a31a8a63a_42 : Cases norm_b80a31a8a63a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　轨道交通经营单位应当定期开展运营安全综合评价，查找安全隐患，及时进行整改。 -/
def norm_b80a31a8a63a_43 : Norm := ⟨"轨道交通经营单位", "定期开展运营安全综合评价，查找安全隐患，及时进行整改", .require⟩
theorem cases_b80a31a8a63a_43 : Cases norm_b80a31a8a63a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公安机关应当加强轨道交通治安、消防管理，建立日常巡查和值守制度，及时处置检查中发现、轨道交通经营单位报告以及群众举报的治安和消防违法行为。 -/
def norm_b80a31a8a63a_44 : Norm := ⟨"公安机关", "加强轨道交通治安、消防管理，建立日常巡查和值守制度，及时处置检查中发现、轨道交通经营单位报告以及群众举报的治安和消防违法行为", .require⟩
theorem cases_b80a31a8a63a_44 : Cases norm_b80a31a8a63a_44 .aligned .opposed := obligation _ _

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
-/
/- 原文节选　第十九条　市综合行政执法部门应当会同市自然资源和规划部门制定违法建设认定工作规程，明确违法建设的不同类型、认定标准以及处置规范。 -/
def norm_c24146af72c0_19 : Norm := ⟨"市综合行政执法部门", "会同市自然资源和规划部门制定违法建设认定工作规程，明确违法建设的不同类型、认定标准以及处置规范", .require⟩
theorem cases_c24146af72c0_19 : Cases norm_c24146af72c0_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　区（市）人民政府及其相关部门应当结合城市更新和城市建设、老旧街区改造、景观打造提升等工作，对违法建设拆除后腾退的土地进行综合利用和绿化、美化。 -/
def norm_c24146af72c0_35 : Norm := ⟨"区（市）人民政府及其相关部门", "结合城市更新和城市建设、老旧街区改造、景观打造提升等工作，对违法建设拆除后腾退的土地进行综合利用和绿化、美化", .require⟩
theorem cases_c24146af72c0_35 : Cases norm_c24146af72c0_35 .aligned .opposed := obligation _ _

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
-/
/- 原文节选　第六条　居住地不在本市的公民不得在本市发动、组织、参加集会、游行、示威。 -/
def norm_17611a428358_6 : Norm := ⟨"居住地不在本市的公民", "在本市发动、组织、参加集会、游行、示威", .forbid⟩
theorem cases_17611a428358_6 : Cases norm_17611a428358_6 .opposed .aligned := prohibition _ _

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
-/
/- 原文节选　第九条　财政部门应当加强预算绩效管理信息化建设，实现财政部门与预算部门、预算单位之间的预算绩效管理信息交换与共享。 -/
def norm_a4cb8e30f921_9 : Norm := ⟨"财政部门", "加强预算绩效管理信息化建设，实现财政部门与预算部门、预算单位之间的预算绩效管理信息交换与共享", .require⟩
theorem cases_a4cb8e30f921_9 : Cases norm_a4cb8e30f921_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　财政部门应当按照规定对设立专项资金进行绩效评估。 -/
def norm_a4cb8e30f921_13 : Norm := ⟨"财政部门", "按照规定对设立专项资金进行绩效评估", .require⟩
theorem cases_a4cb8e30f921_13 : Cases norm_a4cb8e30f921_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　财政部门应当在政府采购、国库集中支付、资产管理等财政工作中，采集、分析预算绩效信息，跟踪、监控预算执行中的绩效管理情况，并选择部分项目进行重点监控。 -/
def norm_a4cb8e30f921_20 : Norm := ⟨"财政部门", "在政府采购、国库集中支付、资产管理等财政工作中，采集、分析预算绩效信息，跟踪、监控预算执行中的绩效管理情况，并选择部分项目进行重点监控", .require⟩
theorem cases_a4cb8e30f921_20 : Cases norm_a4cb8e30f921_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　财政部门应当对预算部门绩效评价报告的真实性、准确性、完整性、规范性进行审查，对预算部门整体支出管理绩效情况进行综合评价，并选择部分重点项目实施绩效评价或者再评价。 -/
def norm_a4cb8e30f921_25 : Norm := ⟨"财政部门", "对预算部门绩效评价报告的真实性、准确性、完整性、规范性进行审查，对预算部门整体支出管理绩效情况进行综合评价，并选择部分重点项目实施绩效评价或者再评价", .require⟩
theorem cases_a4cb8e30f921_25 : Cases norm_a4cb8e30f921_25 .aligned .opposed := obligation _ _

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当组织开展饮用水水源保护、资源节约宣传教育，提高公众保护、节约水资源意识。 -/
def norm_018cd44129b4_8 : Norm := ⟨"各级人民政府及其有关部门", "组织开展饮用水水源保护、资源节约宣传教育，提高公众保护、节约水资源意识", .require⟩
theorem cases_018cd44129b4_8 : Cases norm_018cd44129b4_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　区（市）人民政府应当统筹规划饮用水水源保护地区的农村生活垃圾、污水收集处理等基础设施建设，明确设施建设以及运行责任主体，保证设施建设以及正常运行资金。 -/
def norm_018cd44129b4_27 : Norm := ⟨"区（市）人民政府", "统筹规划饮用水水源保护地区的农村生活垃圾、污水收集处理等基础设施建设，明确设施建设以及运行责任主体，保证设施建设以及正常运行资金", .require⟩
theorem cases_018cd44129b4_27 : Cases norm_018cd44129b4_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
