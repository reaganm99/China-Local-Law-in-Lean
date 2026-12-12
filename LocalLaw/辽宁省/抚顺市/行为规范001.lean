import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
-/
/- 原文节选　第十七条　消费者应当爱护体育经营场所及体育设施，遵守公共秩序，服从工作人员管理。 -/
def norm_cb23beb2c0ac_17 : Norm := ⟨"消费者", "爱护体育经营场所及体育设施，遵守公共秩序，服从工作人员管理", .require⟩
theorem cases_cb23beb2c0ac_17 : Cases norm_cb23beb2c0ac_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　体育行政部门应当根据体育经营活动的需求，为经营者提供体育技术咨询、业务指导服务。 -/
def norm_cb23beb2c0ac_18 : Norm := ⟨"体育行政部门", "根据体育经营活动的需求，为经营者提供体育技术咨询、业务指导服务", .require⟩
theorem cases_cb23beb2c0ac_18 : Cases norm_cb23beb2c0ac_18 .aligned .opposed := obligation _ _

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
-/
/- 原文节选　第十七条　公安交通管理部门应当采取措施保障旅游者在本市交通繁忙拥挤地段的景点、商业步行街、会展中心、旅游饭店等地进行旅游活动的交通安全，并为大型旅游车辆停靠和旅游者上下车提供便利。 -/
def norm_81282ad65c31_17 : Norm := ⟨"公安交通管理部门", "采取措施保障旅游者在本市交通繁忙拥挤地段的景点、商业步行街、会展中心、旅游饭店等地进行旅游活动的交通安全，并为大型旅游车辆停靠和旅游者上下车提供便利", .require⟩
theorem cases_81282ad65c31_17 : Cases norm_81282ad65c31_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　旅游行业协会应当建立诚信经营、失信惩戒等行业自律制度，规范行业竞争行为，开展行业培训，为会员提供市场开拓、产品推介、交流合作等服务。 -/
def norm_81282ad65c31_19 : Norm := ⟨"旅游行业协会", "建立诚信经营、失信惩戒等行业自律制度，规范行业竞争行为，开展行业培训，为会员提供市场开拓、产品推介、交流合作等服务", .require⟩
theorem cases_81282ad65c31_19 : Cases norm_81282ad65c31_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旅游经营者应当加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准，实行规范化、标准化服务。 -/
def norm_81282ad65c31_23 : Norm := ⟨"旅游经营者", "加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准，实行规范化、标准化服务", .require⟩
theorem cases_81282ad65c31_23 : Cases norm_81282ad65c31_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　旅游经营者应当按照国家有关安全生产的法律、法规，建立健全安全生产责任制度，配备与经营范围相适应的安全设备和设施，并定期维护、保养，保证其安全运转。 -/
def norm_81282ad65c31_25 : Norm := ⟨"旅游经营者", "按照国家有关安全生产的法律、法规，建立健全安全生产责任制度，配备与经营范围相适应的安全设备和设施，并定期维护、保养，保证其安全运转", .require⟩
theorem cases_81282ad65c31_25 : Cases norm_81282ad65c31_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旅游经营者应当制定紧急事件和旅游安全事故的应急救援预案，建立、完善旅游风险防范机制。 -/
def norm_81282ad65c31_26 : Norm := ⟨"旅游经营者", "制定紧急事件和旅游安全事故的应急救援预案，建立、完善旅游风险防范机制", .require⟩
theorem cases_81282ad65c31_26 : Cases norm_81282ad65c31_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　旅游经营者应当对景区（点）内具有一定危险性的区域或者项目，按照相关规定设立明显的安全提示或者警示标志，设置必要的安全保护设施。 -/
def norm_81282ad65c31_27 : Norm := ⟨"旅游经营者", "对景区（点）内具有一定危险性的区域或者项目，按照相关规定设立明显的安全提示或者警示标志，设置必要的安全保护设施", .require⟩
theorem cases_81282ad65c31_27 : Cases norm_81282ad65c31_27 .aligned .opposed := obligation _ _

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
-/
/- 原文节选　第十六条　志愿服务组织应当建立志愿者考核表彰制度。 -/
def norm_50f6d1ab0b4c_16 : Norm := ⟨"志愿服务组织", "建立志愿者考核表彰制度", .require⟩
theorem cases_50f6d1ab0b4c_16 : Cases norm_50f6d1ab0b4c_16 .aligned .opposed := obligation _ _

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
-/
/- 原文节选　第六条　各级人民政府应当加强公共法律服务体系建设，发挥公共法律服务中心、公共法律服务站、公共法律服务工作室等公共法律服务平台的法治宣传功能。 -/
def norm_f7b888c6c7c2_6 : Norm := ⟨"各级人民政府", "加强公共法律服务体系建设，发挥公共法律服务中心、公共法律服务站、公共法律服务工作室等公共法律服务平台的法治宣传功能", .require⟩
theorem cases_f7b888c6c7c2_6 : Cases norm_f7b888c6c7c2_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育行政部门应当按照国家有关规定将法治宣传教育列入学校教学计划，指导、监督学校落实法治教育教学内容、开展法治教育教学活动，确保在校学生都能得到基本法治知识教育。 -/
def norm_f7b888c6c7c2_13 : Norm := ⟨"教育行政部门", "按照国家有关规定将法治宣传教育列入学校教学计划，指导、监督学校落实法治教育教学内容、开展法治教育教学活动，确保在校学生都能得到基本法治知识教育", .require⟩
theorem cases_f7b888c6c7c2_13 : Cases norm_f7b888c6c7c2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　司法行政部门应当会同有关部门研究以少儿文艺、动漫、卡通形象和其他人民群众喜闻乐见的形式传播现代法治精神，塑造具有地方特色的法治文化品牌。 -/
def norm_f7b888c6c7c2_16 : Norm := ⟨"司法行政部门", "会同有关部门研究以少儿文艺、动漫、卡通形象和其他人民群众喜闻乐见的形式传播现代法治精神，塑造具有地方特色的法治文化品牌", .require⟩
theorem cases_f7b888c6c7c2_16 : Cases norm_f7b888c6c7c2_16 .aligned .opposed := obligation _ _

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
-/
/- 原文节选　第五条　市人民政府应当编制自主创新发展规划，纳入本市国民经济和社会发展总体规划，并建立自主创新工作协调机制。 -/
def norm_a3d245287a44_5 : Norm := ⟨"市人民政府", "编制自主创新发展规划，纳入本市国民经济和社会发展总体规划，并建立自主创新工作协调机制", .require⟩
theorem cases_a3d245287a44_5 : Cases norm_a3d245287a44_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当组织社会力量对经济建设和社会发展中的重大共性技术开展科技攻关，实施重大科技专项工程，解决产业升级和区域经济发展中的重大技术问题。 -/
def norm_a3d245287a44_10 : Norm := ⟨"市人民政府", "组织社会力量对经济建设和社会发展中的重大共性技术开展科技攻关，实施重大科技专项工程，解决产业升级和区域经济发展中的重大技术问题", .require⟩
theorem cases_a3d245287a44_10 : Cases norm_a3d245287a44_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当完善和落实引进人才政策，设立抚顺市引进人才专项资金，建立高层次人才引进绿色通道，吸引自主创新型人才到我市开展自主创新活动。 -/
def norm_a3d245287a44_19 : Norm := ⟨"市人民政府", "完善和落实引进人才政策，设立抚顺市引进人才专项资金，建立高层次人才引进绿色通道，吸引自主创新型人才到我市开展自主创新活动", .require⟩
theorem cases_a3d245287a44_19 : Cases norm_a3d245287a44_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府有关部门应当完善和改进科学技术人员考核评价和专业技术职务评聘制度。 -/
def norm_a3d245287a44_22 : Norm := ⟨"市人民政府有关部门", "完善和改进科学技术人员考核评价和专业技术职务评聘制度", .require⟩
theorem cases_a3d245287a44_22 : Cases norm_a3d245287a44_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市科学技术行政部门应当会同有关部门制定公共研究开发平台发展规划，统筹全市公共研究开发平台建设，建立公共研究开发平台向企业提供优惠服务的机制。 -/
def norm_a3d245287a44_25 : Norm := ⟨"市科学技术行政部门", "会同有关部门制定公共研究开发平台发展规划，统筹全市公共研究开发平台建设，建立公共研究开发平台向企业提供优惠服务的机制", .require⟩
theorem cases_a3d245287a44_25 : Cases norm_a3d245287a44_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当建立和逐步扩大创业投资引导基金的规模，大力引导社会资金向具有良好市场前景的科技创新项目、初创期科技企业进行风险投资。 -/
def norm_a3d245287a44_37 : Norm := ⟨"市人民政府", "建立和逐步扩大创业投资引导基金的规模，大力引导社会资金向具有良好市场前景的科技创新项目、初创期科技企业进行风险投资", .require⟩
theorem cases_a3d245287a44_37 : Cases norm_a3d245287a44_37 .aligned .opposed := obligation _ _

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
-/
/- 原文节选　第二十条　市人民政府应当建立综合金融服务平台，发布民营经济组织融资需求、金融机构创新产品等信息，对接融资需求与金融资源，为民营经济组织定制个性化融资解决方案。 -/
def norm_80aaaaa7d9dc_20 : Norm := ⟨"市人民政府", "建立综合金融服务平台，发布民营经济组织融资需求、金融机构创新产品等信息，对接融资需求与金融资源，为民营经济组织定制个性化融资解决方案", .require⟩
theorem cases_80aaaaa7d9dc_20 : Cases norm_80aaaaa7d9dc_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当设立产业引导母基金，投资发展与民营经济相关的其他专业投资基金。 -/
def norm_80aaaaa7d9dc_21 : Norm := ⟨"市人民政府", "设立产业引导母基金，投资发展与民营经济相关的其他专业投资基金", .require⟩
theorem cases_80aaaaa7d9dc_21 : Cases norm_80aaaaa7d9dc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立风险补偿机制，对合作银行向符合规定的民营经济组织发放贷款产生的风险损失，按一定比例进行补偿。 -/
def norm_80aaaaa7d9dc_22 : Norm := ⟨"市人民政府", "建立风险补偿机制，对合作银行向符合规定的民营经济组织发放贷款产生的风险损失，按一定比例进行补偿", .require⟩
theorem cases_80aaaaa7d9dc_22 : Cases norm_80aaaaa7d9dc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当建立应急转贷机制，鼓励平台公司与合作银行建立应急转贷资金池，解决企业过桥资金问题。 -/
def norm_80aaaaa7d9dc_23 : Norm := ⟨"市人民政府", "建立应急转贷机制，鼓励平台公司与合作银行建立应急转贷资金池，解决企业过桥资金问题", .require⟩
theorem cases_80aaaaa7d9dc_23 : Cases norm_80aaaaa7d9dc_23 .aligned .opposed := obligation _ _

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
-/
/- 原文节选　第五十一条　常务委员会应当根据法律、行政法规、省地方性法规的制定或者修改、废止情况，以及本市地方性法规实施的具体情况，对地方性法规进行清理。 -/
def norm_b5313527971d_51 : Norm := ⟨"常务委员会", "根据法律、行政法规、省地方性法规的制定或者修改、废止情况，以及本市地方性法规实施的具体情况，对地方性法规进行清理", .require⟩
theorem cases_b5313527971d_51 : Cases norm_b5313527971d_51 .aligned .opposed := obligation _ _

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
-/
/- 原文节选　第六条　居（村）民委员会应当协助各级人民政府及其有关部门做好噪声污染防治工作。 -/
def norm_eddb072bf372_6 : Norm := ⟨"居（村）民委员会", "协助各级人民政府及其有关部门做好噪声污染防治工作", .require⟩
theorem cases_eddb072bf372_6 : Cases norm_eddb072bf372_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当加强噪声污染防治法律法规和知识的宣传教育普及工作，增强公众噪声污染防治意识，培养形成减少噪声产生的良好习惯。 -/
def norm_eddb072bf372_9 : Norm := ⟨"各级人民政府及其有关部门", "加强噪声污染防治法律法规和知识的宣传教育普及工作，增强公众噪声污染防治意识，培养形成减少噪声产生的良好习惯", .require⟩
theorem cases_eddb072bf372_9 : Cases norm_eddb072bf372_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境主管部门应当会同有关部门按照规定合理设置噪声自动监测点位，在噪声敏感建筑物、交通要道、商业区、公共场所等区域设置噪声监测设备，对噪声排放情况进行调查、监测。 -/
def norm_eddb072bf372_13 : Norm := ⟨"生态环境主管部门", "会同有关部门按照规定合理设置噪声自动监测点位，在噪声敏感建筑物、交通要道、商业区、公共场所等区域设置噪声监测设备，对噪声排放情况进行调查、监测", .require⟩
theorem cases_eddb072bf372_13 : Cases norm_eddb072bf372_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境主管部门应当会同有关部门，在商业区、噪声敏感建筑物集中区域及其附近的街道、广场、公园等公共场所设置标志牌，公布区域环境噪声最高限值。 -/
def norm_eddb072bf372_17 : Norm := ⟨"生态环境主管部门", "会同有关部门，在商业区、噪声敏感建筑物集中区域及其附近的街道、广场、公园等公共场所设置标志牌，公布区域环境噪声最高限值", .require⟩
theorem cases_eddb072bf372_17 : Cases norm_eddb072bf372_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　建设单位应当将噪声污染防治费用列入工程造价，实行专款专用。 -/
def norm_eddb072bf372_29 : Norm := ⟨"建设单位", "将噪声污染防治费用列入工程造价，实行专款专用", .require⟩
theorem cases_eddb072bf372_29 : Cases norm_eddb072bf372_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　施工单位应当根据有关标准、规范制定建筑施工噪声防治方案，采取有效措施，减少震动、降低噪声。 -/
def norm_eddb072bf372_30 : Norm := ⟨"施工单位", "根据有关标准、规范制定建筑施工噪声防治方案，采取有效措施，减少震动、降低噪声", .require⟩
theorem cases_eddb072bf372_30 : Cases norm_eddb072bf372_30 .aligned .opposed := obligation _ _

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
-/
/- 原文节选　第四条　地方铁路产权单位应当按照资源共享、有偿使用的原则，正确处理相邻关系，充分利用铁路线路、机车、车辆、通讯等地方铁路资源。 -/
def norm_970e82d344b8_4 : Norm := ⟨"地方铁路产权单位", "按照资源共享、有偿使用的原则，正确处理相邻关系，充分利用铁路线路、机车、车辆、通讯等地方铁路资源", .require⟩
theorem cases_970e82d344b8_4 : Cases norm_970e82d344b8_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　地方铁路道口的产权单位应当对其设施、设备依照国家规定的标准设置，并按照维修养护标准进行维修养护。 -/
def norm_970e82d344b8_18 : Norm := ⟨"地方铁路道口的产权单位", "对其设施、设备依照国家规定的标准设置，并按照维修养护标准进行维修养护", .require⟩
theorem cases_970e82d344b8_18 : Cases norm_970e82d344b8_18 .aligned .opposed := obligation _ _

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
-/
/- 原文节选　第七条　各级人民政府应当将城乡规划编制和管理经费纳入财政预算。 -/
def norm_65f26fa73389_7 : Norm := ⟨"各级人民政府", "将城乡规划编制和管理经费纳入财政预算", .require⟩
theorem cases_65f26fa73389_7 : Cases norm_65f26fa73389_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　建设单位应当在建设工程竣工验收后6个月内向城乡规划主管部门报送有关竣工验收资料。 -/
def norm_65f26fa73389_36 : Norm := ⟨"建设单位", "在建设工程竣工验收后6个月内向城乡规划主管部门报送有关竣工验收资料", .require⟩
theorem cases_65f26fa73389_36 : Cases norm_65f26fa73389_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当向同级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的编制、实施情况，并接受监督。 -/
def norm_65f26fa73389_43 : Norm := ⟨"各级人民政府", "向同级人民代表大会常务委员会或者乡（镇）人民代表大会报告城乡规划的编制、实施情况，并接受监督", .require⟩
theorem cases_65f26fa73389_43 : Cases norm_65f26fa73389_43 .aligned .opposed := obligation _ _

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
-/
/- 原文节选　第五条　市价格主管部门应当会同有关部门根据实际，按照生活用水保本微利、生产和经营用水合理计价的原则制定城市供水价格，建立供水价格调整机制，报市人民政府批准后公布实施。 -/
def norm_80292d0d0b18_5 : Norm := ⟨"市价格主管部门", "会同有关部门根据实际，按照生活用水保本微利、生产和经营用水合理计价的原则制定城市供水价格，建立供水价格调整机制，报市人民政府批准后公布实施", .require⟩
theorem cases_80292d0d0b18_5 : Cases norm_80292d0d0b18_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　供水设施维修养护责任单位应当按照行业技术规范标准，定期对设施进行巡检、维修、保养和更新改造。 -/
def norm_80292d0d0b18_18 : Norm := ⟨"供水设施维修养护责任单位", "按照行业技术规范标准，定期对设施进行巡检、维修、保养和更新改造", .require⟩
theorem cases_80292d0d0b18_18 : Cases norm_80292d0d0b18_18 .aligned .opposed := obligation _ _

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
-/
/- 原文节选　第十条　市供热行政主管部门应当根据市供热专项规划确定供热范围。 -/
def norm_8169b94bbb00_10 : Norm := ⟨"市供热行政主管部门", "根据市供热专项规划确定供热范围", .require⟩
theorem cases_8169b94bbb00_10 : Cases norm_8169b94bbb00_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　热源单位和供热单位应当对其管理的重要供热设施，设置明显、统一的安全警示识别标志，并采取相应的安全保障措施。 -/
def norm_8169b94bbb00_17 : Norm := ⟨"热源单位和供热单位", "对其管理的重要供热设施，设置明显、统一的安全警示识别标志，并采取相应的安全保障措施", .require⟩
theorem cases_8169b94bbb00_17 : Cases norm_8169b94bbb00_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市价格主管部门应当会同供热等有关部门根据实际情况，建立供热价格浮动机制并制定相应的计费办法，报市人民政府批准后公布实施。 -/
def norm_8169b94bbb00_30 : Norm := ⟨"市价格主管部门", "会同供热等有关部门根据实际情况，建立供热价格浮动机制并制定相应的计费办法，报市人民政府批准后公布实施", .require⟩
theorem cases_8169b94bbb00_30 : Cases norm_8169b94bbb00_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当结合实际情况，实行职工热费补贴随工资发放制度。 -/
def norm_8169b94bbb00_31 : Norm := ⟨"市人民政府", "结合实际情况，实行职工热费补贴随工资发放制度", .require⟩
theorem cases_8169b94bbb00_31 : Cases norm_8169b94bbb00_31 .aligned .opposed := obligation _ _

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
-/
/- 原文节选　第六条　交通运输主管部门应当会同发展和改革、公安、自然资源、住房和城乡建设等部门根据国土空间规划有关要求，组织编制城市公共交通规划，报本级人民政府批准实施。 -/
def norm_3b5b6e0a5ba0_6 : Norm := ⟨"交通运输主管部门", "会同发展和改革、公安、自然资源、住房和城乡建设等部门根据国土空间规划有关要求，组织编制城市公共交通规划，报本级人民政府批准实施", .require⟩
theorem cases_3b5b6e0a5ba0_6 : Cases norm_3b5b6e0a5ba0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　运营企业应当按照线路特许经营协议规定的内容组织运营。 -/
def norm_3b5b6e0a5ba0_17 : Norm := ⟨"运营企业", "按照线路特许经营协议规定的内容组织运营", .require⟩
theorem cases_3b5b6e0a5ba0_17 : Cases norm_3b5b6e0a5ba0_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　运营企业应当建立智能化信息管理系统，与行业信息管理系统互联互通，并及时向交通运输主管部门等相关部门提供所需的信息和数据。 -/
def norm_3b5b6e0a5ba0_18 : Norm := ⟨"运营企业", "建立智能化信息管理系统，与行业信息管理系统互联互通，并及时向交通运输主管部门等相关部门提供所需的信息和数据", .require⟩
theorem cases_3b5b6e0a5ba0_18 : Cases norm_3b5b6e0a5ba0_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　运营企业应当结合岗位劳动强度和技术等级，建立健全工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，依法保障从业人员休息、休假的权利，关爱从业人员身心健康。 -/
def norm_3b5b6e0a5ba0_22 : Norm := ⟨"运营企业", "结合岗位劳动强度和技术等级，建立健全工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，依法保障从业人员休息、休假的权利，关爱从业人员身心健康", .require⟩
theorem cases_3b5b6e0a5ba0_22 : Cases norm_3b5b6e0a5ba0_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　发展和改革部门应当会同交通运输、国资等部门根据社会公众承受能力、政府财政状况和出行距离等因素，合理确定城市公共汽车票价。 -/
def norm_3b5b6e0a5ba0_31 : Norm := ⟨"发展和改革部门", "会同交通运输、国资等部门根据社会公众承受能力、政府财政状况和出行距离等因素，合理确定城市公共汽车票价", .require⟩
theorem cases_3b5b6e0a5ba0_31 : Cases norm_3b5b6e0a5ba0_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　交通运输主管部门应当建立运营企业服务质量评价制度，定期对运营企业的服务质量进行评价并向社会公布，评价结果作为衡量运营企业运营绩效、发放政府补贴和线路运营权管理等的依据。 -/
def norm_3b5b6e0a5ba0_32 : Norm := ⟨"交通运输主管部门", "建立运营企业服务质量评价制度，定期对运营企业的服务质量进行评价并向社会公布，评价结果作为衡量运营企业运营绩效、发放政府补贴和线路运营权管理等的依据", .require⟩
theorem cases_3b5b6e0a5ba0_32 : Cases norm_3b5b6e0a5ba0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通运输主管部门和运营企业应当分别建立举报、投诉处理制度，并向社会公布，及时核实和处理投诉事项，并将处理结果及时告知投诉人。 -/
def norm_3b5b6e0a5ba0_33 : Norm := ⟨"交通运输主管部门和运营企业", "分别建立举报、投诉处理制度，并向社会公布，及时核实和处理投诉事项，并将处理结果及时告知投诉人", .require⟩
theorem cases_3b5b6e0a5ba0_33 : Cases norm_3b5b6e0a5ba0_33 .aligned .opposed := obligation _ _

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
-/
/- 原文节选　第五条　市城市市容行政主管部门应当根据本市城市发展的需要，组织编制城市市容管理各项专业规划，报市人民政府批准后实施。 -/
def norm_f03b27fc5762_5 : Norm := ⟨"市城市市容行政主管部门", "根据本市城市发展的需要，组织编制城市市容管理各项专业规划，报市人民政府批准后实施", .require⟩
theorem cases_f03b27fc5762_5 : Cases norm_f03b27fc5762_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市市容行政主管部门应当加强对城市市容责任人的业务指导，并对其履行城市市容责任的情况进行监督检查。 -/
def norm_f03b27fc5762_9 : Norm := ⟨"城市市容行政主管部门", "加强对城市市容责任人的业务指导，并对其履行城市市容责任的情况进行监督检查", .require⟩
theorem cases_f03b27fc5762_9 : Cases norm_f03b27fc5762_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自占用城市道路、广场、步行街、游园以及其他公共场地举办活动或者设置设施、堆放物品。 -/
def norm_f03b27fc5762_16 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、广场、步行街、游园以及其他公共场地举办活动或者设置设施、堆放物品", .forbid⟩
theorem cases_f03b27fc5762_16 : Cases norm_f03b27fc5762_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　临街的经营者不得超出其经营场所的门窗、外墙、场地界线摆卖、展示商品和进行经营、作业活动。 -/
def norm_f03b27fc5762_18 : Norm := ⟨"临街的经营者", "超出其经营场所的门窗、外墙、场地界线摆卖、展示商品和进行经营、作业活动", .forbid⟩
theorem cases_f03b27fc5762_18 : Cases norm_f03b27fc5762_18 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　城市市容行政主管部门及其工作人员应当依法履行职责，遵守法定程序，公正文明执法。 -/
def norm_f03b27fc5762_37 : Norm := ⟨"城市市容行政主管部门及其工作人员", "依法履行职责，遵守法定程序，公正文明执法", .require⟩
theorem cases_f03b27fc5762_37 : Cases norm_f03b27fc5762_37 .aligned .opposed := obligation _ _

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
-/
/- 原文节选　第十二条　任何单位和个人不得擅自设置垃圾处理场和粪便处理场。 -/
def norm_06e405dce61d_12 : Norm := ⟨"任何单位和个人", "擅自设置垃圾处理场和粪便处理场", .forbid⟩
theorem cases_06e405dce61d_12 : Cases norm_06e405dce61d_12 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位和个人不得将有毒有害废弃物混入生活垃圾。 -/
def norm_06e405dce61d_24 : Norm := ⟨"任何单位和个人", "将有毒有害废弃物混入生活垃圾", .forbid⟩
theorem cases_06e405dce61d_24 : Cases norm_06e405dce61d_24 .opposed .aligned := prohibition _ _

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
-/
/- 原文节选　第六条　任何单位和个人不得擅自改变城市规划确定的绿化用地性质。 -/
def norm_f6ee7d367eff_6 : Norm := ⟨"任何单位和个人", "擅自改变城市规划确定的绿化用地性质", .forbid⟩
theorem cases_f6ee7d367eff_6 : Cases norm_f6ee7d367eff_6 .opposed .aligned := prohibition _ _

