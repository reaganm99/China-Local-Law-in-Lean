import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
-/
/- 原文节选　第十七条　供水单位应当与用水户签订供用水合同，明确双方的权利、义务及违约责任。 -/
def norm_0f646405c291_17 : Norm := ⟨"供水单位", "与用水户签订供用水合同，明确双方的权利、义务及违约责任", .require⟩
theorem cases_0f646405c291_17 : Cases norm_0f646405c291_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供水单位不得擅自停止供水。 -/
def norm_0f646405c291_19 : Norm := ⟨"供水单位", "擅自停止供水", .forbid⟩
theorem cases_0f646405c291_19 : Cases norm_0f646405c291_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　供水单位不得擅自退出经营。 -/
def norm_0f646405c291_20 : Norm := ⟨"供水单位", "擅自退出经营", .forbid⟩
theorem cases_0f646405c291_20 : Cases norm_0f646405c291_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自拆卸、启封、围压、堆占用于结算的水表。 -/
def norm_0f646405c291_25 : Norm := ⟨"任何单位和个人", "擅自拆卸、启封、围压、堆占用于结算的水表", .forbid⟩
theorem cases_0f646405c291_25 : Cases norm_0f646405c291_25 .opposed .aligned := prohibition _ _

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
-/
/- 原文节选　第九条　市场监督管理部门应当对流动餐车经营者、厨师、食品安全协管员等人员进行食品安全培训。 -/
def norm_0cfe4cb3aca7_9 : Norm := ⟨"市场监督管理部门", "对流动餐车经营者、厨师、食品安全协管员等人员进行食品安全培训", .require⟩
theorem cases_0cfe4cb3aca7_9 : Cases norm_0cfe4cb3aca7_9 .aligned .opposed := obligation _ _

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
-/
/- 原文节选　第十二条　市人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的组织协调。 -/
def norm_eda75d09a9c1_12 : Norm := ⟨"市人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的组织协调", .require⟩
theorem cases_eda75d09a9c1_12 : Cases norm_eda75d09a9c1_12 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民代表大会常务委员会应当根据国家和省立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求、本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的委员会的建议，组织开展市地方性法规的清理工作。 -/
def norm_eda75d09a9c1_54 : Norm := ⟨"市人民代表大会常务委员会", "根据国家和省立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求、本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的委员会的建议，组织开展市地方性法规的清理工作", .require⟩
theorem cases_eda75d09a9c1_54 : Cases norm_eda75d09a9c1_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民代表大会常务委员会应当建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_eda75d09a9c1_60 : Norm := ⟨"市人民代表大会常务委员会", "建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_eda75d09a9c1_60 : Cases norm_eda75d09a9c1_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民代表大会常务委员会工作委员会和办事机构应当在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切。 -/
def norm_eda75d09a9c1_63 : Norm := ⟨"市人民代表大会常务委员会工作委员会和办事机构", "在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_eda75d09a9c1_63 : Cases norm_eda75d09a9c1_63 .aligned .opposed := obligation _ _

