import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
-/
/- 原文节选　第十六条　万峰湖保护范围内县级人民政府应当统筹规划、建设农村生活污水和生活垃圾收集、处理设施，实现污水达标排放和生活垃圾无害化处理。 -/
def norm_4495c8815c41_16 : Norm := ⟨"万峰湖保护范围内县级人民政府", "统筹规划、建设农村生活污水和生活垃圾收集、处理设施，实现污水达标排放和生活垃圾无害化处理", .require⟩
theorem cases_4495c8815c41_16 : Cases norm_4495c8815c41_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　万峰湖保护范围内县级人民政府应当建立万峰湖漂浮物清理机制，组织有关部门清理处置漂浮物、垃圾等废弃物。 -/
def norm_4495c8815c41_17 : Norm := ⟨"万峰湖保护范围内县级人民政府", "建立万峰湖漂浮物清理机制，组织有关部门清理处置漂浮物、垃圾等废弃物", .require⟩
theorem cases_4495c8815c41_17 : Cases norm_4495c8815c41_17 .aligned .opposed := obligation _ _

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
-/
/- 原文节选　第四条　市人民政府应当加强对乡村清洁工作的组织领导，将乡村清洁工作纳入国民经济和社会发展规划，制定推进乡村清洁的政策措施，建立乡村清洁工作管理、监督、考核体系。 -/
def norm_7eb5eaa6fd6e_4 : Norm := ⟨"市人民政府", "加强对乡村清洁工作的组织领导，将乡村清洁工作纳入国民经济和社会发展规划，制定推进乡村清洁的政策措施，建立乡村清洁工作管理、监督、考核体系", .require⟩
theorem cases_7eb5eaa6fd6e_4 : Cases norm_7eb5eaa6fd6e_4 .aligned .opposed := obligation _ _

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_79d7e9ae22cb_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_79d7e9ae22cb_5 : Cases norm_79d7e9ae22cb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　市人民代表大会及其常务委员会应当在地方性法规的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见。 -/
def norm_79d7e9ae22cb_70 : Norm := ⟨"市人民代表大会及其常务委员会", "在地方性法规的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见", .require⟩
theorem cases_79d7e9ae22cb_70 : Cases norm_79d7e9ae22cb_70 .aligned .opposed := obligation _ _

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
-/
/- 原文节选　第十条　会泽县人民政府应当将名城保护和管理纳入国民经济和社会发展规划。 -/
def norm_0fee583408cd_10 : Norm := ⟨"会泽县人民政府", "将名城保护和管理纳入国民经济和社会发展规划", .require⟩
theorem cases_0fee583408cd_10 : Cases norm_0fee583408cd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　会泽县人民政府应当依法编制、修改名城保护规划、保护详细规划、核心保护区修建性详细规划。 -/
def norm_0fee583408cd_11 : Norm := ⟨"会泽县人民政府", "依法编制、修改名城保护规划、保护详细规划、核心保护区修建性详细规划", .require⟩
theorem cases_0fee583408cd_11 : Cases norm_0fee583408cd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　会泽县人民政府应当加强名城保护规划工作，建立名城保护名录制度。 -/
def norm_0fee583408cd_12 : Norm := ⟨"会泽县人民政府", "加强名城保护规划工作，建立名城保护名录制度", .require⟩
theorem cases_0fee583408cd_12 : Cases norm_0fee583408cd_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　会泽县人民政府应当制定历史建筑、传统风貌建筑保护使用导则。 -/
def norm_0fee583408cd_20 : Norm := ⟨"会泽县人民政府", "制定历史建筑、传统风貌建筑保护使用导则", .require⟩
theorem cases_0fee583408cd_20 : Cases norm_0fee583408cd_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　会泽县人民政府应当按照合理布局、总量控制的原则制定核心保护区内业态管理的具体办法，鼓励传统文化特色产业经营并予以保护和扶持。 -/
def norm_0fee583408cd_24 : Norm := ⟨"会泽县人民政府", "按照合理布局、总量控制的原则制定核心保护区内业态管理的具体办法，鼓励传统文化特色产业经营并予以保护和扶持", .require⟩
theorem cases_0fee583408cd_24 : Cases norm_0fee583408cd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　会泽县人民政府应当逐步恢复历史水体景观。 -/
def norm_0fee583408cd_25 : Norm := ⟨"会泽县人民政府", "逐步恢复历史水体景观", .require⟩
theorem cases_0fee583408cd_25 : Cases norm_0fee583408cd_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　会泽县人民政府应当制定优惠政策，鼓励、支持社会组织、单位和个人参与历史文化街区、会馆、寺庙、传统民居院落等的修缮和利用。 -/
def norm_0fee583408cd_29 : Norm := ⟨"会泽县人民政府", "制定优惠政策，鼓励、支持社会组织、单位和个人参与历史文化街区、会馆、寺庙、传统民居院落等的修缮和利用", .require⟩
theorem cases_0fee583408cd_29 : Cases norm_0fee583408cd_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　会泽县人民政府应当加强对非物质文化遗产的保护，明确保护责任主体，培养非物质文化遗产传承人，并通过提供必要的传承场所和传承补助经费等措施，支持非物质文化遗产代表性传承人开展传承、传播活动。 -/
def norm_0fee583408cd_30 : Norm := ⟨"会泽县人民政府", "加强对非物质文化遗产的保护，明确保护责任主体，培养非物质文化遗产传承人，并通过提供必要的传承场所和传承补助经费等措施，支持非物质文化遗产代表性传承人开展传承、传播活动", .require⟩
theorem cases_0fee583408cd_30 : Cases norm_0fee583408cd_30 .aligned .opposed := obligation _ _

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
-/
/- 原文节选　第二十四条　养老服务机构应当建立入院评估制度，对老年人的身心状况进行评估，并根据评估结果确定照料护理等级。 -/
def norm_05e5cb713eb2_24 : Norm := ⟨"养老服务机构", "建立入院评估制度，对老年人的身心状况进行评估，并根据评估结果确定照料护理等级", .require⟩
theorem cases_05e5cb713eb2_24 : Cases norm_05e5cb713eb2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　养老服务机构应当与入院的老年人或者其代理人签订服务合同，明确各方的权利义务，并按照服务合同约定的内容为老年人提供相应的服务，保证服务质量。 -/
def norm_05e5cb713eb2_25 : Norm := ⟨"养老服务机构", "与入院的老年人或者其代理人签订服务合同，明确各方的权利义务，并按照服务合同约定的内容为老年人提供相应的服务，保证服务质量", .require⟩
theorem cases_05e5cb713eb2_25 : Cases norm_05e5cb713eb2_25 .aligned .opposed := obligation _ _

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
-/
/- 原文节选　第二十三条　城市综合管理部门应当使用统一格式的执法文书，建立规范的行政执法档案，推行执法文书电子化。 -/
def norm_41f9608dc501_23 : Norm := ⟨"城市综合管理部门", "使用统一格式的执法文书，建立规范的行政执法档案，推行执法文书电子化", .require⟩
theorem cases_41f9608dc501_23 : Cases norm_41f9608dc501_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市综合管理部门应当建立违法行为投诉、举报制度，向社会公布统一受理投诉、举报的电话、信箱、电子邮箱等联系方式。 -/
def norm_41f9608dc501_25 : Norm := ⟨"城市综合管理部门", "建立违法行为投诉、举报制度，向社会公布统一受理投诉、举报的电话、信箱、电子邮箱等联系方式", .require⟩
theorem cases_41f9608dc501_25 : Cases norm_41f9608dc501_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当配合城市综合管理部门开展执法活动，对阻碍或者抗拒城市管理综合行政执法的行为依法及时进行处理。 -/
def norm_41f9608dc501_31 : Norm := ⟨"公安机关", "配合城市综合管理部门开展执法活动，对阻碍或者抗拒城市管理综合行政执法的行为依法及时进行处理", .require⟩
theorem cases_41f9608dc501_31 : Cases norm_41f9608dc501_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市综合管理部门应当与有关机关建立案情通报、案件移送等制度，完善行政执法与刑事司法衔接机制。 -/
def norm_41f9608dc501_32 : Norm := ⟨"城市综合管理部门", "与有关机关建立案情通报、案件移送等制度，完善行政执法与刑事司法衔接机制", .require⟩
theorem cases_41f9608dc501_32 : Cases norm_41f9608dc501_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市综合管理部门应当建立健全协管人员招聘、管理、奖惩、退出等制度，规范协管人员队伍建设和管理。 -/
def norm_41f9608dc501_36 : Norm := ⟨"城市综合管理部门", "建立健全协管人员招聘、管理、奖惩、退出等制度，规范协管人员队伍建设和管理", .require⟩
theorem cases_41f9608dc501_36 : Cases norm_41f9608dc501_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市综合管理部门应当建立健全法律顾问制度，提高执法水平。 -/
def norm_41f9608dc501_37 : Norm := ⟨"城市综合管理部门", "建立健全法律顾问制度，提高执法水平", .require⟩
theorem cases_41f9608dc501_37 : Cases norm_41f9608dc501_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市综合管理部门应当将行政执法的职责范围、执法依据、处罚标准、执法程序、监督途径依法公开，接受监督。 -/
def norm_41f9608dc501_39 : Norm := ⟨"城市综合管理部门", "将行政执法的职责范围、执法依据、处罚标准、执法程序、监督途径依法公开，接受监督", .require⟩
theorem cases_41f9608dc501_39 : Cases norm_41f9608dc501_39 .aligned .opposed := obligation _ _

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
-/
/- 原文节选　第二十四条　仲裁机构应当推广网上立案、开庭等线上仲裁方式，提高仲裁效率。 -/
def norm_4a84919ae7a7_24 : Norm := ⟨"仲裁机构", "推广网上立案、开庭等线上仲裁方式，提高仲裁效率", .require⟩
theorem cases_4a84919ae7a7_24 : Cases norm_4a84919ae7a7_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　统筹协调多元化解纠纷工作的机构应当将多元化解纠纷工作纳入平安建设考核内容，对作出显著成绩的单位和个人按照国家有关规定给予奖励。 -/
def norm_4a84919ae7a7_48 : Norm := ⟨"统筹协调多元化解纠纷工作的机构", "将多元化解纠纷工作纳入平安建设考核内容，对作出显著成绩的单位和个人按照国家有关规定给予奖励", .require⟩
theorem cases_4a84919ae7a7_48 : Cases norm_4a84919ae7a7_48 .aligned .opposed := obligation _ _

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
-/
/- 原文节选　第六条　施工现场监督管理有关部门应当规范、公开、公正、文明执法，建立举报投诉制度，接受社会监督。 -/
def norm_cb872867fa85_6 : Norm := ⟨"施工现场监督管理有关部门", "规范、公开、公正、文明执法，建立举报投诉制度，接受社会监督", .require⟩
theorem cases_cb872867fa85_6 : Cases norm_cb872867fa85_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当向施工单位、监理单位提供经审查合格的施工图设计文件，督促施工单位、监理单位按照标准，规范做好施工现场管理。 -/
def norm_cb872867fa85_11 : Norm := ⟨"建设单位", "向施工单位、监理单位提供经审查合格的施工图设计文件，督促施工单位、监理单位按照标准，规范做好施工现场管理", .require⟩
theorem cases_cb872867fa85_11 : Cases norm_cb872867fa85_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　施工单位应当对施工现场人员进行信息采集、录入和考勤管理，并保证其真实性和完整性。 -/
def norm_cb872867fa85_14 : Norm := ⟨"施工单位", "对施工现场人员进行信息采集、录入和考勤管理，并保证其真实性和完整性", .require⟩
theorem cases_cb872867fa85_14 : Cases norm_cb872867fa85_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　监理单位应当做好工程关键部位和工序的旁站监理，及时组织和实施各环节质量验收。 -/
def norm_cb872867fa85_18 : Norm := ⟨"监理单位", "做好工程关键部位和工序的旁站监理，及时组织和实施各环节质量验收", .require⟩
theorem cases_cb872867fa85_18 : Cases norm_cb872867fa85_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　施工单位应当采取有效措施改善施工现场环境卫生，防治大气、水、噪声、固体废物、光污染，并建立相应的管理和检查制度。 -/
def norm_cb872867fa85_21 : Norm := ⟨"施工单位", "采取有效措施改善施工现场环境卫生，防治大气、水、噪声、固体废物、光污染，并建立相应的管理和检查制度", .require⟩
theorem cases_cb872867fa85_21 : Cases norm_cb872867fa85_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　施工单位应当在危险性较大的分部分项工程施工前编制专项施工方案。 -/
def norm_cb872867fa85_29 : Norm := ⟨"施工单位", "在危险性较大的分部分项工程施工前编制专项施工方案", .require⟩
theorem cases_cb872867fa85_29 : Cases norm_cb872867fa85_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　施工单位应当建立健全应急保障机制，制定安全事故应急预案，落实物资、设备、人员等应急资源，开展应急演练。 -/
def norm_cb872867fa85_32 : Norm := ⟨"施工单位", "建立健全应急保障机制，制定安全事故应急预案，落实物资、设备、人员等应急资源，开展应急演练", .require⟩
theorem cases_cb872867fa85_32 : Cases norm_cb872867fa85_32 .aligned .opposed := obligation _ _

end LocalLaw.Duty
