import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
-/
/- 原文节选　第三条　各级人民政府应当加强优化营商环境工作的组织领导，建立健全综合协调、考核评价、工作激励等机制，督促优化营商环境工作落实。 -/
def norm_5888c4d61225_3 : Norm := ⟨"各级人民政府", "加强优化营商环境工作的组织领导，建立健全综合协调、考核评价、工作激励等机制，督促优化营商环境工作落实", .require⟩
theorem cases_5888c4d61225_3 : Cases norm_5888c4d61225_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　优化营商环境主管机构应当建立便捷高效的市场主体服务咨询和投诉受理平台，设立营商环境专线，健全受理、交办、监督、反馈、评价、公示等制度，全过程跟踪，及时解决市场主体困难和问题。 -/
def norm_5888c4d61225_5 : Norm := ⟨"优化营商环境主管机构", "建立便捷高效的市场主体服务咨询和投诉受理平台，设立营商环境专线，健全受理、交办、监督、反馈、评价、公示等制度，全过程跟踪，及时解决市场主体困难和问题", .require⟩
theorem cases_5888c4d61225_5 : Cases norm_5888c4d61225_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　不动产登记机构应当优化登记办理流程，压缩办理时限。 -/
def norm_5888c4d61225_22 : Norm := ⟨"不动产登记机构", "优化登记办理流程，压缩办理时限", .require⟩
theorem cases_5888c4d61225_22 : Cases norm_5888c4d61225_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　行政执法机关应当坚持处罚与教育相结合，增强预防、纠正违法和警示教育效果。 -/
def norm_5888c4d61225_27 : Norm := ⟨"行政执法机关", "坚持处罚与教育相结合，增强预防、纠正违法和警示教育效果", .require⟩
theorem cases_5888c4d61225_27 : Cases norm_5888c4d61225_27 .aligned .opposed := obligation _ _

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
-/
/- 原文节选　第十条　市人民政府物业管理主管部门应当建立完善智慧物业管理公共服务平台，及时发布政策措施，便利业主及业主委员会活动规范，促进物业管理服务公开透明、便捷高效。 -/
def norm_95f0f617c283_10 : Norm := ⟨"市人民政府物业管理主管部门", "建立完善智慧物业管理公共服务平台，及时发布政策措施，便利业主及业主委员会活动规范，促进物业管理服务公开透明、便捷高效", .require⟩
theorem cases_95f0f617c283_10 : Cases norm_95f0f617c283_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设单位应当在销售物业前通过政府公共资源交易平台或者其他公开招投标的方式选聘物业服务企业，实施前期物业管理。 -/
def norm_95f0f617c283_24 : Norm := ⟨"建设单位", "在销售物业前通过政府公共资源交易平台或者其他公开招投标的方式选聘物业服务企业，实施前期物业管理", .require⟩
theorem cases_95f0f617c283_24 : Cases norm_95f0f617c283_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　物业服务企业应当定期在物业管理区域内显著位置和智慧物业管理公共服务平台公开并及时更新服务的事项、负责人员、质量要求、收费项目、收费标准、履行情况，以及专项维修资金使用情况、业主共有部分的经营与收益情况等，并向业主大会、业主委员会报告。 -/
def norm_95f0f617c283_33 : Norm := ⟨"物业服务企业", "定期在物业管理区域内显著位置和智慧物业管理公共服务平台公开并及时更新服务的事项、负责人员、质量要求、收费项目、收费标准、履行情况，以及专项维修资金使用情况、业主共有部分的经营与收益情况等，并向业主大会、业主委员会报告", .require⟩
theorem cases_95f0f617c283_33 : Cases norm_95f0f617c283_33 .aligned .opposed := obligation _ _

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
-/
/- 原文节选　第四条　市人民政府应当加强组织领导，将智能传感产业作为持续发展的重点产业纳入国民经济和社会发展规划，制定政策措施，建立健全统筹推进机制，协调解决产业发展中的重大问题。 -/
def norm_7617de8bee8e_4 : Norm := ⟨"市人民政府", "加强组织领导，将智能传感产业作为持续发展的重点产业纳入国民经济和社会发展规划，制定政策措施，建立健全统筹推进机制，协调解决产业发展中的重大问题", .require⟩
theorem cases_7617de8bee8e_4 : Cases norm_7617de8bee8e_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当设立智能传感产业发展战略咨询委员会，为智能传感产业发展规划编制、政策措施制定、关键技术攻关、重大项目推进、国内外产业资源对接等重大战略、重大决策提供专业支持。 -/
def norm_7617de8bee8e_15 : Norm := ⟨"市人民政府", "设立智能传感产业发展战略咨询委员会，为智能传感产业发展规划编制、政策措施制定、关键技术攻关、重大项目推进、国内外产业资源对接等重大战略、重大决策提供专业支持", .require⟩
theorem cases_7617de8bee8e_15 : Cases norm_7617de8bee8e_15 .aligned .opposed := obligation _ _

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
-/
/- 原文节选　第二十三条　市人民政府应当就公共资源交易及其监督管理的有关事项制定具体实施办法。 -/
def norm_394f4cc1c28f_23 : Norm := ⟨"市人民政府", "就公共资源交易及其监督管理的有关事项制定具体实施办法", .require⟩
theorem cases_394f4cc1c28f_23 : Cases norm_394f4cc1c28f_23 .aligned .opposed := obligation _ _

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
-/
/- 原文节选　第十条　乡镇人民政府应当设立农药包装废弃物集中贮存点，存放农药经营者、村级回收点归集的农药包装废弃物。 -/
def norm_2746e1b58431_10 : Norm := ⟨"乡镇人民政府", "设立农药包装废弃物集中贮存点，存放农药经营者、村级回收点归集的农药包装废弃物", .require⟩
theorem cases_2746e1b58431_10 : Cases norm_2746e1b58431_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　农业农村部门应当会同生态环境部门定期开展农药包装废弃物回收处置工作督导、检查，及时研究处理发现的问题。 -/
def norm_2746e1b58431_17 : Norm := ⟨"农业农村部门", "会同生态环境部门定期开展农药包装废弃物回收处置工作督导、检查，及时研究处理发现的问题", .require⟩
theorem cases_2746e1b58431_17 : Cases norm_2746e1b58431_17 .aligned .opposed := obligation _ _

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
-/
/- 原文节选　第四条　市人民政府应当加强对医疗废物管理工作的领导，推进医疗废物集中处置能力建设，统一布局医疗废物收集、贮存设施、场所，确保医疗废物得到妥善处置。 -/
def norm_9a7985cd02ea_4 : Norm := ⟨"市人民政府", "加强对医疗废物管理工作的领导，推进医疗废物集中处置能力建设，统一布局医疗废物收集、贮存设施、场所，确保医疗废物得到妥善处置", .require⟩
theorem cases_9a7985cd02ea_4 : Cases norm_9a7985cd02ea_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　医疗卫生机构应当建立健全医疗废物管理责任制，制定医疗废物管理制度和工作规范，落实卫生防护措施，防止疾病传播和环境污染事故发生。 -/
def norm_9a7985cd02ea_6 : Norm := ⟨"医疗卫生机构", "建立健全医疗废物管理责任制，制定医疗废物管理制度和工作规范，落实卫生防护措施，防止疾病传播和环境污染事故发生", .require⟩
theorem cases_9a7985cd02ea_6 : Cases norm_9a7985cd02ea_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　医疗卫生机构应当按照有关规定建立专用医疗废物暂时贮存库房、贮存柜（箱）等设施、设备。 -/
def norm_9a7985cd02ea_8 : Norm := ⟨"医疗卫生机构", "按照有关规定建立专用医疗废物暂时贮存库房、贮存柜（箱）等设施、设备", .require⟩
theorem cases_9a7985cd02ea_8 : Cases norm_9a7985cd02ea_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　医疗废物集中处置单位应当至少每二日收集一次医疗废物，并根据医疗废物产生情况适当提高收集频次。 -/
def norm_9a7985cd02ea_10 : Norm := ⟨"医疗废物集中处置单位", "至少每二日收集一次医疗废物，并根据医疗废物产生情况适当提高收集频次", .require⟩
theorem cases_9a7985cd02ea_10 : Cases norm_9a7985cd02ea_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　医疗废物集中处置单位应当在医疗废物运抵后，按照国家规定的环境保护、卫生标准和规范进行贮存、处置。 -/
def norm_9a7985cd02ea_13 : Norm := ⟨"医疗废物集中处置单位", "在医疗废物运抵后，按照国家规定的环境保护、卫生标准和规范进行贮存、处置", .require⟩
theorem cases_9a7985cd02ea_13 : Cases norm_9a7985cd02ea_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　医疗废物集中处置单位应当配置医疗废物处置备用设施、设备。 -/
def norm_9a7985cd02ea_14 : Norm := ⟨"医疗废物集中处置单位", "配置医疗废物处置备用设施、设备", .require⟩
theorem cases_9a7985cd02ea_14 : Cases norm_9a7985cd02ea_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当依法采取招投标方式，选择符合条件的医疗废物集中处置单位。 -/
def norm_9a7985cd02ea_15 : Norm := ⟨"市人民政府", "依法采取招投标方式，选择符合条件的医疗废物集中处置单位", .require⟩
theorem cases_9a7985cd02ea_15 : Cases norm_9a7985cd02ea_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　医疗卫生机构和医疗废物集中处置单位应当依法制定意外事故的防范措施和应急预案，并按照规定报送卫生健康、生态环境部门备案。 -/
def norm_9a7985cd02ea_17 : Norm := ⟨"医疗卫生机构和医疗废物集中处置单位", "依法制定意外事故的防范措施和应急预案，并按照规定报送卫生健康、生态环境部门备案", .require⟩
theorem cases_9a7985cd02ea_17 : Cases norm_9a7985cd02ea_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　动物诊疗机构应当参照本条例的有关规定处理诊疗废弃物，具体由农业农村部门负责管理。 -/
def norm_9a7985cd02ea_26 : Norm := ⟨"动物诊疗机构", "参照本条例的有关规定处理诊疗废弃物，具体由农业农村部门负责管理", .require⟩
theorem cases_9a7985cd02ea_26 : Cases norm_9a7985cd02ea_26 .aligned .opposed := obligation _ _

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
-/
/- 原文节选　第八条　单位和个人应当按照谁产生谁付费的原则，缴纳生活垃圾处理费。 -/
def norm_d3ef94b8b963_8 : Norm := ⟨"单位和个人", "按照谁产生谁付费的原则，缴纳生活垃圾处理费", .require⟩
theorem cases_d3ef94b8b963_8 : Cases norm_d3ef94b8b963_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处置的设施、场所。 -/
def norm_d3ef94b8b963_13 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处置的设施、场所", .forbid⟩
theorem cases_d3ef94b8b963_13 : Cases norm_d3ef94b8b963_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　市城市管理行政执法部门应当会同生态环境、商务外事等部门制定生活垃圾具体分类目录，并向社会公布。 -/
def norm_d3ef94b8b963_19 : Norm := ⟨"市城市管理行政执法部门", "会同生态环境、商务外事等部门制定生活垃圾具体分类目录，并向社会公布", .require⟩
theorem cases_d3ef94b8b963_19 : Cases norm_d3ef94b8b963_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市管理行政执法部门应当建立和完善生活垃圾管理监督检查制度，对管理责任人和从事生活垃圾分类收集、运输、处置服务的企业进行监督检查，并及时向社会公开检查情况以及查处结果。 -/
def norm_d3ef94b8b963_33 : Norm := ⟨"城市管理行政执法部门", "建立和完善生活垃圾管理监督检查制度，对管理责任人和从事生活垃圾分类收集、运输、处置服务的企业进行监督检查，并及时向社会公开检查情况以及查处结果", .require⟩
theorem cases_d3ef94b8b963_33 : Cases norm_d3ef94b8b963_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市管理行政执法部门应当会同有关部门编制生活垃圾管理应急预案，确保紧急或者特殊情况下生活垃圾正常投放、收集、运输和处置。 -/
def norm_d3ef94b8b963_34 : Norm := ⟨"城市管理行政执法部门", "会同有关部门编制生活垃圾管理应急预案，确保紧急或者特殊情况下生活垃圾正常投放、收集、运输和处置", .require⟩
theorem cases_d3ef94b8b963_34 : Cases norm_d3ef94b8b963_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市城市管理行政执法部门应当建立生活垃圾处理信息公开制度，利用统一的政府信息公开平台，定期向社会公布生活垃圾投放、收集、运输、处置情况。 -/
def norm_d3ef94b8b963_35 : Norm := ⟨"市城市管理行政执法部门", "建立生活垃圾处理信息公开制度，利用统一的政府信息公开平台，定期向社会公布生活垃圾投放、收集、运输、处置情况", .require⟩
theorem cases_d3ef94b8b963_35 : Cases norm_d3ef94b8b963_35 .aligned .opposed := obligation _ _

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
-/
/- 原文节选　第十条　城市管理行政执法部门和有关行政管理部门及其执法人员应当坚持严格规范、公正文明执法，全面客观地进行调查、取证，依照法律、法规的规定实施行政处罚以及相应的行政强制。 -/
def norm_4f39c0c07268_10 : Norm := ⟨"城市管理行政执法部门和有关行政管理部门及其执法人员", "坚持严格规范、公正文明执法，全面客观地进行调查、取证，依照法律、法规的规定实施行政处罚以及相应的行政强制", .require⟩
theorem cases_4f39c0c07268_10 : Cases norm_4f39c0c07268_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安部门应当明确专门机构和人员，配合和保障城市管理行政执法部门的执法工作。 -/
def norm_4f39c0c07268_22 : Norm := ⟨"公安部门", "明确专门机构和人员，配合和保障城市管理行政执法部门的执法工作", .require⟩
theorem cases_4f39c0c07268_22 : Cases norm_4f39c0c07268_22 .aligned .opposed := obligation _ _

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
-/
/- 原文节选　第四十六条　各级人民政府应当组织有关部门设置公共信息栏，方便公众发布信息，并负责日常管理和保洁。 -/
def norm_06a49b6dc57f_46 : Norm := ⟨"各级人民政府", "组织有关部门设置公共信息栏，方便公众发布信息，并负责日常管理和保洁", .require⟩
theorem cases_06a49b6dc57f_46 : Cases norm_06a49b6dc57f_46 .aligned .opposed := obligation _ _

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
-/
/- 原文节选　第十二条　市人民政府应当在城市规划区外围规划、建设相对闭合的城市防护绿化带，宽度不少于一百米。 -/
def norm_28538618fb8a_12 : Norm := ⟨"市人民政府", "在城市规划区外围规划、建设相对闭合的城市防护绿化带，宽度不少于一百米", .require⟩
theorem cases_28538618fb8a_12 : Cases norm_28538618fb8a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自占用绿化用地。 -/
def norm_28538618fb8a_26 : Norm := ⟨"任何单位和个人", "擅自占用绿化用地", .forbid⟩
theorem cases_28538618fb8a_26 : Cases norm_28538618fb8a_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自在城镇道路绿化带开设道路出入口。 -/
def norm_28538618fb8a_28 : Norm := ⟨"任何单位和个人", "擅自在城镇道路绿化带开设道路出入口", .forbid⟩
theorem cases_28538618fb8a_28 : Cases norm_28538618fb8a_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　绿化保护管理单位应当建立、健全保护管理制度，按照绿化养护技术规范和标准进行养护，保持树木花草繁茂和绿化设施完好。 -/
def norm_28538618fb8a_30 : Norm := ⟨"绿化保护管理单位", "建立、健全保护管理制度，按照绿化养护技术规范和标准进行养护，保持树木花草繁茂和绿化设施完好", .require⟩
theorem cases_28538618fb8a_30 : Cases norm_28538618fb8a_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市城镇绿化主管部门应当会同市物价部门根据市场价格制定城镇树木花草价值参考标准，并定期调整、公布。 -/
def norm_28538618fb8a_41 : Norm := ⟨"市城镇绿化主管部门", "会同市物价部门根据市场价格制定城镇树木花草价值参考标准，并定期调整、公布", .require⟩
theorem cases_28538618fb8a_41 : Cases norm_28538618fb8a_41 .aligned .opposed := obligation _ _

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
-/
/- 原文节选　第十二条　大遗址专门管理机构应当加强对大遗址有关文物、资料的征集和收藏，并建立保护档案。 -/
def norm_6d5f6a366d15_12 : Norm := ⟨"大遗址专门管理机构", "加强对大遗址有关文物、资料的征集和收藏，并建立保护档案", .require⟩
theorem cases_6d5f6a366d15_12 : Cases norm_6d5f6a366d15_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　大遗址专门管理机构应当与从事考古发掘的单位合作，对大遗址的核心价值、内涵以及历史背景等开展考古研究。 -/
def norm_6d5f6a366d15_15 : Norm := ⟨"大遗址专门管理机构", "与从事考古发掘的单位合作，对大遗址的核心价值、内涵以及历史背景等开展考古研究", .require⟩
theorem cases_6d5f6a366d15_15 : Cases norm_6d5f6a366d15_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　大遗址专门管理机构应当加强对大遗址出土文物的名称、造型、图案等文化元素的保护，及时申请注册有关商标，设计开发具有大遗址特色的文化创意产品。 -/
def norm_6d5f6a366d15_19 : Norm := ⟨"大遗址专门管理机构", "加强对大遗址出土文物的名称、造型、图案等文化元素的保护，及时申请注册有关商标，设计开发具有大遗址特色的文化创意产品", .require⟩
theorem cases_6d5f6a366d15_19 : Cases norm_6d5f6a366d15_19 .aligned .opposed := obligation _ _

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
-/
/- 原文节选　第二十三条　市人民政府应当建立市、县（区）两级智慧养老服务平台，对接餐饮、家政、健康等服务机构，连接居家养老老年人家庭，为社会和居家老年人提供养老服务信息查询、政策咨询、网上办事和综合监管等服务。 -/
def norm_6bc60f43a4a2_23 : Norm := ⟨"市人民政府", "建立市、县（区）两级智慧养老服务平台，对接餐饮、家政、健康等服务机构，连接居家养老老年人家庭，为社会和居家老年人提供养老服务信息查询、政策咨询、网上办事和综合监管等服务", .require⟩
theorem cases_6bc60f43a4a2_23 : Cases norm_6bc60f43a4a2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　居家养老服务机构应当在醒目位置公示各类服务项目收费标准和收费依据，接受社会监督。 -/
def norm_6bc60f43a4a2_28 : Norm := ⟨"居家养老服务机构", "在醒目位置公示各类服务项目收费标准和收费依据，接受社会监督", .require⟩
theorem cases_6bc60f43a4a2_28 : Cases norm_6bc60f43a4a2_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当就居家养老服务以及相关扶持保障、监督管理等活动制定具体实施办法。 -/
def norm_6bc60f43a4a2_33 : Norm := ⟨"市人民政府", "就居家养老服务以及相关扶持保障、监督管理等活动制定具体实施办法", .require⟩
theorem cases_6bc60f43a4a2_33 : Cases norm_6bc60f43a4a2_33 .aligned .opposed := obligation _ _

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
-/
/- 原文节选　第十六条　互联网租赁车辆使用人应当自觉遵守交通安全、城市管理法律法规和服务协议约定，做到文明用车、安全行驶、规范停放。 -/
def norm_21fdee3ac3dc_16 : Norm := ⟨"互联网租赁车辆使用人", "自觉遵守交通安全、城市管理法律法规和服务协议约定，做到文明用车、安全行驶、规范停放", .require⟩
theorem cases_21fdee3ac3dc_16 : Cases norm_21fdee3ac3dc_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关交通管理部门应当加强交通管理和文明出行宣传教育，及时制止交通不文明行为，查处交通违法行为。 -/
def norm_21fdee3ac3dc_21 : Norm := ⟨"公安机关交通管理部门", "加强交通管理和文明出行宣传教育，及时制止交通不文明行为，查处交通违法行为", .require⟩
theorem cases_21fdee3ac3dc_21 : Cases norm_21fdee3ac3dc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设（城市管理行政执法）部门应当加强市政基础设施建设、维护，完善市容环境管理网络，对城市管理中的不文明行为加强监管，依法及时查处破坏市政基础设施和市容环境卫生等违法行为。 -/
def norm_21fdee3ac3dc_22 : Norm := ⟨"住房和城乡建设（城市管理行政执法）部门", "加强市政基础设施建设、维护，完善市容环境管理网络，对城市管理中的不文明行为加强监管，依法及时查处破坏市政基础设施和市容环境卫生等违法行为", .require⟩
theorem cases_21fdee3ac3dc_22 : Cases norm_21fdee3ac3dc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　交通运输部门应当规范公交车、出租车、网约车等公共交通车辆驾驶人员的文明行为，提高从业人员职业道德和文明素质，提升文明服务水平。 -/
def norm_21fdee3ac3dc_23 : Norm := ⟨"交通运输部门", "规范公交车、出租车、网约车等公共交通车辆驾驶人员的文明行为，提高从业人员职业道德和文明素质，提升文明服务水平", .require⟩
theorem cases_21fdee3ac3dc_23 : Cases norm_21fdee3ac3dc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化旅游部门应当加强旅游市场监管，规范旅行社、景区等旅游经营者和导游、领队等旅游从业人员的行为，营造诚信经营、公平竞争、文明有序的旅游市场环境。 -/
def norm_21fdee3ac3dc_24 : Norm := ⟨"文化旅游部门", "加强旅游市场监管，规范旅行社、景区等旅游经营者和导游、领队等旅游从业人员的行为，营造诚信经营、公平竞争、文明有序的旅游市场环境", .require⟩
theorem cases_21fdee3ac3dc_24 : Cases norm_21fdee3ac3dc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生健康部门和医疗机构应当推进医疗行业文明建设，将文明行医纳入医疗管理工作规范，优化服务流程，加强医护人员医德医风建设和医患沟通、医患矛盾纠纷调解，营造良好医疗环境。 -/
def norm_21fdee3ac3dc_25 : Norm := ⟨"卫生健康部门和医疗机构", "推进医疗行业文明建设，将文明行医纳入医疗管理工作规范，优化服务流程，加强医护人员医德医风建设和医患沟通、医患矛盾纠纷调解，营造良好医疗环境", .require⟩
theorem cases_21fdee3ac3dc_25 : Cases norm_21fdee3ac3dc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市场监管部门应当加强对市场经营秩序的监管，依法查处违法经营行为，推进市场主体信用体系建设，通过企业信用信息公示、文明诚信市场和文明诚信经营户创建等工作，引导市场主体文明诚信经营。 -/
def norm_21fdee3ac3dc_26 : Norm := ⟨"市场监管部门", "加强对市场经营秩序的监管，依法查处违法经营行为，推进市场主体信用体系建设，通过企业信用信息公示、文明诚信市场和文明诚信经营户创建等工作，引导市场主体文明诚信经营", .require⟩
theorem cases_21fdee3ac3dc_26 : Cases norm_21fdee3ac3dc_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，加强对网络不文明行为的监管，协助公安机关查处网络违法行为，推动网络文明建设。 -/
def norm_21fdee3ac3dc_27 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，加强对网络不文明行为的监管，协助公安机关查处网络违法行为，推动网络文明建设", .require⟩
theorem cases_21fdee3ac3dc_27 : Cases norm_21fdee3ac3dc_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　有关部门和单位应当尊重和关爱见义勇为人员，依法保护见义勇为人员合法权益，对因见义勇为自身权益受到损害的人员及时提供援助。 -/
def norm_21fdee3ac3dc_34 : Norm := ⟨"有关部门和单位", "尊重和关爱见义勇为人员，依法保护见义勇为人员合法权益，对因见义勇为自身权益受到损害的人员及时提供援助", .require⟩
theorem cases_21fdee3ac3dc_34 : Cases norm_21fdee3ac3dc_34 .aligned .opposed := obligation _ _

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
-/
/- 原文节选　第七条　市卫生健康主管部门应当会同自然资源和规划部门根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布情况、接诊能力和传染病患者运送、隔离以及综合封闭管理等因素，编制本市医疗急救网络设置规划，报市人民政府批准后实施。 -/
def norm_58d3bbc0e1b1_7 : Norm := ⟨"市卫生健康主管部门", "会同自然资源和规划部门根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布情况、接诊能力和传染病患者运送、隔离以及综合封闭管理等因素，编制本市医疗急救网络设置规划，报市人民政府批准后实施", .require⟩
theorem cases_58d3bbc0e1b1_7 : Cases norm_58d3bbc0e1b1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　院前医疗急救机构应当按照有关法律、行政法规的规定，向市、县卫生健康主管部门申请办理院前医疗急救执业登记。 -/
def norm_58d3bbc0e1b1_8 : Norm := ⟨"院前医疗急救机构", "按照有关法律、行政法规的规定，向市、县卫生健康主管部门申请办理院前医疗急救执业登记", .require⟩
theorem cases_58d3bbc0e1b1_8 : Cases norm_58d3bbc0e1b1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　指挥调度人员应当熟悉院前医疗急救知识，掌握本行政区域内地理信息和急救网络医院、急救站的基本情况，具备专业指挥调度能力。 -/
def norm_58d3bbc0e1b1_12 : Norm := ⟨"指挥调度人员", "熟悉院前医疗急救知识，掌握本行政区域内地理信息和急救网络医院、急救站的基本情况，具备专业指挥调度能力", .require⟩
theorem cases_58d3bbc0e1b1_12 : Cases norm_58d3bbc0e1b1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市卫生健康主管部门应当健全院前医疗急救公共信息平台，实现急救呼叫统一受理，急救信息多级共享，车辆人员统一调度。 -/
def norm_58d3bbc0e1b1_19 : Norm := ⟨"市卫生健康主管部门", "健全院前医疗急救公共信息平台，实现急救呼叫统一受理，急救信息多级共享，车辆人员统一调度", .require⟩
theorem cases_58d3bbc0e1b1_19 : Cases norm_58d3bbc0e1b1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　院前医疗急救机构应当做好急救呼叫受理、现场抢救、运送途中救治、监护等过程的信息记录。 -/
def norm_58d3bbc0e1b1_27 : Norm := ⟨"院前医疗急救机构", "做好急救呼叫受理、现场抢救、运送途中救治、监护等过程的信息记录", .require⟩
theorem cases_58d3bbc0e1b1_27 : Cases norm_58d3bbc0e1b1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市医疗保障部门应当会同卫生健康、发展改革、财政等部门，根据医疗急救成本和居民收入水平等因素确定院前医疗急救收费项目和标准，经依法批准后向社会公布。 -/
def norm_58d3bbc0e1b1_28 : Norm := ⟨"市医疗保障部门", "会同卫生健康、发展改革、财政等部门，根据医疗急救成本和居民收入水平等因素确定院前医疗急救收费项目和标准，经依法批准后向社会公布", .require⟩
theorem cases_58d3bbc0e1b1_28 : Cases norm_58d3bbc0e1b1_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　自动体外除颤器配置单位应当将自动体外除颤器安装在方便取用的醒目位置，设置明显的导向标识，附有操作流程，落实管理责任人，并开展日常检查和维护保养。 -/
def norm_58d3bbc0e1b1_31 : Norm := ⟨"自动体外除颤器配置单位", "将自动体外除颤器安装在方便取用的醒目位置，设置明显的导向标识，附有操作流程，落实管理责任人，并开展日常检查和维护保养", .require⟩
theorem cases_58d3bbc0e1b1_31 : Cases norm_58d3bbc0e1b1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　卫生健康主管部门应当向社会公布院前医疗急救监督电话，接受举报和投诉，依法进行调查、处理。 -/
def norm_58d3bbc0e1b1_39 : Norm := ⟨"卫生健康主管部门", "向社会公布院前医疗急救监督电话，接受举报和投诉，依法进行调查、处理", .require⟩
theorem cases_58d3bbc0e1b1_39 : Cases norm_58d3bbc0e1b1_39 .aligned .opposed := obligation _ _

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
-/
/- 原文节选　第四条　市人民政府应当建立景区保护和管理协调机制，加强基础设施和文化旅游设施建设，保障景区规划、建设、保护和管理的经费投入。 -/
def norm_71a5902281b4_4 : Norm := ⟨"市人民政府", "建立景区保护和管理协调机制，加强基础设施和文化旅游设施建设，保障景区规划、建设、保护和管理的经费投入", .require⟩
theorem cases_71a5902281b4_4 : Cases norm_71a5902281b4_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　风景名胜区管理机构应当编制景点和基础设施年度建设计划，报市人民政府批准后组织实施。 -/
def norm_71a5902281b4_10 : Norm := ⟨"风景名胜区管理机构", "编制景点和基础设施年度建设计划，报市人民政府批准后组织实施", .require⟩
theorem cases_71a5902281b4_10 : Cases norm_71a5902281b4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　风景名胜区管理机构应当建立健全景区资源保护管理制度，制定保护措施，落实保护责任制。 -/
def norm_71a5902281b4_13 : Norm := ⟨"风景名胜区管理机构", "建立健全景区资源保护管理制度，制定保护措施，落实保护责任制", .require⟩
theorem cases_71a5902281b4_13 : Cases norm_71a5902281b4_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　风景名胜区管理机构应当做好景区绿化、护林、防火、水土保持、病虫害防治等工作。 -/
def norm_71a5902281b4_14 : Norm := ⟨"风景名胜区管理机构", "做好景区绿化、护林、防火、水土保持、病虫害防治等工作", .require⟩
theorem cases_71a5902281b4_14 : Cases norm_71a5902281b4_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　风景名胜区管理机构应当采取有效措施，保护好景区植被、野生动植物资源和地形地貌。 -/
def norm_71a5902281b4_15 : Norm := ⟨"风景名胜区管理机构", "采取有效措施，保护好景区植被、野生动植物资源和地形地貌", .require⟩
theorem cases_71a5902281b4_15 : Cases norm_71a5902281b4_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　风景名胜区管理机构应当根据景区资源的自然特点和文化内涵，培育特色旅游项目，普及历史文化和科学知识。 -/
def norm_71a5902281b4_23 : Norm := ⟨"风景名胜区管理机构", "根据景区资源的自然特点和文化内涵，培育特色旅游项目，普及历史文化和科学知识", .require⟩
theorem cases_71a5902281b4_23 : Cases norm_71a5902281b4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　风景名胜区管理机构应当科学管理景区资源，完善服务设施，改善游览条件，设置游览标志、路标。 -/
def norm_71a5902281b4_24 : Norm := ⟨"风景名胜区管理机构", "科学管理景区资源，完善服务设施，改善游览条件，设置游览标志、路标", .require⟩
theorem cases_71a5902281b4_24 : Cases norm_71a5902281b4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　风景名胜区管理机构应当根据景区规划、资源承载能力和功能需要，合理布局经营服务网点。 -/
def norm_71a5902281b4_25 : Norm := ⟨"风景名胜区管理机构", "根据景区规划、资源承载能力和功能需要，合理布局经营服务网点", .require⟩
theorem cases_71a5902281b4_25 : Cases norm_71a5902281b4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　风景名胜区管理机构应当在景区主要出入口设置信息公开载体，公开景区布局、景点分布、旅游路线及服务设施、注意事项等内容。 -/
def norm_71a5902281b4_29 : Norm := ⟨"风景名胜区管理机构", "在景区主要出入口设置信息公开载体，公开景区布局、景点分布、旅游路线及服务设施、注意事项等内容", .require⟩
theorem cases_71a5902281b4_29 : Cases norm_71a5902281b4_29 .aligned .opposed := obligation _ _

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
-/
/- 原文节选　第六条　电梯行业协会应当建立行业自律机制，制定行业规范，推进行业诚信体系建设，配合、协助市场监督管理部门做好电梯安全监督管理工作。 -/
def norm_ec22b26bd359_6 : Norm := ⟨"电梯行业协会", "建立行业自律机制，制定行业规范，推进行业诚信体系建设，配合、协助市场监督管理部门做好电梯安全监督管理工作", .require⟩
theorem cases_ec22b26bd359_6 : Cases norm_ec22b26bd359_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市场监督管理部门应当加强电梯安全宣传教育，普及电梯安全知识，增强公众电梯安全意识。 -/
def norm_ec22b26bd359_7 : Norm := ⟨"市场监督管理部门", "加强电梯安全宣传教育，普及电梯安全知识，增强公众电梯安全意识", .require⟩
theorem cases_ec22b26bd359_7 : Cases norm_ec22b26bd359_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
