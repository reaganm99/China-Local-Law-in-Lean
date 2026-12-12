import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
-/
/- 原文节选　第三十六条　常务委员会组成人员应当认真准备审议意见。 -/
def norm_31051b4ec6b7_36 : Norm := ⟨"常务委员会组成人员", "认真准备审议意见", .require⟩
theorem cases_31051b4ec6b7_36 : Cases norm_31051b4ec6b7_36 .aligned .opposed := obligation _ _

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
-/
/- 原文节选　第五条　市人民代表大会代表应当履行代表职责，出席代表大会会议，认真审议各项议案，积极参与选举等活动。 -/
def norm_bbf407120c28_5 : Norm := ⟨"市人民代表大会代表", "履行代表职责，出席代表大会会议，认真审议各项议案，积极参与选举等活动", .require⟩
theorem cases_bbf407120c28_5 : Cases norm_bbf407120c28_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_bbf407120c28_58 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_bbf407120c28_58 : Cases norm_bbf407120c28_58 .aligned .opposed := obligation _ _

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当依照宪法和法律的规定，健全地方立法工作机制，加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_50e926db5f3d_7 : Norm := ⟨"市人民代表大会及其常务委员会", "依照宪法和法律的规定，健全地方立法工作机制，加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_50e926db5f3d_7 : Cases norm_50e926db5f3d_7 .aligned .opposed := obligation _ _

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
-/
/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路从事施工作业、经营、宣传等活动。 -/
def norm_c6fdfacb15a4_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路从事施工作业、经营、宣传等活动", .forbid⟩
theorem cases_c6fdfacb15a4_18 : Cases norm_c6fdfacb15a4_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得损坏城市树木花草和绿化设施。 -/
def norm_c6fdfacb15a4_21 : Norm := ⟨"任何单位和个人", "损坏城市树木花草和绿化设施", .forbid⟩
theorem cases_c6fdfacb15a4_21 : Cases norm_c6fdfacb15a4_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　排放油烟的餐饮服务业经营者应当按照市容环境卫生标准安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保油烟达标排放。 -/
def norm_c6fdfacb15a4_34 : Norm := ⟨"排放油烟的餐饮服务业经营者", "按照市容环境卫生标准安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保油烟达标排放", .require⟩
theorem cases_c6fdfacb15a4_34 : Cases norm_c6fdfacb15a4_34 .aligned .opposed := obligation _ _

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
-/
/- 原文节选　第七条　市人民政府应当将促进民宿发展纳入文化和旅游发展规划，与国民经济和社会发展规划、国土空间规划等规划相衔接。 -/
def norm_1a0c1522651b_7 : Norm := ⟨"市人民政府", "将促进民宿发展纳入文化和旅游发展规划，与国民经济和社会发展规划、国土空间规划等规划相衔接", .require⟩
theorem cases_1a0c1522651b_7 : Cases norm_1a0c1522651b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当规范民宿等级评定工作，建立全市统一的民宿等级评定动态管理和奖励机制，支持精品民宿发展，对获得等级的民宿给予奖励。 -/
def norm_1a0c1522651b_11 : Norm := ⟨"市人民政府", "规范民宿等级评定工作，建立全市统一的民宿等级评定动态管理和奖励机制，支持精品民宿发展，对获得等级的民宿给予奖励", .require⟩
theorem cases_1a0c1522651b_11 : Cases norm_1a0c1522651b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　民宿经营者应当履行安全生产主体责任，制定安全管理制度和应急预案，配备必要的应急设施设备并设置应急疏散图示，定期对用电、用气及特种设备进行检查维护，及时消除安全隐患。 -/
def norm_1a0c1522651b_16 : Norm := ⟨"民宿经营者", "履行安全生产主体责任，制定安全管理制度和应急预案，配备必要的应急设施设备并设置应急疏散图示，定期对用电、用气及特种设备进行检查维护，及时消除安全隐患", .require⟩
theorem cases_1a0c1522651b_16 : Cases norm_1a0c1522651b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　文化和旅游主管部门应当会同公安、市场监督管理、发展和改革等有关部门建立民宿经营者及其从业人员信用评价制度，依照国家有关规定，将存在虚假宣传、存在安全隐患且未在指定期限内整改等违法行为纳入信用记录，定期向社会公布，并依据信用状况实施分级分类监管。 -/
def norm_1a0c1522651b_23 : Norm := ⟨"文化和旅游主管部门", "会同公安、市场监督管理、发展和改革等有关部门建立民宿经营者及其从业人员信用评价制度，依照国家有关规定，将存在虚假宣传、存在安全隐患且未在指定期限内整改等违法行为纳入信用记录，定期向社会公布，并依据信用状况实施分级分类监管", .require⟩
theorem cases_1a0c1522651b_23 : Cases norm_1a0c1522651b_23 .aligned .opposed := obligation _ _

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
-/
/- 原文节选　第七条　人民检察机关应当充分发挥法律监督职能作用，全面实施生态环境和资源保护领域公益诉讼制度。 -/
def norm_f5e18b26812c_7 : Norm := ⟨"人民检察机关", "充分发挥法律监督职能作用，全面实施生态环境和资源保护领域公益诉讼制度", .require⟩
theorem cases_f5e18b26812c_7 : Cases norm_f5e18b26812c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当加强对生态公益林防火工作的领导，落实森林防火行政领导责任制。 -/
def norm_f5e18b26812c_16 : Norm := ⟨"各级人民政府", "加强对生态公益林防火工作的领导，落实森林防火行政领导责任制", .require⟩
theorem cases_f5e18b26812c_16 : Cases norm_f5e18b26812c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当逐级落实生态公益林保护管理责任，采取各种措施加强生态公益林的保护和管理工作。 -/
def norm_f5e18b26812c_18 : Norm := ⟨"各级人民政府", "逐级落实生态公益林保护管理责任，采取各种措施加强生态公益林的保护和管理工作", .require⟩
theorem cases_f5e18b26812c_18 : Cases norm_f5e18b26812c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府林业和草原主管部门应当定期对县（区）林业和草原主管部门生态公益林保护、管理和建设工作进行考核。 -/
def norm_f5e18b26812c_20 : Norm := ⟨"市人民政府林业和草原主管部门", "定期对县（区）林业和草原主管部门生态公益林保护、管理和建设工作进行考核", .require⟩
theorem cases_f5e18b26812c_20 : Cases norm_f5e18b26812c_20 .aligned .opposed := obligation _ _

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
-/
/- 原文节选　第十四条　市人民政府生态环境主管部门应当会同水行政等部门科学设置水质监测断面，加强水质监测，监测信息及时向市人民政府报告。 -/
def norm_bca12989c8dc_14 : Norm := ⟨"市人民政府生态环境主管部门", "会同水行政等部门科学设置水质监测断面，加强水质监测，监测信息及时向市人民政府报告", .require⟩
theorem cases_bca12989c8dc_14 : Cases norm_bca12989c8dc_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty
