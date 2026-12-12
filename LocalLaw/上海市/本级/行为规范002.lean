import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
-/
/- 原文节选　第五条　各级人民政府应当将养老服务纳入本级国民经济和社会发展规划，将养老服务事业经费纳入同级财政预算，将养老服务工作纳入年度工作计划和绩效考核范围。 -/
def norm_47edc0560861_5 : Norm := ⟨"各级人民政府", "将养老服务纳入本级国民经济和社会发展规划，将养老服务事业经费纳入同级财政预算，将养老服务工作纳入年度工作计划和绩效考核范围", .require⟩
theorem cases_47edc0560861_5 : Cases norm_47edc0560861_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，按照国家和本市关于养老服务设施人均用地标准，合理安排用地需求。 -/
def norm_47edc0560861_17 : Norm := ⟨"各级人民政府", "将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，按照国家和本市关于养老服务设施人均用地标准，合理安排用地需求", .require⟩
theorem cases_47edc0560861_17 : Cases norm_47edc0560861_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构应当建立入院评估制度，对入住老年人的身心状况进行测评，制订分级照护服务计划，并根据老年人的身心变化动态调整。 -/
def norm_47edc0560861_32 : Norm := ⟨"养老机构", "建立入院评估制度，对入住老年人的身心状况进行测评，制订分级照护服务计划，并根据老年人的身心变化动态调整", .require⟩
theorem cases_47edc0560861_32 : Cases norm_47edc0560861_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老机构应当定期对老年人的生活、活动场所和使用的物品进行清洗消毒。 -/
def norm_47edc0560861_34 : Norm := ⟨"养老机构", "定期对老年人的生活、活动场所和使用的物品进行清洗消毒", .require⟩
theorem cases_47edc0560861_34 : Cases norm_47edc0560861_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　养老机构应当为入住老年人的家庭成员看望或者问候老年人提供便利，为老年人联系家庭成员提供帮助。 -/
def norm_47edc0560861_35 : Norm := ⟨"养老机构", "为入住老年人的家庭成员看望或者问候老年人提供便利，为老年人联系家庭成员提供帮助", .require⟩
theorem cases_47edc0560861_35 : Cases norm_47edc0560861_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养老机构应当建立老年人信息档案，收集和妥善保管服务协议等相关资料。 -/
def norm_47edc0560861_37 : Norm := ⟨"养老机构", "建立老年人信息档案，收集和妥善保管服务协议等相关资料", .require⟩
theorem cases_47edc0560861_37 : Cases norm_47edc0560861_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　区人民政府应当以社区卫生服务机构为平台，整合各类医疗卫生和社会资源，推动医疗机构与养老服务机构开展合作，为居家、社区与机构养老的老年人提供基本医疗和护理服务。 -/
def norm_47edc0560861_50 : Norm := ⟨"区人民政府", "以社区卫生服务机构为平台，整合各类医疗卫生和社会资源，推动医疗机构与养老服务机构开展合作，为居家、社区与机构养老的老年人提供基本医疗和护理服务", .require⟩
theorem cases_47edc0560861_50 : Cases norm_47edc0560861_50 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　养老服务机构应当配备与其运营服务相适应的管理人员、专业技术人员，并按照本市有关规定，根据服务类型、照护要求、服务对象数量等因素，配备相应比例的护理员。 -/
def norm_47edc0560861_65 : Norm := ⟨"养老服务机构", "配备与其运营服务相适应的管理人员、专业技术人员，并按照本市有关规定，根据服务类型、照护要求、服务对象数量等因素，配备相应比例的护理员", .require⟩
theorem cases_47edc0560861_65 : Cases norm_47edc0560861_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　养老服务机构应当尊重老年人的人格尊严，依法保护老年人的个人信息。 -/
def norm_47edc0560861_66 : Norm := ⟨"养老服务机构", "尊重老年人的人格尊严，依法保护老年人的个人信息", .require⟩
theorem cases_47edc0560861_66 : Cases norm_47edc0560861_66 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　养老服务机构应当与接受服务的老年人或者其代理人签订服务合同，明确各方的权利义务，并按照服务合同约定的内容为老年人提供相应的服务，保证服务质量。 -/
def norm_47edc0560861_67 : Norm := ⟨"养老服务机构", "与接受服务的老年人或者其代理人签订服务合同，明确各方的权利义务，并按照服务合同约定的内容为老年人提供相应的服务，保证服务质量", .require⟩
theorem cases_47edc0560861_67 : Cases norm_47edc0560861_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　养老服务机构应当按照国家和本市有关规定，建立健全消防、安全值守、设施设备、食品药品、康复辅助器具等安全管理制度，确定专人负责，开展安全风险评估和定期安全检查，及时消除安全隐患。 -/
def norm_47edc0560861_68 : Norm := ⟨"养老服务机构", "按照国家和本市有关规定，建立健全消防、安全值守、设施设备、食品药品、康复辅助器具等安全管理制度，确定专人负责，开展安全风险评估和定期安全检查，及时消除安全隐患", .require⟩
theorem cases_47edc0560861_68 : Cases norm_47edc0560861_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　养老服务机构应当指定专人负责日常卫生管理工作，建立健全传染病预防控制管理和疫情报告制度，制定传染病应急预案，组织开展健康巡查、清洁消毒、健康宣传等工作。 -/
def norm_47edc0560861_69 : Norm := ⟨"养老服务机构", "指定专人负责日常卫生管理工作，建立健全传染病预防控制管理和疫情报告制度，制定传染病应急预案，组织开展健康巡查、清洁消毒、健康宣传等工作", .require⟩
theorem cases_47edc0560861_69 : Cases norm_47edc0560861_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　养老服务机构应当制定突发事件应急预案，定期组织开展应急演练，并根据应急演练情况和实际情况的变化，对应急预案进行修订。 -/
def norm_47edc0560861_70 : Norm := ⟨"养老服务机构", "制定突发事件应急预案，定期组织开展应急演练，并根据应急演练情况和实际情况的变化，对应急预案进行修订", .require⟩
theorem cases_47edc0560861_70 : Cases norm_47edc0560861_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　养老服务从业人员应当恪守职业精神，遵守行业规范，努力提高专业水平和服务质量。 -/
def norm_47edc0560861_73 : Norm := ⟨"养老服务从业人员", "恪守职业精神，遵守行业规范，努力提高专业水平和服务质量", .require⟩
theorem cases_47edc0560861_73 : Cases norm_47edc0560861_73 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　养老服务机构应当与从业人员依法建立劳动关系、聘用关系等，改善工作条件，加强劳动保护和职业防护。 -/
def norm_47edc0560861_77 : Norm := ⟨"养老服务机构", "与从业人员依法建立劳动关系、聘用关系等，改善工作条件，加强劳动保护和职业防护", .require⟩
theorem cases_47edc0560861_77 : Cases norm_47edc0560861_77 .aligned .opposed := obligation _ _

/- 原文节选　第八十八条　市人民政府应当制定政府购买养老服务的标准和指导性目录。 -/
def norm_47edc0560861_88 : Norm := ⟨"市人民政府", "制定政府购买养老服务的标准和指导性目录", .require⟩
theorem cases_47edc0560861_88 : Cases norm_47edc0560861_88 .aligned .opposed := obligation _ _

/- 原文节选　第九十二条　市民政部门应当建立健全养老服务信息系统，与政务服务“一网通办”平台对接，提供养老服务信息查询、政策咨询、网上办事等服务，接受投诉举报。 -/
def norm_47edc0560861_92 : Norm := ⟨"市民政部门", "建立健全养老服务信息系统，与政务服务“一网通办”平台对接，提供养老服务信息查询、政策咨询、网上办事等服务，接受投诉举报", .require⟩
theorem cases_47edc0560861_92 : Cases norm_47edc0560861_92 .aligned .opposed := obligation _ _

/- 原文节选　第九十六条　市民政部门应当建立健全养老服务机构等级评定制度，定期对养老服务机构的设施设备、人员配备、管理水平、服务质量等进行综合评定。 -/
def norm_47edc0560861_96 : Norm := ⟨"市民政部门", "建立健全养老服务机构等级评定制度，定期对养老服务机构的设施设备、人员配备、管理水平、服务质量等进行综合评定", .require⟩
theorem cases_47edc0560861_96 : Cases norm_47edc0560861_96 .aligned .opposed := obligation _ _

/- 原文节选　第九十九条　民政部门应当建立养老服务机构信用档案，记录其设立与备案、日常监督检查、违法行为查处、等级评定结果等信息，并依法向市公共信用信息服务平台归集。 -/
def norm_47edc0560861_99 : Norm := ⟨"民政部门", "建立养老服务机构信用档案，记录其设立与备案、日常监督检查、违法行为查处、等级评定结果等信息，并依法向市公共信用信息服务平台归集", .require⟩
theorem cases_47edc0560861_99 : Cases norm_47edc0560861_99 .aligned .opposed := obligation _ _