/- 原文节选　第十条　建设单位应当按照批准的绿化工程设计方案施工。 -/
def norm_f6ee7d367eff_10 : Norm := ⟨"建设单位", "按照批准的绿化工程设计方案施工", .require⟩
theorem cases_f6ee7d367eff_10 : Cases norm_f6ee7d367eff_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得占用城市绿地建设永久性建筑物。 -/
def norm_f6ee7d367eff_13 : Norm := ⟨"任何单位和个人", "占用城市绿地建设永久性建筑物", .forbid⟩
theorem cases_f6ee7d367eff_13 : Cases norm_f6ee7d367eff_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　任何单位和个人不得擅自砍伐或者移植树木。 -/
def norm_f6ee7d367eff_15 : Norm := ⟨"任何单位和个人", "擅自砍伐或者移植树木", .forbid⟩
theorem cases_f6ee7d367eff_15 : Cases norm_f6ee7d367eff_15 .opposed .aligned := prohibition _ _

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
-/
/- 原文节选　第三十四条　城市道路管理行政部门应当按照桥涵的安全保护要求，确定桥涵安全保护区域的实际范围，并向社会公布。 -/
def norm_2a502540e6cd_34 : Norm := ⟨"城市道路管理行政部门", "按照桥涵的安全保护要求，确定桥涵安全保护区域的实际范围，并向社会公布", .require⟩
theorem cases_2a502540e6cd_34 : Cases norm_2a502540e6cd_34 .aligned .opposed := obligation _ _

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
-/
/- 原文节选　第十条　市生态环境主管部门应当与市气象部门建立堆场扬尘污染防治的特殊气象条件提示信息沟通机制，及时发布相关气象提示信息。 -/
def norm_b6e44c453ae2_10 : Norm := ⟨"市生态环境主管部门", "与市气象部门建立堆场扬尘污染防治的特殊气象条件提示信息沟通机制，及时发布相关气象提示信息", .require⟩
theorem cases_b6e44c453ae2_10 : Cases norm_b6e44c453ae2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生态环境主管部门及其他负有堆场扬尘污染防治监督管理职责的部门应当加强堆场扬尘污染防治的日常监督检查和沟通联系，建立健全堆场扬尘污染治理机制，推动信息共享，开展联合执法。 -/
def norm_b6e44c453ae2_11 : Norm := ⟨"生态环境主管部门及其他负有堆场扬尘污染防治监督管理职责的部门", "加强堆场扬尘污染防治的日常监督检查和沟通联系，建立健全堆场扬尘污染治理机制，推动信息共享，开展联合执法", .require⟩
theorem cases_b6e44c453ae2_11 : Cases norm_b6e44c453ae2_11 .aligned .opposed := obligation _ _

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
-/
/- 原文节选　第六条　客运出租汽车从业人员应当依法经营、诚实守信、公平竞争、文明服务、拾金不昧，鼓励驾驶员在经营中见义勇为、救死扶伤的行为，对事迹显著的，由相关人民政府给予表彰和奖励。 -/
def norm_b84f5c8a54a7_6 : Norm := ⟨"客运出租汽车从业人员", "依法经营、诚实守信、公平竞争、文明服务、拾金不昧，鼓励驾驶员在经营中见义勇为、救死扶伤的行为，对事迹显著的，由相关人民政府给予表彰和奖励", .require⟩
theorem cases_b84f5c8a54a7_6 : Cases norm_b84f5c8a54a7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自在客运出租汽车内、外张贴、设置广告。 -/
def norm_b84f5c8a54a7_16 : Norm := ⟨"任何单位和个人", "擅自在客运出租汽车内、外张贴、设置广告", .forbid⟩
theorem cases_b84f5c8a54a7_16 : Cases norm_b84f5c8a54a7_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　客运出租汽车经营者应当按照国家规定的技术规范使用和维护车辆，定期接受综合性能检测和安全检验。 -/
def norm_b84f5c8a54a7_17 : Norm := ⟨"客运出租汽车经营者", "按照国家规定的技术规范使用和维护车辆，定期接受综合性能检测和安全检验", .require⟩
theorem cases_b84f5c8a54a7_17 : Cases norm_b84f5c8a54a7_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市交通行政主管部门应当根据本市经济发展和出租汽车经营成本的变化情况，适时提出调整出租汽车客运价格标准方案，经市价格行政主管部门批准后执行。 -/
def norm_b84f5c8a54a7_25 : Norm := ⟨"市交通行政主管部门", "根据本市经济发展和出租汽车经营成本的变化情况，适时提出调整出租汽车客运价格标准方案，经市价格行政主管部门批准后执行", .require⟩
theorem cases_b84f5c8a54a7_25 : Cases norm_b84f5c8a54a7_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　道路运输管理机构应当加强对客运出租汽车经营活动的监督检查，建立客运出租汽车经营者和驾驶员的服务质量信誉考核制度。 -/
def norm_b84f5c8a54a7_27 : Norm := ⟨"道路运输管理机构", "加强对客运出租汽车经营活动的监督检查，建立客运出租汽车经营者和驾驶员的服务质量信誉考核制度", .require⟩
theorem cases_b84f5c8a54a7_27 : Cases norm_b84f5c8a54a7_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　道路运输管理机构和出租汽车经营企业应当建立投诉、举报受理制度。 -/
def norm_b84f5c8a54a7_28 : Norm := ⟨"道路运输管理机构和出租汽车经营企业", "建立投诉、举报受理制度", .require⟩
theorem cases_b84f5c8a54a7_28 : Cases norm_b84f5c8a54a7_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　道路运输管理机构及其工作人员应当依法履行职责，遵守法定程序，公正文明执法。 -/
def norm_b84f5c8a54a7_43 : Norm := ⟨"道路运输管理机构及其工作人员", "依法履行职责，遵守法定程序，公正文明执法", .require⟩
theorem cases_b84f5c8a54a7_43 : Cases norm_b84f5c8a54a7_43 .aligned .opposed := obligation _ _

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
-/
/- 原文节选　第八条　市民政部门应当会同市自然资源、住房和城乡建设等部门，根据本地经济社会发展水平、人口老龄化发展趋势、老年人口分布等状况，按照相对集中、医养结合、合理布局的原则，编制与居家养老服务设施相关的专项规划，报本级人民政府批准后，落实到国土空间详细规划。 -/
def norm_2adb98857260_8 : Norm := ⟨"市民政部门", "会同市自然资源、住房和城乡建设等部门，根据本地经济社会发展水平、人口老龄化发展趋势、老年人口分布等状况，按照相对集中、医养结合、合理布局的原则，编制与居家养老服务设施相关的专项规划，报本级人民政府批准后，落实到国土空间详细规划", .require⟩
theorem cases_2adb98857260_8 : Cases norm_2adb98857260_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市民政部门应当建立全市统一的智慧养老服务平台，定期公布和更新居家养老服务目录、居家养老服务机构名录等信息，免费提供政策咨询、信息查询等服务，推进居家养老服务及监管的智能化运用。 -/
def norm_2adb98857260_20 : Norm := ⟨"市民政部门", "建立全市统一的智慧养老服务平台，定期公布和更新居家养老服务目录、居家养老服务机构名录等信息，免费提供政策咨询、信息查询等服务，推进居家养老服务及监管的智能化运用", .require⟩
theorem cases_2adb98857260_20 : Cases norm_2adb98857260_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　居家养老服务机构应当按照居家养老服务规范开展服务，并在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉举报渠道等信息，接受社会监督。 -/
def norm_2adb98857260_27 : Norm := ⟨"居家养老服务机构", "按照居家养老服务规范开展服务，并在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉举报渠道等信息，接受社会监督", .require⟩
theorem cases_2adb98857260_27 : Cases norm_2adb98857260_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　发展和改革部门应当将老龄事业发展纳入到国民经济和社会发展规划，协调促进养老服务产业发展。 -/
def norm_2adb98857260_29 : Norm := ⟨"发展和改革部门", "将老龄事业发展纳入到国民经济和社会发展规划，协调促进养老服务产业发展", .require⟩
theorem cases_2adb98857260_29 : Cases norm_2adb98857260_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　人力资源社会保障部门应当按照国家有关规定落实技能人才评价制度，加强评价机构监督管理，支持符合条件的职业（技工）院校、社会组织等依法开展养老护理人才技能等级评价，组织协调，推动社会保障卡在养老服务领域应用。 -/
def norm_2adb98857260_30 : Norm := ⟨"人力资源社会保障部门", "按照国家有关规定落实技能人才评价制度，加强评价机构监督管理，支持符合条件的职业（技工）院校、社会组织等依法开展养老护理人才技能等级评价，组织协调，推动社会保障卡在养老服务领域应用", .require⟩
theorem cases_2adb98857260_30 : Cases norm_2adb98857260_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　文化旅游和广播电视部门应当在基层公共文化设施内设置适宜老年人的文化体育娱乐场所，增加适合老年人的特色文化体育服务项目等。 -/
def norm_2adb98857260_33 : Norm := ⟨"文化旅游和广播电视部门", "在基层公共文化设施内设置适宜老年人的文化体育娱乐场所，增加适合老年人的特色文化体育服务项目等", .require⟩
theorem cases_2adb98857260_33 : Cases norm_2adb98857260_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市场监管部门应当依法查处养老服务机构不执行政府定价、政府指导价和不按规定明码标价等价格违法行为，对营利性养老机构进行登记管理，对养老服务机构的特种设备安全、食品安全进行监督检查。 -/
def norm_2adb98857260_35 : Norm := ⟨"市场监管部门", "依法查处养老服务机构不执行政府定价、政府指导价和不按规定明码标价等价格违法行为，对营利性养老机构进行登记管理，对养老服务机构的特种设备安全、食品安全进行监督检查", .require⟩
theorem cases_2adb98857260_35 : Cases norm_2adb98857260_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安部门应当依法对养老服务领域的非法集资、诈骗等违法行为进行监测、分析、风险提示和查处。 -/
def norm_2adb98857260_36 : Norm := ⟨"公安部门", "依法对养老服务领域的非法集资、诈骗等违法行为进行监测、分析、风险提示和查处", .require⟩
theorem cases_2adb98857260_36 : Cases norm_2adb98857260_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　消防救援机构应当依法对居家养老服务机构实施消防监督检查。 -/
def norm_2adb98857260_37 : Norm := ⟨"消防救援机构", "依法对居家养老服务机构实施消防监督检查", .require⟩
theorem cases_2adb98857260_37 : Cases norm_2adb98857260_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　民政部门应当会同发展改革部门建立健全居家养老服务机构及从业人员信用管理制度，加强动态监管，依法实施失信惩戒。 -/
def norm_2adb98857260_38 : Norm := ⟨"民政部门", "会同发展改革部门建立健全居家养老服务机构及从业人员信用管理制度，加强动态监管，依法实施失信惩戒", .require⟩
theorem cases_2adb98857260_38 : Cases norm_2adb98857260_38 .aligned .opposed := obligation _ _

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
-/
/- 原文节选　第十二条　技术合同登记机构不得从事技术交易和技术交易服务活动。 -/
def norm_c890c1d4b3fe_12 : Norm := ⟨"技术合同登记机构", "从事技术交易和技术交易服务活动", .forbid⟩
theorem cases_c890c1d4b3fe_12 : Cases norm_c890c1d4b3fe_12 .opposed .aligned := prohibition _ _

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
-/
/- 原文节选　第六条　市排水主管部门应当会同有关部门，根据国民经济和社会发展规划、城市国土空间规划组织编制市排水与污水处理规划，报市人民政府批准后实施。 -/
def norm_dab99ad0a425_6 : Norm := ⟨"市排水主管部门", "会同有关部门，根据国民经济和社会发展规划、城市国土空间规划组织编制市排水与污水处理规划，报市人民政府批准后实施", .require⟩
theorem cases_dab99ad0a425_6 : Cases norm_dab99ad0a425_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　污水处理运营单位应当对其负责运营的污水处理设备、设施、仪表等，按照相关技术规程及时做好维护，保证正常安全运行;定期向排水、生态环境主管部门报告水质、水量、污泥、大气检测、设施运行状况及运行成本等资料，保证处理后的出水、污泥和废气排放达到相关强制性标准，及时归档各类检测数据。 -/
def norm_dab99ad0a425_30 : Norm := ⟨"污水处理运营单位", "对其负责运营的污水处理设备、设施、仪表等，按照相关技术规程及时做好维护，保证正常安全运行;定期向排水、生态环境主管部门报告水质、水量、污泥、大气检测、设施运行状况及运行成本等资料，保证处理后的出水、污泥和废气排放达到相关强制性标准，及时归档各类检测数据", .require⟩
theorem cases_dab99ad0a425_30 : Cases norm_dab99ad0a425_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　污水处理运营单位不得擅自降低处理等级或停产、减产。 -/
def norm_dab99ad0a425_32 : Norm := ⟨"污水处理运营单位", "擅自降低处理等级或停产、减产", .forbid⟩
theorem cases_dab99ad0a425_32 : Cases norm_dab99ad0a425_32 .opposed .aligned := prohibition _ _

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
-/
/- 原文节选　第二十五条　大数据主管部门应当按照国家和省有关规定，推动政务数据依法有序向社会开放，优先推动信用、交通、医疗、就业、社保、教育、气象、企业登记监管等领域的政务数据向社会开放。 -/
def norm_8ba5de0378f8_25 : Norm := ⟨"大数据主管部门", "按照国家和省有关规定，推动政务数据依法有序向社会开放，优先推动信用、交通、医疗、就业、社保、教育、气象、企业登记监管等领域的政务数据向社会开放", .require⟩
theorem cases_8ba5de0378f8_25 : Cases norm_8ba5de0378f8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市大数据主管部门应当加强政务数据资源共享和开放平台的安全管理和防御设施，建立健全平台运行维护制度和应急处置预案。 -/
def norm_8ba5de0378f8_27 : Norm := ⟨"市大数据主管部门", "加强政务数据资源共享和开放平台的安全管理和防御设施，建立健全平台运行维护制度和应急处置预案", .require⟩
theorem cases_8ba5de0378f8_27 : Cases norm_8ba5de0378f8_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　政务部门应当建立本部门政务数据资源安全管理制度，明确安全管理负责人，制定政务数据资源安全应急预案，并定期备份本部门的政务数据资源，采取安全测评、风险评估、应急演练等安全保护技术措施，防止政务数据资源丢失、毁损、泄露和篡改。 -/
def norm_8ba5de0378f8_28 : Norm := ⟨"政务部门", "建立本部门政务数据资源安全管理制度，明确安全管理负责人，制定政务数据资源安全应急预案，并定期备份本部门的政务数据资源，采取安全测评、风险评估、应急演练等安全保护技术措施，防止政务数据资源丢失、毁损、泄露和篡改", .require⟩
theorem cases_8ba5de0378f8_28 : Cases norm_8ba5de0378f8_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　政务部门应当建立政务数据资源共享、开放安全预警机制，对涉密数据和敏感数据泄漏等异常情况进行监测和预警。 -/
def norm_8ba5de0378f8_29 : Norm := ⟨"政务部门", "建立政务数据资源共享、开放安全预警机制，对涉密数据和敏感数据泄漏等异常情况进行监测和预警", .require⟩
theorem cases_8ba5de0378f8_29 : Cases norm_8ba5de0378f8_29 .aligned .opposed := obligation _ _

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
-/
/- 原文节选　第十一条　公民应当自觉遵守互联网管理规定，树立网络文明新风，自觉维护网络安全和秩序。 -/
def norm_87b01219eacf_11 : Norm := ⟨"公民", "自觉遵守互联网管理规定，树立网络文明新风，自觉维护网络安全和秩序", .require⟩
theorem cases_87b01219eacf_11 : Cases norm_87b01219eacf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公民应当自觉遵守旅游文明行为公约，营造文明和谐的旅游环境，提倡绿色出行，尊重当地风俗习惯和宗教信仰，爱护公共设施和文物古迹，保护风景名胜等旅游资源，服从景区、景点的引导和管理，不从事危及人身财产安全的活动。 -/
def norm_87b01219eacf_12 : Norm := ⟨"公民", "自觉遵守旅游文明行为公约，营造文明和谐的旅游环境，提倡绿色出行，尊重当地风俗习惯和宗教信仰，爱护公共设施和文物古迹，保护风景名胜等旅游资源，服从景区、景点的引导和管理，不从事危及人身财产安全的活动", .require⟩
theorem cases_87b01219eacf_12 : Cases norm_87b01219eacf_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立文明行为信用激励机制，建立文明行为信用积分制度，提倡诚实守信，将公民的文明行为信用积分纳入统一的社会信用体系，对公民文明行为给予激励。 -/
def norm_87b01219eacf_25 : Norm := ⟨"市人民政府", "建立文明行为信用激励机制，建立文明行为信用积分制度，提倡诚实守信，将公民的文明行为信用积分纳入统一的社会信用体系，对公民文明行为给予激励", .require⟩
theorem cases_87b01219eacf_25 : Cases norm_87b01219eacf_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　村（居）民委员会应当组织村（居）民制定村规民约、居民公约，弘扬文明新风，倡导言行知礼、诚实守信、崇德向善、孝善齐家、邻里守望、节约环保的社会风气。 -/
def norm_87b01219eacf_28 : Norm := ⟨"村（居）民委员会", "组织村（居）民制定村规民约、居民公约，弘扬文明新风，倡导言行知礼、诚实守信、崇德向善、孝善齐家、邻里守望、节约环保的社会风气", .require⟩
theorem cases_87b01219eacf_28 : Cases norm_87b01219eacf_28 .aligned .opposed := obligation _ _

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
-/
/- 原文节选　第九条　学校应当聘任和注重培养、安排具备相应法律知识的人员担任法制教育的专兼职副校长或者法律课教师，制定法制教育教学计划，根据不同年龄未成年人的生理、心理特点，结合现实中易发的未成年人法律问题，有针对性地进行法制教育。 -/
def norm_010531181eae_9 : Norm := ⟨"学校", "聘任和注重培养、安排具备相应法律知识的人员担任法制教育的专兼职副校长或者法律课教师，制定法制教育教学计划，根据不同年龄未成年人的生理、心理特点，结合现实中易发的未成年人法律问题，有针对性地进行法制教育", .require⟩
theorem cases_010531181eae_9 : Cases norm_010531181eae_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安部门应当加强校园周边的治安和交通安全管理，设立明显的交通标识。 -/
def norm_010531181eae_21 : Norm := ⟨"公安部门", "加强校园周边的治安和交通安全管理，设立明显的交通标识", .require⟩
theorem cases_010531181eae_21 : Cases norm_010531181eae_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当支持和鼓励有利于未成年人健康成长文化产品的创作活动。 -/
def norm_010531181eae_23 : Norm := ⟨"各级人民政府", "支持和鼓励有利于未成年人健康成长文化产品的创作活动", .require⟩
theorem cases_010531181eae_23 : Cases norm_010531181eae_23 .aligned .opposed := obligation _ _

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
-/
/- 原文节选　第三十三条　县级以上人民政府林业主管部门应当对木材经营、加工单位和个人实施监督检查。 -/
def norm_6de4a3562e15_33 : Norm := ⟨"县级以上人民政府林业主管部门", "对木材经营、加工单位和个人实施监督检查", .require⟩
theorem cases_6de4a3562e15_33 : Cases norm_6de4a3562e15_33 .aligned .opposed := obligation _ _

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
-/
/- 原文节选　第八条　同一个物业管理区域内的业主应当依法成立一个业主大会，选举产生一个业主委员会。 -/
def norm_59f22f234ef8_8 : Norm := ⟨"同一个物业管理区域内的业主", "依法成立一个业主大会，选举产生一个业主委员会", .require⟩
theorem cases_59f22f234ef8_8 : Cases norm_59f22f234ef8_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建设单位应当按照国家和省有关规定选聘前期物业服务人，并签订前期物业服务合同，接受县（区）物业管理主管部门、街道办事处或者乡镇人民政府的监督。 -/
def norm_59f22f234ef8_23 : Norm := ⟨"建设单位", "按照国家和省有关规定选聘前期物业服务人，并签订前期物业服务合同，接受县（区）物业管理主管部门、街道办事处或者乡镇人民政府的监督", .require⟩
theorem cases_59f22f234ef8_23 : Cases norm_59f22f234ef8_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　建设单位应当按照国家和省有关规定配置物业服务用房。 -/
def norm_59f22f234ef8_32 : Norm := ⟨"建设单位", "按照国家和省有关规定配置物业服务用房", .require⟩
theorem cases_59f22f234ef8_32 : Cases norm_59f22f234ef8_32 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市和县（区）人民政府应当制定旧住宅区综合维修改造规划并安排资金逐年对供电、供水、供气、供热、排水等公用配套设施进行修缮和改造。 -/
def norm_59f22f234ef8_55 : Norm := ⟨"市和县（区）人民政府", "制定旧住宅区综合维修改造规划并安排资金逐年对供电、供水、供气、供热、排水等公用配套设施进行修缮和改造", .require⟩
theorem cases_59f22f234ef8_55 : Cases norm_59f22f234ef8_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　物业管理主管部门应当根据物业服务企业基本状况、服务合同履行、投诉处理和日常检查等情况，建立物业服务企业信用信息档案库并向社会公开。 -/
def norm_59f22f234ef8_57 : Norm := ⟨"物业管理主管部门", "根据物业服务企业基本状况、服务合同履行、投诉处理和日常检查等情况，建立物业服务企业信用信息档案库并向社会公开", .require⟩
theorem cases_59f22f234ef8_57 : Cases norm_59f22f234ef8_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　建设单位应当按照国家规定的物业保修范围和保修期限，承担保修责任。 -/
def norm_59f22f234ef8_63 : Norm := ⟨"建设单位", "按照国家规定的物业保修范围和保修期限，承担保修责任", .require⟩
theorem cases_59f22f234ef8_63 : Cases norm_59f22f234ef8_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　业主及出售公有住房的售房单位应当依法交存住宅专项维修资金。 -/
def norm_59f22f234ef8_64 : Norm := ⟨"业主及出售公有住房的售房单位", "依法交存住宅专项维修资金", .require⟩
theorem cases_59f22f234ef8_64 : Cases norm_59f22f234ef8_64 .aligned .opposed := obligation _ _

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
-/
/- 原文节选　第八条　各县（区）人民政府应当结合经济社会发展实际情况和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处置分类管理模式。 -/
def norm_5bd3e7a2b4f3_8 : Norm := ⟨"各县（区）人民政府", "结合经济社会发展实际情况和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处置分类管理模式", .require⟩
theorem cases_5bd3e7a2b4f3_8 : Cases norm_5bd3e7a2b4f3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当在保障生产生活安全和有利于节约资源、保护环境的前提下，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，减少生活垃圾的产生。 -/
def norm_5bd3e7a2b4f3_11 : Norm := ⟨"各级人民政府", "在保障生产生活安全和有利于节约资源、保护环境的前提下，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，减少生活垃圾的产生", .require⟩
theorem cases_5bd3e7a2b4f3_11 : Cases norm_5bd3e7a2b4f3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（区）人民政府应当制定农村生活垃圾分类及资源化利用专项规划。 -/
def norm_5bd3e7a2b4f3_15 : Norm := ⟨"县（区）人民政府", "制定农村生活垃圾分类及资源化利用专项规划", .require⟩
theorem cases_5bd3e7a2b4f3_15 : Cases norm_5bd3e7a2b4f3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市住房和城乡建设部门应当制定本市生活垃圾分类规范，明确生活垃圾分类标准、标识、投放规则等内容，并向社会公布。 -/
def norm_5bd3e7a2b4f3_19 : Norm := ⟨"市住房和城乡建设部门", "制定本市生活垃圾分类规范，明确生活垃圾分类标准、标识、投放规则等内容，并向社会公布", .require⟩
theorem cases_5bd3e7a2b4f3_19 : Cases norm_5bd3e7a2b4f3_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市住房和城乡建设部门应当会同有关部门，按照便民、环保、经济、高效的原则，组织制定建设工程配套生活垃圾分类设施建设规范，并向社会公布。 -/
def norm_5bd3e7a2b4f3_33 : Norm := ⟨"市住房和城乡建设部门", "会同有关部门，按照便民、环保、经济、高效的原则，组织制定建设工程配套生活垃圾分类设施建设规范，并向社会公布", .require⟩
theorem cases_5bd3e7a2b4f3_33 : Cases norm_5bd3e7a2b4f3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市商务部门应当会同市有关部门编制再生资源回收体系建设规划，编制并发布可回收物回收指导目录，制定推动低值可回收物资源化利用鼓励政策，合理布局再生资源回收网点，对可回收物资源化利用活动进行指导、监督。 -/
def norm_5bd3e7a2b4f3_34 : Norm := ⟨"市商务部门", "会同市有关部门编制再生资源回收体系建设规划，编制并发布可回收物回收指导目录，制定推动低值可回收物资源化利用鼓励政策，合理布局再生资源回收网点，对可回收物资源化利用活动进行指导、监督", .require⟩
theorem cases_5bd3e7a2b4f3_34 : Cases norm_5bd3e7a2b4f3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　生态环境部门应当按照有关规定督促企业依法对产生的废水、废气、废渣、噪声等排放情况进行监测，并按规定向社会公布监测信息。 -/
def norm_5bd3e7a2b4f3_38 : Norm := ⟨"生态环境部门", "按照有关规定督促企业依法对产生的废水、废气、废渣、噪声等排放情况进行监测，并按规定向社会公布监测信息", .require⟩
theorem cases_5bd3e7a2b4f3_38 : Cases norm_5bd3e7a2b4f3_38 .aligned .opposed := obligation _ _

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
-/
/- 原文节选　第十一条　市人民政府文物行政主管部门应当对列入红色资源名录的红色文化遗址统一设置保护标识。 -/
def norm_b828ce1a951d_11 : Norm := ⟨"市人民政府文物行政主管部门", "对列入红色资源名录的红色文化遗址统一设置保护标识", .require⟩
theorem cases_b828ce1a951d_11 : Cases norm_b828ce1a951d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级政府相关部门应当根据红色资源保护利用的需要，加强专业人员培养和队伍建设，提高专业素养和服务能力。 -/
def norm_b828ce1a951d_16 : Norm := ⟨"各级政府相关部门", "根据红色资源保护利用的需要，加强专业人员培养和队伍建设，提高专业素养和服务能力", .require⟩
theorem cases_b828ce1a951d_16 : Cases norm_b828ce1a951d_16 .aligned .opposed := obligation _ _

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
-/
/- 原文节选　第七条　职工应当遵守国家法律，遵守劳动纪律，履行劳动合同，遵守用人单位依法制定的各项规章制度，完成工作任务。 -/
def norm_429bfc4bafa0_7 : Norm := ⟨"职工", "遵守国家法律，遵守劳动纪律，履行劳动合同，遵守用人单位依法制定的各项规章制度，完成工作任务", .require⟩
theorem cases_429bfc4bafa0_7 : Cases norm_429bfc4bafa0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　用人单位应当执行国家规定的工时制度。 -/
def norm_429bfc4bafa0_11 : Norm := ⟨"用人单位", "执行国家规定的工时制度", .require⟩
theorem cases_429bfc4bafa0_11 : Cases norm_429bfc4bafa0_11 .aligned .opposed := obligation _ _

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
-/
/- 原文节选　第五条　市和县（区）人民政府应当鼓励和支持开发利用新能源和可再生能源及节能新技术、新工艺、新设备、新材料，提倡使用清洁能源。 -/
def norm_8cf206011961_5 : Norm := ⟨"市和县（区）人民政府", "鼓励和支持开发利用新能源和可再生能源及节能新技术、新工艺、新设备、新材料，提倡使用清洁能源", .require⟩
theorem cases_8cf206011961_5 : Cases norm_8cf206011961_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和县（区）人民政府应当对在节能工做中作出突出贡献的单位和个人给予表彰或者奖励。 -/
def norm_8cf206011961_8 : Norm := ⟨"市和县（区）人民政府", "对在节能工做中作出突出贡献的单位和个人给予表彰或者奖励", .require⟩
theorem cases_8cf206011961_8 : Cases norm_8cf206011961_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和县（区）人民政府应当加强对节能工作的领导，根据节能规划和目标，部署、协调、监督、检查、推动节能工作。 -/
def norm_8cf206011961_9 : Norm := ⟨"市和县（区）人民政府", "加强对节能工作的领导，根据节能规划和目标，部署、协调、监督、检查、推动节能工作", .require⟩
theorem cases_8cf206011961_9 : Cases norm_8cf206011961_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市和县（区）人民政府应当根据实际情况安排节能资金，用于支持能源合理利用、开发节能产品、节能项目建设和改造、节能科学研究、节能技术推广和培训以及开展节能宣传、表彰奖励、节能监察等工作。 -/
def norm_8cf206011961_10 : Norm := ⟨"市和县（区）人民政府", "根据实际情况安排节能资金，用于支持能源合理利用、开发节能产品、节能项目建设和改造、节能科学研究、节能技术推广和培训以及开展节能宣传、表彰奖励、节能监察等工作", .require⟩
theorem cases_8cf206011961_10 : Cases norm_8cf206011961_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和县（区）统计部门应当会同同级有关部门做好能源消费和利用状况的统计工作，并定期发布本行政区域内能源利用状况公报，公布主要耗能产品的单位产品能耗等状况。 -/
def norm_8cf206011961_11 : Norm := ⟨"市和县（区）统计部门", "会同同级有关部门做好能源消费和利用状况的统计工作，并定期发布本行政区域内能源利用状况公报，公布主要耗能产品的单位产品能耗等状况", .require⟩
theorem cases_8cf206011961_11 : Cases norm_8cf206011961_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市节能主管部门应当会同有关部门，公布由国家和省政府制定的产值能耗限额、单位产品能耗限额和主要耗能设备能耗限额，并对实行单位产品能耗限额和主要耗能设备能耗限额的企业定期检查考核。 -/
def norm_8cf206011961_17 : Norm := ⟨"市节能主管部门", "会同有关部门，公布由国家和省政府制定的产值能耗限额、单位产品能耗限额和主要耗能设备能耗限额，并对实行单位产品能耗限额和主要耗能设备能耗限额的企业定期检查考核", .require⟩
theorem cases_8cf206011961_17 : Cases norm_8cf206011961_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　节能监察机构应当按照节能检测标准对用能单位的能源利用状况进行监督检查。 -/
def norm_8cf206011961_18 : Norm := ⟨"节能监察机构", "按照节能检测标准对用能单位的能源利用状况进行监督检查", .require⟩
theorem cases_8cf206011961_18 : Cases norm_8cf206011961_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　重点用能单位应当根据国家有关规定，结合本单位实际，建立健全能源计量、统计台账、能源利用状况分析等节能工作日常管理制度，制定本单位节能计划和实施措施，运用科学的管理方法和先进的技术手段开展系统节能工作。 -/
def norm_8cf206011961_24 : Norm := ⟨"重点用能单位", "根据国家有关规定，结合本单位实际，建立健全能源计量、统计台账、能源利用状况分析等节能工作日常管理制度，制定本单位节能计划和实施措施，运用科学的管理方法和先进的技术手段开展系统节能工作", .require⟩
theorem cases_8cf206011961_24 : Cases norm_8cf206011961_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　重点用能单位应当安排一定的资金，用于节能技术改造、节能科研开发、节能技术培训和奖励。 -/
def norm_8cf206011961_26 : Norm := ⟨"重点用能单位", "安排一定的资金，用于节能技术改造、节能科研开发、节能技术培训和奖励", .require⟩
theorem cases_8cf206011961_26 : Cases norm_8cf206011961_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　用能单位应当建立健全能源管理责任制和节能奖罚制度，并严格考核。 -/
def norm_8cf206011961_28 : Norm := ⟨"用能单位", "建立健全能源管理责任制和节能奖罚制度，并严格考核", .require⟩
theorem cases_8cf206011961_28 : Cases norm_8cf206011961_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　用能单位应当按照国家有关规定和节能技术政策，采用节能新技术、新工艺、新产品、新材料，限制或者淘汰能耗高的老旧技术、工艺、设备和材料。 -/
def norm_8cf206011961_32 : Norm := ⟨"用能单位", "按照国家有关规定和节能技术政策，采用节能新技术、新工艺、新产品、新材料，限制或者淘汰能耗高的老旧技术、工艺、设备和材料", .require⟩
theorem cases_8cf206011961_32 : Cases norm_8cf206011961_32 .aligned .opposed := obligation _ _

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
-/
/- 原文节选　第十条　非税收入管理机构应当根据上级财政部门公布的非税收入项目目录编制本行政区域执行的非税收入项目目录，并向社会公布。 -/
def norm_4b58b5f2d0f0_10 : Norm := ⟨"非税收入管理机构", "根据上级财政部门公布的非税收入项目目录编制本行政区域执行的非税收入项目目录，并向社会公布", .require⟩
theorem cases_4b58b5f2d0f0_10 : Cases norm_4b58b5f2d0f0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　执收单位应当在财政部门规定的时间内向本级非税收入管理机构报送本单位非税收入年度收缴计划，经本级财政部门审定后，列入部门预算。 -/
def norm_4b58b5f2d0f0_11 : Norm := ⟨"执收单位", "在财政部门规定的时间内向本级非税收入管理机构报送本单位非税收入年度收缴计划，经本级财政部门审定后，列入部门预算", .require⟩
theorem cases_4b58b5f2d0f0_11 : Cases norm_4b58b5f2d0f0_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　非税收入管理机构应当依法建立非税收入票据的保管、发放、使用、核销、销毁、检查等制度并做好相应管理工作。 -/
def norm_4b58b5f2d0f0_20 : Norm := ⟨"非税收入管理机构", "依法建立非税收入票据的保管、发放、使用、核销、销毁、检查等制度并做好相应管理工作", .require⟩
theorem cases_4b58b5f2d0f0_20 : Cases norm_4b58b5f2d0f0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　执收单位应当凭非税收入委托收缴证件到本级非税收入管理机构领购非税收入票据。 -/
def norm_4b58b5f2d0f0_21 : Norm := ⟨"执收单位", "凭非税收入委托收缴证件到本级非税收入管理机构领购非税收入票据", .require⟩
theorem cases_4b58b5f2d0f0_21 : Cases norm_4b58b5f2d0f0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　非税收入管理机构应当建立健全非税收入监督管理制度，依法开展非税收入日常监督、专项检查和年度稽查，在职权范围内对非税收入违法违规行为作出处理、处罚决定。 -/
def norm_4b58b5f2d0f0_25 : Norm := ⟨"非税收入管理机构", "建立健全非税收入监督管理制度，依法开展非税收入日常监督、专项检查和年度稽查，在职权范围内对非税收入违法违规行为作出处理、处罚决定", .require⟩
theorem cases_4b58b5f2d0f0_25 : Cases norm_4b58b5f2d0f0_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
