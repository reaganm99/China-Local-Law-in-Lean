import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用,注重提高立法质量。 -/
def norm_a4f0c10d137c_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用,注重提高立法质量", .require⟩
theorem cases_a4f0c10d137c_6 : Cases norm_a4f0c10d137c_6 .aligned .opposed := obligation _ _

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
-/
/- 原文节选　第十四条　市人民政府应当建立历史文化名城、名镇、名村保护名录制度。 -/
def norm_4b5aa0d8d87f_14 : Norm := ⟨"市人民政府", "建立历史文化名城、名镇、名村保护名录制度", .require⟩
theorem cases_4b5aa0d8d87f_14 : Cases norm_4b5aa0d8d87f_14 .aligned .opposed := obligation _ _

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
-/
/- 原文节选　第十九条　场内经营者应当依法经营、文明经营，服从农贸市场开办者的管理，爱护农贸市场设备设施，遵守法律、法规规定并履行合同约定的义务。 -/
def norm_c4557adc36ee_19 : Norm := ⟨"场内经营者", "依法经营、文明经营，服从农贸市场开办者的管理，爱护农贸市场设备设施，遵守法律、法规规定并履行合同约定的义务", .require⟩
theorem cases_c4557adc36ee_19 : Cases norm_c4557adc36ee_19 .aligned .opposed := obligation _ _

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
-/
/- 原文节选　第十三条　市人民政府应当根据国家的有关规定，结合本市实际，制定本市的城市容貌标准。 -/
def norm_0b8f22303edb_13 : Norm := ⟨"市人民政府", "根据国家的有关规定，结合本市实际，制定本市的城市容貌标准", .require⟩
theorem cases_0b8f22303edb_13 : Cases norm_0b8f22303edb_13 .aligned .opposed := obligation _ _

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
-/
/- 原文节选　第五条　居（村）民委员会应当协助做好居家养老服务工作。 -/
def norm_422c45febc0c_5 : Norm := ⟨"居（村）民委员会", "协助做好居家养老服务工作", .require⟩
theorem cases_422c45febc0c_5 : Cases norm_422c45febc0c_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　民政部门应当会同自然资源和规划部门按照就近便利、相对集中、医养结合、合理布局、功能配套的原则编制养老服务设施国土空间专项规划，报本级人民政府批准后，落实到控制性详细规划。 -/
def norm_422c45febc0c_7 : Norm := ⟨"民政部门", "会同自然资源和规划部门按照就近便利、相对集中、医养结合、合理布局、功能配套的原则编制养老服务设施国土空间专项规划，报本级人民政府批准后，落实到控制性详细规划", .require⟩
theorem cases_422c45febc0c_7 : Cases norm_422c45febc0c_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立健全全市统一的智慧养老服务平台，定期公布和更新居家养老服务目录、居家养老服务机构名录等信息，免费提供政策咨询、养老服务供需对接、在线预约支付、服务质量评价等，推进居家养老服务及监管的智能化运行。 -/
def norm_422c45febc0c_22 : Norm := ⟨"市人民政府", "建立健全全市统一的智慧养老服务平台，定期公布和更新居家养老服务目录、居家养老服务机构名录等信息，免费提供政策咨询、养老服务供需对接、在线预约支付、服务质量评价等，推进居家养老服务及监管的智能化运行", .require⟩
theorem cases_422c45febc0c_22 : Cases norm_422c45febc0c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　居家养老服务机构应当按照居家养老服务规范开展服务，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉电话等信息，接受社会公众的监督。 -/
def norm_422c45febc0c_27 : Norm := ⟨"居家养老服务机构", "按照居家养老服务规范开展服务，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉电话等信息，接受社会公众的监督", .require⟩
theorem cases_422c45febc0c_27 : Cases norm_422c45febc0c_27 .aligned .opposed := obligation _ _

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
-/
/- 原文节选　第四条　市人民政府应当加强对本市行政区域内房屋安全管理工作的领导，建立健全房屋安全管理工作体系和机制，协调和监督房屋安全管理工作。 -/
def norm_f75dcba1fc6f_4 : Norm := ⟨"市人民政府", "加强对本市行政区域内房屋安全管理工作的领导，建立健全房屋安全管理工作体系和机制，协调和监督房屋安全管理工作", .require⟩
theorem cases_f75dcba1fc6f_4 : Cases norm_f75dcba1fc6f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　行业协会应当制定行业规范并向社会公开，加强行业自律，接受社会监督。 -/
def norm_f75dcba1fc6f_6 : Norm := ⟨"行业协会", "制定行业规范并向社会公开，加强行业自律，接受社会监督", .require⟩
theorem cases_f75dcba1fc6f_6 : Cases norm_f75dcba1fc6f_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　房产主管部门应当加强房屋安全知识的宣传、教育，提高社会公众的房屋安全意识。 -/
def norm_f75dcba1fc6f_8 : Norm := ⟨"房产主管部门", "加强房屋安全知识的宣传、教育，提高社会公众的房屋安全意识", .require⟩
theorem cases_f75dcba1fc6f_8 : Cases norm_f75dcba1fc6f_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　房屋安全鉴定单位应当向鉴定委托人出具《房屋安全鉴定书》，并将该鉴定书同时报房屋所在地的房产主管部门备案。 -/
def norm_f75dcba1fc6f_24 : Norm := ⟨"房屋安全鉴定单位", "向鉴定委托人出具《房屋安全鉴定书》，并将该鉴定书同时报房屋所在地的房产主管部门备案", .require⟩
theorem cases_f75dcba1fc6f_24 : Cases norm_f75dcba1fc6f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　房产主管部门应当定期组织对危旧房屋、人员密集场所的房屋进行巡查，并落实监控措施，督促和指导房屋安全责任人及时治理房屋安全隐患，建立危险房屋台账，对危险房屋的治理和使用情况进行动态管理。 -/
def norm_f75dcba1fc6f_26 : Norm := ⟨"房产主管部门", "定期组织对危旧房屋、人员密集场所的房屋进行巡查，并落实监控措施，督促和指导房屋安全责任人及时治理房屋安全隐患，建立危险房屋台账，对危险房屋的治理和使用情况进行动态管理", .require⟩
theorem cases_f75dcba1fc6f_26 : Cases norm_f75dcba1fc6f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　房产主管部门应当按照房屋的权属、使用与管理情况，落实房屋安全巡查责任。 -/
def norm_f75dcba1fc6f_38 : Norm := ⟨"房产主管部门", "按照房屋的权属、使用与管理情况，落实房屋安全巡查责任", .require⟩
theorem cases_f75dcba1fc6f_38 : Cases norm_f75dcba1fc6f_38 .aligned .opposed := obligation _ _

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
-/
/- 原文节选　第七条　公民应当爱党爱国爱社会主义，自觉践行社会公德、职业道德、家庭美德、个人品德，弘扬雷锋精神，积极参与好人之城、志愿之城等城市文明建设活动。 -/
def norm_d2315485ce1c_7 : Norm := ⟨"公民", "爱党爱国爱社会主义，自觉践行社会公德、职业道德、家庭美德、个人品德，弘扬雷锋精神，积极参与好人之城、志愿之城等城市文明建设活动", .require⟩
theorem cases_d2315485ce1c_7 : Cases norm_d2315485ce1c_7 .aligned .opposed := obligation _ _

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
-/
/- 原文节选　第五条　市人民政府自然资源和规划主管部门应当根据资源环境评价，划定核心保护区和融合发展区，实施分区管控。 -/
def norm_9e0419f1ab68_5 : Norm := ⟨"市人民政府自然资源和规划主管部门", "根据资源环境评价，划定核心保护区和融合发展区，实施分区管控", .require⟩
theorem cases_9e0419f1ab68_5 : Cases norm_9e0419f1ab68_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立健全翠江生态保护补偿机制，协调区域内县（市、区）人民政府之间开展地区间横向生态保护补偿。 -/
def norm_9e0419f1ab68_10 : Norm := ⟨"市人民政府", "建立健全翠江生态保护补偿机制，协调区域内县（市、区）人民政府之间开展地区间横向生态保护补偿", .require⟩
theorem cases_9e0419f1ab68_10 : Cases norm_9e0419f1ab68_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府文化和旅游主管部门应当制定文化和旅游发展规划，合理利用翠江人文自然资源，严格管控翠江流域丹霞地貌、岩壁资源开发利用，推动翠江保护和旅游产业融合发展。 -/
def norm_9e0419f1ab68_11 : Norm := ⟨"市人民政府文化和旅游主管部门", "制定文化和旅游发展规划，合理利用翠江人文自然资源，严格管控翠江流域丹霞地貌、岩壁资源开发利用，推动翠江保护和旅游产业融合发展", .require⟩
theorem cases_9e0419f1ab68_11 : Cases norm_9e0419f1ab68_11 .aligned .opposed := obligation _ _

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
-/
/- 原文节选　第五条　市人民政府应当将苏仙岭―万华岩风景名胜区的保护管理纳入国民经济和社会发展规划，建立综合协调机制，协调处理苏仙岭―万华岩风景名胜区规划、保护、建设和管理中的重大事项，并定期向市人民代表大会常务委员会报告有关工作情况。 -/
def norm_2e11101802d3_5 : Norm := ⟨"市人民政府", "将苏仙岭―万华岩风景名胜区的保护管理纳入国民经济和社会发展规划，建立综合协调机制，协调处理苏仙岭―万华岩风景名胜区规划、保护、建设和管理中的重大事项，并定期向市人民代表大会常务委员会报告有关工作情况", .require⟩
theorem cases_2e11101802d3_5 : Cases norm_2e11101802d3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府文化主管部门应当做好苏仙岭―万华岩风景名胜区内昆曲、苏仙传说、湘南民居木雕等非物质文化遗产以及湘南起义等历史文化的挖掘、整理、宣讲和保护。 -/
def norm_2e11101802d3_17 : Norm := ⟨"市人民政府文化主管部门", "做好苏仙岭―万华岩风景名胜区内昆曲、苏仙传说、湘南民居木雕等非物质文化遗产以及湘南起义等历史文化的挖掘、整理、宣讲和保护", .require⟩
theorem cases_2e11101802d3_17 : Cases norm_2e11101802d3_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
