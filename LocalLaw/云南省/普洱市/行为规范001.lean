import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_d7c735d0cee7_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_d7c735d0cee7_7 : Cases norm_d7c735d0cee7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　法制工作委员会应当在常务委员会每届任期的最后一年做好编制下一届常务委员会立法规划草案的准备工作，在新一届人民代表大会及其常务委员会产生后3个月内提出立法规划草案稿。 -/
def norm_d7c735d0cee7_12 : Norm := ⟨"法制工作委员会", "在常务委员会每届任期的最后一年做好编制下一届常务委员会立法规划草案的准备工作，在新一届人民代表大会及其常务委员会产生后3个月内提出立法规划草案稿", .require⟩
theorem cases_d7c735d0cee7_12 : Cases norm_d7c735d0cee7_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　法制工作委员会应当在法制委员会统一审议地方性法规案的15日前，将地方性法规草案及其说明或者草案修改稿、修改对照表、立法参阅资料等报送省人民代表大会法制委员会、省人民代表大会常务委员会法制工作委员会征求意见。 -/
def norm_d7c735d0cee7_39 : Norm := ⟨"法制工作委员会", "在法制委员会统一审议地方性法规案的15日前，将地方性法规草案及其说明或者草案修改稿、修改对照表、立法参阅资料等报送省人民代表大会法制委员会、省人民代表大会常务委员会法制工作委员会征求意见", .require⟩
theorem cases_d7c735d0cee7_39 : Cases norm_d7c735d0cee7_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　常务委员会应当建立健全地方立法咨询专家顾问制度。 -/
def norm_d7c735d0cee7_54 : Norm := ⟨"常务委员会", "建立健全地方立法咨询专家顾问制度", .require⟩
theorem cases_d7c735d0cee7_54 : Cases norm_d7c735d0cee7_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_d7c735d0cee7_57 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_d7c735d0cee7_57 : Cases norm_d7c735d0cee7_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强专业培训，提升立法能力。 -/
def norm_d7c735d0cee7_59 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强专业培训，提升立法能力", .require⟩
theorem cases_d7c735d0cee7_59 : Cases norm_d7c735d0cee7_59 .aligned .opposed := obligation _ _

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
-/
/- 原文节选　第十二条　任何单位和个人不得擅自利用养老服务机构的场地、建筑物、设施开展与养老服务无关的活动。 -/
def norm_0e62bd00764a_12 : Norm := ⟨"任何单位和个人", "擅自利用养老服务机构的场地、建筑物、设施开展与养老服务无关的活动", .forbid⟩
theorem cases_0e62bd00764a_12 : Cases norm_0e62bd00764a_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　县（区）人民政府应当合理布局老年助餐服务场所，通过政府购买服务、补贴、合作共建、公益众筹等方式，为有需求的老年人提供就餐、送餐服务。 -/
def norm_0e62bd00764a_16 : Norm := ⟨"县（区）人民政府", "合理布局老年助餐服务场所，通过政府购买服务、补贴、合作共建、公益众筹等方式，为有需求的老年人提供就餐、送餐服务", .require⟩
theorem cases_0e62bd00764a_16 : Cases norm_0e62bd00764a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　养老服务机构应当按照建筑、消防、食品安全、医疗卫生、特种设备等法律法规规定开展养老服务。 -/
def norm_0e62bd00764a_19 : Norm := ⟨"养老服务机构", "按照建筑、消防、食品安全、医疗卫生、特种设备等法律法规规定开展养老服务", .require⟩
theorem cases_0e62bd00764a_19 : Cases norm_0e62bd00764a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　养老服务机构应当配备与服务相适应的管理人员和专业技术人员，按照不同护理等级为老年人配备规定数量的养老护理人员。 -/
def norm_0e62bd00764a_21 : Norm := ⟨"养老服务机构", "配备与服务相适应的管理人员和专业技术人员，按照不同护理等级为老年人配备规定数量的养老护理人员", .require⟩
theorem cases_0e62bd00764a_21 : Cases norm_0e62bd00764a_21 .aligned .opposed := obligation _ _

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
-/
/- 原文节选　第十二条　市人民政府应当建立古茶树资源数据库。 -/
def norm_c20b556d0919_12 : Norm := ⟨"市人民政府", "建立古茶树资源数据库", .require⟩
theorem cases_c20b556d0919_12 : Cases norm_c20b556d0919_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县（区）人民政府应当建立古茶树资源动态监控监测体系和古茶树生长状况预警机制，并根据监控监测情况有效保护和改善古茶树资源保护范围内生态环境。 -/
def norm_c20b556d0919_13 : Norm := ⟨"县（区）人民政府", "建立古茶树资源动态监控监测体系和古茶树生长状况预警机制，并根据监控监测情况有效保护和改善古茶树资源保护范围内生态环境", .require⟩
theorem cases_c20b556d0919_13 : Cases norm_c20b556d0919_13 .aligned .opposed := obligation _ _

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
-/
/- 原文节选　第八条　区水行政主管部门应当会同有关部门，依法编制思茅城区河道管理和保护专项规划，征求同级相关部门和市水行政主管部门意见后，报区人民政府批准实施。 -/
def norm_c0f3b68a7826_8 : Norm := ⟨"区水行政主管部门", "会同有关部门，依法编制思茅城区河道管理和保护专项规划，征求同级相关部门和市水行政主管部门意见后，报区人民政府批准实施", .require⟩
theorem cases_c0f3b68a7826_8 : Cases norm_c0f3b68a7826_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　区水行政主管部门应当会同有关部门，根据思茅城区河道管理和保护专项规划划定河道管理和保护范围，经区人民政府批准并向社会公告，由区水行政主管部门规范设置界桩和标识牌。 -/
def norm_c0f3b68a7826_9 : Norm := ⟨"区水行政主管部门", "会同有关部门，根据思茅城区河道管理和保护专项规划划定河道管理和保护范围，经区人民政府批准并向社会公告，由区水行政主管部门规范设置界桩和标识牌", .require⟩
theorem cases_c0f3b68a7826_9 : Cases norm_c0f3b68a7826_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区水行政主管部门应当按照满足防洪要求，兼顾生态、景观综合统一的原则，会同有关部门编制思茅城区河道整治年度计划，报区人民政府批准后组织实施。 -/
def norm_c0f3b68a7826_10 : Norm := ⟨"区水行政主管部门", "按照满足防洪要求，兼顾生态、景观综合统一的原则，会同有关部门编制思茅城区河道整治年度计划，报区人民政府批准后组织实施", .require⟩
theorem cases_c0f3b68a7826_10 : Cases norm_c0f3b68a7826_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　区人民政府应当督促区水行政主管部门建立思茅城区河道常态化日常管护机制，并积极培育和规范河道维修养护市场，逐步实行河道管理和维修养护分离，提高河道管护效能。 -/
def norm_c0f3b68a7826_11 : Norm := ⟨"区人民政府", "督促区水行政主管部门建立思茅城区河道常态化日常管护机制，并积极培育和规范河道维修养护市场，逐步实行河道管理和维修养护分离，提高河道管护效能", .require⟩
theorem cases_c0f3b68a7826_11 : Cases norm_c0f3b68a7826_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区水行政主管部门应当根据生活、生态环境和生产用水的需要，制定和实施生态补水方案，调节思茅城区河道生态所需水量，提高自然净化能力，改善水生态环境。 -/
def norm_c0f3b68a7826_12 : Norm := ⟨"区水行政主管部门", "根据生活、生态环境和生产用水的需要，制定和实施生态补水方案，调节思茅城区河道生态所需水量，提高自然净化能力，改善水生态环境", .require⟩
theorem cases_c0f3b68a7826_12 : Cases norm_c0f3b68a7826_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　区生态环境行政主管部门应当按照有关要求，组织开展思茅城区河道水环境质量监测、评估、预警，并定期向社会公布思茅城区河道水环境质量状况。 -/
def norm_c0f3b68a7826_15 : Norm := ⟨"区生态环境行政主管部门", "按照有关要求，组织开展思茅城区河道水环境质量监测、评估、预警，并定期向社会公布思茅城区河道水环境质量状况", .require⟩
theorem cases_c0f3b68a7826_15 : Cases norm_c0f3b68a7826_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区城市管理综合执法部门应当加强河道执法队伍建设，改善执法装备，与相关部门建立信息共享、联合巡查、协同管护、综合整治的工作机制，及时发现和查处思茅城区河道违法行为。 -/
def norm_c0f3b68a7826_16 : Norm := ⟨"区城市管理综合执法部门", "加强河道执法队伍建设，改善执法装备，与相关部门建立信息共享、联合巡查、协同管护、综合整治的工作机制，及时发现和查处思茅城区河道违法行为", .require⟩
theorem cases_c0f3b68a7826_16 : Cases norm_c0f3b68a7826_16 .aligned .opposed := obligation _ _

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
-/
/- 原文节选　第七条　单位和个人应当积极支持、参与文明行为促进工作。 -/
def norm_0e8aec98c0c4_7 : Norm := ⟨"单位和个人", "积极支持、参与文明行为促进工作", .require⟩
theorem cases_0e8aec98c0c4_7 : Cases norm_0e8aec98c0c4_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，树立国家意识、法治意识、社会责任意识，维护国家统一和民族团结，遵守法律法规，尊重公序良俗，自觉养成文明行为习惯。 -/
def norm_0e8aec98c0c4_8 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，树立国家意识、法治意识、社会责任意识，维护国家统一和民族团结，遵守法律法规，尊重公序良俗，自觉养成文明行为习惯", .require⟩
theorem cases_0e8aec98c0c4_8 : Cases norm_0e8aec98c0c4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当文明就医，尊重医务人员，配合开展诊疗活动，维护正常的医疗秩序，通过合法途径处理医疗纠纷。 -/
def norm_0e8aec98c0c4_15 : Norm := ⟨"公民", "文明就医，尊重医务人员，配合开展诊疗活动，维护正常的医疗秩序，通过合法途径处理医疗纠纷", .require⟩
theorem cases_0e8aec98c0c4_15 : Cases norm_0e8aec98c0c4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当文明使用网络，自觉维护网络安全和秩序，不编造、发布、传播虚假、低俗、封建迷信或者违法信息，不以发帖、跟帖、评论等方式侮辱、诽谤、欺诈他人。 -/
def norm_0e8aec98c0c4_16 : Norm := ⟨"公民", "文明使用网络，自觉维护网络安全和秩序，不编造、发布、传播虚假、低俗、封建迷信或者违法信息，不以发帖、跟帖、评论等方式侮辱、诽谤、欺诈他人", .require⟩
theorem cases_0e8aec98c0c4_16 : Cases norm_0e8aec98c0c4_16 .aligned .opposed := obligation _ _

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
-/
/- 原文节选　第五条　市人民政府应当加强对文化景观保护工作的领导，决定文化景观保护的重大事项，加强保护和管理工作的监督检查。 -/
def norm_a29d372d04ca_5 : Norm := ⟨"市人民政府", "加强对文化景观保护工作的领导，决定文化景观保护的重大事项，加强保护和管理工作的监督检查", .require⟩
theorem cases_a29d372d04ca_5 : Cases norm_a29d372d04ca_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　保护管理机构应当会同文化和旅游、林草等部门组织开展古茶树、古树名木、传统民居建筑、历史文物建筑及其周围植被、水体、地貌等人文景观的调查工作，建立保护名录，建立健全日常监测机制。 -/
def norm_a29d372d04ca_11 : Norm := ⟨"保护管理机构", "会同文化和旅游、林草等部门组织开展古茶树、古树名木、传统民居建筑、历史文物建筑及其周围植被、水体、地貌等人文景观的调查工作，建立保护名录，建立健全日常监测机制", .require⟩
theorem cases_a29d372d04ca_11 : Cases norm_a29d372d04ca_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　保护管理机构应当会同林草、农业农村等部门科学制定畜禽饲养等管理规范。 -/
def norm_a29d372d04ca_12 : Norm := ⟨"保护管理机构", "会同林草、农业农村等部门科学制定畜禽饲养等管理规范", .require⟩
theorem cases_a29d372d04ca_12 : Cases norm_a29d372d04ca_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　保护管理机构应当会同公安等部门研究确定文化景观保护区机动车辆管理规划建设。 -/
def norm_a29d372d04ca_13 : Norm := ⟨"保护管理机构", "会同公安等部门研究确定文化景观保护区机动车辆管理规划建设", .require⟩
theorem cases_a29d372d04ca_13 : Cases norm_a29d372d04ca_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　保护管理机构应当建立健全文化景观保护基层组织和群众参与机制，加强公共议事协调平台建设，推动文化景观保护的社会共治。 -/
def norm_a29d372d04ca_20 : Norm := ⟨"保护管理机构", "建立健全文化景观保护基层组织和群众参与机制，加强公共议事协调平台建设，推动文化景观保护的社会共治", .require⟩
theorem cases_a29d372d04ca_20 : Cases norm_a29d372d04ca_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　保护管理机构应当会同文化和旅游部门征集整理史料文献，挖掘和丰富文化景观的文化价值。 -/
def norm_a29d372d04ca_21 : Norm := ⟨"保护管理机构", "会同文化和旅游部门征集整理史料文献，挖掘和丰富文化景观的文化价值", .require⟩
theorem cases_a29d372d04ca_21 : Cases norm_a29d372d04ca_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　保护管理机构应当会同文化和旅游、自然资源和规划、交通运输、林草等部门制定文化景观保护区内的景区、景点和旅游发展规划，统筹旅游资源开发，促进文化景观保护和旅游融合发展。 -/
def norm_a29d372d04ca_22 : Norm := ⟨"保护管理机构", "会同文化和旅游、自然资源和规划、交通运输、林草等部门制定文化景观保护区内的景区、景点和旅游发展规划，统筹旅游资源开发，促进文化景观保护和旅游融合发展", .require⟩
theorem cases_a29d372d04ca_22 : Cases norm_a29d372d04ca_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　保护管理机构应当建立文化景观保护志愿服务制度，鼓励公益性组织、志愿者为文化景观保护提供服务。 -/
def norm_a29d372d04ca_25 : Norm := ⟨"保护管理机构", "建立文化景观保护志愿服务制度，鼓励公益性组织、志愿者为文化景观保护提供服务", .require⟩
theorem cases_a29d372d04ca_25 : Cases norm_a29d372d04ca_25 .aligned .opposed := obligation _ _

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
-/
/- 原文节选　第十二条　县（区）人民政府水行政主管部门应当将禁采区和禁采期向社会公示，并设立市人民政府水行政主管部门规定样式的标识。 -/
def norm_4f12ed2a15e7_12 : Norm := ⟨"县（区）人民政府水行政主管部门", "将禁采区和禁采期向社会公示，并设立市人民政府水行政主管部门规定样式的标识", .require⟩
theorem cases_4f12ed2a15e7_12 : Cases norm_4f12ed2a15e7_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县（区）人民政府水行政主管部门应当建立规范的河道采砂信息管理制度，并及时向社会公示河道采砂许可情况。 -/
def norm_4f12ed2a15e7_23 : Norm := ⟨"县（区）人民政府水行政主管部门", "建立规范的河道采砂信息管理制度，并及时向社会公示河道采砂许可情况", .require⟩
theorem cases_4f12ed2a15e7_23 : Cases norm_4f12ed2a15e7_23 .aligned .opposed := obligation _ _

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
-/
/- 原文节选　第八条　物业管理行业协会应当加强行业自律管理，编制服务标准，规范物业服务人从业行为，开展物业服务培训，促进诚信经营，对物业服务人之间的纠纷进行行业调解，维护物业服务人合法权益，推动物业服务行业健康发展。 -/
def norm_445492ab2ce7_8 : Norm := ⟨"物业管理行业协会", "加强行业自律管理，编制服务标准，规范物业服务人从业行为，开展物业服务培训，促进诚信经营，对物业服务人之间的纠纷进行行业调解，维护物业服务人合法权益，推动物业服务行业健康发展", .require⟩
theorem cases_445492ab2ce7_8 : Cases norm_445492ab2ce7_8 .aligned .opposed := obligation _ _

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
-/
/- 原文节选　第九条　县（区）人民政府应当对茶马古道物质文化遗产划定保护范围，并设立保护标志。 -/
def norm_a6f9c0e63912_9 : Norm := ⟨"县（区）人民政府", "对茶马古道物质文化遗产划定保护范围，并设立保护标志", .require⟩
theorem cases_a6f9c0e63912_9 : Cases norm_a6f9c0e63912_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