/- 原文节选　第一百条　养老服务行业组织应当健全行业自律规范，推动行业诚信体系建设，制定实施行业服务规范和职业道德准则，推动养老服务标准实施，提升养老服务质量，协调解决养老服务纠纷。 -/
def norm_47edc0560861_100 : Norm := ⟨"养老服务行业组织", "健全行业自律规范，推动行业诚信体系建设，制定实施行业服务规范和职业道德准则，推动养老服务标准实施，提升养老服务质量，协调解决养老服务纠纷", .require⟩
theorem cases_47edc0560861_100 : Cases norm_47edc0560861_100 .aligned .opposed := obligation _ _

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
-/
/- 原文节选　第三条　农村集体经济组织应当接受所在地中国共产党基层组织领导，完善组织章程，建立健全民主管理的治理机制，依法管理农村集体资产，发展农村集体经济。 -/
def norm_9bb66f7a66d1_3 : Norm := ⟨"农村集体经济组织", "接受所在地中国共产党基层组织领导，完善组织章程，建立健全民主管理的治理机制，依法管理农村集体资产，发展农村集体经济", .require⟩
theorem cases_9bb66f7a66d1_3 : Cases norm_9bb66f7a66d1_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　本市各级人民政府应当根据本行政区域发展实际，建立完善财政引导、多元投入的集体经济发展扶持机制，加大对农村公共服务的财政投入，支持农村集体经济发展。 -/
def norm_9bb66f7a66d1_4 : Norm := ⟨"本市各级人民政府", "根据本行政区域发展实际，建立完善财政引导、多元投入的集体经济发展扶持机制，加大对农村公共服务的财政投入，支持农村集体经济发展", .require⟩
theorem cases_9bb66f7a66d1_4 : Cases norm_9bb66f7a66d1_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　农村集体经济组织应当与乡镇人民政府、村民委员会实行事务分离、分账管理。 -/
def norm_9bb66f7a66d1_5 : Norm := ⟨"农村集体经济组织", "与乡镇人民政府、村民委员会实行事务分离、分账管理", .require⟩
theorem cases_9bb66f7a66d1_5 : Cases norm_9bb66f7a66d1_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　农村集体经济组织应当建立和完善农村集体资产经营管理、责任考核和风险控制等制度。 -/
def norm_9bb66f7a66d1_19 : Norm := ⟨"农村集体经济组织", "建立和完善农村集体资产经营管理、责任考核和风险控制等制度", .require⟩
theorem cases_9bb66f7a66d1_19 : Cases norm_9bb66f7a66d1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农村集体经济组织应当定期开展资产清查核实工作，重点清查经营性资产、未承包到户的资源性资产以及现金、债权债务等。 -/
def norm_9bb66f7a66d1_20 : Norm := ⟨"农村集体经济组织", "定期开展资产清查核实工作，重点清查经营性资产、未承包到户的资源性资产以及现金、债权债务等", .require⟩
theorem cases_9bb66f7a66d1_20 : Cases norm_9bb66f7a66d1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农村集体经济组织应当配备必要的会计人员或者委托具备资质的专业机构承担财务核算、财务会计档案保管和统计等工作。 -/
def norm_9bb66f7a66d1_23 : Norm := ⟨"农村集体经济组织", "配备必要的会计人员或者委托具备资质的专业机构承担财务核算、财务会计档案保管和统计等工作", .require⟩
theorem cases_9bb66f7a66d1_23 : Cases norm_9bb66f7a66d1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　农村集体经济组织应当委托第三方专业机构或者建立内部审计机构，每年对本集体经济组织的经济活动开展审计。 -/
def norm_9bb66f7a66d1_29 : Norm := ⟨"农村集体经济组织", "委托第三方专业机构或者建立内部审计机构，每年对本集体经济组织的经济活动开展审计", .require⟩
theorem cases_9bb66f7a66d1_29 : Cases norm_9bb66f7a66d1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　农村经营管理机构应当对农村集体经济组织开展内部审计的情况进行检查，并根据监督管理需要，派员或者委托第三方专业机构，对农村集体经济组织的资产、财务收支等情况进行审计。 -/
def norm_9bb66f7a66d1_32 : Norm := ⟨"农村经营管理机构", "对农村集体经济组织开展内部审计的情况进行检查，并根据监督管理需要，派员或者委托第三方专业机构，对农村集体经济组织的资产、财务收支等情况进行审计", .require⟩
theorem cases_9bb66f7a66d1_32 : Cases norm_9bb66f7a66d1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　农村经营管理机构应当向农村集体经济组织成员公开对该集体经济组织开展监督检查的结果，并向相关部门通报。 -/
def norm_9bb66f7a66d1_34 : Norm := ⟨"农村经营管理机构", "向农村集体经济组织成员公开对该集体经济组织开展监督检查的结果，并向相关部门通报", .require⟩
theorem cases_9bb66f7a66d1_34 : Cases norm_9bb66f7a66d1_34 .aligned .opposed := obligation _ _

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
-/
/- 原文节选　第五条　市出版主管部门应当根据城市发展的实际需要和市民的文化需求，制定出版物发行的发展规划，经市人民政府批准后向社会公布。 -/
def norm_d51453dc2516_5 : Norm := ⟨"市出版主管部门", "根据城市发展的实际需要和市民的文化需求，制定出版物发行的发展规划，经市人民政府批准后向社会公布", .require⟩
theorem cases_d51453dc2516_5 : Cases norm_d51453dc2516_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　出版物发行单位和个人应当在核定的经营场所营业，并将许可证和营业执照置于核定经营场所的醒目位置。 -/
def norm_d51453dc2516_13 : Norm := ⟨"出版物发行单位和个人", "在核定的经营场所营业，并将许可证和营业执照置于核定经营场所的醒目位置", .require⟩
theorem cases_d51453dc2516_13 : Cases norm_d51453dc2516_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　出版物批发单位不得向无许可证的单位和个人批发出版物。 -/
def norm_d51453dc2516_17 : Norm := ⟨"出版物批发单位", "向无许可证的单位和个人批发出版物", .forbid⟩
theorem cases_d51453dc2516_17 : Cases norm_d51453dc2516_17 .opposed .aligned := prohibition _ _

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
-/
/- 原文节选　第七条　出租汽车行业管理部门及其工作人员应当依法管理，秉公办事，文明服务。 -/
def norm_b73823c17155_7 : Norm := ⟨"出租汽车行业管理部门及其工作人员", "依法管理，秉公办事，文明服务", .require⟩
theorem cases_b73823c17155_7 : Cases norm_b73823c17155_7 .aligned .opposed := obligation _ _

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_46784262d050_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_46784262d050_10 : Cases norm_46784262d050_10 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民代表大会常务委员会应当加强对浦东新区法规立法工作的组织协调。 -/
def norm_46784262d050_56 : Norm := ⟨"市人民代表大会常务委员会", "加强对浦东新区法规立法工作的组织协调", .require⟩
theorem cases_46784262d050_56 : Cases norm_46784262d050_56 .aligned .opposed := obligation _ _

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
-/
/- 原文节选　第二十二条　区人民政府应当根据当地畜禽养殖规模和消费习惯，合理布局畜禽屠宰加工场所，引导畜禽屠宰企业在符合动物防疫要求的情况下，整合屠宰资源，调整优化屠宰工艺和布局，满足饲养场（户）对于不同畜禽的屠宰需求。 -/
def norm_64662c6e796e_22 : Norm := ⟨"区人民政府", "根据当地畜禽养殖规模和消费习惯，合理布局畜禽屠宰加工场所，引导畜禽屠宰企业在符合动物防疫要求的情况下，整合屠宰资源，调整优化屠宰工艺和布局，满足饲养场（户）对于不同畜禽的屠宰需求", .require⟩
theorem cases_64662c6e796e_22 : Cases norm_64662c6e796e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当制定动物和动物产品集中无害化处理场所建设规划，统筹布局无害化处理场所，建立政府主导、公益为主兼顾市场运作的无害化处理机制。 -/
def norm_64662c6e796e_26 : Norm := ⟨"市人民政府", "制定动物和动物产品集中无害化处理场所建设规划，统筹布局无害化处理场所，建立政府主导、公益为主兼顾市场运作的无害化处理机制", .require⟩
theorem cases_64662c6e796e_26 : Cases norm_64662c6e796e_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各有关部门应当按照国家和本市有关规定，将动物防疫违法行为予以记录，并依法向本市公共信用信息服务平台归集。 -/
def norm_64662c6e796e_32 : Norm := ⟨"各有关部门", "按照国家和本市有关规定，将动物防疫违法行为予以记录，并依法向本市公共信用信息服务平台归集", .require⟩
theorem cases_64662c6e796e_32 : Cases norm_64662c6e796e_32 .aligned .opposed := obligation _ _

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
-/
/- 原文节选　第二十二条　劳动合同当事人应当按照合同约定的起始时间履行劳动合同。 -/
def norm_0c5515efa38c_22 : Norm := ⟨"劳动合同当事人", "按照合同约定的起始时间履行劳动合同", .require⟩
theorem cases_0c5515efa38c_22 : Cases norm_0c5515efa38c_22 .aligned .opposed := obligation _ _

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
-/
/- 原文节选　第十二条　街道办事处和区其他国家机关派驻街道工作机构应当加强与人大街道工委的联系，并建立工作通报制度。 -/
def norm_6922a75821e5_12 : Norm := ⟨"街道办事处和区其他国家机关派驻街道工作机构", "加强与人大街道工委的联系，并建立工作通报制度", .require⟩
theorem cases_6922a75821e5_12 : Cases norm_6922a75821e5_12 .aligned .opposed := obligation _ _

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
-/
/- 原文节选　第四十六条　选举委员会应当根据选举法的规定，确认各选区的选举结果是否有效，并公布当选代表名单。 -/
def norm_c4eb1675a11e_46 : Norm := ⟨"选举委员会", "根据选举法的规定，确认各选区的选举结果是否有效，并公布当选代表名单", .require⟩
theorem cases_c4eb1675a11e_46 : Cases norm_c4eb1675a11e_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。 -/
def norm_c4eb1675a11e_49 : Norm := ⟨"公民", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .forbid⟩
theorem cases_c4eb1675a11e_49 : Cases norm_c4eb1675a11e_49 .opposed .aligned := prohibition _ _

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
-/
/- 原文节选　第二十六条　税务部门应当按照规定征收职工基本医疗保险费和城乡居民基本医疗保险费，及时将征缴信息通报医疗保障部门。 -/
def norm_ce5b2d44e722_26 : Norm := ⟨"税务部门", "按照规定征收职工基本医疗保险费和城乡居民基本医疗保险费，及时将征缴信息通报医疗保障部门", .require⟩
theorem cases_ce5b2d44e722_26 : Cases norm_ce5b2d44e722_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　定点医药机构应当按照国家规定和服务协议约定，建立内部医保管理制度，组织开展医疗保障基金相关制度政策培训，定期检查本单位医疗保障基金使用情况，及时纠正使用不合法、不规范的行为。 -/
def norm_ce5b2d44e722_32 : Norm := ⟨"定点医药机构", "按照国家规定和服务协议约定，建立内部医保管理制度，组织开展医疗保障基金相关制度政策培训，定期检查本单位医疗保障基金使用情况，及时纠正使用不合法、不规范的行为", .require⟩
theorem cases_ce5b2d44e722_32 : Cases norm_ce5b2d44e722_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市医疗保障部门应当完善本市医药集中采购平台（以下简称集中采购平台）功能，指导本市医药集中采购机构对招标、采购、交易、结算进行管理。 -/
def norm_ce5b2d44e722_33 : Norm := ⟨"市医疗保障部门", "完善本市医药集中采购平台（以下简称集中采购平台）功能，指导本市医药集中采购机构对招标、采购、交易、结算进行管理", .require⟩
theorem cases_ce5b2d44e722_33 : Cases norm_ce5b2d44e722_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市医疗保障部门应当优化创新药品和医用耗材集中采购平台挂网交易流程。 -/
def norm_ce5b2d44e722_39 : Norm := ⟨"市医疗保障部门", "优化创新药品和医用耗材集中采购平台挂网交易流程", .require⟩
theorem cases_ce5b2d44e722_39 : Cases norm_ce5b2d44e722_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市医疗保障部门应当合理确定中医医疗服务收费项目和价格标准，体现中医医疗服务临床价值和技术劳务价值，并实行动态调整。 -/
def norm_ce5b2d44e722_43 : Norm := ⟨"市医疗保障部门", "合理确定中医医疗服务收费项目和价格标准，体现中医医疗服务临床价值和技术劳务价值，并实行动态调整", .require⟩
theorem cases_ce5b2d44e722_43 : Cases norm_ce5b2d44e722_43 .aligned .opposed := obligation _ _

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
-/
/- 原文节选　第四条　本市各级人民政府应当重视和加强华侨权益保护工作，切实维护华侨的合法权益。 -/
def norm_16b1c498444e_4 : Norm := ⟨"本市各级人民政府", "重视和加强华侨权益保护工作，切实维护华侨的合法权益", .require⟩
theorem cases_16b1c498444e_4 : Cases norm_16b1c498444e_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　本市各级人民政府应当结合实际工作需要，对华侨权益保护工作给予必要的经费保障。 -/
def norm_16b1c498444e_5 : Norm := ⟨"本市各级人民政府", "结合实际工作需要，对华侨权益保护工作给予必要的经费保障", .require⟩
theorem cases_16b1c498444e_5 : Cases norm_16b1c498444e_5 .aligned .opposed := obligation _ _

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
-/
/- 原文节选　第四条　市人民政府应当加强对本市行政区域内单用途卡经营活动监督管理工作的领导，健全单用途卡协同管理工作机制，协调、督促相关部门做好单用途卡经营活动监督管理和服务工作，保护消费者的合法权益。 -/
def norm_99fe222c87bb_4 : Norm := ⟨"市人民政府", "加强对本市行政区域内单用途卡经营活动监督管理工作的领导，健全单用途卡协同管理工作机制，协调、督促相关部门做好单用途卡经营活动监督管理和服务工作，保护消费者的合法权益", .require⟩
theorem cases_99fe222c87bb_4 : Cases norm_99fe222c87bb_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　行业主管部门应当加强本行业、本领域经营者单用途卡经营活动的监督管理，根据经营者规模、信用状况及风险程度等，实施差异化分类监督管理，并建立相应的监测、预警、激励、惩戒等机制。 -/
def norm_99fe222c87bb_28 : Norm := ⟨"行业主管部门", "加强本行业、本领域经营者单用途卡经营活动的监督管理，根据经营者规模、信用状况及风险程度等，实施差异化分类监督管理，并建立相应的监测、预警、激励、惩戒等机制", .require⟩
theorem cases_99fe222c87bb_28 : Cases norm_99fe222c87bb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　相关部门应当按照国家和本市有关规定，将经营者单用途卡经营信用信息向本市公共信用信息服务平台归集，建立健全经营者信用评价体系，根据信用评价结果实施分级分类监督管理，依法实施守信激励和失信惩戒。 -/
def norm_99fe222c87bb_31 : Norm := ⟨"相关部门", "按照国家和本市有关规定，将经营者单用途卡经营信用信息向本市公共信用信息服务平台归集，建立健全经营者信用评价体系，根据信用评价结果实施分级分类监督管理，依法实施守信激励和失信惩戒", .require⟩
theorem cases_99fe222c87bb_31 : Cases norm_99fe222c87bb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　相关部门应当依照法律、法规等规定，及时将涉嫌构成犯罪的案件移送同级公安机关。 -/
def norm_99fe222c87bb_37 : Norm := ⟨"相关部门", "依照法律、法规等规定，及时将涉嫌构成犯罪的案件移送同级公安机关", .require⟩
theorem cases_99fe222c87bb_37 : Cases norm_99fe222c87bb_37 .aligned .opposed := obligation _ _

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
-/
/- 原文节选　第四条　市人民政府应当加强对历史文化名镇保护工作的领导，健全综合协调机制，统筹推进历史文化名镇保护工作。 -/
def norm_7bb476508a3b_4 : Norm := ⟨"市人民政府", "加强对历史文化名镇保护工作的领导，健全综合协调机制，统筹推进历史文化名镇保护工作", .require⟩
theorem cases_7bb476508a3b_4 : Cases norm_7bb476508a3b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　本市各级人民政府应当根据实际情况安排历史文化名镇保护资金，列入本级财政预算。 -/
def norm_7bb476508a3b_6 : Norm := ⟨"本市各级人民政府", "根据实际情况安排历史文化名镇保护资金，列入本级财政预算", .require⟩
theorem cases_7bb476508a3b_6 : Cases norm_7bb476508a3b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区人民政府应当按照国家有关规定，组织编制历史文化名镇保护规划。 -/
def norm_7bb476508a3b_10 : Norm := ⟨"区人民政府", "按照国家有关规定，组织编制历史文化名镇保护规划", .require⟩
theorem cases_7bb476508a3b_10 : Cases norm_7bb476508a3b_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　区人民政府应当组织力量，加强对历史文化名镇中历史文化资源的搜集、保护、整理和研究，推动历史文化名镇志编修，挖掘相关建筑、历史人物、历史事件的文化价值和精神内涵。 -/
def norm_7bb476508a3b_22 : Norm := ⟨"区人民政府", "组织力量，加强对历史文化名镇中历史文化资源的搜集、保护、整理和研究，推动历史文化名镇志编修，挖掘相关建筑、历史人物、历史事件的文化价值和精神内涵", .require⟩
theorem cases_7bb476508a3b_22 : Cases norm_7bb476508a3b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区人民政府应当按照保护规划要求，完善供水、供电、通讯、道路、消防、生活垃圾与污水处理等基础设施和公共服务设施，提升历史文化名镇人居环境品质。 -/
def norm_7bb476508a3b_28 : Norm := ⟨"区人民政府", "按照保护规划要求，完善供水、供电、通讯、道路、消防、生活垃圾与污水处理等基础设施和公共服务设施，提升历史文化名镇人居环境品质", .require⟩
theorem cases_7bb476508a3b_28 : Cases norm_7bb476508a3b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市交通部门和区人民政府应当按照职责分工，根据历史文化名镇保护和发展、当地居民生活需求，加强交通保障，配套建设公共交通接驳换乘、公共停车场等交通设施，开发特色水上交通，提高历史文化名镇的交通可达性、便捷性、舒适性。 -/
def norm_7bb476508a3b_29 : Norm := ⟨"市交通部门和区人民政府", "按照职责分工，根据历史文化名镇保护和发展、当地居民生活需求，加强交通保障，配套建设公共交通接驳换乘、公共停车场等交通设施，开发特色水上交通，提高历史文化名镇的交通可达性、便捷性、舒适性", .require⟩
theorem cases_7bb476508a3b_29 : Cases norm_7bb476508a3b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　区人民政府应当根据保护规划，结合历史文化名镇特点，组织制定历史文化名镇商业业态导则，对业态规划布局、功能定位、转型升级等予以指导、规范，防止过度商业化。 -/
def norm_7bb476508a3b_30 : Norm := ⟨"区人民政府", "根据保护规划，结合历史文化名镇特点，组织制定历史文化名镇商业业态导则，对业态规划布局、功能定位、转型升级等予以指导、规范，防止过度商业化", .require⟩
theorem cases_7bb476508a3b_30 : Cases norm_7bb476508a3b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　区人民政府应当加强历史文化名镇与周边区域协调发展，推动基础设施互联互通、公共服务设施共建共享、生态环境系统保护、文化旅游交流合作、业态发展协同互补，促进区域功能联动、资源统筹。 -/
def norm_7bb476508a3b_32 : Norm := ⟨"区人民政府", "加强历史文化名镇与周边区域协调发展，推动基础设施互联互通、公共服务设施共建共享、生态环境系统保护、文化旅游交流合作、业态发展协同互补，促进区域功能联动、资源统筹", .require⟩
theorem cases_7bb476508a3b_32 : Cases norm_7bb476508a3b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　区人民政府应当根据历史文化名镇保护需要，组织编制安全保障方案，定期组织开展演练，综合运用人防、物防、技防等手段，提高安全保障能力。 -/
def norm_7bb476508a3b_35 : Norm := ⟨"区人民政府", "根据历史文化名镇保护需要，组织编制安全保障方案，定期组织开展演练，综合运用人防、物防、技防等手段，提高安全保障能力", .require⟩
theorem cases_7bb476508a3b_35 : Cases norm_7bb476508a3b_35 .aligned .opposed := obligation _ _

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
-/
/- 原文节选　第二十五条　市规划资源管理部门应当会同市房屋管理部门提出优秀历史建筑的保护范围和周边建设控制范围，经征求有关专家和所在区人民政府的意见后，报市人民政府批准。 -/
def norm_2fb566997ab1_25 : Norm := ⟨"市规划资源管理部门", "会同市房屋管理部门提出优秀历史建筑的保护范围和周边建设控制范围，经征求有关专家和所在区人民政府的意见后，报市人民政府批准", .require⟩
theorem cases_2fb566997ab1_25 : Cases norm_2fb566997ab1_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　优秀历史建筑使用人应当按照国家和本市规定合理、安全使用建筑和设施设备，发现安全隐患或者险情，及时采取隐患或者风险排除措施，并向相关管理部门报告。 -/
def norm_2fb566997ab1_31 : Norm := ⟨"优秀历史建筑使用人", "按照国家和本市规定合理、安全使用建筑和设施设备，发现安全隐患或者险情，及时采取隐患或者风险排除措施，并向相关管理部门报告", .require⟩
theorem cases_2fb566997ab1_31 : Cases norm_2fb566997ab1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市房屋管理部门应当组织区房屋管理部门定期对优秀历史建筑的使用和保护状况进行普查，并建立专门档案。 -/
def norm_2fb566997ab1_33 : Norm := ⟨"市房屋管理部门", "组织区房屋管理部门定期对优秀历史建筑的使用和保护状况进行普查，并建立专门档案", .require⟩
theorem cases_2fb566997ab1_33 : Cases norm_2fb566997ab1_33 .aligned .opposed := obligation _ _

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
-/
/- 原文节选　第六条　国家机关工作人员不得支持、包庇、参与不正当竞争行为。 -/
def norm_e8af45c92c0a_6 : Norm := ⟨"国家机关工作人员", "支持、包庇、参与不正当竞争行为", .forbid⟩
theorem cases_e8af45c92c0a_6 : Cases norm_e8af45c92c0a_6 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　政府及其所属部门不得滥用行政权力，限定他人购买其指定的经营者提供的商品，限制其他经营者正当的经营活动。 -/
def norm_e8af45c92c0a_12 : Norm := ⟨"政府及其所属部门", "滥用行政权力，限定他人购买其指定的经营者提供的商品，限制其他经营者正当的经营活动", .forbid⟩
theorem cases_e8af45c92c0a_12 : Cases norm_e8af45c92c0a_12 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　监督检查部门工作人员应当遵纪守法、秉公执法。 -/
def norm_e8af45c92c0a_30 : Norm := ⟨"监督检查部门工作人员", "遵纪守法、秉公执法", .require⟩
theorem cases_e8af45c92c0a_30 : Cases norm_e8af45c92c0a_30 .aligned .opposed := obligation _ _

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
-/
/- 原文节选　第二十二条　国家安全机关应当加强国家安全教育基地的规划和管理，完善国家安全教育基地在反间谍安全防范工作中的宣传教育功能。 -/
def norm_13ae36e893e8_22 : Norm := ⟨"国家安全机关", "加强国家安全教育基地的规划和管理，完善国家安全教育基地在反间谍安全防范工作中的宣传教育功能", .require⟩
theorem cases_13ae36e893e8_22 : Cases norm_13ae36e893e8_22 .aligned .opposed := obligation _ _

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
-/
/- 原文节选　第七条　本市相关行业组织应当推动绿色转型领域的创新研究、标准制定、合作交流，加强行业自律。 -/
def norm_0805a830aefd_7 : Norm := ⟨"本市相关行业组织", "推动绿色转型领域的创新研究、标准制定、合作交流，加强行业自律", .require⟩
theorem cases_0805a830aefd_7 : Cases norm_0805a830aefd_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　本市各级人民政府及其有关部门应当加强绿色低碳相关法律、法规、规章和政策的宣传，组织动员社会各界广泛参与世界环境日、全国生态日、全国低碳日、全国节能宣传周等相关活动，普及绿色低碳知识，增强全社会共同意识。 -/
def norm_0805a830aefd_8 : Norm := ⟨"本市各级人民政府及其有关部门", "加强绿色低碳相关法律、法规、规章和政策的宣传，组织动员社会各界广泛参与世界环境日、全国生态日、全国低碳日、全国节能宣传周等相关活动，普及绿色低碳知识，增强全社会共同意识", .require⟩
theorem cases_0805a830aefd_8 : Cases norm_0805a830aefd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当对各区人民政府、各有关部门推动发展方式绿色转型工作的成效情况定期组织考核评价，考核评价结果纳入各级领导班子年度绩效考核。 -/
def norm_0805a830aefd_11 : Norm := ⟨"市人民政府", "对各区人民政府、各有关部门推动发展方式绿色转型工作的成效情况定期组织考核评价，考核评价结果纳入各级领导班子年度绩效考核", .require⟩
theorem cases_0805a830aefd_11 : Cases norm_0805a830aefd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市市场监管部门应当会同相关行业管理部门组织完善本市绿色转型领域相关地方标准。 -/
def norm_0805a830aefd_17 : Norm := ⟨"市市场监管部门", "会同相关行业管理部门组织完善本市绿色转型领域相关地方标准", .require⟩
theorem cases_0805a830aefd_17 : Cases norm_0805a830aefd_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市发展改革部门应当会同相关部门对重点企业煤炭消费实行总量控制，合理调控油气消费，推行化石能源的节约使用和绿色低碳替代。 -/
def norm_0805a830aefd_22 : Norm := ⟨"市发展改革部门", "会同相关部门对重点企业煤炭消费实行总量控制，合理调控油气消费，推行化石能源的节约使用和绿色低碳替代", .require⟩
theorem cases_0805a830aefd_22 : Cases norm_0805a830aefd_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市生态环境部门应当会同相关部门制定和完善大型活动的绿色低碳标准，推进活动举办全程节能降耗减排。 -/
def norm_0805a830aefd_34 : Norm := ⟨"市生态环境部门", "会同相关部门制定和完善大型活动的绿色低碳标准，推进活动举办全程节能降耗减排", .require⟩
theorem cases_0805a830aefd_34 : Cases norm_0805a830aefd_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市绿化市容部门应当推进公园城市建设，推动实施近郊绿环、市域生态走廊、生态间隔带等造林工程，优化造林绿化树种，提升林业碳汇能力。 -/
def norm_0805a830aefd_36 : Norm := ⟨"市绿化市容部门", "推进公园城市建设，推动实施近郊绿环、市域生态走廊、生态间隔带等造林工程，优化造林绿化树种，提升林业碳汇能力", .require⟩
theorem cases_0805a830aefd_36 : Cases norm_0805a830aefd_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各相关部门应当按照国家和本市规定，将单位和个人参与绿色转型活动的相关信用信息归集到市公共信用信息服务平台，并依法采取激励和惩戒措施。 -/
def norm_0805a830aefd_55 : Norm := ⟨"各相关部门", "按照国家和本市规定，将单位和个人参与绿色转型活动的相关信用信息归集到市公共信用信息服务平台，并依法采取激励和惩戒措施", .require⟩
theorem cases_0805a830aefd_55 : Cases norm_0805a830aefd_55 .aligned .opposed := obligation _ _

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
-/
/- 原文节选　第十八条　规划编制部门应当组织开展前期研究，深入研究全局性、前瞻性、关键性、深层次重大问题，科学研判发展环境和发展趋势，准确把握阶段性特征和发展方向，研究提出解决方案，形成规划基本思路。 -/
def norm_0cdb7b1f3301_18 : Norm := ⟨"规划编制部门", "组织开展前期研究，深入研究全局性、前瞻性、关键性、深层次重大问题，科学研判发展环境和发展趋势，准确把握阶段性特征和发展方向，研究提出解决方案，形成规划基本思路", .require⟩
theorem cases_0cdb7b1f3301_18 : Cases norm_0cdb7b1f3301_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　规划编制部门应当加强对人口、土地、海域、能源等资源要素的测算和统筹，加强成本预算绩效管理，平衡要素投入成本和经济社会生态效益。 -/
def norm_0cdb7b1f3301_19 : Norm := ⟨"规划编制部门", "加强对人口、土地、海域、能源等资源要素的测算和统筹，加强成本预算绩效管理，平衡要素投入成本和经济社会生态效益", .require⟩
theorem cases_0cdb7b1f3301_19 : Cases norm_0cdb7b1f3301_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　发展改革部门应当拟订国民经济和社会发展年度计划，贯彻发展规划提出的发展目标和重大任务、重大项目、重大政策，将发展规划确定的主要指标分解纳入年度指标体系，设置年度目标，做好年度间综合平衡，合理确定年度工作重点。 -/
def norm_0cdb7b1f3301_27 : Norm := ⟨"发展改革部门", "拟订国民经济和社会发展年度计划，贯彻发展规划提出的发展目标和重大任务、重大项目、重大政策，将发展规划确定的主要指标分解纳入年度指标体系，设置年度目标，做好年度间综合平衡，合理确定年度工作重点", .require⟩
theorem cases_0cdb7b1f3301_27 : Cases norm_0cdb7b1f3301_27 .aligned .opposed := obligation _ _

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
-/
/- 原文节选　第五条　本市有关部门应当加强对古树、名木和古树后续资源保护的科学研究，推广应用科研成果，宣传普及保护知识，提高保护水平。 -/
def norm_494cf19965a3_5 : Norm := ⟨"本市有关部门", "加强对古树、名木和古树后续资源保护的科学研究，推广应用科研成果，宣传普及保护知识，提高保护水平", .require⟩
theorem cases_494cf19965a3_5 : Cases norm_494cf19965a3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区管理古树名木的部门应当对本辖区内的古树、名木和古树后续资源进行登记，建立档案，并报市绿化行政管理部门备案。 -/
def norm_494cf19965a3_10 : Norm := ⟨"区管理古树名木的部门", "对本辖区内的古树、名木和古树后续资源进行登记，建立档案，并报市绿化行政管理部门备案", .require⟩
theorem cases_494cf19965a3_10 : Cases norm_494cf19965a3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市绿化行政管理部门应当在古树、名木和古树后续资源周围醒目位置设立标明树木编号、名称、保护级别等内容的标牌。 -/
def norm_494cf19965a3_11 : Norm := ⟨"市绿化行政管理部门", "在古树、名木和古树后续资源周围醒目位置设立标明树木编号、名称、保护级别等内容的标牌", .require⟩
theorem cases_494cf19965a3_11 : Cases norm_494cf19965a3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　区管理古树名木的部门应当与养护责任人签订养护责任书，明确养护责任。 -/
def norm_494cf19965a3_15 : Norm := ⟨"区管理古树名木的部门", "与养护责任人签订养护责任书，明确养护责任", .require⟩
theorem cases_494cf19965a3_15 : Cases norm_494cf19965a3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市绿化行政管理部门应当根据古树、名木和古树后续资源的保护需要，制定养护技术标准，并无偿向养护责任人提供必要的养护知识培训和养护技术指导。 -/
def norm_494cf19965a3_16 : Norm := ⟨"市绿化行政管理部门", "根据古树、名木和古树后续资源的保护需要，制定养护技术标准，并无偿向养护责任人提供必要的养护知识培训和养护技术指导", .require⟩
theorem cases_494cf19965a3_16 : Cases norm_494cf19965a3_16 .aligned .opposed := obligation _ _

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
-/
/- 原文节选　第五条　市和区人民政府应当加强对台湾同胞投资权益保护工作的领导，建立和完善相应的工作机制，促进台湾同胞投资权益保护工作。 -/
def norm_be7c0a20b66a_5 : Norm := ⟨"市和区人民政府", "加强对台湾同胞投资权益保护工作的领导，建立和完善相应的工作机制，促进台湾同胞投资权益保护工作", .require⟩
theorem cases_be7c0a20b66a_5 : Cases norm_be7c0a20b66a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　本市依法登记设立的仲裁机构应当依据法律、法规和国际惯例，对台湾同胞投资者与其他主体的合同争议或者其他争议进行仲裁。 -/
def norm_be7c0a20b66a_10 : Norm := ⟨"本市依法登记设立的仲裁机构", "依据法律、法规和国际惯例，对台湾同胞投资者与其他主体的合同争议或者其他争议进行仲裁", .require⟩
theorem cases_be7c0a20b66a_10 : Cases norm_be7c0a20b66a_10 .aligned .opposed := obligation _ _

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
-/
/- 原文节选　第十条　市司法行政部门应当按照科学规划、合理布局、优化结构、有序发展的要求，对司法鉴定机构实行登记管理。 -/
def norm_48d2c42b3aa9_10 : Norm := ⟨"市司法行政部门", "按照科学规划、合理布局、优化结构、有序发展的要求，对司法鉴定机构实行登记管理", .require⟩
theorem cases_48d2c42b3aa9_10 : Cases norm_48d2c42b3aa9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市司法行政部门应当编制本市司法鉴定机构、司法鉴定人名册，定期予以更新，并通过公共法律服务平台向社会公告。 -/
def norm_48d2c42b3aa9_18 : Norm := ⟨"市司法行政部门", "编制本市司法鉴定机构、司法鉴定人名册，定期予以更新，并通过公共法律服务平台向社会公告", .require⟩
theorem cases_48d2c42b3aa9_18 : Cases norm_48d2c42b3aa9_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市司法行政部门应当对司法鉴定机构、司法鉴定人执业情况进行定期考核。 -/
def norm_48d2c42b3aa9_40 : Norm := ⟨"市司法行政部门", "对司法鉴定机构、司法鉴定人执业情况进行定期考核", .require⟩
theorem cases_48d2c42b3aa9_40 : Cases norm_48d2c42b3aa9_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市司法行政部门应当及时将司法鉴定机构、司法鉴定人名册和其他鉴定机构、其他鉴定人信息提供给办案机关。 -/
def norm_48d2c42b3aa9_46 : Norm := ⟨"市司法行政部门", "及时将司法鉴定机构、司法鉴定人名册和其他鉴定机构、其他鉴定人信息提供给办案机关", .require⟩
theorem cases_48d2c42b3aa9_46 : Cases norm_48d2c42b3aa9_46 .aligned .opposed := obligation _ _

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
-/
/- 原文节选　第十三条　常务委员会办事机构应当向本级人民代表大会代表、人大代表联系人民群众平台、基层立法联系点、人民建议征集平台以及社会公众等公开征集年度监督议题建议。 -/
def norm_c63def2813fc_13 : Norm := ⟨"常务委员会办事机构", "向本级人民代表大会代表、人大代表联系人民群众平台、基层立法联系点、人民建议征集平台以及社会公众等公开征集年度监督议题建议", .require⟩
theorem cases_c63def2813fc_13 : Cases norm_c63def2813fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　常务委员会应当根据本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，充分听取各方意见，确定监督议题。 -/
def norm_c63def2813fc_14 : Norm := ⟨"常务委员会", "根据本行政区域的实际，围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，充分听取各方意见，确定监督议题", .require⟩
theorem cases_c63def2813fc_14 : Cases norm_c63def2813fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　常务委员会应当对金融工作进行监督，建立健全金融工作情况报告制度。 -/
def norm_c63def2813fc_34 : Norm := ⟨"常务委员会", "对金融工作进行监督，建立健全金融工作情况报告制度", .require⟩
theorem cases_c63def2813fc_34 : Cases norm_c63def2813fc_34 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　常务委员会应当每年听取和审议备案审查工作情况报告。 -/
def norm_c63def2813fc_52 : Norm := ⟨"常务委员会", "每年听取和审议备案审查工作情况报告", .require⟩
theorem cases_c63def2813fc_52 : Cases norm_c63def2813fc_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　调查委员会应当向产生它的常务委员会提出调查报告。 -/
def norm_c63def2813fc_58 : Norm := ⟨"调查委员会", "向产生它的常务委员会提出调查报告", .require⟩
theorem cases_c63def2813fc_58 : Cases norm_c63def2813fc_58 .aligned .opposed := obligation _ _

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
-/
/- 原文节选　第六条　市人民政府应当加强对商品交易市场设置的规划管理。 -/
def norm_4f1af66b8aff_6 : Norm := ⟨"市人民政府", "加强对商品交易市场设置的规划管理", .require⟩
theorem cases_4f1af66b8aff_6 : Cases norm_4f1af66b8aff_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和区人民政府的有关行政管理部门应当按照政府信息公开的要求，公开商品交易市场管理的法律、法规、规章、规范性文件、商品交易市场设置情况等信息，并为公众查阅信息提供方便。 -/
def norm_4f1af66b8aff_8 : Norm := ⟨"市和区人民政府的有关行政管理部门", "按照政府信息公开的要求，公开商品交易市场管理的法律、法规、规章、规范性文件、商品交易市场设置情况等信息，并为公众查阅信息提供方便", .require⟩
theorem cases_4f1af66b8aff_8 : Cases norm_4f1af66b8aff_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市场监管和消防等行政管理部门应当建立巡查制度，并按照各自的职责对商品交易市场进行监督管理。 -/
def norm_4f1af66b8aff_10 : Norm := ⟨"市场监管和消防等行政管理部门", "建立巡查制度，并按照各自的职责对商品交易市场进行监督管理", .require⟩
theorem cases_4f1af66b8aff_10 : Cases norm_4f1af66b8aff_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市场监督管理部门应当对商品交易市场内依法强制检定的计量器具实行监督检查。 -/
def norm_4f1af66b8aff_11 : Norm := ⟨"市场监督管理部门", "对商品交易市场内依法强制检定的计量器具实行监督检查", .require⟩
theorem cases_4f1af66b8aff_11 : Cases norm_4f1af66b8aff_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　以零售为主的食用农产品市场的市场经营管理者应当在场内划定不少于本市场营业面积百分之五的专用区域，用于农民出售自产自销的食用农产品。 -/
def norm_4f1af66b8aff_16 : Norm := ⟨"以零售为主的食用农产品市场的市场经营管理者", "在场内划定不少于本市场营业面积百分之五的专用区域，用于农民出售自产自销的食用农产品", .require⟩
theorem cases_4f1af66b8aff_16 : Cases norm_4f1af66b8aff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市场经营管理者应当核验进场经营者的营业执照、税务登记证和各类经营许可证。 -/
def norm_4f1af66b8aff_18 : Norm := ⟨"市场经营管理者", "核验进场经营者的营业执照、税务登记证和各类经营许可证", .require⟩
theorem cases_4f1af66b8aff_18 : Cases norm_4f1af66b8aff_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场经营管理者应当督促场内经营者遵守有关法律规定和市场管理制度，增强诚信服务、文明经商的意识，倡导良好的经营风尚和商业道德。 -/
def norm_4f1af66b8aff_19 : Norm := ⟨"市场经营管理者", "督促场内经营者遵守有关法律规定和市场管理制度，增强诚信服务、文明经商的意识，倡导良好的经营风尚和商业道德", .require⟩
theorem cases_4f1af66b8aff_19 : Cases norm_4f1af66b8aff_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市场经营管理者应当维护市场内各项经营设施以及消防、环卫和安保等设施，确保相关设施处于完好状态，及时消除各类安全隐患。 -/
def norm_4f1af66b8aff_20 : Norm := ⟨"市场经营管理者", "维护市场内各项经营设施以及消防、环卫和安保等设施，确保相关设施处于完好状态，及时消除各类安全隐患", .require⟩
theorem cases_4f1af66b8aff_20 : Cases norm_4f1af66b8aff_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市场经营管理者应当对场内使用的、属于强制检定范围内的计量器具登记造册，并组织场内经营者向指定的计量检定机构申请周期检定，督促场内经营者依法正确使用、维护计量器具。 -/
def norm_4f1af66b8aff_21 : Norm := ⟨"市场经营管理者", "对场内使用的、属于强制检定范围内的计量器具登记造册，并组织场内经营者向指定的计量检定机构申请周期检定，督促场内经营者依法正确使用、维护计量器具", .require⟩
theorem cases_4f1af66b8aff_21 : Cases norm_4f1af66b8aff_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市场经营管理者应当在场内显著位置悬挂其企业营业执照、税务登记证以及有关许可证明，并在场内显著位置设立公示牌，公布市场管理制度以及消费者权益投诉受理机构的地址和电话。 -/
def norm_4f1af66b8aff_22 : Norm := ⟨"市场经营管理者", "在场内显著位置悬挂其企业营业执照、税务登记证以及有关许可证明，并在场内显著位置设立公示牌，公布市场管理制度以及消费者权益投诉受理机构的地址和电话", .require⟩
theorem cases_4f1af66b8aff_22 : Cases norm_4f1af66b8aff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　场内经营者应当信守承诺、公平竞争、合法经营，并按照规定在经营场所的显著位置悬挂相关证照。 -/
def norm_4f1af66b8aff_25 : Norm := ⟨"场内经营者", "信守承诺、公平竞争、合法经营，并按照规定在经营场所的显著位置悬挂相关证照", .require⟩
theorem cases_4f1af66b8aff_25 : Cases norm_4f1af66b8aff_25 .aligned .opposed := obligation _ _

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
-/
/- 原文节选　第八条　行业协会应当加强行业自律，督促企业执行限制商品过度包装的法律法规、标准规范，引导企业就包装物减量等向社会公开作出承诺，推动开展包装物减量工作。 -/
def norm_53a8a738416f_8 : Norm := ⟨"行业协会", "加强行业自律，督促企业执行限制商品过度包装的法律法规、标准规范，引导企业就包装物减量等向社会公开作出承诺，推动开展包装物减量工作", .require⟩
theorem cases_53a8a738416f_8 : Cases norm_53a8a738416f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市市场监督管理部门应当在其政府网站上公布国家和本市制定的限制商品过度包装标准和规范，方便公众查询。 -/
def norm_53a8a738416f_10 : Norm := ⟨"市市场监督管理部门", "在其政府网站上公布国家和本市制定的限制商品过度包装标准和规范，方便公众查询", .require⟩
theorem cases_53a8a738416f_10 : Cases norm_53a8a738416f_10 .aligned .opposed := obligation _ _

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
-/
/- 原文节选　第九条　国家机关应当根据各自的工作性质和特点，结合在职学习和业务培训，通过举办国防知识讲座、形势报告等方式，开展国防教育。 -/
def norm_0da91c4e8402_9 : Norm := ⟨"国家机关", "根据各自的工作性质和特点，结合在职学习和业务培训，通过举办国防知识讲座、形势报告等方式，开展国防教育", .require⟩
theorem cases_0da91c4e8402_9 : Cases norm_0da91c4e8402_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　普通高中和中等职业学校应当在有关课程中安排专门的国防教育内容，并通过组织开展军事训练、举办国防知识讲座等方式，对学生进行国防教育，使其掌握相应的国防知识与技能。 -/
def norm_0da91c4e8402_11 : Norm := ⟨"普通高中和中等职业学校", "在有关课程中安排专门的国防教育内容，并通过组织开展军事训练、举办国防知识讲座等方式，对学生进行国防教育，使其掌握相应的国防知识与技能", .require⟩
theorem cases_0da91c4e8402_11 : Cases norm_0da91c4e8402_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　高等学校应当通过设置适当的国防教育课程、组织开展军事训练等方式，对学生进行全面系统的国防教育，使其掌握相应的国防知识与技能。 -/
def norm_0da91c4e8402_12 : Norm := ⟨"高等学校", "通过设置适当的国防教育课程、组织开展军事训练等方式，对学生进行全面系统的国防教育，使其掌握相应的国防知识与技能", .require⟩
theorem cases_0da91c4e8402_12 : Cases norm_0da91c4e8402_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当在全民国防教育日采取举办形势报告会、知识竞赛、文艺演出、参观国防教育基地或者纪念地、试鸣防空警报、组织军事体验活动等形式，集中开展国防教育宣传活动。 -/
def norm_0da91c4e8402_16 : Norm := ⟨"各级人民政府", "在全民国防教育日采取举办形势报告会、知识竞赛、文艺演出、参观国防教育基地或者纪念地、试鸣防空警报、组织军事体验活动等形式，集中开展国防教育宣传活动", .require⟩
theorem cases_0da91c4e8402_16 : Cases norm_0da91c4e8402_16 .aligned .opposed := obligation _ _

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
-/
/- 原文节选　第五条　本市各级人民政府应当对本行政区域土壤污染防治和安全利用负责。 -/
def norm_8b94bdea824c_5 : Norm := ⟨"本市各级人民政府", "对本行政区域土壤污染防治和安全利用负责", .require⟩
theorem cases_8b94bdea824c_5 : Cases norm_8b94bdea824c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市生态环境部门应当会同农业农村、规划资源、绿化市容、水务等部门按照国家和本市有关规定，设置土壤环境监测站（点），健全土壤环境监测网络。 -/
def norm_8b94bdea824c_15 : Norm := ⟨"市生态环境部门", "会同农业农村、规划资源、绿化市容、水务等部门按照国家和本市有关规定，设置土壤环境监测站（点），健全土壤环境监测网络", .require⟩
theorem cases_8b94bdea824c_15 : Cases norm_8b94bdea824c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　企业事业单位和其他生产经营者应当采取有效措施，减少大气污染物、水污染物、固体废物等污染物的排放，加强多种污染物协同治理，避免土壤受到污染。 -/
def norm_8b94bdea824c_19 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，减少大气污染物、水污染物、固体废物等污染物的排放，加强多种污染物协同治理，避免土壤受到污染", .require⟩
theorem cases_8b94bdea824c_19 : Cases norm_8b94bdea824c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　区生态环境部门应当按照规定，根据有毒有害物质排放等情况，拟订本行政区域土壤污染重点监管单位名录，报市生态环境部门审核后统一向社会公开，并适时更新。 -/
def norm_8b94bdea824c_20 : Norm := ⟨"区生态环境部门", "按照规定，根据有毒有害物质排放等情况，拟订本行政区域土壤污染重点监管单位名录，报市生态环境部门审核后统一向社会公开，并适时更新", .require⟩
theorem cases_8b94bdea824c_20 : Cases norm_8b94bdea824c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　土壤污染重点监管单位应当依法履行有毒有害物质排放控制、土壤及地下水污染隐患排查、自行监测等义务，并按照规定向区生态环境部门报告。 -/
def norm_8b94bdea824c_21 : Norm := ⟨"土壤污染重点监管单位", "依法履行有毒有害物质排放控制、土壤及地下水污染隐患排查、自行监测等义务，并按照规定向区生态环境部门报告", .require⟩
theorem cases_8b94bdea824c_21 : Cases norm_8b94bdea824c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　产业园区管理机构应当将土壤污染防治工作纳入园区环境保护责任制度，定期开展园区内土壤及地下水监测，督促园区内企业落实土壤及地下水污染防治措施，并在企业搬迁或者关闭时督促其做好残留污染物的安全清理处置。 -/
def norm_8b94bdea824c_22 : Norm := ⟨"产业园区管理机构", "将土壤污染防治工作纳入园区环境保护责任制度，定期开展园区内土壤及地下水监测，督促园区内企业落实土壤及地下水污染防治措施，并在企业搬迁或者关闭时督促其做好残留污染物的安全清理处置", .require⟩
theorem cases_8b94bdea824c_22 : Cases norm_8b94bdea824c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市农业农村部门应当指导农药包装废弃物、废弃农用薄膜等农业固体废物回收网络的建设。 -/
def norm_8b94bdea824c_26 : Norm := ⟨"市农业农村部门", "指导农药包装废弃物、废弃农用薄膜等农业固体废物回收网络的建设", .require⟩
theorem cases_8b94bdea824c_26 : Cases norm_8b94bdea824c_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　区人民政府应当依法将符合条件的优先保护类耕地划为永久基本农田，实行严格保护。 -/
def norm_8b94bdea824c_39 : Norm := ⟨"区人民政府", "依法将符合条件的优先保护类耕地划为永久基本农田，实行严格保护", .require⟩
theorem cases_8b94bdea824c_39 : Cases norm_8b94bdea824c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生态环境部门应当会同规划资源、农业农村、住房城乡建设管理、绿化市容等部门建立健全土壤污染防治联动监管机制，在土壤污染状况调查和监测、跨部门联合评审、农用地复垦、建设用地污染地块再开发准入和暂不开发利用污染地块的管理等方面加强协作，提高土壤污染防治效率。 -/
def norm_8b94bdea824c_43 : Norm := ⟨"生态环境部门", "会同规划资源、农业农村、住房城乡建设管理、绿化市容等部门建立健全土壤污染防治联动监管机制，在土壤污染状况调查和监测、跨部门联合评审、农用地复垦、建设用地污染地块再开发准入和暂不开发利用污染地块的管理等方面加强协作，提高土壤污染防治效率", .require⟩
theorem cases_8b94bdea824c_43 : Cases norm_8b94bdea824c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市生态环境部门和其他负有土壤污染防治监督管理职责的部门应当按照国家和本市有关规定，将从事土壤污染风险管控和修复活动的单位和个人的执业情况，纳入信用系统建立信用记录，将违法信息记入社会诚信档案，并纳入全国信用信息共享平台、国家企业信用信息公示系统和本市公共信用信息服务平台，向社会公布。 -/
def norm_8b94bdea824c_47 : Norm := ⟨"市生态环境部门和其他负有土壤污染防治监督管理职责的部门", "按照国家和本市有关规定，将从事土壤污染风险管控和修复活动的单位和个人的执业情况，纳入信用系统建立信用记录，将违法信息记入社会诚信档案，并纳入全国信用信息共享平台、国家企业信用信息公示系统和本市公共信用信息服务平台，向社会公布", .require⟩
theorem cases_8b94bdea824c_47 : Cases norm_8b94bdea824c_47 .aligned .opposed := obligation _ _

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
-/
/- 原文节选　第九条　市规划资源行政管理部门应当组织编制本市地下空间总体规划，作为专项规划纳入城市总体规划，并向社会公布。 -/
def norm_4e0a855a74b7_9 : Norm := ⟨"市规划资源行政管理部门", "组织编制本市地下空间总体规划，作为专项规划纳入城市总体规划，并向社会公布", .require⟩
theorem cases_4e0a855a74b7_9 : Cases norm_4e0a855a74b7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　规划资源行政管理部门应当会同建设行政管理部门根据控制性详细规划和相关专项规划，结合城市道路、公路的建设，制定地下管线综合规划。 -/
def norm_4e0a855a74b7_12 : Norm := ⟨"规划资源行政管理部门", "会同建设行政管理部门根据控制性详细规划和相关专项规划，结合城市道路、公路的建设，制定地下管线综合规划", .require⟩
theorem cases_4e0a855a74b7_12 : Cases norm_4e0a855a74b7_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　规划资源行政管理部门应当根据控制性详细规划核定地下建设项目的规划条件。 -/
def norm_4e0a855a74b7_21 : Norm := ⟨"规划资源行政管理部门", "根据控制性详细规划核定地下建设项目的规划条件", .require⟩
theorem cases_4e0a855a74b7_21 : Cases norm_4e0a855a74b7_21 .aligned .opposed := obligation _ _

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
-/
/- 原文节选　第四条　市人民政府应当在国家金融稳定发展委员会的指导和监督下，建立金融工作议事协调机制，完善地方金融监督管理体系，落实地方金融监督管理职责，统筹本市金融改革发展、金融风险防范等重大事项。 -/
def norm_973b23b2ff80_4 : Norm := ⟨"市人民政府", "在国家金融稳定发展委员会的指导和监督下，建立金融工作议事协调机制，完善地方金融监督管理体系，落实地方金融监督管理职责，统筹本市金融改革发展、金融风险防范等重大事项", .require⟩
theorem cases_973b23b2ff80_4 : Cases norm_973b23b2ff80_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当完善上海国际金融中心建设规划，支持金融市场体系建设、金融要素资源集聚，推进金融对外开放，激发金融创新活力，优化金融发展环境，进一步强化全球金融资源配置功能，提升辐射力与影响力。 -/
def norm_973b23b2ff80_7 : Norm := ⟨"市人民政府", "完善上海国际金融中心建设规划，支持金融市场体系建设、金融要素资源集聚，推进金融对外开放，激发金融创新活力，优化金融发展环境，进一步强化全球金融资源配置功能，提升辐射力与影响力", .require⟩
theorem cases_973b23b2ff80_7 : Cases norm_973b23b2ff80_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　地方金融组织应当完善组织治理结构，按照国家和本市有关规定，建立健全并严格遵守风险管理、内部控制、资产质量、风险准备、信息披露、关联交易、营销宣传等业务规则和管理制度。 -/
def norm_973b23b2ff80_11 : Norm := ⟨"地方金融组织", "完善组织治理结构，按照国家和本市有关规定，建立健全并严格遵守风险管理、内部控制、资产质量、风险准备、信息披露、关联交易、营销宣传等业务规则和管理制度", .require⟩
theorem cases_973b23b2ff80_11 : Cases norm_973b23b2ff80_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市地方金融监管部门应当在风险可控的基础上，采取与地方金融组织创新发展相适应的监督管理措施，针对不同业态的性质、特点制定和实施相应的监管细则和监管标准。 -/
def norm_973b23b2ff80_19 : Norm := ⟨"市地方金融监管部门", "在风险可控的基础上，采取与地方金融组织创新发展相适应的监督管理措施，针对不同业态的性质、特点制定和实施相应的监管细则和监管标准", .require⟩
theorem cases_973b23b2ff80_19 : Cases norm_973b23b2ff80_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　地方金融管理部门应当每年制定地方金融组织监督检查计划，对地方金融组织的经营活动实施监督检查。 -/
def norm_973b23b2ff80_20 : Norm := ⟨"地方金融管理部门", "每年制定地方金融组织监督检查计划，对地方金融组织的经营活动实施监督检查", .require⟩
theorem cases_973b23b2ff80_20 : Cases norm_973b23b2ff80_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市地方金融监管部门应当综合现场检查和非现场监管的情况，对地方金融组织开展监管评级。 -/
def norm_973b23b2ff80_24 : Norm := ⟨"市地方金融监管部门", "综合现场检查和非现场监管的情况，对地方金融组织开展监管评级", .require⟩
theorem cases_973b23b2ff80_24 : Cases norm_973b23b2ff80_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市地方金融监管部门应当建立地方金融组织的信用档案，依法将地方金融组织及其从业人员的信用信息向本市公共信用信息服务平台归集，同时报送金融信用信息基础数据库。 -/
def norm_973b23b2ff80_26 : Norm := ⟨"市地方金融监管部门", "建立地方金融组织的信用档案，依法将地方金融组织及其从业人员的信用信息向本市公共信用信息服务平台归集，同时报送金融信用信息基础数据库", .require⟩
theorem cases_973b23b2ff80_26 : Cases norm_973b23b2ff80_26 .aligned .opposed := obligation _ _

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
-/
/- 原文节选　第三条　市和区人民政府应当加强对地面沉降防治工作的领导，组织有关部门采取措施，做好地面沉降防治工作。 -/
def norm_655bb45f217c_3 : Norm := ⟨"市和区人民政府", "加强对地面沉降防治工作的领导，组织有关部门采取措施，做好地面沉降防治工作", .require⟩
theorem cases_655bb45f217c_3 : Cases norm_655bb45f217c_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和区人民政府及其有关部门应当鼓励和支持地面沉降防治的科学技术研究，开展宣传教育，普及地面沉降防治的科学知识和防灾减灾等常识。 -/
def norm_655bb45f217c_5 : Norm := ⟨"市和区人民政府及其有关部门", "鼓励和支持地面沉降防治的科学技术研究，开展宣传教育，普及地面沉降防治的科学知识和防灾减灾等常识", .require⟩
theorem cases_655bb45f217c_5 : Cases norm_655bb45f217c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和区人民政府及其有关部门应当按照有关防灾应急预案的要求，及时处置因地面沉降引发的地质灾害事故，采取工程治理或者搬迁避让措施，保证受灾居民的生命和财产安全。 -/
def norm_655bb45f217c_6 : Norm := ⟨"市和区人民政府及其有关部门", "按照有关防灾应急预案的要求，及时处置因地面沉降引发的地质灾害事故，采取工程治理或者搬迁避让措施，保证受灾居民的生命和财产安全", .require⟩
theorem cases_655bb45f217c_6 : Cases norm_655bb45f217c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市规划资源行政管理部门应当结合本市地质环境状况，组织开展地面沉降调查，并通过政府网站等渠道发布本市年度区域性地面沉降的相关数据。 -/
def norm_655bb45f217c_7 : Norm := ⟨"市规划资源行政管理部门", "结合本市地质环境状况，组织开展地面沉降调查，并通过政府网站等渠道发布本市年度区域性地面沉降的相关数据", .require⟩
theorem cases_655bb45f217c_7 : Cases norm_655bb45f217c_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市规划资源行政管理部门应当会同市水务、住房城乡建设、交通行政管理部门编制地面沉降防治规划，经市人民政府批准后公布，并报自然资源部备案。 -/
def norm_655bb45f217c_9 : Norm := ⟨"市规划资源行政管理部门", "会同市水务、住房城乡建设、交通行政管理部门编制地面沉降防治规划，经市人民政府批准后公布，并报自然资源部备案", .require⟩
theorem cases_655bb45f217c_9 : Cases norm_655bb45f217c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市规划资源行政管理部门应当会同市水务、住房城乡建设、交通行政管理部门，根据地面沉降防治规划，编制地面沉降防治年度工作计划。 -/
def norm_655bb45f217c_10 : Norm := ⟨"市规划资源行政管理部门", "会同市水务、住房城乡建设、交通行政管理部门，根据地面沉降防治规划，编制地面沉降防治年度工作计划", .require⟩
theorem cases_655bb45f217c_10 : Cases norm_655bb45f217c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市规划资源行政管理部门应当根据城市总体规划、地面沉降防治规划，组织编制监测设施的布设方案。 -/
def norm_655bb45f217c_11 : Norm := ⟨"市规划资源行政管理部门", "根据城市总体规划、地面沉降防治规划，组织编制监测设施的布设方案", .require⟩
theorem cases_655bb45f217c_11 : Cases norm_655bb45f217c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市规划资源行政管理部门应当会同市水务、住房城乡建设、交通行政管理部门建立地面沉降监测网络，对土层形变以及地下水水位、水质等实施动态监测。 -/
def norm_655bb45f217c_12 : Norm := ⟨"市规划资源行政管理部门", "会同市水务、住房城乡建设、交通行政管理部门建立地面沉降监测网络，对土层形变以及地下水水位、水质等实施动态监测", .require⟩
theorem cases_655bb45f217c_12 : Cases norm_655bb45f217c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市规划资源行政管理部门应当会同市住房城乡建设、交通行政管理部门，根据本市地质条件以及地面沉降的发育和危害程度，制定分区地面沉降控制要求。 -/
def norm_655bb45f217c_21 : Norm := ⟨"市规划资源行政管理部门", "会同市住房城乡建设、交通行政管理部门，根据本市地质条件以及地面沉降的发育和危害程度，制定分区地面沉降控制要求", .require⟩
theorem cases_655bb45f217c_21 : Cases norm_655bb45f217c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　施工单位应当按照评审通过的深基坑工程设计方案与施工方案进行施工。 -/
def norm_655bb45f217c_25 : Norm := ⟨"施工单位", "按照评审通过的深基坑工程设计方案与施工方案进行施工", .require⟩
theorem cases_655bb45f217c_25 : Cases norm_655bb45f217c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市规划资源行政管理部门应当设立重大市政工程设施地面沉降预警标准，与运营单位共同建立地面沉降监测与安全预警机制，提高安全运营保障能力。 -/
def norm_655bb45f217c_28 : Norm := ⟨"市规划资源行政管理部门", "设立重大市政工程设施地面沉降预警标准，与运营单位共同建立地面沉降监测与安全预警机制，提高安全运营保障能力", .require⟩
theorem cases_655bb45f217c_28 : Cases norm_655bb45f217c_28 .aligned .opposed := obligation _ _

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
-/
/- 原文节选　第九条　各级人民政府和规划行政管理部门应当建立城乡规划工作的公众参与制度。 -/
def norm_f9563f9fdfd6_9 : Norm := ⟨"各级人民政府和规划行政管理部门", "建立城乡规划工作的公众参与制度", .require⟩
theorem cases_f9563f9fdfd6_9 : Cases norm_f9563f9fdfd6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_f9563f9fdfd6_10 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_f9563f9fdfd6_10 : Cases norm_f9563f9fdfd6_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区人民政府应当根据本地经济社会发展水平，量力而行，尊重群众意愿，按照先规划、后建设的原则，实施城乡规划。 -/
def norm_f9563f9fdfd6_25 : Norm := ⟨"市和区人民政府", "根据本地经济社会发展水平，量力而行，尊重群众意愿，按照先规划、后建设的原则，实施城乡规划", .require⟩
theorem cases_f9563f9fdfd6_25 : Cases norm_f9563f9fdfd6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当根据城市总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，报国务院备案。 -/
def norm_f9563f9fdfd6_26 : Norm := ⟨"市人民政府", "根据城市总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，报国务院备案", .require⟩
theorem cases_f9563f9fdfd6_26 : Cases norm_f9563f9fdfd6_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　设计单位必须按照城乡规划、规划管理技术规范和标准以及规划行政管理部门提出的规划条件进行建设工程设计。 -/
def norm_f9563f9fdfd6_41 : Norm := ⟨"设计单位", "按照城乡规划、规划管理技术规范和标准以及规划行政管理部门提出的规划条件进行建设工程设计", .require⟩
theorem cases_f9563f9fdfd6_41 : Cases norm_f9563f9fdfd6_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　建设单位和个人应当按照规划许可的要求进行建设，并自觉接受规划行政管理部门的监督检查。 -/
def norm_f9563f9fdfd6_51 : Norm := ⟨"建设单位和个人", "按照规划许可的要求进行建设，并自觉接受规划行政管理部门的监督检查", .require⟩
theorem cases_f9563f9fdfd6_51 : Cases norm_f9563f9fdfd6_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当对市规划行政管理部门和区人民政府的城乡规划工作进行监督检查。 -/
def norm_f9563f9fdfd6_52 : Norm := ⟨"市人民政府", "对市规划行政管理部门和区人民政府的城乡规划工作进行监督检查", .require⟩
theorem cases_f9563f9fdfd6_52 : Cases norm_f9563f9fdfd6_52 .aligned .opposed := obligation _ _

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
-/
/- 原文节选　第四条　市人民政府应当加强对本市城市更新工作的领导。 -/
def norm_6b4826a0ef79_4 : Norm := ⟨"市人民政府", "加强对本市城市更新工作的领导", .require⟩
theorem cases_6b4826a0ef79_4 : Cases norm_6b4826a0ef79_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市规划资源部门应当会同市发展改革、住房城乡建设管理、房屋管理、经济信息化、商务、交通、生态环境、绿化市容、水务、文化旅游、应急管理、民防、财政、科技、民政等部门，编制本市城市更新指引，报市人民政府审定后向社会发布，并定期更新。 -/
def norm_6b4826a0ef79_11 : Norm := ⟨"市规划资源部门", "会同市发展改革、住房城乡建设管理、房屋管理、经济信息化、商务、交通、生态环境、绿化市容、水务、文化旅游、应急管理、民防、财政、科技、民政等部门，编制本市城市更新指引，报市人民政府审定后向社会发布，并定期更新", .require⟩
theorem cases_6b4826a0ef79_11 : Cases norm_6b4826a0ef79_11 .aligned .opposed := obligation _ _

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
-/
/- 原文节选　第三条　市和区人民政府应当加强对城市管理综合行政执法工作的领导。 -/
def norm_36f69333fd7f_3 : Norm := ⟨"市和区人民政府", "加强对城市管理综合行政执法工作的领导", .require⟩
theorem cases_36f69333fd7f_3 : Cases norm_36f69333fd7f_3 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　有关行政管理部门应当履行管理职责，与城管执法部门以及街道办事处、乡镇人民政府加强协作，采取疏导措施，从源头上预防和减少违法行为的发生。 -/
def norm_36f69333fd7f_28 : Norm := ⟨"有关行政管理部门", "履行管理职责，与城管执法部门以及街道办事处、乡镇人民政府加强协作，采取疏导措施，从源头上预防和减少违法行为的发生", .require⟩
theorem cases_36f69333fd7f_28 : Cases norm_36f69333fd7f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和区人民政府应当采取措施推动城管执法部门以及街道办事处、乡镇人民政府和有关行政管理部门建立健全城市管理与执法信息共享机制，促进信息交流和资源共享。 -/
def norm_36f69333fd7f_33 : Norm := ⟨"市和区人民政府", "采取措施推动城管执法部门以及街道办事处、乡镇人民政府和有关行政管理部门建立健全城市管理与执法信息共享机制，促进信息交流和资源共享", .require⟩
theorem cases_36f69333fd7f_33 : Cases norm_36f69333fd7f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市和区人民政府应当不断加大城市管理综合行政执法科学技术的研发投入，推广先进科学技术手段在调查取证、检查检测等方面的普及运用。 -/
def norm_36f69333fd7f_34 : Norm := ⟨"市和区人民政府", "不断加大城市管理综合行政执法科学技术的研发投入，推广先进科学技术手段在调查取证、检查检测等方面的普及运用", .require⟩
theorem cases_36f69333fd7f_34 : Cases norm_36f69333fd7f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市城管执法部门应当建立全市统一的执法培训、岗位交流、督察考核、责任追究和评议考核等制度。 -/
def norm_36f69333fd7f_36 : Norm := ⟨"市城管执法部门", "建立全市统一的执法培训、岗位交流、督察考核、责任追究和评议考核等制度", .require⟩
theorem cases_36f69333fd7f_36 : Cases norm_36f69333fd7f_36 .aligned .opposed := obligation _ _

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
-/
/- 原文节选　第十三条　本市有关部门应当充分发挥中国国际进口博览会（以下简称进口博览会）对扩大开放的溢出效应，发挥进口博览会国际采购平台、投资促进平台、人文交流平台、开放合作平台作用，强化对进口博览会参展商对接服务，策划和开展贸易投资配套活动，推动进口博览会与投资促进活动协调联动。 -/
def norm_c9d2e14e3855_13 : Norm := ⟨"本市有关部门", "充分发挥中国国际进口博览会（以下简称进口博览会）对扩大开放的溢出效应，发挥进口博览会国际采购平台、投资促进平台、人文交流平台、开放合作平台作用，强化对进口博览会参展商对接服务，策划和开展贸易投资配套活动，推动进口博览会与投资促进活动协调联动", .require⟩
theorem cases_c9d2e14e3855_13 : Cases norm_c9d2e14e3855_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市商务部门应当会同有关部门定期编制外商投资指南、外商投资环境白皮书等指引，以中英文等语种公布，并及时更新。 -/
def norm_c9d2e14e3855_19 : Norm := ⟨"市商务部门", "会同有关部门定期编制外商投资指南、外商投资环境白皮书等指引，以中英文等语种公布，并及时更新", .require⟩
theorem cases_c9d2e14e3855_19 : Cases norm_c9d2e14e3855_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　本市有关部门应当建立健全内部管理制度，采取有效措施，保护履行职责过程中知悉的外国投资者、外商投资企业的商业秘密。 -/
def norm_c9d2e14e3855_30 : Norm := ⟨"本市有关部门", "建立健全内部管理制度，采取有效措施，保护履行职责过程中知悉的外国投资者、外商投资企业的商业秘密", .require⟩
theorem cases_c9d2e14e3855_30 : Cases norm_c9d2e14e3855_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　本市有关部门应当按照国家外商投资安全审查制度和工作要求，配合国家开展相关工作。 -/
def norm_c9d2e14e3855_44 : Norm := ⟨"本市有关部门", "按照国家外商投资安全审查制度和工作要求，配合国家开展相关工作", .require⟩
theorem cases_c9d2e14e3855_44 : Cases norm_c9d2e14e3855_44 .aligned .opposed := obligation _ _

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
-/
/- 原文节选　第四条　本市各级人民政府应当加强对大气环境保护工作的领导，将大气环境保护工作纳入国民经济和社会发展计划，合理规划、调整城乡发展和产业布局，保证环境保护资金投入，采取大气污染防治有效措施，加大生态建设和治理力度，保护和改善大气环境。 -/
def norm_8cf39f0bccc5_4 : Norm := ⟨"本市各级人民政府", "加强对大气环境保护工作的领导，将大气环境保护工作纳入国民经济和社会发展计划，合理规划、调整城乡发展和产业布局，保证环境保护资金投入，采取大气污染防治有效措施，加大生态建设和治理力度，保护和改善大气环境", .require⟩
theorem cases_8cf39f0bccc5_4 : Cases norm_8cf39f0bccc5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市生态环境部门应当会同有关部门，组织编制本市大气污染防治规划，报市人民政府批准后组织实施。 -/
def norm_8cf39f0bccc5_14 : Norm := ⟨"市生态环境部门", "会同有关部门，组织编制本市大气污染防治规划，报市人民政府批准后组织实施", .require⟩
theorem cases_8cf39f0bccc5_14 : Cases norm_8cf39f0bccc5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市生态环境部门应当根据国家核定的本市不同时期重点大气污染物排放总量和大气环境容量及社会经济发展水平，拟订本市不同时期重点大气污染物总量控制计划，报市人民政府批准后组织实施。 -/
def norm_8cf39f0bccc5_17 : Norm := ⟨"市生态环境部门", "根据国家核定的本市不同时期重点大气污染物排放总量和大气环境容量及社会经济发展水平，拟订本市不同时期重点大气污染物总量控制计划，报市人民政府批准后组织实施", .require⟩
theorem cases_8cf39f0bccc5_17 : Cases norm_8cf39f0bccc5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各单位应当加强对生产设施和污染物处理设施的保养、检修，采取措施防止大气污染事故的发生。 -/
def norm_8cf39f0bccc5_26 : Norm := ⟨"各单位", "加强对生产设施和污染物处理设施的保养、检修，采取措施防止大气污染事故的发生", .require⟩
theorem cases_8cf39f0bccc5_26 : Cases norm_8cf39f0bccc5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市生态环境部门应当会同市气象等相关部门根据大气环境质量状况，拟订本市环境空气质量重污染天气应急预案，报市人民政府批准后实施。 -/
def norm_8cf39f0bccc5_27 : Norm := ⟨"市生态环境部门", "会同市气象等相关部门根据大气环境质量状况，拟订本市环境空气质量重污染天气应急预案，报市人民政府批准后实施", .require⟩
theorem cases_8cf39f0bccc5_27 : Cases norm_8cf39f0bccc5_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市和区生态环境部门应当将企事业单位和其他生产经营者的大气环境违法信息纳入本市企业征信信息系统，定期向社会公布违法者名单。 -/
def norm_8cf39f0bccc5_34 : Norm := ⟨"市和区生态环境部门", "将企事业单位和其他生产经营者的大气环境违法信息纳入本市企业征信信息系统，定期向社会公布违法者名单", .require⟩
theorem cases_8cf39f0bccc5_34 : Cases norm_8cf39f0bccc5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市和区人民政府应当采取措施，合理控制能源消费总量，逐步削减煤炭消费总量，改进能源结构，推广清洁能源的生产和使用。 -/
def norm_8cf39f0bccc5_35 : Norm := ⟨"市和区人民政府", "采取措施，合理控制能源消费总量，逐步削减煤炭消费总量，改进能源结构，推广清洁能源的生产和使用", .require⟩
theorem cases_8cf39f0bccc5_35 : Cases norm_8cf39f0bccc5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市发展改革行政管理部门应当会同有关部门推进本市清洁能源建设，制定促进清洁能源发展、能源结构调整的相关政策。 -/
def norm_8cf39f0bccc5_36 : Norm := ⟨"市发展改革行政管理部门", "会同有关部门推进本市清洁能源建设，制定促进清洁能源发展、能源结构调整的相关政策", .require⟩
theorem cases_8cf39f0bccc5_36 : Cases norm_8cf39f0bccc5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　任何单位和个人不得制造、销售或者进口污染物排放超过规定排放标准的机动车和非道路移动机械。 -/
def norm_8cf39f0bccc5_38 : Norm := ⟨"任何单位和个人", "制造、销售或者进口污染物排放超过规定排放标准的机动车和非道路移动机械", .forbid⟩
theorem cases_8cf39f0bccc5_38 : Cases norm_8cf39f0bccc5_38 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　机动车排放检验机构应当依法通过计量认证，使用经依法检定合格的排放检验设备，并与生态环境部门联网，实现检验数据实时共享。 -/
def norm_8cf39f0bccc5_43 : Norm := ⟨"机动车排放检验机构", "依法通过计量认证，使用经依法检定合格的排放检验设备，并与生态环境部门联网，实现检验数据实时共享", .require⟩
theorem cases_8cf39f0bccc5_43 : Cases norm_8cf39f0bccc5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市和区人民政府应当优先发展公共交通，倡导和鼓励公众使用公共交通、自行车等方式出行。 -/
def norm_8cf39f0bccc5_49 : Norm := ⟨"市和区人民政府", "优先发展公共交通，倡导和鼓励公众使用公共交通、自行车等方式出行", .require⟩
theorem cases_8cf39f0bccc5_49 : Cases norm_8cf39f0bccc5_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市生态环境部门应当会同市市场监督管理等部门，制定本市重点行业挥发性有机物排放标准、技术规范。 -/
def norm_8cf39f0bccc5_52 : Norm := ⟨"市生态环境部门", "会同市市场监督管理等部门，制定本市重点行业挥发性有机物排放标准、技术规范", .require⟩
theorem cases_8cf39f0bccc5_52 : Cases norm_8cf39f0bccc5_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　建设单位应当将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_8cf39f0bccc5_55 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_8cf39f0bccc5_55 : Cases norm_8cf39f0bccc5_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民政府应当根据国家有关规定，与长三角区域相关省建立大气污染防治协调合作机制，定期协商区域内大气污染防治重大事项。 -/
def norm_8cf39f0bccc5_65 : Norm := ⟨"市人民政府", "根据国家有关规定，与长三角区域相关省建立大气污染防治协调合作机制，定期协商区域内大气污染防治重大事项", .require⟩
theorem cases_8cf39f0bccc5_65 : Cases norm_8cf39f0bccc5_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　市人民政府应当会同长三角区域相关省，及时组织实施机动车国家排放标准。 -/
def norm_8cf39f0bccc5_67 : Norm := ⟨"市人民政府", "会同长三角区域相关省，及时组织实施机动车国家排放标准", .require⟩
theorem cases_8cf39f0bccc5_67 : Cases norm_8cf39f0bccc5_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市交通行政管理部门应当与国家海事部门、长三角区域相关省有关部门加强协作，在本市逐步推进进入上海港的船舶使用低硫油，靠泊船舶采用岸基供电。 -/
def norm_8cf39f0bccc5_68 : Norm := ⟨"市交通行政管理部门", "与国家海事部门、长三角区域相关省有关部门加强协作，在本市逐步推进进入上海港的船舶使用低硫油，靠泊船舶采用岸基供电", .require⟩
theorem cases_8cf39f0bccc5_68 : Cases norm_8cf39f0bccc5_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　市人民政府应当会同长三角区域相关省，建立长三角区域重污染天气应急联动机制，及时通报预警和应急响应的有关信息，并可根据需要商请相关省、市采取相应的应对措施。 -/
def norm_8cf39f0bccc5_69 : Norm := ⟨"市人民政府", "会同长三角区域相关省，建立长三角区域重污染天气应急联动机制，及时通报预警和应急响应的有关信息，并可根据需要商请相关省、市采取相应的应对措施", .require⟩
theorem cases_8cf39f0bccc5_69 : Cases norm_8cf39f0bccc5_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　市生态环境等行政管理部门应当与长三角区域相关省有关部门建立沟通协调机制，对在省、市边界建设可能对相邻省、市大气环境产生影响的重大项目，及时通报有关信息。 -/
def norm_8cf39f0bccc5_70 : Norm := ⟨"市生态环境等行政管理部门", "与长三角区域相关省有关部门建立沟通协调机制，对在省、市边界建设可能对相邻省、市大气环境产生影响的重大项目，及时通报有关信息", .require⟩
theorem cases_8cf39f0bccc5_70 : Cases norm_8cf39f0bccc5_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　市生态环境部门应当加强与长三角相关省的大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合科研，推动节能减排、污染排放、产业准入和淘汰等方面环境标准的统一。 -/
def norm_8cf39f0bccc5_73 : Norm := ⟨"市生态环境部门", "加强与长三角相关省的大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合科研，推动节能减排、污染排放、产业准入和淘汰等方面环境标准的统一", .require⟩
theorem cases_8cf39f0bccc5_73 : Cases norm_8cf39f0bccc5_73 .aligned .opposed := obligation _ _

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
-/
/- 原文节选　第十七条　各级人民政府应当支持妇女联合会的工作。 -/
def norm_60170d42a2fb_17 : Norm := ⟨"各级人民政府", "支持妇女联合会的工作", .require⟩
theorem cases_60170d42a2fb_17 : Cases norm_60170d42a2fb_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当加强男女平等教育。 -/
def norm_60170d42a2fb_27 : Norm := ⟨"学校", "加强男女平等教育", .require⟩
theorem cases_60170d42a2fb_27 : Cases norm_60170d42a2fb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　用人单位应当定期为女职工安排妇科疾病、乳腺疾病检查以及妇女特殊需要的其他健康检查。 -/
def norm_60170d42a2fb_32 : Norm := ⟨"用人单位", "定期为女职工安排妇科疾病、乳腺疾病检查以及妇女特殊需要的其他健康检查", .require⟩
theorem cases_60170d42a2fb_32 : Cases norm_60170d42a2fb_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　人力资源和社会保障部门应当将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围。 -/
def norm_60170d42a2fb_43 : Norm := ⟨"人力资源和社会保障部门", "将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围", .require⟩
theorem cases_60170d42a2fb_43 : Cases norm_60170d42a2fb_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　用人单位应当执行法律、法规、规章以及国家和本市有关女职工劳动保护的规定，保障女职工的劳动安全和健康，遵守女职工禁忌从事的劳动范围的规定，采取必要措施预防女职工遭受职业病危害。 -/
def norm_60170d42a2fb_44 : Norm := ⟨"用人单位", "执行法律、法规、规章以及国家和本市有关女职工劳动保护的规定，保障女职工的劳动安全和健康，遵守女职工禁忌从事的劳动范围的规定，采取必要措施预防女职工遭受职业病危害", .require⟩
theorem cases_60170d42a2fb_44 : Cases norm_60170d42a2fb_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府和有关部门应当采取措施，按照有关规定为困难妇女提供就业创业支持等服务。 -/
def norm_60170d42a2fb_46 : Norm := ⟨"各级人民政府和有关部门", "采取措施，按照有关规定为困难妇女提供就业创业支持等服务", .require⟩
theorem cases_60170d42a2fb_46 : Cases norm_60170d42a2fb_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府和有关部门应当增加普惠性托育服务供给，提供家庭科学育儿指导服务。 -/
def norm_60170d42a2fb_48 : Norm := ⟨"各级人民政府和有关部门", "增加普惠性托育服务供给，提供家庭科学育儿指导服务", .require⟩
theorem cases_60170d42a2fb_48 : Cases norm_60170d42a2fb_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府及相关部门应当把妇女权益保障作为家庭教育工作的重要内容，为家庭提供婚姻家庭教育指导服务，引导建立平等、和睦、文明的婚姻家庭关系。 -/
def norm_60170d42a2fb_54 : Norm := ⟨"各级人民政府及相关部门", "把妇女权益保障作为家庭教育工作的重要内容，为家庭提供婚姻家庭教育指导服务，引导建立平等、和睦、文明的婚姻家庭关系", .require⟩
theorem cases_60170d42a2fb_54 : Cases norm_60170d42a2fb_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级人民政府和有关部门应当把预防和制止家庭暴力工作纳入本地区、本单位平安建设工作范围。 -/
def norm_60170d42a2fb_58 : Norm := ⟨"各级人民政府和有关部门", "把预防和制止家庭暴力工作纳入本地区、本单位平安建设工作范围", .require⟩
theorem cases_60170d42a2fb_58 : Cases norm_60170d42a2fb_58 .aligned .opposed := obligation _ _

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
-/
/- 原文节选　第五条　各级人民政府应当将学前教育与托育服务纳入本级国民经济和社会发展规划，并将相关重点工作纳入为民办实事项目予以推进。 -/
def norm_c1af9d7fab8a_5 : Norm := ⟨"各级人民政府", "将学前教育与托育服务纳入本级国民经济和社会发展规划，并将相关重点工作纳入为民办实事项目予以推进", .require⟩
theorem cases_c1af9d7fab8a_5 : Cases norm_c1af9d7fab8a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区人民政府应当统筹协调社区托育点的建设和管理工作。 -/
def norm_c1af9d7fab8a_16 : Norm := ⟨"区人民政府", "统筹协调社区托育点的建设和管理工作", .require⟩
theorem cases_c1af9d7fab8a_16 : Cases norm_c1af9d7fab8a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　幼儿园和托育机构应当按照国家和本市有关选址要求，设置在空气流通、日照充足、交通方便、基础设施完善，符合卫生、环保、抗震、消防、疏散等要求的安全区域内。 -/
def norm_c1af9d7fab8a_17 : Norm := ⟨"幼儿园和托育机构", "按照国家和本市有关选址要求，设置在空气流通、日照充足、交通方便、基础设施完善，符合卫生、环保、抗震、消防、疏散等要求的安全区域内", .require⟩
theorem cases_c1af9d7fab8a_17 : Cases norm_c1af9d7fab8a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　幼儿园和托育机构应当依法建立健全财务、会计及资产管理制度，严格经费管理，提高经费使用效益。 -/
def norm_c1af9d7fab8a_25 : Norm := ⟨"幼儿园和托育机构", "依法建立健全财务、会计及资产管理制度，严格经费管理，提高经费使用效益", .require⟩
theorem cases_c1af9d7fab8a_25 : Cases norm_c1af9d7fab8a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　幼儿园和托育机构应当建立健全安全保卫、消防、设施设备、食品药品等安全管理制度和安全责任制度，完善物防、技防设施设备，定期开展安全教育培训、安全检查和应急演练，及时消除安全隐患，保障儿童在园在托期间的人身安全。 -/
def norm_c1af9d7fab8a_29 : Norm := ⟨"幼儿园和托育机构", "建立健全安全保卫、消防、设施设备、食品药品等安全管理制度和安全责任制度，完善物防、技防设施设备，定期开展安全教育培训、安全检查和应急演练，及时消除安全隐患，保障儿童在园在托期间的人身安全", .require⟩
theorem cases_c1af9d7fab8a_29 : Cases norm_c1af9d7fab8a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　幼儿园和托育机构应当配备并使用符合国家和本市有关要求的设施设备、玩教具，以及儿童图画书、教师指导用书等教育教学、保育活动资料。 -/
def norm_c1af9d7fab8a_33 : Norm := ⟨"幼儿园和托育机构", "配备并使用符合国家和本市有关要求的设施设备、玩教具，以及儿童图画书、教师指导用书等教育教学、保育活动资料", .require⟩
theorem cases_c1af9d7fab8a_33 : Cases norm_c1af9d7fab8a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　幼儿园和托育机构应当经常与父母或者其他监护人交流儿童身心发展状况，指导家庭开展科学育儿。 -/
def norm_c1af9d7fab8a_35 : Norm := ⟨"幼儿园和托育机构", "经常与父母或者其他监护人交流儿童身心发展状况，指导家庭开展科学育儿", .require⟩
theorem cases_c1af9d7fab8a_35 : Cases norm_c1af9d7fab8a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　学前教育与托育服务保育教育从业人员应当热爱学前教育事业与托育服务工作，尊重、爱护和平等对待儿童，遵循儿童发展规律，潜心培幼育人，不断提高专业素养和职业技能。 -/
def norm_c1af9d7fab8a_38 : Norm := ⟨"学前教育与托育服务保育教育从业人员", "热爱学前教育事业与托育服务工作，尊重、爱护和平等对待儿童，遵循儿童发展规律，潜心培幼育人，不断提高专业素养和职业技能", .require⟩
theorem cases_c1af9d7fab8a_38 : Cases norm_c1af9d7fab8a_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　幼儿园和托育机构应当按照国家有关规定，保障教师、保育人员及其他从业人员的工资福利和待遇，依法为其缴纳社会保险和住房公积金，改善工作和生活条件。 -/
def norm_c1af9d7fab8a_40 : Norm := ⟨"幼儿园和托育机构", "按照国家有关规定，保障教师、保育人员及其他从业人员的工资福利和待遇，依法为其缴纳社会保险和住房公积金，改善工作和生活条件", .require⟩
theorem cases_c1af9d7fab8a_40 : Cases norm_c1af9d7fab8a_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　教育部门应当加强幼儿园和托育机构安全风险防控体系建设，会同公安、应急管理等部门指导监督幼儿园和托育机构落实安全管理责任，及时排查和消除安全隐患。 -/
def norm_c1af9d7fab8a_56 : Norm := ⟨"教育部门", "加强幼儿园和托育机构安全风险防控体系建设，会同公安、应急管理等部门指导监督幼儿园和托育机构落实安全管理责任，及时排查和消除安全隐患", .require⟩
theorem cases_c1af9d7fab8a_56 : Cases norm_c1af9d7fab8a_56 .aligned .opposed := obligation _ _

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
-/
/- 原文节选　第六条　市人民政府应当加强对安全生产工作的领导，将安全生产工作纳入经济社会发展全局，建立和完善安全生产监管体系、责任制度和巡查制度。 -/
def norm_52431c4bad2c_6 : Norm := ⟨"市人民政府", "加强对安全生产工作的领导，将安全生产工作纳入经济社会发展全局，建立和完善安全生产监管体系、责任制度和巡查制度", .require⟩
theorem cases_52431c4bad2c_6 : Cases norm_52431c4bad2c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　负有安全生产监督管理职责的部门应当根据生产经营单位上报的安全风险、事故隐患信息和执法监管等信息进行分析研判。 -/
def norm_52431c4bad2c_17 : Norm := ⟨"负有安全生产监督管理职责的部门", "根据生产经营单位上报的安全风险、事故隐患信息和执法监管等信息进行分析研判", .require⟩
theorem cases_52431c4bad2c_17 : Cases norm_52431c4bad2c_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　负有安全生产监督管理职责的部门应当根据行业、领域的实际情况，组织相关专业机构或者专家定期开展安全风险评估，加强对复合风险、潜在风险、风险耦合、风险周期等开展研究。 -/
def norm_52431c4bad2c_18 : Norm := ⟨"负有安全生产监督管理职责的部门", "根据行业、领域的实际情况，组织相关专业机构或者专家定期开展安全风险评估，加强对复合风险、潜在风险、风险耦合、风险周期等开展研究", .require⟩
theorem cases_52431c4bad2c_18 : Cases norm_52431c4bad2c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　负有安全生产监督管理职责的部门应当根据国家和本市有关规定，建立重大危险源监测预警系统，对重大危险源监控异样情形进行提示、汇总和分析，并作为采取后续监管措施的参考。 -/
def norm_52431c4bad2c_21 : Norm := ⟨"负有安全生产监督管理职责的部门", "根据国家和本市有关规定，建立重大危险源监测预警系统，对重大危险源监控异样情形进行提示、汇总和分析，并作为采取后续监管措施的参考", .require⟩
theorem cases_52431c4bad2c_21 : Cases norm_52431c4bad2c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府及其有关部门应当采取多种形式，运用融媒体手段和平台，增强全社会的安全生产意识，定期组织应急救援演练，提升事故预防、自救互救的能力。 -/
def norm_52431c4bad2c_24 : Norm := ⟨"各级人民政府及其有关部门", "采取多种形式，运用融媒体手段和平台，增强全社会的安全生产意识，定期组织应急救援演练，提升事故预防、自救互救的能力", .require⟩
theorem cases_52431c4bad2c_24 : Cases norm_52431c4bad2c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府及其有关部门应当加强安全生产法律、法规和安全生产知识的宣传教育。 -/
def norm_52431c4bad2c_25 : Norm := ⟨"各级人民政府及其有关部门", "加强安全生产法律、法规和安全生产知识的宣传教育", .require⟩
theorem cases_52431c4bad2c_25 : Cases norm_52431c4bad2c_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　生产经营单位的安全生产管理机构和安全生产管理人员应当履行法律、法规和规章规定的安全生产职责。 -/
def norm_52431c4bad2c_40 : Norm := ⟨"生产经营单位的安全生产管理机构和安全生产管理人员", "履行法律、法规和规章规定的安全生产职责", .require⟩
theorem cases_52431c4bad2c_40 : Cases norm_52431c4bad2c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　生产经营单位应当按照发生生产安全事故的可能性及其后果的严重程度，开展安全风险分级管控。 -/
def norm_52431c4bad2c_45 : Norm := ⟨"生产经营单位", "按照发生生产安全事故的可能性及其后果的严重程度，开展安全风险分级管控", .require⟩
theorem cases_52431c4bad2c_45 : Cases norm_52431c4bad2c_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　生产经营单位应当建立健全事故隐患排查治理制度，对事故隐患的排查、登记、报告、监控、治理、验收和资金保障等事项做出具体规定。 -/
def norm_52431c4bad2c_48 : Norm := ⟨"生产经营单位", "建立健全事故隐患排查治理制度，对事故隐患的排查、登记、报告、监控、治理、验收和资金保障等事项做出具体规定", .require⟩
theorem cases_52431c4bad2c_48 : Cases norm_52431c4bad2c_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　生产经营单位不得将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人。 -/
def norm_52431c4bad2c_52 : Norm := ⟨"生产经营单位", "将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人", .forbid⟩
theorem cases_52431c4bad2c_52 : Cases norm_52431c4bad2c_52 .opposed .aligned := prohibition _ _