/- 原文节选　第七十八条　制定机关应当根据维护法制统一的原则和改革发展的需要对地方性法规、政府规章进行清理。 -/
def norm_eda75d09a9c1_78 : Norm := ⟨"制定机关", "根据维护法制统一的原则和改革发展的需要对地方性法规、政府规章进行清理", .require⟩
theorem cases_eda75d09a9c1_78 : Cases norm_eda75d09a9c1_78 .aligned .opposed := obligation _ _

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
-/
/- 原文节选　第七条　市容市貌主管部门应当加强市容市貌法律法规和科学知识的宣传教育，增强单位和公民维护市容市貌的意识。 -/
def norm_acb4bdf41d93_7 : Norm := ⟨"市容市貌主管部门", "加强市容市貌法律法规和科学知识的宣传教育，增强单位和公民维护市容市貌的意识", .require⟩
theorem cases_acb4bdf41d93_7 : Cases norm_acb4bdf41d93_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　执法人员应当经过法律知识和业务知识培训，取得行政执法资格。 -/
def norm_acb4bdf41d93_9 : Norm := ⟨"执法人员", "经过法律知识和业务知识培训，取得行政执法资格", .require⟩
theorem cases_acb4bdf41d93_9 : Cases norm_acb4bdf41d93_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　临街的车辆清洗维修行业经营者不得向排水、防洪设施内倾倒垃圾杂物和排放不符合标准的污水及其他有害物质。 -/
def norm_acb4bdf41d93_28 : Norm := ⟨"临街的车辆清洗维修行业经营者", "向排水、防洪设施内倾倒垃圾杂物和排放不符合标准的污水及其他有害物质", .forbid⟩
theorem cases_acb4bdf41d93_28 : Cases norm_acb4bdf41d93_28 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　任何单位和个人不得擅自改变城市绿地的性质、用途。 -/
def norm_acb4bdf41d93_42 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地的性质、用途", .forbid⟩
theorem cases_acb4bdf41d93_42 : Cases norm_acb4bdf41d93_42 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　任何单位和个人不得擅自占用绿化用地。 -/
def norm_acb4bdf41d93_43 : Norm := ⟨"任何单位和个人", "擅自占用绿化用地", .forbid⟩
theorem cases_acb4bdf41d93_43 : Cases norm_acb4bdf41d93_43 .opposed .aligned := prohibition _ _

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
-/
/- 原文节选　第九条　公民应当增强大气环境保护意识，采取绿色、节约、低碳的生活和消费方式，自觉履行大气环境保护义务。 -/
def norm_9baf11b4df71_9 : Norm := ⟨"公民", "增强大气环境保护意识，采取绿色、节约、低碳的生活和消费方式，自觉履行大气环境保护义务", .require⟩
theorem cases_9baf11b4df71_9 : Cases norm_9baf11b4df71_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人应当依法处置固体废物。 -/
def norm_9baf11b4df71_22 : Norm := ⟨"任何单位和个人", "依法处置固体废物", .require⟩
theorem cases_9baf11b4df71_22 : Cases norm_9baf11b4df71_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　企业应当加快技术创新，推动产业转型升级，减少大气污染物的产生和排放，实现绿色、循环、低碳发展。 -/
def norm_9baf11b4df71_28 : Norm := ⟨"企业", "加快技术创新，推动产业转型升级，减少大气污染物的产生和排放，实现绿色、循环、低碳发展", .require⟩
theorem cases_9baf11b4df71_28 : Cases norm_9baf11b4df71_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　煤炭等矿山企业应当选择安全、绿色、智能、高效开采技术和工艺，实行清洁生产。 -/
def norm_9baf11b4df71_33 : Norm := ⟨"煤炭等矿山企业", "选择安全、绿色、智能、高效开采技术和工艺，实行清洁生产", .require⟩
theorem cases_9baf11b4df71_33 : Cases norm_9baf11b4df71_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　焦化企业应当加强清洁生产技术、工艺和设备改造，控制焦化生产尾气无组织排放，符合国家规定的污染物排放标准和本省规定的污染物排放总量控制指标要求。 -/
def norm_9baf11b4df71_34 : Norm := ⟨"焦化企业", "加强清洁生产技术、工艺和设备改造，控制焦化生产尾气无组织排放，符合国家规定的污染物排放标准和本省规定的污染物排放总量控制指标要求", .require⟩
theorem cases_9baf11b4df71_34 : Cases norm_9baf11b4df71_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　建设单位应当在施工前向工程主管部门、生态环境主管部门提交工地扬尘污染防治方案，所需费用列入工程预算，并在工程承包合同中明确施工单位防治扬尘污染的责任。 -/
def norm_9baf11b4df71_43 : Norm := ⟨"建设单位", "在施工前向工程主管部门、生态环境主管部门提交工地扬尘污染防治方案，所需费用列入工程预算，并在工程承包合同中明确施工单位防治扬尘污染的责任", .require⟩
theorem cases_9baf11b4df71_43 : Cases norm_9baf11b4df71_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。 -/
def norm_9baf11b4df71_46 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用", .require⟩
theorem cases_9baf11b4df71_46 : Cases norm_9baf11b4df71_46 .aligned .opposed := obligation _ _

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
-/
/- 原文节选　第四条　延安市人民政府应当支持安塞腰鼓的保护传承发展，制定并组织实施安塞腰鼓中长期发展规划，建立联席会议制度，研究解决安塞腰鼓保护传承发展中的体制机制、人才培养等重大事项、重大问题，在本级非物质文化遗产保护或者陕北文化生态保护专项资金中安排安塞腰鼓保护传承发展资金。 -/
def norm_dc808ef86621_4 : Norm := ⟨"延安市人民政府", "支持安塞腰鼓的保护传承发展，制定并组织实施安塞腰鼓中长期发展规划，建立联席会议制度，研究解决安塞腰鼓保护传承发展中的体制机制、人才培养等重大事项、重大问题，在本级非物质文化遗产保护或者陕北文化生态保护专项资金中安排安塞腰鼓保护传承发展资金", .require⟩
theorem cases_dc808ef86621_4 : Cases norm_dc808ef86621_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　安塞腰鼓保护传承发展的社会组织应当建立健全行业规范，加强行业自律，反映行业诉求，为安塞腰鼓演出团体和从业人员提供创作表演、宣传培训、权益保护等服务。 -/
def norm_dc808ef86621_8 : Norm := ⟨"安塞腰鼓保护传承发展的社会组织", "建立健全行业规范，加强行业自律，反映行业诉求，为安塞腰鼓演出团体和从业人员提供创作表演、宣传培训、权益保护等服务", .require⟩
theorem cases_dc808ef86621_8 : Cases norm_dc808ef86621_8 .aligned .opposed := obligation _ _

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
-/
/- 原文节选　第十条　市人民政府应当落实宝塔山文物管理专门机构和人员，明确工作职责。 -/
def norm_f598022aefb8_10 : Norm := ⟨"市人民政府", "落实宝塔山文物管理专门机构和人员，明确工作职责", .require⟩
theorem cases_f598022aefb8_10 : Cases norm_f598022aefb8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人不得擅自拓片、修饰和迁移宝塔山摩崖石刻。 -/
def norm_f598022aefb8_12 : Norm := ⟨"任何单位和个人", "擅自拓片、修饰和迁移宝塔山摩崖石刻", .forbid⟩
theorem cases_f598022aefb8_12 : Cases norm_f598022aefb8_12 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　市人民政府应当根据宝塔山保护利用规划，结合宝塔山地质环境状况，确定山体保护控制线。 -/
def norm_f598022aefb8_22 : Norm := ⟨"市人民政府", "根据宝塔山保护利用规划，结合宝塔山地质环境状况，确定山体保护控制线", .require⟩
theorem cases_f598022aefb8_22 : Cases norm_f598022aefb8_22 .aligned .opposed := obligation _ _

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
-/
/- 原文节选　第七条　市人民政府及有关部门应当建立和完善革命旧址保护考核评价制度，确立评价指标体系，定期对本市的革命旧址保护状况进行测评，并将测评结果向社会公布。 -/
def norm_424ec1f04578_7 : Norm := ⟨"市人民政府及有关部门", "建立和完善革命旧址保护考核评价制度，确立评价指标体系，定期对本市的革命旧址保护状况进行测评，并将测评结果向社会公布", .require⟩
theorem cases_424ec1f04578_7 : Cases norm_424ec1f04578_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　基层群众性自治组织和其他有关单位应当教育所属人员增强革命旧址保护意识，协助配合当地人民政府及革命旧址管理部门做好革命旧址保护、管理和利用工作。 -/
def norm_424ec1f04578_10 : Norm := ⟨"基层群众性自治组织和其他有关单位", "教育所属人员增强革命旧址保护意识，协助配合当地人民政府及革命旧址管理部门做好革命旧址保护、管理和利用工作", .require⟩
theorem cases_424ec1f04578_10 : Cases norm_424ec1f04578_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何组织和个人不得擅自改变革命旧址保护范围和建设控制地带。 -/
def norm_424ec1f04578_21 : Norm := ⟨"任何组织和个人", "擅自改变革命旧址保护范围和建设控制地带", .forbid⟩
theorem cases_424ec1f04578_21 : Cases norm_424ec1f04578_21 .opposed .aligned := prohibition _ _

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
-/
/- 原文节选　第十四条　市人民政府应当将延河流域水污染物排放总量、断面控制指标分解到有关县（区），统一规划设置水质监测点位，每月监测并及时公开监测数据。 -/
def norm_58458c5574c3_14 : Norm := ⟨"市人民政府", "将延河流域水污染物排放总量、断面控制指标分解到有关县（区），统一规划设置水质监测点位，每月监测并及时公开监测数据", .require⟩
theorem cases_58458c5574c3_14 : Cases norm_58458c5574c3_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当对延河流域超过重点水污染物排放总量控制指标或者未完成水环境质量改善目标的县（区）人民政府主要负责人进行问询。 -/
def norm_58458c5574c3_23 : Norm := ⟨"市人民政府", "对延河流域超过重点水污染物排放总量控制指标或者未完成水环境质量改善目标的县（区）人民政府主要负责人进行问询", .require⟩
theorem cases_58458c5574c3_23 : Cases norm_58458c5574c3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得破坏延河流域水质监测监控、标识标牌、水污染物处理、排污管道等设施设备。 -/
def norm_58458c5574c3_24 : Norm := ⟨"任何单位和个人", "破坏延河流域水质监测监控、标识标牌、水污染物处理、排污管道等设施设备", .forbid⟩
theorem cases_58458c5574c3_24 : Cases norm_58458c5574c3_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　县（区）人民政府应当统一规划农村生活污水集中处理设施和污水管网，将城镇周边村庄纳入城镇污水集中处理体系。 -/
def norm_58458c5574c3_32 : Norm := ⟨"县（区）人民政府", "统一规划农村生活污水集中处理设施和污水管网，将城镇周边村庄纳入城镇污水集中处理体系", .require⟩
theorem cases_58458c5574c3_32 : Cases norm_58458c5574c3_32 .aligned .opposed := obligation _ _

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
-/
/- 原文节选　第七条　公民应当弘扬和践行社会主义核心价值观，维护国家统一、安全、荣誉和利益，遵守社会公德，恪守职业道德，传承家庭美德，提升个人品德，自觉抵制不文明行为。 -/
def norm_ba56def81081_7 : Norm := ⟨"公民", "弘扬和践行社会主义核心价值观，维护国家统一、安全、荣誉和利益，遵守社会公德，恪守职业道德，传承家庭美德，提升个人品德，自觉抵制不文明行为", .require⟩
theorem cases_ba56def81081_7 : Cases norm_ba56def81081_7 .aligned .opposed := obligation _ _

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
-/
/- 原文节选　第十四条　建设单位应当按照有关规定在建设项目竣工验收合格后三个月内将档案资料报送城建档案管理机构，并将海绵城市设施以及竣工资料移交运营维护主体。 -/
def norm_4c81fa3ef5d0_14 : Norm := ⟨"建设单位", "按照有关规定在建设项目竣工验收合格后三个月内将档案资料报送城建档案管理机构，并将海绵城市设施以及竣工资料移交运营维护主体", .require⟩
theorem cases_4c81fa3ef5d0_14 : Cases norm_4c81fa3ef5d0_14 .aligned .opposed := obligation _ _

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
-/
/- 原文节选　第二十三条　苹果生产经营者应当对其生产经营的苹果质量安全负责。 -/
def norm_3cef652fa6bf_23 : Norm := ⟨"苹果生产经营者", "对其生产经营的苹果质量安全负责", .require⟩
theorem cases_3cef652fa6bf_23 : Cases norm_3cef652fa6bf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　区域公用品牌持有单位应当健全完善品牌授权和使用管理办法。 -/
def norm_3cef652fa6bf_27 : Norm := ⟨"区域公用品牌持有单位", "健全完善品牌授权和使用管理办法", .require⟩
theorem cases_3cef652fa6bf_27 : Cases norm_3cef652fa6bf_27 .aligned .opposed := obligation _ _

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
-/
/- 原文节选　第六条　陕北民歌相关行业协会应当建立健全行业规范，加强行业自律，反映行业诉求，为陕北民歌相关从业人员提供创作、传承、传播、权益保护等方面的服务。 -/
def norm_b33a8b7e0bf3_6 : Norm := ⟨"陕北民歌相关行业协会", "建立健全行业规范，加强行业自律，反映行业诉求，为陕北民歌相关从业人员提供创作、传承、传播、权益保护等方面的服务", .require⟩
theorem cases_b33a8b7e0bf3_6 : Cases norm_b33a8b7e0bf3_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　文化和旅游主管部门应当建立濒危陕北民歌抢救性保护制度，制定认定标准，规范抢救流程，对濒临消失的原生态陕北民歌、革命歌曲进行抢救性保护。 -/
def norm_b33a8b7e0bf3_13 : Norm := ⟨"文化和旅游主管部门", "建立濒危陕北民歌抢救性保护制度，制定认定标准，规范抢救流程，对濒临消失的原生态陕北民歌、革命歌曲进行抢救性保护", .require⟩
theorem cases_b33a8b7e0bf3_13 : Cases norm_b33a8b7e0bf3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文化和旅游主管部门应当组织开展陕北民歌创作、导演、表演、评论人才的教育培训，通过汇演、展演、评比等方式，推动人才培养与创作实践相结合，选拔优秀人才，建立陕北民歌艺术人才库。 -/
def norm_b33a8b7e0bf3_19 : Norm := ⟨"文化和旅游主管部门", "组织开展陕北民歌创作、导演、表演、评论人才的教育培训，通过汇演、展演、评比等方式，推动人才培养与创作实践相结合，选拔优秀人才，建立陕北民歌艺术人才库", .require⟩
theorem cases_b33a8b7e0bf3_19 : Cases norm_b33a8b7e0bf3_19 .aligned .opposed := obligation _ _

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
-/
/- 原文节选　第十七条　供热企业应当根据集中供热经营许可证确定的供热方式和供热范围提供热源、发展用户。 -/
def norm_670cafe70ca9_17 : Norm := ⟨"供热企业", "根据集中供热经营许可证确定的供热方式和供热范围提供热源、发展用户", .require⟩
theorem cases_670cafe70ca9_17 : Cases norm_670cafe70ca9_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当依法承担供热设施保修期内的维修、调试等保修责任。 -/
def norm_670cafe70ca9_34 : Norm := ⟨"建设单位", "依法承担供热设施保修期内的维修、调试等保修责任", .require⟩
theorem cases_670cafe70ca9_34 : Cases norm_670cafe70ca9_34 .aligned .opposed := obligation _ _

end LocalLaw.Duty