/- 原文节选　第五十五条　生产经营单位应当为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用。 -/
def norm_52431c4bad2c_55 : Norm := ⟨"生产经营单位", "为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用", .require⟩
theorem cases_52431c4bad2c_55 : Cases norm_52431c4bad2c_55 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　生产经营单位应当制定生产安全事故应急救援预案，报负有安全生产监督管理职责的部门备案。 -/
def norm_52431c4bad2c_74 : Norm := ⟨"生产经营单位", "制定生产安全事故应急救援预案，报负有安全生产监督管理职责的部门备案", .require⟩
theorem cases_52431c4bad2c_74 : Cases norm_52431c4bad2c_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　生产经营单位应当按照国家和本市有关规定，根据本单位可能发生的生产安全事故的特点和危害，配备必要的灭火、排水、通风以及危险物品稀释、掩埋、收集等应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转。 -/
def norm_52431c4bad2c_77 : Norm := ⟨"生产经营单位", "按照国家和本市有关规定，根据本单位可能发生的生产安全事故的特点和危害，配备必要的灭火、排水、通风以及危险物品稀释、掩埋、收集等应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转", .require⟩
theorem cases_52431c4bad2c_77 : Cases norm_52431c4bad2c_77 .aligned .opposed := obligation _ _

/- 原文节选　第八十二条　负有安全生产监督管理职责的部门应当按照职责分工，统计分析本行业、领域生产安全事故情况、事故规律，完善事故预防机制，并定期通报同级应急管理部门。 -/
def norm_52431c4bad2c_82 : Norm := ⟨"负有安全生产监督管理职责的部门", "按照职责分工，统计分析本行业、领域生产安全事故情况、事故规律，完善事故预防机制，并定期通报同级应急管理部门", .require⟩
theorem cases_52431c4bad2c_82 : Cases norm_52431c4bad2c_82 .aligned .opposed := obligation _ _

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
-/
/- 原文节选　第三条　各级人民政府应当加强对安置帮教工作的领导，将其纳入国民经济和社会发展规划，并将安置帮教工作经费纳入同级财政预算。 -/
def norm_892a2dba3afb_3 : Norm := ⟨"各级人民政府", "加强对安置帮教工作的领导，将其纳入国民经济和社会发展规划，并将安置帮教工作经费纳入同级财政预算", .require⟩
theorem cases_892a2dba3afb_3 : Cases norm_892a2dba3afb_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公安机关应当按照国家和本市户籍、居住管理等规定，办理刑释解矫人员的户口或者居住证明的登记、变更等手续。 -/
def norm_892a2dba3afb_9 : Norm := ⟨"公安机关", "按照国家和本市户籍、居住管理等规定，办理刑释解矫人员的户口或者居住证明的登记、变更等手续", .require⟩
theorem cases_892a2dba3afb_9 : Cases norm_892a2dba3afb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　司法行政部门应当会同有关部门和单位定期对刑释解矫人员的学习、生活、就业等情况进行分析、评估，开展针对性的帮助、服务。 -/
def norm_892a2dba3afb_14 : Norm := ⟨"司法行政部门", "会同有关部门和单位定期对刑释解矫人员的学习、生活、就业等情况进行分析、评估，开展针对性的帮助、服务", .require⟩
theorem cases_892a2dba3afb_14 : Cases norm_892a2dba3afb_14 .aligned .opposed := obligation _ _

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
-/
/- 原文节选　第七条　宗教团体应当依法接受政府相关部门的行政管理，按照各自的章程开展活动，协助政府贯彻执行有关宗教事务方面的法律、法规、规章和政策。 -/
def norm_d24e8c610dab_7 : Norm := ⟨"宗教团体", "依法接受政府相关部门的行政管理，按照各自的章程开展活动，协助政府贯彻执行有关宗教事务方面的法律、法规、规章和政策", .require⟩
theorem cases_d24e8c610dab_7 : Cases norm_d24e8c610dab_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　宗教团体应当建立健全规章制度，规范教务活动，组织或者协助宗教活动场所开展正常的宗教活动，引导宗教院校、宗教活动场所、宗教教职人员坚持独立自主自办原则，抵御境外势力利用宗教进行渗透，抵制商业化倾向。 -/
def norm_d24e8c610dab_8 : Norm := ⟨"宗教团体", "建立健全规章制度，规范教务活动，组织或者协助宗教活动场所开展正常的宗教活动，引导宗教院校、宗教活动场所、宗教教职人员坚持独立自主自办原则，抵御境外势力利用宗教进行渗透，抵制商业化倾向", .require⟩
theorem cases_d24e8c610dab_8 : Cases norm_d24e8c610dab_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　宗教团体应当坚持我国宗教中国化方向，引导宗教与社会主义社会相适应，开展宗教思想建设，对教义教规作出符合当代中国发展进步要求、符合中华传统优秀文化的阐释。 -/
def norm_d24e8c610dab_9 : Norm := ⟨"宗教团体", "坚持我国宗教中国化方向，引导宗教与社会主义社会相适应，开展宗教思想建设，对教义教规作出符合当代中国发展进步要求、符合中华传统优秀文化的阐释", .require⟩
theorem cases_d24e8c610dab_9 : Cases norm_d24e8c610dab_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　宗教团体应当加强宗教人士教育培养，通过宗教院校教育培养、国民教育和短期培训等途径，提高宗教教职人员综合素质，增强其国家意识、公民意识。 -/
def norm_d24e8c610dab_10 : Norm := ⟨"宗教团体", "加强宗教人士教育培养，通过宗教院校教育培养、国民教育和短期培训等途径，提高宗教教职人员综合素质，增强其国家意识、公民意识", .require⟩
theorem cases_d24e8c610dab_10 : Cases norm_d24e8c610dab_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市宗教团体应当履行办学主体责任，明确宗教院校的培养目标，指导其制定办学章程和课程设置计划，落实必要的办学资金和稳定的经费来源，为其开展教学任务提供必需的教学场所、设施设备，并为宗教院校专职教师提供必要的工作和生活保障。 -/
def norm_d24e8c610dab_15 : Norm := ⟨"市宗教团体", "履行办学主体责任，明确宗教院校的培养目标，指导其制定办学章程和课程设置计划，落实必要的办学资金和稳定的经费来源，为其开展教学任务提供必需的教学场所、设施设备，并为宗教院校专职教师提供必要的工作和生活保障", .require⟩
theorem cases_d24e8c610dab_15 : Cases norm_d24e8c610dab_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　区宗教事务部门应当根据本行政区域内信教公民合理宗教活动的需求以及相关宗教团体意见，提出宗教活动场所布局设置建议，经区人民政府同意后，报市宗教事务部门综合平衡全市情况提出意见，并由市、区规划管理部门统筹考虑纳入相应的城乡规划。 -/
def norm_d24e8c610dab_18 : Norm := ⟨"区宗教事务部门", "根据本行政区域内信教公民合理宗教活动的需求以及相关宗教团体意见，提出宗教活动场所布局设置建议，经区人民政府同意后，报市宗教事务部门综合平衡全市情况提出意见，并由市、区规划管理部门统筹考虑纳入相应的城乡规划", .require⟩
theorem cases_d24e8c610dab_18 : Cases norm_d24e8c610dab_18 .aligned .opposed := obligation _ _

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
-/
/- 原文节选　第七条　市和区人民政府应当合理配置义务教育资源，缩小城乡之间、区域之间、学校之间办学条件和办学水平的差距，促进义务教育均衡发展。 -/
def norm_3cfef4b3db1f_7 : Norm := ⟨"市和区人民政府", "合理配置义务教育资源，缩小城乡之间、区域之间、学校之间办学条件和办学水平的差距，促进义务教育均衡发展", .require⟩
theorem cases_3cfef4b3db1f_7 : Cases norm_3cfef4b3db1f_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和区人民政府及其教育行政部门应当推进实施素质教育。 -/
def norm_3cfef4b3db1f_8 : Norm := ⟨"市和区人民政府及其教育行政部门", "推进实施素质教育", .require⟩
theorem cases_3cfef4b3db1f_8 : Cases norm_3cfef4b3db1f_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和区人民政府应当将义务教育全面纳入财政保障范围，在财政预算中将义务教育经费单列。 -/
def norm_3cfef4b3db1f_20 : Norm := ⟨"市和区人民政府", "将义务教育全面纳入财政保障范围，在财政预算中将义务教育经费单列", .require⟩
theorem cases_3cfef4b3db1f_20 : Cases norm_3cfef4b3db1f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市各级人民政府应当按照义务教育管理体制和财政管理体制，加大对义务教育的投入，保证用于实施义务教育财政拨款的增长比例高于财政经常性收入的增长比例，保证按照在校学生人数平均的义务教育费用逐步增长，保证教职工工资和学生人均公用经费逐步增长。 -/
def norm_3cfef4b3db1f_22 : Norm := ⟨"本市各级人民政府", "按照义务教育管理体制和财政管理体制，加大对义务教育的投入，保证用于实施义务教育财政拨款的增长比例高于财政经常性收入的增长比例，保证按照在校学生人数平均的义务教育费用逐步增长，保证教职工工资和学生人均公用经费逐步增长", .require⟩
theorem cases_3cfef4b3db1f_22 : Cases norm_3cfef4b3db1f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区人民政府应当按照学校实际招收的适龄儿童、少年人数和教职工人数等情况，拨付教育经费，保证学校教育教学活动的正常开展。 -/
def norm_3cfef4b3db1f_23 : Norm := ⟨"区人民政府", "按照学校实际招收的适龄儿童、少年人数和教职工人数等情况，拨付教育经费，保证学校教育教学活动的正常开展", .require⟩
theorem cases_3cfef4b3db1f_23 : Cases norm_3cfef4b3db1f_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市和区教育行政部门应当根据国家和本市有关规定，定期对教师组织培训，提高教师的职业素养和专业水平。 -/
def norm_3cfef4b3db1f_30 : Norm := ⟨"市和区教育行政部门", "根据国家和本市有关规定，定期对教师组织培训，提高教师的职业素养和专业水平", .require⟩
theorem cases_3cfef4b3db1f_30 : Cases norm_3cfef4b3db1f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　区教育行政部门应当根据国家规定的任职条件依法聘任校长。 -/
def norm_3cfef4b3db1f_31 : Norm := ⟨"区教育行政部门", "根据国家规定的任职条件依法聘任校长", .require⟩
theorem cases_3cfef4b3db1f_31 : Cases norm_3cfef4b3db1f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市教育行政部门应当统筹规划本市教育教学设施设备的配置，促进城乡之间、区域之间教育教学设施设备的均衡。 -/
def norm_3cfef4b3db1f_33 : Norm := ⟨"市教育行政部门", "统筹规划本市教育教学设施设备的配置，促进城乡之间、区域之间教育教学设施设备的均衡", .require⟩
theorem cases_3cfef4b3db1f_33 : Cases norm_3cfef4b3db1f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市教育行政部门应当统筹规划本市教师队伍建设，推动城乡之间、区域之间校长、教师的合作交流与合理流动。 -/
def norm_3cfef4b3db1f_34 : Norm := ⟨"市教育行政部门", "统筹规划本市教师队伍建设，推动城乡之间、区域之间校长、教师的合作交流与合理流动", .require⟩
theorem cases_3cfef4b3db1f_34 : Cases norm_3cfef4b3db1f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　区人民政府及其教育行政部门不得将学校分为重点学校和非重点学校。 -/
def norm_3cfef4b3db1f_36 : Norm := ⟨"区人民政府及其教育行政部门", "将学校分为重点学校和非重点学校", .forbid⟩
theorem cases_3cfef4b3db1f_36 : Cases norm_3cfef4b3db1f_36 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　市和区教育行政部门应当推动城乡之间、区域之间、学校之间教育设施和设备、课程、师资等资源共享，提高资源使用效益。 -/
def norm_3cfef4b3db1f_37 : Norm := ⟨"市和区教育行政部门", "推动城乡之间、区域之间、学校之间教育设施和设备、课程、师资等资源共享，提高资源使用效益", .require⟩
theorem cases_3cfef4b3db1f_37 : Cases norm_3cfef4b3db1f_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　学校应当坚持育人为本、德育为先，寓德育于教育教学之中，对学生加强爱国主义、中华传统美德、生命、心理健康、法制和日常行为规范等教育，形成学校、家庭、社会相互配合的思想道德教育体系，促进学生养成良好的思想品德和行为习惯。 -/
def norm_3cfef4b3db1f_39 : Norm := ⟨"学校", "坚持育人为本、德育为先，寓德育于教育教学之中，对学生加强爱国主义、中华传统美德、生命、心理健康、法制和日常行为规范等教育，形成学校、家庭、社会相互配合的思想道德教育体系，促进学生养成良好的思想品德和行为习惯", .require⟩
theorem cases_3cfef4b3db1f_39 : Cases norm_3cfef4b3db1f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市教育行政部门应当按照国家要求推进教育教学内容、课程设置、考试、招生和评价制度等改革，促进实施素质教育。 -/
def norm_3cfef4b3db1f_40 : Norm := ⟨"市教育行政部门", "按照国家要求推进教育教学内容、课程设置、考试、招生和评价制度等改革，促进实施素质教育", .require⟩
theorem cases_3cfef4b3db1f_40 : Cases norm_3cfef4b3db1f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　学校应当组织学生开展与其身心特点相适应的社会公益活动。 -/
def norm_3cfef4b3db1f_42 : Norm := ⟨"学校", "组织学生开展与其身心特点相适应的社会公益活动", .require⟩
theorem cases_3cfef4b3db1f_42 : Cases norm_3cfef4b3db1f_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市教育行政部门应当建立健全以素质教育为主要指标的学校评价体系和以学生综合素质为主要指标的学生评价体系。 -/
def norm_3cfef4b3db1f_43 : Norm := ⟨"市教育行政部门", "建立健全以素质教育为主要指标的学校评价体系和以学生综合素质为主要指标的学生评价体系", .require⟩
theorem cases_3cfef4b3db1f_43 : Cases norm_3cfef4b3db1f_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市教育行政部门应当以实施素质教育为目标，按照国家教育方针和课程标准组织编审教科书，推进中小学课程改革。 -/
def norm_3cfef4b3db1f_44 : Norm := ⟨"市教育行政部门", "以实施素质教育为目标，按照国家教育方针和课程标准组织编审教科书，推进中小学课程改革", .require⟩
theorem cases_3cfef4b3db1f_44 : Cases norm_3cfef4b3db1f_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　学校应当按照素质教育的要求，组织学生开展文化、科技等活动，有计划地组织学生参观博物馆、科技馆、纪念馆和爱国主义教育基地等场馆。 -/
def norm_3cfef4b3db1f_45 : Norm := ⟨"学校", "按照素质教育的要求，组织学生开展文化、科技等活动，有计划地组织学生参观博物馆、科技馆、纪念馆和爱国主义教育基地等场馆", .require⟩
theorem cases_3cfef4b3db1f_45 : Cases norm_3cfef4b3db1f_45 .aligned .opposed := obligation _ _

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
-/
/- 原文节选　第五条　本市各级人民代表大会代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_862463fa6200_5 : Norm := ⟨"本市各级人民代表大会代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_862463fa6200_5 : Cases norm_862463fa6200_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　本市各级人民代表大会代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_862463fa6200_6 : Norm := ⟨"本市各级人民代表大会代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_862463fa6200_6 : Cases norm_862463fa6200_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　代表应当按时出席本级人民代表大会会议。 -/
def norm_862463fa6200_13 : Norm := ⟨"代表", "按时出席本级人民代表大会会议", .require⟩
theorem cases_862463fa6200_13 : Cases norm_862463fa6200_13 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。 -/
def norm_862463fa6200_59 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_862463fa6200_59 : Cases norm_862463fa6200_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　代表应当采取多种方式经常听取原选区选民或者原选举单位和人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，自觉接受监督。 -/
def norm_862463fa6200_60 : Norm := ⟨"代表", "采取多种方式经常听取原选区选民或者原选举单位和人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，自觉接受监督", .require⟩
theorem cases_862463fa6200_60 : Cases norm_862463fa6200_60 .aligned .opposed := obligation _ _

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
-/
/- 原文节选　第五条　各级人民政府应当加强对农业技术推广工作的领导，组织农业、科技、教育等部门制定规划，采取措施，促进农业技术推广事业的发展。 -/
def norm_ddc7d9b8d56c_5 : Norm := ⟨"各级人民政府", "加强对农业技术推广工作的领导，组织农业、科技、教育等部门制定规划，采取措施，促进农业技术推广事业的发展", .require⟩
theorem cases_ddc7d9b8d56c_5 : Cases norm_ddc7d9b8d56c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级科学技术行政部门应当对农业技术推广工作予以支持和指导。 -/
def norm_ddc7d9b8d56c_6 : Norm := ⟨"各级科学技术行政部门", "对农业技术推广工作予以支持和指导", .require⟩
theorem cases_ddc7d9b8d56c_6 : Cases norm_ddc7d9b8d56c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级农业技术推广机构和组织应当做好农业科学技术知识的宣传普及工作，通过各种形式的活动，提高农业劳动者应用农业科学技术的能力。 -/
def norm_ddc7d9b8d56c_18 : Norm := ⟨"各级农业技术推广机构和组织", "做好农业科学技术知识的宣传普及工作，通过各种形式的活动，提高农业劳动者应用农业科学技术的能力", .require⟩
theorem cases_ddc7d9b8d56c_18 : Cases norm_ddc7d9b8d56c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市农业技术推广行政主管部门应当按照国家的有关规定，对经过培训、申报、考核和评审后符合条件的农民技术人员，授予相应的专业技术职称，并发给资格证书。 -/
def norm_ddc7d9b8d56c_29 : Norm := ⟨"市农业技术推广行政主管部门", "按照国家的有关规定，对经过培训、申报、考核和评审后符合条件的农民技术人员，授予相应的专业技术职称，并发给资格证书", .require⟩
theorem cases_ddc7d9b8d56c_29 : Cases norm_ddc7d9b8d56c_29 .aligned .opposed := obligation _ _

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
-/
/- 原文节选　第十四条　农民专业合作社成员应当按照章程约定的出资方式、数额和缴付期限，履行出资义务，并按照法律规定和章程约定参与盈余分配。 -/
def norm_e04cbaf9dbe2_14 : Norm := ⟨"农民专业合作社成员", "按照章程约定的出资方式、数额和缴付期限，履行出资义务，并按照法律规定和章程约定参与盈余分配", .require⟩
theorem cases_e04cbaf9dbe2_14 : Cases norm_e04cbaf9dbe2_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　农业农村部门和市场监管部门应当加强对农民专业合作社的监管，引导农民专业合作社建立健全内部运行、财务会计和生产经营等管理制度，促进农民专业合作社规范发展。 -/
def norm_e04cbaf9dbe2_40 : Norm := ⟨"农业农村部门和市场监管部门", "加强对农民专业合作社的监管，引导农民专业合作社建立健全内部运行、财务会计和生产经营等管理制度，促进农民专业合作社规范发展", .require⟩
theorem cases_e04cbaf9dbe2_40 : Cases norm_e04cbaf9dbe2_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　农业农村部门应当会同相关部门制定和完善农民专业合作社示范社标准，评审认定农民专业合作社示范社，并按照国家和本市有关规定予以扶持。 -/
def norm_e04cbaf9dbe2_41 : Norm := ⟨"农业农村部门", "会同相关部门制定和完善农民专业合作社示范社标准，评审认定农民专业合作社示范社，并按照国家和本市有关规定予以扶持", .require⟩
theorem cases_e04cbaf9dbe2_41 : Cases norm_e04cbaf9dbe2_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　农业农村部门应当建立健全农产品质量安全管理制度、控制和追溯体系，引导农民专业合作社开展农业标准化生产，推行绿色生产方式，发展循环农业，并为农民专业合作社申请农产品质量安全认证提供咨询、指导和服务。 -/
def norm_e04cbaf9dbe2_43 : Norm := ⟨"农业农村部门", "建立健全农产品质量安全管理制度、控制和追溯体系，引导农民专业合作社开展农业标准化生产，推行绿色生产方式，发展循环农业，并为农民专业合作社申请农产品质量安全认证提供咨询、指导和服务", .require⟩
theorem cases_e04cbaf9dbe2_43 : Cases norm_e04cbaf9dbe2_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市场监管部门应当在农民专业合作社设立、变更或者注销登记完成后，通过本市法人信息共享与运用系统，将有关登记信息与农业农村等部门进行共享。 -/
def norm_e04cbaf9dbe2_44 : Norm := ⟨"市场监管部门", "在农民专业合作社设立、变更或者注销登记完成后，通过本市法人信息共享与运用系统，将有关登记信息与农业农村等部门进行共享", .require⟩
theorem cases_e04cbaf9dbe2_44 : Cases norm_e04cbaf9dbe2_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　农业农村部门和相关部门应当按照国家和本市有关规定，将农民专业合作社生产经营活动中产生的失信行为予以记录，并依法向本市公共信用信息服务平台归集。 -/
def norm_e04cbaf9dbe2_46 : Norm := ⟨"农业农村部门和相关部门", "按照国家和本市有关规定，将农民专业合作社生产经营活动中产生的失信行为予以记录，并依法向本市公共信用信息服务平台归集", .require⟩
theorem cases_e04cbaf9dbe2_46 : Cases norm_e04cbaf9dbe2_46 .aligned .opposed := obligation _ _

end LocalLaw.Duty
