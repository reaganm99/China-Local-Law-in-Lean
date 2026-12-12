import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
-/
/- 原文节选　第三条　县级以上人民政府应当把渔业发展纳入国民经济和社会发展规划，加强水域、滩涂的统一规划和综合开发利用，加强渔业资源、渔业生态环境的保护和水产品质量监督管理，加大渔业基础设施建设投入，扶持规模化、特色化养殖，发展水产品加工，促进渔业产业化发展。 -/
def norm_1aa3b7c3a431_3 : Norm := ⟨"县级以上人民政府", "把渔业发展纳入国民经济和社会发展规划，加强水域、滩涂的统一规划和综合开发利用，加强渔业资源、渔业生态环境的保护和水产品质量监督管理，加大渔业基础设施建设投入，扶持规模化、特色化养殖，发展水产品加工，促进渔业产业化发展", .require⟩
theorem cases_1aa3b7c3a431_3 : Cases norm_1aa3b7c3a431_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当采取措施，减轻渔业生产者负担。 -/
def norm_1aa3b7c3a431_7 : Norm := ⟨"各级人民政府", "采取措施，减轻渔业生产者负担", .require⟩
theorem cases_1aa3b7c3a431_7 : Cases norm_1aa3b7c3a431_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当建立和完善渔业生产风险防范机制，加强风险预测和风险提示，鼓励渔业生产者参加互助保险、商业保险。 -/
def norm_1aa3b7c3a431_8 : Norm := ⟨"县级以上人民政府及其有关部门", "建立和完善渔业生产风险防范机制，加强风险预测和风险提示，鼓励渔业生产者参加互助保险、商业保险", .require⟩
theorem cases_1aa3b7c3a431_8 : Cases norm_1aa3b7c3a431_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府渔业主管部门应当根据国家和本省对水域、滩涂利用的统一规划，会同发展改革、自然资源、水利、生态环境、林业等主管部门编制本行政区域的水产养殖规划，报本级人民政府批准后实施。 -/
def norm_1aa3b7c3a431_10 : Norm := ⟨"县级以上人民政府渔业主管部门", "根据国家和本省对水域、滩涂利用的统一规划，会同发展改革、自然资源、水利、生态环境、林业等主管部门编制本行政区域的水产养殖规划，报本级人民政府批准后实施", .require⟩
theorem cases_1aa3b7c3a431_10 : Cases norm_1aa3b7c3a431_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当采取措施，加强对商品鱼生产基地、水产养殖苗种基地和城市郊区重要养殖水域等基本养殖池塘的保护，稳定基本养殖水域面积。 -/
def norm_1aa3b7c3a431_16 : Norm := ⟨"县级以上人民政府", "采取措施，加强对商品鱼生产基地、水产养殖苗种基地和城市郊区重要养殖水域等基本养殖池塘的保护，稳定基本养殖水域面积", .require⟩
theorem cases_1aa3b7c3a431_16 : Cases norm_1aa3b7c3a431_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加强渔港及渔港公用的航道和航标、导航、通信预警等安全设施建设和日常维护管理，维护渔港的正常秩序。 -/
def norm_1aa3b7c3a431_24 : Norm := ⟨"县级以上人民政府", "加强渔港及渔港公用的航道和航标、导航、通信预警等安全设施建设和日常维护管理，维护渔港的正常秩序", .require⟩
theorem cases_1aa3b7c3a431_24 : Cases norm_1aa3b7c3a431_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其渔业主管部门应当有计划地在重要渔业水域组织开展人工增殖放流，增加渔业资源。 -/
def norm_1aa3b7c3a431_26 : Norm := ⟨"县级以上人民政府及其渔业主管部门", "有计划地在重要渔业水域组织开展人工增殖放流，增加渔业资源", .require⟩
theorem cases_1aa3b7c3a431_26 : Cases norm_1aa3b7c3a431_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当加强水生野生动植物自然保护区的建设和管理，保护生物多样性，对稀有、濒危水生野生动植物及其原产地实行重点保护。 -/
def norm_1aa3b7c3a431_28 : Norm := ⟨"县级以上人民政府", "加强水生野生动植物自然保护区的建设和管理，保护生物多样性，对稀有、濒危水生野生动植物及其原产地实行重点保护", .require⟩
theorem cases_1aa3b7c3a431_28 : Cases norm_1aa3b7c3a431_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其渔业主管部门应当加强水产种质资源、本省特有水生生物资源及其生存环境的保护。 -/
def norm_1aa3b7c3a431_29 : Norm := ⟨"县级以上人民政府及其渔业主管部门", "加强水产种质资源、本省特有水生生物资源及其生存环境的保护", .require⟩
theorem cases_1aa3b7c3a431_29 : Cases norm_1aa3b7c3a431_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当逐步建立健全水产品质量安全检测体系，完善水产品市场安全准入制度。 -/
def norm_1aa3b7c3a431_37 : Norm := ⟨"县级以上人民政府", "逐步建立健全水产品质量安全检测体系，完善水产品市场安全准入制度", .require⟩
theorem cases_1aa3b7c3a431_37 : Cases norm_1aa3b7c3a431_37 .aligned .opposed := obligation _ _

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
-/
/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内湖泊保护工作的领导，将湖泊保护纳入国民经济和社会发展规划，制定湖泊保护的政策和保障措施，加大湖泊保护的投入，将湖泊保护所需工作经费纳入本级财政预算。 -/
def norm_9fd83f97aa05_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内湖泊保护工作的领导，将湖泊保护纳入国民经济和社会发展规划，制定湖泊保护的政策和保障措施，加大湖泊保护的投入，将湖泊保护所需工作经费纳入本级财政预算", .require⟩
theorem cases_9fd83f97aa05_5 : Cases norm_9fd83f97aa05_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当鼓励和支持湖泊保护的科学研究和技术创新，运用科技手段加强湖泊的监测、污染防治和生态修复。 -/
def norm_9fd83f97aa05_8 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励和支持湖泊保护的科学研究和技术创新，运用科技手段加强湖泊的监测、污染防治和生态修复", .require⟩
theorem cases_9fd83f97aa05_8 : Cases norm_9fd83f97aa05_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当加强湖泊保护的宣传和教育工作，普及湖泊保护知识，增强公众的湖泊保护意识。 -/
def norm_9fd83f97aa05_9 : Norm := ⟨"县级以上人民政府及其有关部门", "加强湖泊保护的宣传和教育工作，普及湖泊保护知识，增强公众的湖泊保护意识", .require⟩
theorem cases_9fd83f97aa05_9 : Cases norm_9fd83f97aa05_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立、完善湖泊保护的奖励制度。 -/
def norm_9fd83f97aa05_10 : Norm := ⟨"县级以上人民政府", "建立、完善湖泊保护的奖励制度", .require⟩
theorem cases_9fd83f97aa05_10 : Cases norm_9fd83f97aa05_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府湖泊保护主管部门应当会同有关部门，定期组织湖泊普查，对湖泊资源变化情况进行监测，建立包括湖泊名称、位置、面积、容积、水质、调蓄能力、主要功能等内容的湖泊档案。 -/
def norm_9fd83f97aa05_12 : Norm := ⟨"县级以上人民政府湖泊保护主管部门", "会同有关部门，定期组织湖泊普查，对湖泊资源变化情况进行监测，建立包括湖泊名称、位置、面积、容积、水质、调蓄能力、主要功能等内容的湖泊档案", .require⟩
theorem cases_9fd83f97aa05_12 : Cases norm_9fd83f97aa05_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府有关部门应当按照国家规定的权限和程序组织编制湖泊保护规划。 -/
def norm_9fd83f97aa05_13 : Norm := ⟨"县级以上人民政府有关部门", "按照国家规定的权限和程序组织编制湖泊保护规划", .require⟩
theorem cases_9fd83f97aa05_13 : Cases norm_9fd83f97aa05_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据湖泊保护规划，对湖泊的管理范围和保护范围进行勘界，设立保护标志。 -/
def norm_9fd83f97aa05_17 : Norm := ⟨"县级以上人民政府", "根据湖泊保护规划，对湖泊的管理范围和保护范围进行勘界，设立保护标志", .require⟩
theorem cases_9fd83f97aa05_17 : Cases norm_9fd83f97aa05_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府水行政主管部门应当按照湖泊水功能区对水质的要求和水体的自然净化能力，核定湖泊水域纳污能力，向生态环境主管部门提出湖泊的限制排污总量意见。 -/
def norm_9fd83f97aa05_19 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照湖泊水功能区对水质的要求和水体的自然净化能力，核定湖泊水域纳污能力，向生态环境主管部门提出湖泊的限制排污总量意见", .require⟩
theorem cases_9fd83f97aa05_19 : Cases norm_9fd83f97aa05_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当对城市、镇规划区内的湖泊规划和建设环湖截污管网，收纳规划区内的污水，纳入城市污水处理系统，防止污水直接排入湖泊。 -/
def norm_9fd83f97aa05_21 : Norm := ⟨"县级以上人民政府", "对城市、镇规划区内的湖泊规划和建设环湖截污管网，收纳规划区内的污水，纳入城市污水处理系统，防止污水直接排入湖泊", .require⟩
theorem cases_9fd83f97aa05_21 : Cases norm_9fd83f97aa05_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当加强农村生活污水处理设施建设，实施河塘清淤，改造和完善水利设施，利用河塘沟渠的自然净化能力处理生活污水。 -/
def norm_9fd83f97aa05_22 : Norm := ⟨"各级人民政府", "加强农村生活污水处理设施建设，实施河塘清淤，改造和完善水利设施，利用河塘沟渠的自然净化能力处理生活污水", .require⟩
theorem cases_9fd83f97aa05_22 : Cases norm_9fd83f97aa05_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当通过财政、金融、土地使用、能源供应、政府采购等措施，鼓励和扶持企业为减少湖泊污染进行技术改造或者转产、搬迁、关闭。 -/
def norm_9fd83f97aa05_25 : Norm := ⟨"县级以上人民政府", "通过财政、金融、土地使用、能源供应、政府采购等措施，鼓励和扶持企业为减少湖泊污染进行技术改造或者转产、搬迁、关闭", .require⟩
theorem cases_9fd83f97aa05_25 : Cases norm_9fd83f97aa05_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府水行政主管部门应当按照岸线防洪安全及资源保护的要求，依法划定湖泊采砂的禁采区和禁采期，并向社会公告。 -/
def norm_9fd83f97aa05_34 : Norm := ⟨"县级以上人民政府水行政主管部门", "按照岸线防洪安全及资源保护的要求，依法划定湖泊采砂的禁采区和禁采期，并向社会公告", .require⟩
theorem cases_9fd83f97aa05_34 : Cases norm_9fd83f97aa05_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当明确湖泊管理单位或者管理责任主体，落实管理责任。 -/
def norm_9fd83f97aa05_36 : Norm := ⟨"县级以上人民政府", "明确湖泊管理单位或者管理责任主体，落实管理责任", .require⟩
theorem cases_9fd83f97aa05_36 : Cases norm_9fd83f97aa05_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当加强湖泊监测能力建设，组织水行政、生态环境、林业、农业农村等有关部门建立监测信息协商共享机制。 -/
def norm_9fd83f97aa05_37 : Norm := ⟨"县级以上人民政府", "加强湖泊监测能力建设，组织水行政、生态环境、林业、农业农村等有关部门建立监测信息协商共享机制", .require⟩
theorem cases_9fd83f97aa05_37 : Cases norm_9fd83f97aa05_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府湖泊保护主管部门应当建立湖泊保护违法行为的举报制度，公布举报电话、网站。 -/
def norm_9fd83f97aa05_42 : Norm := ⟨"县级以上人民政府湖泊保护主管部门", "建立湖泊保护违法行为的举报制度，公布举报电话、网站", .require⟩
theorem cases_9fd83f97aa05_42 : Cases norm_9fd83f97aa05_42 .aligned .opposed := obligation _ _

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
-/
/- 原文节选　第六条　县级以上人民政府应当将湿地保护纳入本级国民经济和社会发展规划，并将湿地保护经费纳入财政预算。 -/
def norm_017f367cf7cb_6 : Norm := ⟨"县级以上人民政府", "将湿地保护纳入本级国民经济和社会发展规划，并将湿地保护经费纳入财政预算", .require⟩
theorem cases_017f367cf7cb_6 : Cases norm_017f367cf7cb_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当加强湿地保护的宣传教育工作，开展多种形式的宣传教育活动，提高公民湿地保护意识。 -/
def norm_017f367cf7cb_8 : Norm := ⟨"各级人民政府及有关部门", "加强湿地保护的宣传教育工作，开展多种形式的宣传教育活动，提高公民湿地保护意识", .require⟩
theorem cases_017f367cf7cb_8 : Cases norm_017f367cf7cb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府林业主管部门应当会同发展改革、财政、水利、农业农村、自然资源、生态环境、住房和城乡建设、卫生健康、文化和旅游等部门编制全省湿地保护规划，报省人民政府批准后组织实施。 -/
def norm_017f367cf7cb_10 : Norm := ⟨"省人民政府林业主管部门", "会同发展改革、财政、水利、农业农村、自然资源、生态环境、住房和城乡建设、卫生健康、文化和旅游等部门编制全省湿地保护规划，报省人民政府批准后组织实施", .require⟩
theorem cases_017f367cf7cb_10 : Cases norm_017f367cf7cb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当定期对湿地保护规划的实施情况进行监督检查，督促指导相关部门做好湿地保护工作。 -/
def norm_017f367cf7cb_14 : Norm := ⟨"县级以上人民政府", "定期对湿地保护规划的实施情况进行监督检查，督促指导相关部门做好湿地保护工作", .require⟩
theorem cases_017f367cf7cb_14 : Cases norm_017f367cf7cb_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府文化和旅游主管部门应当会同林业主管部门做好本行政区域内湿地旅游资源的普查评价工作，通过多种形式发布湿地旅游资源开发利用的相关信息，科学引导和管理湿地旅游资源的合理开发利用。 -/
def norm_017f367cf7cb_29 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "会同林业主管部门做好本行政区域内湿地旅游资源的普查评价工作，通过多种形式发布湿地旅游资源开发利用的相关信息，科学引导和管理湿地旅游资源的合理开发利用", .require⟩
theorem cases_017f367cf7cb_29 : Cases norm_017f367cf7cb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加强对城市规划区内湿地的保护，维护其生态功能。 -/
def norm_017f367cf7cb_32 : Norm := ⟨"县级以上人民政府", "加强对城市规划区内湿地的保护，维护其生态功能", .require⟩
theorem cases_017f367cf7cb_32 : Cases norm_017f367cf7cb_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当逐步建立健全湿地生态补偿机制。 -/
def norm_017f367cf7cb_33 : Norm := ⟨"县级以上人民政府", "逐步建立健全湿地生态补偿机制", .require⟩
theorem cases_017f367cf7cb_33 : Cases norm_017f367cf7cb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　鄱阳湖湿地区域人民政府应当合理规划，分类指导，引导生产经营者从事种植业、畜牧业和水产业。 -/
def norm_017f367cf7cb_36 : Norm := ⟨"鄱阳湖湿地区域人民政府", "合理规划，分类指导，引导生产经营者从事种植业、畜牧业和水产业", .require⟩
theorem cases_017f367cf7cb_36 : Cases norm_017f367cf7cb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　鄱阳湖湿地区域人民政府应当因地制宜发展多种经营，通过调整产业结构，逐步增加沿湖地区农民收入。 -/
def norm_017f367cf7cb_37 : Norm := ⟨"鄱阳湖湿地区域人民政府", "因地制宜发展多种经营，通过调整产业结构，逐步增加沿湖地区农民收入", .require⟩
theorem cases_017f367cf7cb_37 : Cases norm_017f367cf7cb_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　鄱阳湖湿地区域人民政府应当采取水旱轮作、改水改厕、生物灭螺、封洲禁牧等措施，预防和控制血吸虫病的传播。 -/
def norm_017f367cf7cb_38 : Norm := ⟨"鄱阳湖湿地区域人民政府", "采取水旱轮作、改水改厕、生物灭螺、封洲禁牧等措施，预防和控制血吸虫病的传播", .require⟩
theorem cases_017f367cf7cb_38 : Cases norm_017f367cf7cb_38 .aligned .opposed := obligation _ _

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
-/
/- 原文节选　第五条　县级以上人民政府应当加强对烟草专卖工作的领导，维护烟草专卖品的生产、销售和运输秩序。 -/
def norm_e30e448815a4_5 : Norm := ⟨"县级以上人民政府", "加强对烟草专卖工作的领导，维护烟草专卖品的生产、销售和运输秩序", .require⟩
theorem cases_e30e448815a4_5 : Cases norm_e30e448815a4_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　烟草生产企业应当加强对烟草专卖品的科学研究和技术开发，提高烟草制品的质量，降低烟草制品的生产成本，提高烟草生产企业的经济效益。 -/
def norm_e30e448815a4_6 : Norm := ⟨"烟草生产企业", "加强对烟草专卖品的科学研究和技术开发，提高烟草制品的质量，降低烟草制品的生产成本，提高烟草生产企业的经济效益", .require⟩
theorem cases_e30e448815a4_6 : Cases norm_e30e448815a4_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　烟叶产区的烟草专卖主管部门应当会同市场监督管理部门成立烟叶等级质量监督组织。 -/
def norm_e30e448815a4_9 : Norm := ⟨"烟叶产区的烟草专卖主管部门", "会同市场监督管理部门成立烟叶等级质量监督组织", .require⟩
theorem cases_e30e448815a4_9 : Cases norm_e30e448815a4_9 .aligned .opposed := obligation _ _

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
-/
/- 原文节选　第四条　各级人民政府应当坚持以人民健康为中心，把全生命周期健康管理理念贯穿到城乡规划、建设、管理全过程各环节，将健康融入各项政策，构建大卫生、大健康治理格局，推进爱国卫生工作，促进城乡建设与人民健康协调发展。 -/
def norm_980be898e706_4 : Norm := ⟨"各级人民政府", "坚持以人民健康为中心，把全生命周期健康管理理念贯穿到城乡规划、建设、管理全过程各环节，将健康融入各项政策，构建大卫生、大健康治理格局，推进爱国卫生工作，促进城乡建设与人民健康协调发展", .require⟩
theorem cases_980be898e706_4 : Cases norm_980be898e706_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_980be898e706_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_980be898e706_5 : Cases norm_980be898e706_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当按照国家有关规定及标准，组织开展卫生创建等爱国卫生工作。 -/
def norm_980be898e706_11 : Norm := ⟨"各级人民政府", "按照国家有关规定及标准，组织开展卫生创建等爱国卫生工作", .require⟩
theorem cases_980be898e706_11 : Cases norm_980be898e706_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当统筹城乡环境卫生治理，建立健全环境卫生管理长效机制，持续开展城市老旧小区、城中村、城乡结合部、背街小巷、建筑工地、旅游景区、高速公路服务区等重点区域和农村地区的环境卫生整治。 -/
def norm_980be898e706_13 : Norm := ⟨"各级人民政府", "统筹城乡环境卫生治理，建立健全环境卫生管理长效机制，持续开展城市老旧小区、城中村、城乡结合部、背街小巷、建筑工地、旅游景区、高速公路服务区等重点区域和农村地区的环境卫生整治", .require⟩
theorem cases_980be898e706_13 : Cases norm_980be898e706_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府以及有关部门应当推进农（集）贸市场标准化建设，规范市场功能分区设置。 -/
def norm_980be898e706_15 : Norm := ⟨"各级人民政府以及有关部门", "推进农（集）贸市场标准化建设，规范市场功能分区设置", .require⟩
theorem cases_980be898e706_15 : Cases norm_980be898e706_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建筑施工单位应当按照国家有关建筑施工现场环境卫生的标准，妥善处理建筑施工现场的垃圾、渣土、粪便和污水，控制扬尘和噪声的产生。 -/
def norm_980be898e706_16 : Norm := ⟨"建筑施工单位", "按照国家有关建筑施工现场环境卫生的标准，妥善处理建筑施工现场的垃圾、渣土、粪便和污水，控制扬尘和噪声的产生", .require⟩
theorem cases_980be898e706_16 : Cases norm_980be898e706_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府卫生健康主管部门应当根据鼠、蝇、蚊、蟑螂等病媒生物的孳生、消长规律，制定病媒生物预防控制工作计划，组织全社会开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行。 -/
def norm_980be898e706_20 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "根据鼠、蝇、蚊、蟑螂等病媒生物的孳生、消长规律，制定病媒生物预防控制工作计划，组织全社会开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行", .require⟩
theorem cases_980be898e706_20 : Cases norm_980be898e706_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级疾病预防控制机构应当开展病媒生物预防控制技术指导和专业培训，制定并完善病媒生物预防控制应急预案，建立病媒生物监测网络，加强病媒生物监测、风险评估和防制效果评价，并将结果报告本级人民政府卫生健康主管部门和上一级疾病预防控制机构。 -/
def norm_980be898e706_21 : Norm := ⟨"各级疾病预防控制机构", "开展病媒生物预防控制技术指导和专业培训，制定并完善病媒生物预防控制应急预案，建立病媒生物监测网络，加强病媒生物监测、风险评估和防制效果评价，并将结果报告本级人民政府卫生健康主管部门和上一级疾病预防控制机构", .require⟩
theorem cases_980be898e706_21 : Cases norm_980be898e706_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当建立健全健康促进与教育工作机制，加强组织机构、人才培养和专业队伍建设，组织全社会开展健康促进与教育活动。 -/
def norm_980be898e706_26 : Norm := ⟨"县级以上人民政府", "建立健全健康促进与教育工作机制，加强组织机构、人才培养和专业队伍建设，组织全社会开展健康促进与教育活动", .require⟩
theorem cases_980be898e706_26 : Cases norm_980be898e706_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当组织开展居民的健康状况调查、监测和风险评估，针对本行政区域内居民的主要健康问题，制定相关措施和干预策略，控制和消除健康危险因素。 -/
def norm_980be898e706_27 : Norm := ⟨"县级以上人民政府及其有关部门", "组织开展居民的健康状况调查、监测和风险评估，针对本行政区域内居民的主要健康问题，制定相关措施和干预策略，控制和消除健康危险因素", .require⟩
theorem cases_980be898e706_27 : Cases norm_980be898e706_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府以及有关部门应当通过多种形式组织开展爱国卫生与健康促进宣传教育，普及健康知识和技能，引导公民积极参与爱国卫生与健康促进相关活动。 -/
def norm_980be898e706_29 : Norm := ⟨"各级人民政府以及有关部门", "通过多种形式组织开展爱国卫生与健康促进宣传教育，普及健康知识和技能，引导公民积极参与爱国卫生与健康促进相关活动", .require⟩
theorem cases_980be898e706_29 : Cases norm_980be898e706_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府卫生健康主管部门应当将健康教育融入卫生健康发展规划，纳入医疗卫生人员执业培训内容，实施健康科普影响力评价，支持医疗卫生机构和医疗卫生人员开展健康教育。 -/
def norm_980be898e706_30 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "将健康教育融入卫生健康发展规划，纳入医疗卫生人员执业培训内容，实施健康科普影响力评价，支持医疗卫生机构和医疗卫生人员开展健康教育", .require⟩
theorem cases_980be898e706_30 : Cases norm_980be898e706_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府教育主管部门应当将健康教育纳入国民教育体系，将学生体质健康水平纳入学校考核体系。 -/
def norm_980be898e706_31 : Norm := ⟨"县级以上人民政府教育主管部门", "将健康教育纳入国民教育体系，将学生体质健康水平纳入学校考核体系", .require⟩
theorem cases_980be898e706_31 : Cases norm_980be898e706_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当建立健全社会心理服务体系，加强心理健康人才队伍建设，为公民提供心理健康服务。 -/
def norm_980be898e706_34 : Norm := ⟨"县级以上人民政府", "建立健全社会心理服务体系，加强心理健康人才队伍建设，为公民提供心理健康服务", .require⟩
theorem cases_980be898e706_34 : Cases norm_980be898e706_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府卫生健康主管部门应当协调相关部门加强对城乡饮用水卫生、改造厕所等工作的监督。 -/
def norm_980be898e706_39 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "协调相关部门加强对城乡饮用水卫生、改造厕所等工作的监督", .require⟩
theorem cases_980be898e706_39 : Cases norm_980be898e706_39 .aligned .opposed := obligation _ _

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
-/
/- 原文节选　第六条　物业管理行业协会应当依法加强行业自律管理，规范行业行为，维护市场秩序和公平竞争，促进物业服务企业和从业人员依法经营、诚信服务，推动物业管理行业健康发展。 -/
def norm_6f620ce6e5e2_6 : Norm := ⟨"物业管理行业协会", "依法加强行业自律管理，规范行业行为，维护市场秩序和公平竞争，促进物业服务企业和从业人员依法经营、诚信服务，推动物业管理行业健康发展", .require⟩
theorem cases_6f620ce6e5e2_6 : Cases norm_6f620ce6e5e2_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　业主委员会应当按照业主大会的决定及议事规则召开会议。 -/
def norm_6f620ce6e5e2_23 : Norm := ⟨"业主委员会", "按照业主大会的决定及议事规则召开会议", .require⟩
theorem cases_6f620ce6e5e2_23 : Cases norm_6f620ce6e5e2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　业主委员会应当建立定期接待制度，及时了解业主、物业使用人对物业管理和业主委员会日常工作的意见和建议，接受业主、物业使用人的咨询、投诉和监督。 -/
def norm_6f620ce6e5e2_26 : Norm := ⟨"业主委员会", "建立定期接待制度，及时了解业主、物业使用人对物业管理和业主委员会日常工作的意见和建议，接受业主、物业使用人的咨询、投诉和监督", .require⟩
theorem cases_6f620ce6e5e2_26 : Cases norm_6f620ce6e5e2_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府房地产主管部门应当加强物业管理专业人才队伍建设，建立物业服务企业及其管理人员的信用档案。 -/
def norm_6f620ce6e5e2_40 : Norm := ⟨"县级以上人民政府房地产主管部门", "加强物业管理专业人才队伍建设，建立物业服务企业及其管理人员的信用档案", .require⟩
theorem cases_6f620ce6e5e2_40 : Cases norm_6f620ce6e5e2_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　业主应当根据物业服务合同的约定交纳物业服务费用。 -/
def norm_6f620ce6e5e2_50 : Norm := ⟨"业主", "根据物业服务合同的约定交纳物业服务费用", .require⟩
theorem cases_6f620ce6e5e2_50 : Cases norm_6f620ce6e5e2_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府房地产主管部门应当制定物业服务规范和等级标准，加强对物业服务企业的监督管理，定期对其服务质量进行考核，促进物业服务企业提高服务水平。 -/
def norm_6f620ce6e5e2_55 : Norm := ⟨"县级以上人民政府房地产主管部门", "制定物业服务规范和等级标准，加强对物业服务企业的监督管理，定期对其服务质量进行考核，促进物业服务企业提高服务水平", .require⟩
theorem cases_6f620ce6e5e2_55 : Cases norm_6f620ce6e5e2_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当通过联席会议等方式建立物业管理综合协调机制。 -/
def norm_6f620ce6e5e2_57 : Norm := ⟨"县级以上人民政府", "通过联席会议等方式建立物业管理综合协调机制", .require⟩
theorem cases_6f620ce6e5e2_57 : Cases norm_6f620ce6e5e2_57 .aligned .opposed := obligation _ _

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
-/
/- 原文节选　第六条　县级以上人民政府特种设备安全监督管理部门应当加强特种设备安全宣传教育，向特种设备行业组织、社区、学校和从事特种设备活动的单位普及特种设备安全法律、法规以及相关知识，增强社会公众的特种设备安全意识。 -/
def norm_b111b306bc3f_6 : Norm := ⟨"县级以上人民政府特种设备安全监督管理部门", "加强特种设备安全宣传教育，向特种设备行业组织、社区、学校和从事特种设备活动的单位普及特种设备安全法律、法规以及相关知识，增强社会公众的特种设备安全意识", .require⟩
theorem cases_b111b306bc3f_6 : Cases norm_b111b306bc3f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　特种设备行业组织应当制定行业规范，实行自律管理，推进行业诚信体系建设，提高特种设备安全行业管理水平。 -/
def norm_b111b306bc3f_7 : Norm := ⟨"特种设备行业组织", "制定行业规范，实行自律管理，推进行业诚信体系建设，提高特种设备安全行业管理水平", .require⟩
theorem cases_b111b306bc3f_7 : Cases norm_b111b306bc3f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府特种设备安全监督管理部门应当根据有关法律、法规和国家安全技术规范，制定特种设备安全使用管理标准。 -/
def norm_b111b306bc3f_16 : Norm := ⟨"省人民政府特种设备安全监督管理部门", "根据有关法律、法规和国家安全技术规范，制定特种设备安全使用管理标准", .require⟩
theorem cases_b111b306bc3f_16 : Cases norm_b111b306bc3f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当将电梯使用安全纳入社会综合治理网格化体系，发挥网格化管理信息平台及网格员的宣传教育、信息采集、隐患排查等功能。 -/
def norm_b111b306bc3f_26 : Norm := ⟨"县级以上人民政府", "将电梯使用安全纳入社会综合治理网格化体系，发挥网格化管理信息平台及网格员的宣传教育、信息采集、隐患排查等功能", .require⟩
theorem cases_b111b306bc3f_26 : Cases norm_b111b306bc3f_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府特种设备安全监督管理部门应当制定特种设备年度监督检查计划，采取随机抽查、定期巡查与重点检查相结合的方式，对本行政区域内特种设备生产、经营、使用单位和检验、检测机构实施监督检查。 -/
def norm_b111b306bc3f_44 : Norm := ⟨"县级以上人民政府特种设备安全监督管理部门", "制定特种设备年度监督检查计划，采取随机抽查、定期巡查与重点检查相结合的方式，对本行政区域内特种设备生产、经营、使用单位和检验、检测机构实施监督检查", .require⟩
theorem cases_b111b306bc3f_44 : Cases norm_b111b306bc3f_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府特种设备安全监督管理部门应当建立健全特种设备严重事故隐患治理督办制度，督促生产、经营、使用单位消除严重事故隐患。 -/
def norm_b111b306bc3f_47 : Norm := ⟨"县级以上人民政府特种设备安全监督管理部门", "建立健全特种设备严重事故隐患治理督办制度，督促生产、经营、使用单位消除严重事故隐患", .require⟩
theorem cases_b111b306bc3f_47 : Cases norm_b111b306bc3f_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　省人民政府特种设备安全监督管理部门应当建立全省特种设备动态监督管理系统，并向公众提供查询服务。 -/
def norm_b111b306bc3f_49 : Norm := ⟨"省人民政府特种设备安全监督管理部门", "建立全省特种设备动态监督管理系统，并向公众提供查询服务", .require⟩
theorem cases_b111b306bc3f_49 : Cases norm_b111b306bc3f_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府特种设备安全监督管理部门应当建立特种设备生产、经营、使用单位和检验、检测机构及其从业人员的信用记录，并纳入公共信用信息平台，依法向社会公开。 -/
def norm_b111b306bc3f_50 : Norm := ⟨"县级以上人民政府特种设备安全监督管理部门", "建立特种设备生产、经营、使用单位和检验、检测机构及其从业人员的信用记录，并纳入公共信用信息平台，依法向社会公开", .require⟩
theorem cases_b111b306bc3f_50 : Cases norm_b111b306bc3f_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府特种设备安全监督管理部门应当建立健全特种设备举报投诉协调处理机制，公布举报投诉电话、网站等。 -/
def norm_b111b306bc3f_51 : Norm := ⟨"县级以上人民政府特种设备安全监督管理部门", "建立健全特种设备举报投诉协调处理机制，公布举报投诉电话、网站等", .require⟩
theorem cases_b111b306bc3f_51 : Cases norm_b111b306bc3f_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府及其特种设备安全监督管理部门应当依法组织制定本行政区域内特种设备事故应急预案，建立或者纳入相应的应急处置与救援体系。 -/
def norm_b111b306bc3f_52 : Norm := ⟨"县级以上人民政府及其特种设备安全监督管理部门", "依法组织制定本行政区域内特种设备事故应急预案，建立或者纳入相应的应急处置与救援体系", .require⟩
theorem cases_b111b306bc3f_52 : Cases norm_b111b306bc3f_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府特种设备安全监督管理部门应当按照事故等级依法履行特种设备事故调查职能。 -/
def norm_b111b306bc3f_55 : Norm := ⟨"县级以上人民政府特种设备安全监督管理部门", "按照事故等级依法履行特种设备事故调查职能", .require⟩
theorem cases_b111b306bc3f_55 : Cases norm_b111b306bc3f_55 .aligned .opposed := obligation _ _

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
-/
/- 原文节选　第十条　各级人民政府应当组织有关部门、群团组织、医疗卫生机构、学校、媒体等开展献血公益宣传活动，提高公众对献血的认知度和参加献血的自觉性、主动性，营造关心、支持献血的良好社会风尚。 -/
def norm_4cf6228e3d8f_10 : Norm := ⟨"各级人民政府", "组织有关部门、群团组织、医疗卫生机构、学校、媒体等开展献血公益宣传活动，提高公众对献血的认知度和参加献血的自觉性、主动性，营造关心、支持献血的良好社会风尚", .require⟩
theorem cases_4cf6228e3d8f_10 : Cases norm_4cf6228e3d8f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府卫生健康主管部门应当加强献血法律、法规和政策等方面的宣传教育，指导、协调有关部门和单位开展献血宣传。 -/
def norm_4cf6228e3d8f_11 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "加强献血法律、法规和政策等方面的宣传教育，指导、协调有关部门和单位开展献血宣传", .require⟩
theorem cases_4cf6228e3d8f_11 : Cases norm_4cf6228e3d8f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府卫生健康主管部门应当根据全省医疗用血需求和适龄人数等情况，制定年度献血计划，并定期通报各设区的市完成情况。 -/
def norm_4cf6228e3d8f_13 : Norm := ⟨"省人民政府卫生健康主管部门", "根据全省医疗用血需求和适龄人数等情况，制定年度献血计划，并定期通报各设区的市完成情况", .require⟩
theorem cases_4cf6228e3d8f_13 : Cases norm_4cf6228e3d8f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府教育主管部门应当指导学校将血液和献血的科学知识列为学生健康教育内容。 -/
def norm_4cf6228e3d8f_15 : Norm := ⟨"县级以上人民政府教育主管部门", "指导学校将血液和献血的科学知识列为学生健康教育内容", .require⟩
theorem cases_4cf6228e3d8f_15 : Cases norm_4cf6228e3d8f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府卫生健康主管部门应当会同公安、城市管理等部门确定流动献血车停靠点。 -/
def norm_4cf6228e3d8f_20 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "会同公安、城市管理等部门确定流动献血车停靠点", .require⟩
theorem cases_4cf6228e3d8f_20 : Cases norm_4cf6228e3d8f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　医疗机构应当加强临床用血管理，按照国家及本省有关规定设立临床用血管理机构或者专职管理人员，科学制定临床用血计划。 -/
def norm_4cf6228e3d8f_28 : Norm := ⟨"医疗机构", "加强临床用血管理，按照国家及本省有关规定设立临床用血管理机构或者专职管理人员，科学制定临床用血计划", .require⟩
theorem cases_4cf6228e3d8f_28 : Cases norm_4cf6228e3d8f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗机构应当推动医学科学技术创新，推行节约用血和合理化用血，采用成分输血、自体输血等技术手段，提高血液利用效率，降低异体血液依赖，提高科学用血水平。 -/
def norm_4cf6228e3d8f_29 : Norm := ⟨"医疗机构", "推动医学科学技术创新，推行节约用血和合理化用血，采用成分输血、自体输血等技术手段，提高血液利用效率，降低异体血液依赖，提高科学用血水平", .require⟩
theorem cases_4cf6228e3d8f_29 : Cases norm_4cf6228e3d8f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府卫生健康主管部门应当根据各区域采血量和临床用血需求等情况，制定全省临床用血调剂计划。 -/
def norm_4cf6228e3d8f_31 : Norm := ⟨"省人民政府卫生健康主管部门", "根据各区域采血量和临床用血需求等情况，制定全省临床用血调剂计划", .require⟩
theorem cases_4cf6228e3d8f_31 : Cases norm_4cf6228e3d8f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当将血液应急保障纳入应急体系建设范畴，加强应急献血队伍建设，适时开展应急演练。 -/
def norm_4cf6228e3d8f_32 : Norm := ⟨"县级以上人民政府", "将血液应急保障纳入应急体系建设范畴，加强应急献血队伍建设，适时开展应急演练", .require⟩
theorem cases_4cf6228e3d8f_32 : Cases norm_4cf6228e3d8f_32 .aligned .opposed := obligation _ _

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
-/
/- 原文节选　第四条　县级以上人民政府应当对本行政区域内环境质量负责，政府主要负责人是第一责任人。 -/
def norm_d9d8aef24565_4 : Norm := ⟨"县级以上人民政府", "对本行政区域内环境质量负责，政府主要负责人是第一责任人", .require⟩
theorem cases_d9d8aef24565_4 : Cases norm_d9d8aef24565_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当采取措施，严格控制主要污染物排放增量。 -/
def norm_d9d8aef24565_9 : Norm := ⟨"县级以上人民政府", "采取措施，严格控制主要污染物排放增量", .require⟩
theorem cases_d9d8aef24565_9 : Cases norm_d9d8aef24565_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及其有关部门应当将本行政区域内环境污染严重的地区、行业和企业列为重点监督管理对象，实行重点管理，定期督查。 -/
def norm_d9d8aef24565_10 : Norm := ⟨"县级以上人民政府及其有关部门", "将本行政区域内环境污染严重的地区、行业和企业列为重点监督管理对象，实行重点管理，定期督查", .require⟩
theorem cases_d9d8aef24565_10 : Cases norm_d9d8aef24565_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省和设区的市人民政府应当每年组织环保、发展改革、统计、监察等部门对下一级人民政府上一年度主要污染物排放总量控制情况进行考核，考核结果作为对下一级人民政府和政府负责人综合考核评价的重要依据。 -/
def norm_d9d8aef24565_11 : Norm := ⟨"省和设区的市人民政府", "每年组织环保、发展改革、统计、监察等部门对下一级人民政府上一年度主要污染物排放总量控制情况进行考核，考核结果作为对下一级人民政府和政府负责人综合考核评价的重要依据", .require⟩
theorem cases_d9d8aef24565_11 : Cases norm_d9d8aef24565_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　环保部门应当建立健全环境监测体系和环境监督机制，加强对本行政区域的排污单位进行监督性监测，保障环境安全。 -/
def norm_d9d8aef24565_16 : Norm := ⟨"环保部门", "建立健全环境监测体系和环境监督机制，加强对本行政区域的排污单位进行监督性监测，保障环境安全", .require⟩
theorem cases_d9d8aef24565_16 : Cases norm_d9d8aef24565_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　环保部门应当建立环境污染防治投诉制度，公布投诉电话、电子信箱，畅通投诉渠道，依法处理环境污染防治投诉，并保护投诉人的权益。 -/
def norm_d9d8aef24565_19 : Norm := ⟨"环保部门", "建立环境污染防治投诉制度，公布投诉电话、电子信箱，畅通投诉渠道，依法处理环境污染防治投诉，并保护投诉人的权益", .require⟩
theorem cases_d9d8aef24565_19 : Cases norm_d9d8aef24565_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　环保部门和有关部门应当建立环境监督信息通报制度。 -/
def norm_d9d8aef24565_20 : Norm := ⟨"环保部门和有关部门", "建立环境监督信息通报制度", .require⟩
theorem cases_d9d8aef24565_20 : Cases norm_d9d8aef24565_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　排污单位应当根据所在地人民政府的应急预案和本单位的具体情况，制定本单位环境污染事故应急方案，并报所在地环保部门备案。 -/
def norm_d9d8aef24565_21 : Norm := ⟨"排污单位", "根据所在地人民政府的应急预案和本单位的具体情况，制定本单位环境污染事故应急方案，并报所在地环保部门备案", .require⟩
theorem cases_d9d8aef24565_21 : Cases norm_d9d8aef24565_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　环保部门应当依照国家和本省有关规定，公开环境信息，保障公众的环境信息知情权和对环境保护工作的监督权。 -/
def norm_d9d8aef24565_22 : Norm := ⟨"环保部门", "依照国家和本省有关规定，公开环境信息，保障公众的环境信息知情权和对环境保护工作的监督权", .require⟩
theorem cases_d9d8aef24565_22 : Cases norm_d9d8aef24565_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当加强饮用水水源保护，科学划定和调整饮用水水源保护区。 -/
def norm_d9d8aef24565_25 : Norm := ⟨"县级以上人民政府", "加强饮用水水源保护，科学划定和调整饮用水水源保护区", .require⟩
theorem cases_d9d8aef24565_25 : Cases norm_d9d8aef24565_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省环保部门应当会同水利、国土资源等部门按照科学规划、合理布局的原则，组织建立全省水环境监测网络，对水质状况进行监测、评价。 -/
def norm_d9d8aef24565_26 : Norm := ⟨"省环保部门", "会同水利、国土资源等部门按照科学规划、合理布局的原则，组织建立全省水环境监测网络，对水质状况进行监测、评价", .require⟩
theorem cases_d9d8aef24565_26 : Cases norm_d9d8aef24565_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府农业行政主管部门应当合理划定畜禽、水产养殖区，加强畜禽、水产养殖污染防治的监督管理。 -/
def norm_d9d8aef24565_35 : Norm := ⟨"县级以上人民政府农业行政主管部门", "合理划定畜禽、水产养殖区，加强畜禽、水产养殖污染防治的监督管理", .require⟩
theorem cases_d9d8aef24565_35 : Cases norm_d9d8aef24565_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当采取措施削减二氧化硫排放总量，控制氮氧化物排放，降低硫沉降强度，减少重度酸沉降区面积，减轻大气污染程度，不断提高空气环境质量。 -/
def norm_d9d8aef24565_36 : Norm := ⟨"各级人民政府", "采取措施削减二氧化硫排放总量，控制氮氧化物排放，降低硫沉降强度，减少重度酸沉降区面积，减轻大气污染程度，不断提高空气环境质量", .require⟩
theorem cases_d9d8aef24565_36 : Cases norm_d9d8aef24565_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当鼓励、支持固体废物的资源化利用和无害化处置。 -/
def norm_d9d8aef24565_44 : Norm := ⟨"县级以上人民政府", "鼓励、支持固体废物的资源化利用和无害化处置", .require⟩
theorem cases_d9d8aef24565_44 : Cases norm_d9d8aef24565_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　生产企业应当采取循环使用包装物、简装产品等措施，减少使用包装材料和产生包装性废物。 -/
def norm_d9d8aef24565_48 : Norm := ⟨"生产企业", "采取循环使用包装物、简装产品等措施，减少使用包装材料和产生包装性废物", .require⟩
theorem cases_d9d8aef24565_48 : Cases norm_d9d8aef24565_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当采取措施，推进农村垃圾集中收集和无害化处理。 -/
def norm_d9d8aef24565_52 : Norm := ⟨"县级以上人民政府", "采取措施，推进农村垃圾集中收集和无害化处理", .require⟩
theorem cases_d9d8aef24565_52 : Cases norm_d9d8aef24565_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　城市人民政府应当逐步在城区主要交通要道、商业区和人口集中区域设置噪声监测设施，加强环境噪声监控。 -/
def norm_d9d8aef24565_53 : Norm := ⟨"城市人民政府", "逐步在城区主要交通要道、商业区和人口集中区域设置噪声监测设施，加强环境噪声监控", .require⟩
theorem cases_d9d8aef24565_53 : Cases norm_d9d8aef24565_53 .aligned .opposed := obligation _ _

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
-/
/- 原文节选　第五条　县级以上人民政府应当将本行政区域内生活垃圾管理工作纳入本级国民经济和社会发展规划以及生态环境保护规划，建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设，所需经费列入本级财政预算。 -/
def norm_65e1f07e5d9b_5 : Norm := ⟨"县级以上人民政府", "将本行政区域内生活垃圾管理工作纳入本级国民经济和社会发展规划以及生态环境保护规划，建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设，所需经费列入本级财政预算", .require⟩
theorem cases_65e1f07e5d9b_5 : Cases norm_65e1f07e5d9b_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当推动生活垃圾分类投放、收集、运输、处理的碳减排工作，促进低碳经济高质量发展。 -/
def norm_65e1f07e5d9b_9 : Norm := ⟨"县级以上人民政府", "推动生活垃圾分类投放、收集、运输、处理的碳减排工作，促进低碳经济高质量发展", .require⟩
theorem cases_65e1f07e5d9b_9 : Cases norm_65e1f07e5d9b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府及有关部门应当加强对生活垃圾源头减量、全程分类、资源化利用、无害化处理的宣传和引导，普及生活垃圾减量、分类知识，推广典型经验。 -/
def norm_65e1f07e5d9b_11 : Norm := ⟨"各级人民政府及有关部门", "加强对生活垃圾源头减量、全程分类、资源化利用、无害化处理的宣传和引导，普及生活垃圾减量、分类知识，推广典型经验", .require⟩
theorem cases_65e1f07e5d9b_11 : Cases norm_65e1f07e5d9b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自关闭、闲置、拆除生活垃圾处理设施、场所。 -/
def norm_65e1f07e5d9b_19 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置、拆除生活垃圾处理设施、场所", .forbid⟩
theorem cases_65e1f07e5d9b_19 : Cases norm_65e1f07e5d9b_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　各级人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，鼓励使用有利于生活垃圾减量化、资源化、无害化的产品，减少生活垃圾的产生，促进资源节约和循环利用。 -/
def norm_65e1f07e5d9b_21 : Norm := ⟨"各级人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，鼓励使用有利于生活垃圾减量化、资源化、无害化的产品，减少生活垃圾的产生，促进资源节约和循环利用", .require⟩
theorem cases_65e1f07e5d9b_21 : Cases norm_65e1f07e5d9b_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生活垃圾处理等企业应当设立每年一次以上的开放日或者网络开放平台，接受公众参观和访问，增强公众生活垃圾减量、分类意识和参与度。 -/
def norm_65e1f07e5d9b_43 : Norm := ⟨"生活垃圾处理等企业", "设立每年一次以上的开放日或者网络开放平台，接受公众参观和访问，增强公众生活垃圾减量、分类意识和参与度", .require⟩
theorem cases_65e1f07e5d9b_43 : Cases norm_65e1f07e5d9b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　省人民政府住房和城乡建设主管部门应当会同有关部门推进全省生活垃圾管理信息化建设，指导设区的市、县（市、区）人民政府生活垃圾管理部门实现对生活垃圾管理工作的信息化。 -/
def norm_65e1f07e5d9b_49 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "会同有关部门推进全省生活垃圾管理信息化建设，指导设区的市、县（市、区）人民政府生活垃圾管理部门实现对生活垃圾管理工作的信息化", .require⟩
theorem cases_65e1f07e5d9b_49 : Cases norm_65e1f07e5d9b_49 .aligned .opposed := obligation _ _

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
-/
/- 原文节选　第三条　县级以上人民政府应当将电信业纳入国民经济和社会发展规划，支持电信业监督管理体系建设，并协调解决电信业发展中的重大问题。 -/
def norm_e12f1ac97a7b_3 : Norm := ⟨"县级以上人民政府", "将电信业纳入国民经济和社会发展规划，支持电信业监督管理体系建设，并协调解决电信业发展中的重大问题", .require⟩
theorem cases_e12f1ac97a7b_3 : Cases norm_e12f1ac97a7b_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　电信业务经营者应当为电信用户提供迅速、准确、安全、便利、畅通和价格合理的电信服务。 -/
def norm_e12f1ac97a7b_5 : Norm := ⟨"电信业务经营者", "为电信用户提供迅速、准确、安全、便利、畅通和价格合理的电信服务", .require⟩
theorem cases_e12f1ac97a7b_5 : Cases norm_e12f1ac97a7b_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及有关部门应当加强对电信法律法规、电信设施建设和保护、电磁辐射安全等与电信相关知识的宣传和普及。 -/
def norm_e12f1ac97a7b_8 : Norm := ⟨"县级以上人民政府及有关部门", "加强对电信法律法规、电信设施建设和保护、电磁辐射安全等与电信相关知识的宣传和普及", .require⟩
theorem cases_e12f1ac97a7b_8 : Cases norm_e12f1ac97a7b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　电信业务经营者应当按照技术可行、经济合理、公平公正、相互配合的原则实现网间互联互通。 -/
def norm_e12f1ac97a7b_11 : Norm := ⟨"电信业务经营者", "按照技术可行、经济合理、公平公正、相互配合的原则实现网间互联互通", .require⟩
theorem cases_e12f1ac97a7b_11 : Cases norm_e12f1ac97a7b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省通信管理机构应当建立健全电信市场的监督管理制度，采取随机抽查、定期巡查、重点检查等方式对电信活动及与电信有关的规划、建设、服务、安全等活动开展监督检查，推行执法全过程记录，并及时在省通信管理机构网站公布相关信息。 -/
def norm_e12f1ac97a7b_17 : Norm := ⟨"省通信管理机构", "建立健全电信市场的监督管理制度，采取随机抽查、定期巡查、重点检查等方式对电信活动及与电信有关的规划、建设、服务、安全等活动开展监督检查，推行执法全过程记录，并及时在省通信管理机构网站公布相关信息", .require⟩
theorem cases_e12f1ac97a7b_17 : Cases norm_e12f1ac97a7b_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　省通信管理机构应当建立健全电信行业信用管理制度，对电信业务经营者及其从业人员按照国家和省有关规定进行信用评价，定期向社会公布信用评价结果。 -/
def norm_e12f1ac97a7b_18 : Norm := ⟨"省通信管理机构", "建立健全电信行业信用管理制度，对电信业务经营者及其从业人员按照国家和省有关规定进行信用评价，定期向社会公布信用评价结果", .require⟩
theorem cases_e12f1ac97a7b_18 : Cases norm_e12f1ac97a7b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当将电信设施建设纳入城乡规划、土地利用总体规划，并与环境保护等规划相衔接，合理安排空间布局、建设用地和建设时序。 -/
def norm_e12f1ac97a7b_19 : Norm := ⟨"县级以上人民政府", "将电信设施建设纳入城乡规划、土地利用总体规划，并与环境保护等规划相衔接，合理安排空间布局、建设用地和建设时序", .require⟩
theorem cases_e12f1ac97a7b_19 : Cases norm_e12f1ac97a7b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省通信管理机构应当根据电信设施建设专项规划，推进电信网与广播电视传输网、互联网的共建共享，促进资源节约，实现网络资源的高效利用。 -/
def norm_e12f1ac97a7b_20 : Norm := ⟨"省通信管理机构", "根据电信设施建设专项规划，推进电信网与广播电视传输网、互联网的共建共享，促进资源节约，实现网络资源的高效利用", .require⟩
theorem cases_e12f1ac97a7b_20 : Cases norm_e12f1ac97a7b_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　电信业务经营者应当按照国家规定的电信服务标准向电信用户提供服务。 -/
def norm_e12f1ac97a7b_31 : Norm := ⟨"电信业务经营者", "按照国家规定的电信服务标准向电信用户提供服务", .require⟩
theorem cases_e12f1ac97a7b_31 : Cases norm_e12f1ac97a7b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　电信业务经营者应当为电信用户查询电信费用提供方便，制作清晰易懂的收费清单。 -/
def norm_e12f1ac97a7b_34 : Norm := ⟨"电信业务经营者", "为电信用户查询电信费用提供方便，制作清晰易懂的收费清单", .require⟩
theorem cases_e12f1ac97a7b_34 : Cases norm_e12f1ac97a7b_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省通信管理机构应当会同有关部门建立健全网络与信息安全制度，加强网络与信息安全工作的指导与监督，对网络与信息安全进行定期检查。 -/
def norm_e12f1ac97a7b_43 : Norm := ⟨"省通信管理机构", "会同有关部门建立健全网络与信息安全制度，加强网络与信息安全工作的指导与监督，对网络与信息安全进行定期检查", .require⟩
theorem cases_e12f1ac97a7b_43 : Cases norm_e12f1ac97a7b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　电信业务经营者不得窃听、窃用电信用户电话，或者擅自向他人提供电信用户通过电信网络传输的信息内容，泄露电信用户的通信秘密，妨碍电信用户的通信自由。 -/
def norm_e12f1ac97a7b_45 : Norm := ⟨"电信业务经营者", "窃听、窃用电信用户电话，或者擅自向他人提供电信用户通过电信网络传输的信息内容，泄露电信用户的通信秘密，妨碍电信用户的通信自由", .forbid⟩
theorem cases_e12f1ac97a7b_45 : Cases norm_e12f1ac97a7b_45 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　电信业务经营者应当通过电信系统自动记录并留存电信用户使用信息以及系统维护日志，记录保存期限按照国家有关规定执行。 -/
def norm_e12f1ac97a7b_46 : Norm := ⟨"电信业务经营者", "通过电信系统自动记录并留存电信用户使用信息以及系统维护日志，记录保存期限按照国家有关规定执行", .require⟩
theorem cases_e12f1ac97a7b_46 : Cases norm_e12f1ac97a7b_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　电信业务经营者应当配备必要的应急通信网络资源和设备，健全通信保障、网络与信息安全应急制度。 -/
def norm_e12f1ac97a7b_49 : Norm := ⟨"电信业务经营者", "配备必要的应急通信网络资源和设备，健全通信保障、网络与信息安全应急制度", .require⟩
theorem cases_e12f1ac97a7b_49 : Cases norm_e12f1ac97a7b_49 .aligned .opposed := obligation _ _

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
-/
/- 原文节选　第六条　各级人民政府及有关部门应当加强电动自行车消防安全宣传教育。 -/
def norm_f06651661462_6 : Norm := ⟨"各级人民政府及有关部门", "加强电动自行车消防安全宣传教育", .require⟩
theorem cases_f06651661462_6 : Cases norm_f06651661462_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电动自行车有关行业协会应当加强行业自律管理，将电动自行车消防安全管理纳入行业自律公约，督促会员单位落实，并协助相关行政管理部门做好电动自行车消防安全管理相关工作。 -/
def norm_f06651661462_7 : Norm := ⟨"电动自行车有关行业协会", "加强行业自律管理，将电动自行车消防安全管理纳入行业自律公约，督促会员单位落实，并协助相关行政管理部门做好电动自行车消防安全管理相关工作", .require⟩
theorem cases_f06651661462_7 : Cases norm_f06651661462_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府自然资源主管部门应当按照有关标准，并结合实际情况将车站、码头、商场、农贸市场、学校、医院、文化体育场馆、公园等公共场所，以及居民住宅小区、单位等新建建设工程电动自行车停放场所配建要求纳入相关国土空间详细规划或者有关地块的规划条件。 -/
def norm_f06651661462_13 : Norm := ⟨"县级以上人民政府自然资源主管部门", "按照有关标准，并结合实际情况将车站、码头、商场、农贸市场、学校、医院、文化体育场馆、公园等公共场所，以及居民住宅小区、单位等新建建设工程电动自行车停放场所配建要求纳入相关国土空间详细规划或者有关地块的规划条件", .require⟩
theorem cases_f06651661462_13 : Cases norm_f06651661462_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电动自行车使用人应当遵守消防法律、法规，规范电动自行车停放和充电行为。 -/
def norm_f06651661462_18 : Norm := ⟨"电动自行车使用人", "遵守消防法律、法规，规范电动自行车停放和充电行为", .require⟩
theorem cases_f06651661462_18 : Cases norm_f06651661462_18 .aligned .opposed := obligation _ _

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
-/
/- 原文节选　第五条　县级以上人民政府应当将矛盾纠纷多元化解工作纳入国民经济和社会发展规划、法治政府建设规划。 -/
def norm_0c592052d1b8_5 : Norm := ⟨"县级以上人民政府", "将矛盾纠纷多元化解工作纳入国民经济和社会发展规划、法治政府建设规划", .require⟩
theorem cases_0c592052d1b8_5 : Cases norm_0c592052d1b8_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当加强本行政区域纠纷预防和化解能力建设，督促有关部门落实纠纷化解职责，指导和推动乡镇（街道）、村（社区）有效化解矛盾纠纷。 -/
def norm_0c592052d1b8_8 : Norm := ⟨"县级以上人民政府", "加强本行政区域纠纷预防和化解能力建设，督促有关部门落实纠纷化解职责，指导和推动乡镇（街道）、村（社区）有效化解矛盾纠纷", .require⟩
theorem cases_0c592052d1b8_8 : Cases norm_0c592052d1b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关应当建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，加强与人民调解委员会的衔接联动，配合人民检察院、人民法院做好案件当事人的和解和调解工作。 -/
def norm_0c592052d1b8_13 : Norm := ⟨"公安机关", "建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，加强与人民调解委员会的衔接联动，配合人民检察院、人民法院做好案件当事人的和解和调解工作", .require⟩
theorem cases_0c592052d1b8_13 : Cases norm_0c592052d1b8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　信访工作机构应当建立健全访调对接机制，通过法定途径分类处理信访事项，建立与调解、行政裁决、行政复议、仲裁、诉讼等途径相衔接的工作机制，将信访纳入法治化轨道。 -/
def norm_0c592052d1b8_15 : Norm := ⟨"信访工作机构", "建立健全访调对接机制，通过法定途径分类处理信访事项，建立与调解、行政裁决、行政复议、仲裁、诉讼等途径相衔接的工作机制，将信访纳入法治化轨道", .require⟩
theorem cases_0c592052d1b8_15 : Cases norm_0c592052d1b8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　人民调解委员会和其他具有调解职能的组织应当建立健全各项调解工作制度，依法开展调解工作。 -/
def norm_0c592052d1b8_19 : Norm := ⟨"人民调解委员会和其他具有调解职能的组织", "建立健全各项调解工作制度，依法开展调解工作", .require⟩
theorem cases_0c592052d1b8_19 : Cases norm_0c592052d1b8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当建立健全矛盾纠纷排查制度。 -/
def norm_0c592052d1b8_22 : Norm := ⟨"各级人民政府", "建立健全矛盾纠纷排查制度", .require⟩
theorem cases_0c592052d1b8_22 : Cases norm_0c592052d1b8_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　调解组织应当记录调解情况。 -/
def norm_0c592052d1b8_42 : Norm := ⟨"调解组织", "记录调解情况", .require⟩
theorem cases_0c592052d1b8_42 : Cases norm_0c592052d1b8_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当将矛盾纠纷多元化解工作经费、人民调解委员会补助经费、人民调解员补贴经费、劳动人事争议仲裁工作经费、农村土地承包经营纠纷仲裁工作经费等列入财政预算。 -/
def norm_0c592052d1b8_44 : Norm := ⟨"各级人民政府", "将矛盾纠纷多元化解工作经费、人民调解委员会补助经费、人民调解员补贴经费、劳动人事争议仲裁工作经费、农村土地承包经营纠纷仲裁工作经费等列入财政预算", .require⟩
theorem cases_0c592052d1b8_44 : Cases norm_0c592052d1b8_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当加强人民调解员队伍建设。 -/
def norm_0c592052d1b8_46 : Norm := ⟨"各级人民政府", "加强人民调解员队伍建设", .require⟩
theorem cases_0c592052d1b8_46 : Cases norm_0c592052d1b8_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　司法行政部门应当对调解员、农村法律明白人骨干加强法律政策、专业知识和调解技能等方面的教育培训。 -/
def norm_0c592052d1b8_47 : Norm := ⟨"司法行政部门", "对调解员、农村法律明白人骨干加强法律政策、专业知识和调解技能等方面的教育培训", .require⟩
theorem cases_0c592052d1b8_47 : Cases norm_0c592052d1b8_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府及其有关部门应当加强信息化建设，积极运用人工智能、大数据、云计算、区块链等技术，实现数据互联共享，为矛盾纠纷多元化解工作提供服务。 -/
def norm_0c592052d1b8_49 : Norm := ⟨"县级以上人民政府及其有关部门", "加强信息化建设，积极运用人工智能、大数据、云计算、区块链等技术，实现数据互联共享，为矛盾纠纷多元化解工作提供服务", .require⟩
theorem cases_0c592052d1b8_49 : Cases norm_0c592052d1b8_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当将矛盾纠纷多元化解工作纳入年度工作考核。 -/
def norm_0c592052d1b8_50 : Norm := ⟨"各级人民政府", "将矛盾纠纷多元化解工作纳入年度工作考核", .require⟩
theorem cases_0c592052d1b8_50 : Cases norm_0c592052d1b8_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级平安建设统筹协调机构应当建立督查机制，定期对本行政区域矛盾纠纷多元化解工作进行督查。 -/
def norm_0c592052d1b8_51 : Norm := ⟨"各级平安建设统筹协调机构", "建立督查机制，定期对本行政区域矛盾纠纷多元化解工作进行督查", .require⟩
theorem cases_0c592052d1b8_51 : Cases norm_0c592052d1b8_51 .aligned .opposed := obligation _ _

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
-/
/- 原文节选　第五条　各级人民政府应当加强矿产资源的保护工作，依法维护本行政区域内矿产资源的国家所有权，维护探矿权人、采矿权人的合法权益，维护矿区和勘查工作区的生产、工作秩序，保障矿产资源的有序勘查和合理开发利用。 -/
def norm_bf45389dc0e3_5 : Norm := ⟨"各级人民政府", "加强矿产资源的保护工作，依法维护本行政区域内矿产资源的国家所有权，维护探矿权人、采矿权人的合法权益，维护矿区和勘查工作区的生产、工作秩序，保障矿产资源的有序勘查和合理开发利用", .require⟩
theorem cases_bf45389dc0e3_5 : Cases norm_bf45389dc0e3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府地质矿产主管部门应当依照本条例规定的权限，采取招标、拍卖、挂牌、协议、申请在先等方式对矿产资源勘查、开采实施行政许可。 -/
def norm_bf45389dc0e3_18 : Norm := ⟨"县级以上人民政府地质矿产主管部门", "依照本条例规定的权限，采取招标、拍卖、挂牌、协议、申请在先等方式对矿产资源勘查、开采实施行政许可", .require⟩
theorem cases_bf45389dc0e3_18 : Cases norm_bf45389dc0e3_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　探矿权人应当按期完成最低勘查投入。 -/
def norm_bf45389dc0e3_43 : Norm := ⟨"探矿权人", "按期完成最低勘查投入", .require⟩
theorem cases_bf45389dc0e3_43 : Cases norm_bf45389dc0e3_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　探矿权人应当按照勘查设计或者勘查实施方案施工，对勘查矿产资源遗留的钻孔、探井、探槽、巷道在停止使用前进行回填、封闭，对形成的危岩、危坡进行恢复治理，消除安全隐患。 -/
def norm_bf45389dc0e3_58 : Norm := ⟨"探矿权人", "按照勘查设计或者勘查实施方案施工，对勘查矿产资源遗留的钻孔、探井、探槽、巷道在停止使用前进行回填、封闭，对形成的危岩、危坡进行恢复治理，消除安全隐患", .require⟩
theorem cases_bf45389dc0e3_58 : Cases norm_bf45389dc0e3_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　采矿权申请人应当编制矿山地质环境保护、恢复治理与土地复垦方案，并按照采矿权审批登记权限报县级以上人民政府地质矿产主管部门批准。 -/
def norm_bf45389dc0e3_59 : Norm := ⟨"采矿权申请人", "编制矿山地质环境保护、恢复治理与土地复垦方案，并按照采矿权审批登记权限报县级以上人民政府地质矿产主管部门批准", .require⟩
theorem cases_bf45389dc0e3_59 : Cases norm_bf45389dc0e3_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府地质矿产主管部门应当在征求矿山所在地县级人民政府林业、水利、土地、农业、安监等有关部门和当地村民委员会的意见后，会同同级环境保护主管部门组织专家对已完成恢复治理或者已分期、分区完成恢复治理的工程进行验收。 -/
def norm_bf45389dc0e3_64 : Norm := ⟨"县级以上人民政府地质矿产主管部门", "在征求矿山所在地县级人民政府林业、水利、土地、农业、安监等有关部门和当地村民委员会的意见后，会同同级环境保护主管部门组织专家对已完成恢复治理或者已分期、分区完成恢复治理的工程进行验收", .require⟩
theorem cases_bf45389dc0e3_64 : Cases norm_bf45389dc0e3_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府地质矿产主管部门应当依法加强对矿产资源规划、勘查、开采和保护的监督管理，按照法定程序和要求履行职责，及时发现、制止和查处矿产资源违法行为，维护矿产资源勘查、开采的正常秩序。 -/
def norm_bf45389dc0e3_65 : Norm := ⟨"县级以上人民政府地质矿产主管部门", "依法加强对矿产资源规划、勘查、开采和保护的监督管理，按照法定程序和要求履行职责，及时发现、制止和查处矿产资源违法行为，维护矿产资源勘查、开采的正常秩序", .require⟩
theorem cases_bf45389dc0e3_65 : Cases norm_bf45389dc0e3_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　县级以上人民政府地质矿产主管部门应当建立本行政区域内的矿山地质环境监测工作体系，健全监测网络，对矿山地质环境进行动态监测，指导、监督采矿权人开展矿山地质环境监测，并将监测情况向社会公告。 -/
def norm_bf45389dc0e3_67 : Norm := ⟨"县级以上人民政府地质矿产主管部门", "建立本行政区域内的矿山地质环境监测工作体系，健全监测网络，对矿山地质环境进行动态监测，指导、监督采矿权人开展矿山地质环境监测，并将监测情况向社会公告", .require⟩
theorem cases_bf45389dc0e3_67 : Cases norm_bf45389dc0e3_67 .aligned .opposed := obligation _ _

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
-/
/- 原文节选　第五条　县级以上人民政府应当建立社会保障卡一卡通工作协调机制，组织领导社会保障卡一卡通管理、应用与服务工作，研究解决重大问题。 -/
def norm_d885dd701812_5 : Norm := ⟨"县级以上人民政府", "建立社会保障卡一卡通工作协调机制，组织领导社会保障卡一卡通管理、应用与服务工作，研究解决重大问题", .require⟩
theorem cases_d885dd701812_5 : Cases norm_d885dd701812_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府政务服务管理部门和人力资源社会保障主管部门应当会同有关部门，依托全省统一数据共享交换平台和社会保障卡一卡通平台，实现社会保障卡及其关联业务数据互联互通、实时共享。 -/
def norm_d885dd701812_6 : Norm := ⟨"省人民政府政务服务管理部门和人力资源社会保障主管部门", "会同有关部门，依托全省统一数据共享交换平台和社会保障卡一卡通平台，实现社会保障卡及其关联业务数据互联互通、实时共享", .require⟩
theorem cases_d885dd701812_6 : Cases norm_d885dd701812_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府政务服务管理部门和人力资源社会保障主管部门应当会同有关部门，按照国家和省有关规定，逐步推动社会保障卡一卡通应用服务事项一网通办、全省通办。 -/
def norm_d885dd701812_7 : Norm := ⟨"县级以上人民政府政务服务管理部门和人力资源社会保障主管部门", "会同有关部门，按照国家和省有关规定，逐步推动社会保障卡一卡通应用服务事项一网通办、全省通办", .require⟩
theorem cases_d885dd701812_7 : Cases norm_d885dd701812_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府人力资源社会保障主管部门应当会同有关部门、人民团体以及社会保障卡合作银行完善社会保障卡服务体系，规范办事流程，在办理社会保障卡申领、使用、挂失、解挂、补换、注销、密码修改等业务时提供便利。 -/
def norm_d885dd701812_9 : Norm := ⟨"县级以上人民政府人力资源社会保障主管部门", "会同有关部门、人民团体以及社会保障卡合作银行完善社会保障卡服务体系，规范办事流程，在办理社会保障卡申领、使用、挂失、解挂、补换、注销、密码修改等业务时提供便利", .require⟩
theorem cases_d885dd701812_9 : Cases norm_d885dd701812_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府人力资源社会保障主管部门应当会同有关部门通过报刊、广播、电视和网络媒介，对社会保障卡的功能、应用领域、用卡规范和服务规程等开展宣传，营造良好的社会保障卡一卡通应用服务环境。 -/
def norm_d885dd701812_15 : Norm := ⟨"县级以上人民政府人力资源社会保障主管部门", "会同有关部门通过报刊、广播、电视和网络媒介，对社会保障卡的功能、应用领域、用卡规范和服务规程等开展宣传，营造良好的社会保障卡一卡通应用服务环境", .require⟩
theorem cases_d885dd701812_15 : Cases norm_d885dd701812_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府人力资源社会保障主管部门和政务服务管理部门应当会同有关部门利用技术、法律等手段，建立社会保障卡一卡通信息安全保障与监督机制，保障持卡人个人信息和资金安全。 -/
def norm_d885dd701812_16 : Norm := ⟨"县级以上人民政府人力资源社会保障主管部门和政务服务管理部门", "会同有关部门利用技术、法律等手段，建立社会保障卡一卡通信息安全保障与监督机制，保障持卡人个人信息和资金安全", .require⟩
theorem cases_d885dd701812_16 : Cases norm_d885dd701812_16 .aligned .opposed := obligation _ _

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
-/
/- 原文节选　第六条　禁毒委员会各成员单位应当依法履行禁毒工作职责，制定禁毒工作责任制，定期向禁毒委员会报告禁毒工作情况。 -/
def norm_e7b1b9dea823_6 : Norm := ⟨"禁毒委员会各成员单位", "依法履行禁毒工作职责，制定禁毒工作责任制，定期向禁毒委员会报告禁毒工作情况", .require⟩
theorem cases_e7b1b9dea823_6 : Cases norm_e7b1b9dea823_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府禁毒委员会应当根据实际情况，确定禁毒重点整治地区，明确整治工作目标，限期进行整治。 -/
def norm_e7b1b9dea823_7 : Norm := ⟨"县级以上人民政府禁毒委员会", "根据实际情况，确定禁毒重点整治地区，明确整治工作目标，限期进行整治", .require⟩
theorem cases_e7b1b9dea823_7 : Cases norm_e7b1b9dea823_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当支持禁毒志愿者组织、志愿者、社会工作者，以及其他单位和个人参与禁毒宣传教育、科学研究和戒毒社会服务等工作，并对禁毒志愿者组织、志愿者、社会工作者进行指导、培训，提供必要的工作条件。 -/
def norm_e7b1b9dea823_8 : Norm := ⟨"各级人民政府", "支持禁毒志愿者组织、志愿者、社会工作者，以及其他单位和个人参与禁毒宣传教育、科学研究和戒毒社会服务等工作，并对禁毒志愿者组织、志愿者、社会工作者进行指导、培训，提供必要的工作条件", .require⟩
theorem cases_e7b1b9dea823_8 : Cases norm_e7b1b9dea823_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府和有关部门应当建立健全举报奖励和举报人保护制度，对举报毒品违法犯罪并经查证属实的人员给予奖励，并对举报人的身份信息予以保密，对举报人予以保护。 -/
def norm_e7b1b9dea823_9 : Norm := ⟨"各级人民政府和有关部门", "建立健全举报奖励和举报人保护制度，对举报毒品违法犯罪并经查证属实的人员给予奖励，并对举报人的身份信息予以保密，对举报人予以保护", .require⟩
theorem cases_e7b1b9dea823_9 : Cases norm_e7b1b9dea823_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及相关部门应当做好禁毒宣传教育工作，将禁毒宣传教育与公民法治教育、道德教育、科普教育、健康教育、职业教育和预防艾滋病教育等相结合，提高公民的禁毒意识和自觉抵制毒品的能力。 -/
def norm_e7b1b9dea823_10 : Norm := ⟨"各级人民政府及相关部门", "做好禁毒宣传教育工作，将禁毒宣传教育与公民法治教育、道德教育、科普教育、健康教育、职业教育和预防艾滋病教育等相结合，提高公民的禁毒意识和自觉抵制毒品的能力", .require⟩
theorem cases_e7b1b9dea823_10 : Cases norm_e7b1b9dea823_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育部门应当将青少年毒品预防教育纳入学校教育内容，督促各级各类学校按照规定的课时要求，组织开展毒品预防教育活动，并加强对相关师资力量的培训。 -/
def norm_e7b1b9dea823_13 : Norm := ⟨"教育部门", "将青少年毒品预防教育纳入学校教育内容，督促各级各类学校按照规定的课时要求，组织开展毒品预防教育活动，并加强对相关师资力量的培训", .require⟩
theorem cases_e7b1b9dea823_13 : Cases norm_e7b1b9dea823_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　学校应当将毒品预防教育与法治教育、心理健康教育相结合，针对不同阶段学生的心理特点和毒品认知能力，开展毒品预防教育。 -/
def norm_e7b1b9dea823_14 : Norm := ⟨"学校", "将毒品预防教育与法治教育、心理健康教育相结合，针对不同阶段学生的心理特点和毒品认知能力，开展毒品预防教育", .require⟩
theorem cases_e7b1b9dea823_14 : Cases norm_e7b1b9dea823_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加强对麻醉药品、精神药品、易制毒化学品管理工作的领导和协调，建立部门联合管理制度，并明确牵头部门负责具体协调工作，防止麻醉药品、精神药品、易制毒化学品流入非法渠道和被用于制造毒品。 -/
def norm_e7b1b9dea823_19 : Norm := ⟨"县级以上人民政府", "加强对麻醉药品、精神药品、易制毒化学品管理工作的领导和协调，建立部门联合管理制度，并明确牵头部门负责具体协调工作，防止麻醉药品、精神药品、易制毒化学品流入非法渠道和被用于制造毒品", .require⟩
theorem cases_e7b1b9dea823_19 : Cases norm_e7b1b9dea823_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当组织公安、农业、林业等部门加强巡查，发现非法种植毒品原植物的，立即采取措施予以制止、铲除。 -/
def norm_e7b1b9dea823_20 : Norm := ⟨"各级人民政府", "组织公安、农业、林业等部门加强巡查，发现非法种植毒品原植物的，立即采取措施予以制止、铲除", .require⟩
theorem cases_e7b1b9dea823_20 : Cases norm_e7b1b9dea823_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得为吸毒人员提供吸食、注射毒品用具。 -/
def norm_e7b1b9dea823_29 : Norm := ⟨"任何单位和个人", "为吸毒人员提供吸食、注射毒品用具", .forbid⟩
theorem cases_e7b1b9dea823_29 : Cases norm_e7b1b9dea823_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人不得制作、传播吸毒、贩毒、制毒的方法、技术、工艺、经验、工具等涉毒信息。 -/
def norm_e7b1b9dea823_30 : Norm := ⟨"任何单位和个人", "制作、传播吸毒、贩毒、制毒的方法、技术、工艺、经验、工具等涉毒信息", .forbid⟩
theorem cases_e7b1b9dea823_30 : Cases norm_e7b1b9dea823_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　各级人民政府应当建立自愿戒毒、社区戒毒、强制隔离戒毒、社区康复相互衔接的戒毒工作机制，并对吸毒人员实行分类评估、分级管理、综合干预，纳入网格化社会管理服务体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。 -/
def norm_e7b1b9dea823_32 : Norm := ⟨"各级人民政府", "建立自愿戒毒、社区戒毒、强制隔离戒毒、社区康复相互衔接的戒毒工作机制，并对吸毒人员实行分类评估、分级管理、综合干预，纳入网格化社会管理服务体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员", .require⟩
theorem cases_e7b1b9dea823_32 : Cases norm_e7b1b9dea823_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府公安机关应当对吸毒人员进行登记并录入信息系统，依法实行动态管控，实现与司法行政部门的强制隔离戒毒人员信息互通互享。 -/
def norm_e7b1b9dea823_33 : Norm := ⟨"县级以上人民政府公安机关", "对吸毒人员进行登记并录入信息系统，依法实行动态管控，实现与司法行政部门的强制隔离戒毒人员信息互通互享", .require⟩
theorem cases_e7b1b9dea823_33 : Cases norm_e7b1b9dea823_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府卫生部门应当会同公安机关和司法行政部门制定戒毒医疗机构设置规划，或者将戒毒医疗机构设置纳入当地医疗卫生服务体系规划和医疗机构设置规划，并对强制隔离戒毒场所医疗机构提供指导和支持。 -/
def norm_e7b1b9dea823_36 : Norm := ⟨"县级以上人民政府卫生部门", "会同公安机关和司法行政部门制定戒毒医疗机构设置规划，或者将戒毒医疗机构设置纳入当地医疗卫生服务体系规划和医疗机构设置规划，并对强制隔离戒毒场所医疗机构提供指导和支持", .require⟩
theorem cases_e7b1b9dea823_36 : Cases norm_e7b1b9dea823_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府卫生部门应当会同公安机关、食品药品监督管理部门，根据国家和本省有关规定，合理布局、科学设置药物维持治疗门诊和服药点，方便吸毒成瘾人员就近治疗。 -/
def norm_e7b1b9dea823_37 : Norm := ⟨"县级以上人民政府卫生部门", "会同公安机关、食品药品监督管理部门，根据国家和本省有关规定，合理布局、科学设置药物维持治疗门诊和服药点，方便吸毒成瘾人员就近治疗", .require⟩
theorem cases_e7b1b9dea823_37 : Cases norm_e7b1b9dea823_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当在基础设施建设等方面加强对社区禁毒工作的扶持，保障社区戒毒、社区康复工作的开展。 -/
def norm_e7b1b9dea823_38 : Norm := ⟨"县级以上人民政府", "在基础设施建设等方面加强对社区禁毒工作的扶持，保障社区戒毒、社区康复工作的开展", .require⟩
theorem cases_e7b1b9dea823_38 : Cases norm_e7b1b9dea823_38 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　司法行政部门应当主动联系社区戒毒、社区康复工作机构，加强对社区矫正人员中的吸毒人员的管理。 -/
def norm_e7b1b9dea823_50 : Norm := ⟨"司法行政部门", "主动联系社区戒毒、社区康复工作机构，加强对社区矫正人员中的吸毒人员的管理", .require⟩
theorem cases_e7b1b9dea823_50 : Cases norm_e7b1b9dea823_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府及其有关部门应当扶持和鼓励强制隔离戒毒场所、社区戒毒、社区康复场所开展职业技能培训，扶持和鼓励社会力量参与戒毒康复人员的职业技能培训，对符合条件的人员按照规定给予职业培训补贴。 -/
def norm_e7b1b9dea823_51 : Norm := ⟨"各级人民政府及其有关部门", "扶持和鼓励强制隔离戒毒场所、社区戒毒、社区康复场所开展职业技能培训，扶持和鼓励社会力量参与戒毒康复人员的职业技能培训，对符合条件的人员按照规定给予职业培训补贴", .require⟩
theorem cases_e7b1b9dea823_51 : Cases norm_e7b1b9dea823_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当加强禁毒委员会办公室及公安、司法行政等禁毒专业队伍建设，配备与禁毒任务相适应的禁毒工作人员。 -/
def norm_e7b1b9dea823_52 : Norm := ⟨"县级以上人民政府", "加强禁毒委员会办公室及公安、司法行政等禁毒专业队伍建设，配备与禁毒任务相适应的禁毒工作人员", .require⟩
theorem cases_e7b1b9dea823_52 : Cases norm_e7b1b9dea823_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　省禁毒委员会应当会同公安、司法行政、科技、教育、卫生等部门制定禁毒人才培养和科研规划，加强禁毒人才培养，促进禁毒科研成果转化，开发、引进先进的禁毒技术、装备和戒毒方法。 -/
def norm_e7b1b9dea823_53 : Norm := ⟨"省禁毒委员会", "会同公安、司法行政、科技、教育、卫生等部门制定禁毒人才培养和科研规划，加强禁毒人才培养，促进禁毒科研成果转化，开发、引进先进的禁毒技术、装备和戒毒方法", .require⟩
theorem cases_e7b1b9dea823_53 : Cases norm_e7b1b9dea823_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省禁毒委员会应当推进禁毒信息化建设，建立毒品监测预警平台，采集、分析、研判、发布各类涉毒信息。 -/
def norm_e7b1b9dea823_54 : Norm := ⟨"省禁毒委员会", "推进禁毒信息化建设，建立毒品监测预警平台，采集、分析、研判、发布各类涉毒信息", .require⟩
theorem cases_e7b1b9dea823_54 : Cases norm_e7b1b9dea823_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府应当加强对禁毒工作人员的职业培训和保护，落实在禁毒工作中牺牲、伤残人员的抚恤优待政策。 -/
def norm_e7b1b9dea823_55 : Norm := ⟨"各级人民政府", "加强对禁毒工作人员的职业培训和保护，落实在禁毒工作中牺牲、伤残人员的抚恤优待政策", .require⟩
theorem cases_e7b1b9dea823_55 : Cases norm_e7b1b9dea823_55 .aligned .opposed := obligation _ _

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
-/
/- 原文节选　第五条　县级以上人民政府应当加强对科普工作的领导，将科普工作纳入国民经济和社会发展规划，制定促进科普工作发展的措施，为开展科普工作创造良好的环境和条件。 -/
def norm_3e9b7ef3c1a1_5 : Norm := ⟨"县级以上人民政府", "加强对科普工作的领导，将科普工作纳入国民经济和社会发展规划，制定促进科普工作发展的措施，为开展科普工作创造良好的环境和条件", .require⟩
theorem cases_3e9b7ef3c1a1_5 : Cases norm_3e9b7ef3c1a1_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府教育主管部门应当会同有关单位加强未成年人科普工作，在未成年人中倡导科学精神，培养对科学的兴趣和爱好，普及保护环境、节约资源、心理生理健康、安全避险等知识。 -/
def norm_3e9b7ef3c1a1_9 : Norm := ⟨"县级以上人民政府教育主管部门", "会同有关单位加强未成年人科普工作，在未成年人中倡导科学精神，培养对科学的兴趣和爱好，普及保护环境、节约资源、心理生理健康、安全避险等知识", .require⟩
theorem cases_3e9b7ef3c1a1_9 : Cases norm_3e9b7ef3c1a1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当加强农村科普能力建设，建立健全农村科普网络。 -/
def norm_3e9b7ef3c1a1_11 : Norm := ⟨"各级人民政府", "加强农村科普能力建设，建立健全农村科普网络", .require⟩
theorem cases_3e9b7ef3c1a1_11 : Cases norm_3e9b7ef3c1a1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　农村基层组织应当根据当地经济与社会发展需要开展科普活动，向农民宣传、示范科学的生产方式和文明、健康的生活方式。 -/
def norm_3e9b7ef3c1a1_12 : Norm := ⟨"农村基层组织", "根据当地经济与社会发展需要开展科普活动，向农民宣传、示范科学的生产方式和文明、健康的生活方式", .require⟩
theorem cases_3e9b7ef3c1a1_12 : Cases norm_3e9b7ef3c1a1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府人力资源社会保障主管部门应当会同有关单位，加强城镇劳动者科技教育培训的宏观管理和统筹协调，组织开展多种形式的劳动预备制培训、再就业培训、创业培训、农村进城务工人员培训、在职培训和继续教育。 -/
def norm_3e9b7ef3c1a1_13 : Norm := ⟨"县级以上人民政府人力资源社会保障主管部门", "会同有关单位，加强城镇劳动者科技教育培训的宏观管理和统筹协调，组织开展多种形式的劳动预备制培训、再就业培训、创业培训、农村进城务工人员培训、在职培训和继续教育", .require⟩
theorem cases_3e9b7ef3c1a1_13 : Cases norm_3e9b7ef3c1a1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　企业应当根据本单位生产经营和业务活动的需要，在职工中开展技能培训、技术竞赛和技术革新等活动，提高职工的科学素质和自我发展与创新能力，推动企业的技术创新。 -/
def norm_3e9b7ef3c1a1_15 : Norm := ⟨"企业", "根据本单位生产经营和业务活动的需要，在职工中开展技能培训、技术竞赛和技术革新等活动，提高职工的科学素质和自我发展与创新能力，推动企业的技术创新", .require⟩
theorem cases_3e9b7ef3c1a1_15 : Cases norm_3e9b7ef3c1a1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上公务员管理部门应当将科普教育纳入公务员教育培训计划。 -/
def norm_3e9b7ef3c1a1_16 : Norm := ⟨"县级以上公务员管理部门", "将科普教育纳入公务员教育培训计划", .require⟩
theorem cases_3e9b7ef3c1a1_16 : Cases norm_3e9b7ef3c1a1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级机关应当组织公务员参与科普活动，学习科学知识，提高科学决策和科学管理能力。 -/
def norm_3e9b7ef3c1a1_17 : Norm := ⟨"各级机关", "组织公务员参与科普活动，学习科学知识，提高科学决策和科学管理能力", .require⟩
theorem cases_3e9b7ef3c1a1_17 : Cases norm_3e9b7ef3c1a1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当将科普经费列入本级财政预算，逐年提高科普投入水平，保障科普工作顺利开展。 -/
def norm_3e9b7ef3c1a1_29 : Norm := ⟨"各级人民政府", "将科普经费列入本级财政预算，逐年提高科普投入水平，保障科普工作顺利开展", .require⟩
theorem cases_3e9b7ef3c1a1_29 : Cases norm_3e9b7ef3c1a1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强科普设施建设。 -/
def norm_3e9b7ef3c1a1_30 : Norm := ⟨"县级以上人民政府", "加强科普设施建设", .require⟩
theorem cases_3e9b7ef3c1a1_30 : Cases norm_3e9b7ef3c1a1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得毁损、侵占科普场馆、设施。 -/
def norm_3e9b7ef3c1a1_31 : Norm := ⟨"任何单位和个人", "毁损、侵占科普场馆、设施", .forbid⟩
theorem cases_3e9b7ef3c1a1_31 : Cases norm_3e9b7ef3c1a1_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　县级以上人民政府和有关部门应当加强科普组织和科普队伍建设，依法维护科普组织和科普工作者的合法权益，鼓励和扶持科普组织和科普工作者自主开展科普活动，依法兴办科普事业。 -/
def norm_3e9b7ef3c1a1_32 : Norm := ⟨"县级以上人民政府和有关部门", "加强科普组织和科普队伍建设，依法维护科普组织和科普工作者的合法权益，鼓励和扶持科普组织和科普工作者自主开展科普活动，依法兴办科普事业", .require⟩
theorem cases_3e9b7ef3c1a1_32 : Cases norm_3e9b7ef3c1a1_32 .aligned .opposed := obligation _ _

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
-/
/- 原文节选　第四条　省人民政府应当加强对科技创新资源的统筹，优化资源配置，制定、实施中长期科学和技术发展规划，推动科技创新工作跨部门、跨区域协同联动，确定重大科技项目布局，健全科技创新考核制度，促进和保障科技创新。 -/
def norm_c0971a342a03_4 : Norm := ⟨"省人民政府", "加强对科技创新资源的统筹，优化资源配置，制定、实施中长期科学和技术发展规划，推动科技创新工作跨部门、跨区域协同联动，确定重大科技项目布局，健全科技创新考核制度，促进和保障科技创新", .require⟩
theorem cases_c0971a342a03_4 : Cases norm_c0971a342a03_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府科学技术主管部门应当会同有关部门加强科技伦理审查监管。 -/
def norm_c0971a342a03_7 : Norm := ⟨"县级以上人民政府科学技术主管部门", "会同有关部门加强科技伦理审查监管", .require⟩
theorem cases_c0971a342a03_7 : Cases norm_c0971a342a03_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府及有关部门应当加强科技创新对乡村振兴的支撑作用，结合实际建设高水平农业科技创新平台，支持生物育种、农产品精深加工技术创新，支持开展现代种养、农作物病虫害防治、农业面源污染防治、污染土壤治理等技术攻关和推广应用，支持适合丘陵山区的高端智能农机装备自主研发制造与应用。 -/
def norm_c0971a342a03_13 : Norm := ⟨"县级以上人民政府及有关部门", "加强科技创新对乡村振兴的支撑作用，结合实际建设高水平农业科技创新平台，支持生物育种、农产品精深加工技术创新，支持开展现代种养、农作物病虫害防治、农业面源污染防治、污染土壤治理等技术攻关和推广应用，支持适合丘陵山区的高端智能农机装备自主研发制造与应用", .require⟩
theorem cases_c0971a342a03_13 : Cases norm_c0971a342a03_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及有关部门应当加强科技创新对保障人民健康、发展卫生健康事业和产业的支撑作用，鼓励卫生健康相关应用基础研究、前沿核心技术突破、重大传染病应对、常见多发疾病防控、医药健康产品研发、新型主动健康服务等领域科学研究和技术推广，支持建设国家医学中心和区域医疗中心。 -/
def norm_c0971a342a03_14 : Norm := ⟨"县级以上人民政府及有关部门", "加强科技创新对保障人民健康、发展卫生健康事业和产业的支撑作用，鼓励卫生健康相关应用基础研究、前沿核心技术突破、重大传染病应对、常见多发疾病防控、医药健康产品研发、新型主动健康服务等领域科学研究和技术推广，支持建设国家医学中心和区域医疗中心", .require⟩
theorem cases_c0971a342a03_14 : Cases norm_c0971a342a03_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及有关部门应当完善以市场为导向的绿色低碳技术创新体系，推动实现碳达峰碳中和目标。 -/
def norm_c0971a342a03_15 : Norm := ⟨"县级以上人民政府及有关部门", "完善以市场为导向的绿色低碳技术创新体系，推动实现碳达峰碳中和目标", .require⟩
theorem cases_c0971a342a03_15 : Cases norm_c0971a342a03_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当加强数字基础设施建设，推动数字技术创新应用，促进数字技术和实体经济深度融合，推动依法开展数据资源流通、应用、开发等活动，发挥数据资源的经济价值和社会效益。 -/
def norm_c0971a342a03_16 : Norm := ⟨"县级以上人民政府", "加强数字基础设施建设，推动数字技术创新应用，促进数字技术和实体经济深度融合，推动依法开展数据资源流通、应用、开发等活动，发挥数据资源的经济价值和社会效益", .require⟩
theorem cases_c0971a342a03_16 : Cases norm_c0971a342a03_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　国有企业应当加大科技创新投入，推进开放协同创新，按照规定实施股权和分红激励，提升科技创新能力，在科技创新中发挥示范引领作用。 -/
def norm_c0971a342a03_20 : Norm := ⟨"国有企业", "加大科技创新投入，推进开放协同创新，按照规定实施股权和分红激励，提升科技创新能力，在科技创新中发挥示范引领作用", .require⟩
theorem cases_c0971a342a03_20 : Cases norm_c0971a342a03_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当支持发展投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研发机构，引导新型研发机构聚焦科学研究、技术创新和研发服务。 -/
def norm_c0971a342a03_22 : Norm := ⟨"县级以上人民政府", "支持发展投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研发机构，引导新型研发机构聚焦科学研究、技术创新和研发服务", .require⟩
theorem cases_c0971a342a03_22 : Cases norm_c0971a342a03_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当支持科学技术研究开发机构、高等学校、企业加大创新人才培养力度，建立创新型人才培养机制和各类人才培养平台，开展岗位实践、技能培训、继续教育、学术交流等人才培训活动。 -/
def norm_c0971a342a03_27 : Norm := ⟨"县级以上人民政府", "支持科学技术研究开发机构、高等学校、企业加大创新人才培养力度，建立创新型人才培养机制和各类人才培养平台，开展岗位实践、技能培训、继续教育、学术交流等人才培训活动", .require⟩
theorem cases_c0971a342a03_27 : Cases norm_c0971a342a03_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当完善青年科技人才全链条培养制度，加强青年科技人才队伍建设，探索建立青年科技人才发现、遴选和符合人才成长规律的培养机制。 -/
def norm_c0971a342a03_28 : Norm := ⟨"县级以上人民政府", "完善青年科技人才全链条培养制度，加强青年科技人才队伍建设，探索建立青年科技人才发现、遴选和符合人才成长规律的培养机制", .require⟩
theorem cases_c0971a342a03_28 : Cases norm_c0971a342a03_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及有关部门应当制定农业科研和技术推广人才培养计划，组织开展基层农业科学技术人员定期培训，健全基层农业科技推广人员职称评定制度，创新农业科研人才激励机制，提高农业科学技术人员的生活条件和待遇。 -/
def norm_c0971a342a03_29 : Norm := ⟨"县级以上人民政府及有关部门", "制定农业科研和技术推广人才培养计划，组织开展基层农业科学技术人员定期培训，健全基层农业科技推广人员职称评定制度，创新农业科研人才激励机制，提高农业科学技术人员的生活条件和待遇", .require⟩
theorem cases_c0971a342a03_29 : Cases norm_c0971a342a03_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当制定和完善引进、留用科技创新人才的政策措施，加大科技创新人才的引进、留用力度。 -/
def norm_c0971a342a03_30 : Norm := ⟨"各级人民政府", "制定和完善引进、留用科技创新人才的政策措施，加大科技创新人才的引进、留用力度", .require⟩
theorem cases_c0971a342a03_30 : Cases norm_c0971a342a03_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及有关部门应当建立和完善科学技术人员服务基层、服务企业的长效机制。 -/
def norm_c0971a342a03_31 : Norm := ⟨"县级以上人民政府及有关部门", "建立和完善科学技术人员服务基层、服务企业的长效机制", .require⟩
theorem cases_c0971a342a03_31 : Cases norm_c0971a342a03_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府以及有关部门应当为科技创新人才在企业设立、项目申报、科研保障和户籍办理、子女入学入托、配偶就业、住房保障、社会保障等方面提供便利条件。 -/
def norm_c0971a342a03_35 : Norm := ⟨"各级人民政府以及有关部门", "为科技创新人才在企业设立、项目申报、科研保障和户籍办理、子女入学入托、配偶就业、住房保障、社会保障等方面提供便利条件", .require⟩
theorem cases_c0971a342a03_35 : Cases norm_c0971a342a03_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当制定相关扶持政策，通过贷款贴息、信贷风险补偿、保费补贴等资金引导方式，支持和鼓励企业、科学技术研究开发机构、高等学校、科学技术人员以及其他组织、个人单独或者联合实施科技创新成果转化和产业化。 -/
def norm_c0971a342a03_36 : Norm := ⟨"县级以上人民政府", "制定相关扶持政策，通过贷款贴息、信贷风险补偿、保费补贴等资金引导方式，支持和鼓励企业、科学技术研究开发机构、高等学校、科学技术人员以及其他组织、个人单独或者联合实施科技创新成果转化和产业化", .require⟩
theorem cases_c0971a342a03_36 : Cases norm_c0971a342a03_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府及有关主管部门应当按照国家有关规定推进知识产权归属和权益分配机制改革，探索赋予科学技术人员职务科技成果所有权或者长期使用权制度。 -/
def norm_c0971a342a03_38 : Norm := ⟨"省人民政府及有关主管部门", "按照国家有关规定推进知识产权归属和权益分配机制改革，探索赋予科学技术人员职务科技成果所有权或者长期使用权制度", .require⟩
theorem cases_c0971a342a03_38 : Cases norm_c0971a342a03_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府及有关主管部门应当培育和发展统一开放、互联互通、竞争有序的技术市场，完善科技成果转化服务平台建设，提供成果登记、查询、筛选、对接、洽谈等服务。 -/
def norm_c0971a342a03_40 : Norm := ⟨"县级以上人民政府及有关主管部门", "培育和发展统一开放、互联互通、竞争有序的技术市场，完善科技成果转化服务平台建设，提供成果登记、查询、筛选、对接、洽谈等服务", .require⟩
theorem cases_c0971a342a03_40 : Cases norm_c0971a342a03_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府及有关部门应当引导设立高水平的技术转移转化机构和创新创业服务机构，实施绩效评估及动态管理，对绩效评价优秀的按照本省有关规定给予奖补，鼓励其开展专业的咨询服务，促进科技创新成果的转化和产业化。 -/
def norm_c0971a342a03_41 : Norm := ⟨"县级以上人民政府及有关部门", "引导设立高水平的技术转移转化机构和创新创业服务机构，实施绩效评估及动态管理，对绩效评价优秀的按照本省有关规定给予奖补，鼓励其开展专业的咨询服务，促进科技创新成果的转化和产业化", .require⟩
theorem cases_c0971a342a03_41 : Cases norm_c0971a342a03_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府及有关部门应当支持首台（套）重大技术装备、首批次新材料、首版次软件的研发应用，完善研制、使用单位在产品创新、增值服务和示范应用等环节的激励和约束机制。 -/
def norm_c0971a342a03_42 : Norm := ⟨"县级以上人民政府及有关部门", "支持首台（套）重大技术装备、首批次新材料、首版次软件的研发应用，完善研制、使用单位在产品创新、增值服务和示范应用等环节的激励和约束机制", .require⟩
theorem cases_c0971a342a03_42 : Cases norm_c0971a342a03_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当加强统筹，优化创新区域布局，加强科技创新区域体系建设。 -/
def norm_c0971a342a03_43 : Norm := ⟨"省人民政府", "加强统筹，优化创新区域布局，加强科技创新区域体系建设", .require⟩
theorem cases_c0971a342a03_43 : Cases norm_c0971a342a03_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当提升科技管理能力，健全省、市、县三级科技创新组织管理体系，在人员、经费上给予保障。 -/
def norm_c0971a342a03_47 : Norm := ⟨"县级以上人民政府", "提升科技管理能力，健全省、市、县三级科技创新组织管理体系，在人员、经费上给予保障", .require⟩
theorem cases_c0971a342a03_47 : Cases norm_c0971a342a03_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　省人民政府应当支持设立科技发展基金，资助创新主体开展技术创新，推动科技成果转化与应用。 -/
def norm_c0971a342a03_50 : Norm := ⟨"省人民政府", "支持设立科技发展基金，资助创新主体开展技术创新，推动科技成果转化与应用", .require⟩
theorem cases_c0971a342a03_50 : Cases norm_c0971a342a03_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府应当根据科技创新的需要，按照统筹规划、突出共享、优化配置、综合集成、政府主导、多方共建的原则，统筹购置大型科学仪器、设备。 -/
def norm_c0971a342a03_54 : Norm := ⟨"省人民政府", "根据科技创新的需要，按照统筹规划、突出共享、优化配置、综合集成、政府主导、多方共建的原则，统筹购置大型科学仪器、设备", .require⟩
theorem cases_c0971a342a03_54 : Cases norm_c0971a342a03_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　省人民政府统计主管部门应当会同有关部门建立健全科学技术统计调查制度，强化协调机制，形成统计合力，掌握省内科学技术活动基本情况，完善统计指标和统计方法，对全省科技创新活动的能力、水平和绩效等进行统计监测和分析评估，定期向社会公布全省科技创新主要统计指标。 -/
def norm_c0971a342a03_60 : Norm := ⟨"省人民政府统计主管部门", "会同有关部门建立健全科学技术统计调查制度，强化协调机制，形成统计合力，掌握省内科学技术活动基本情况，完善统计指标和统计方法，对全省科技创新活动的能力、水平和绩效等进行统计监测和分析评估，定期向社会公布全省科技创新主要统计指标", .require⟩
theorem cases_c0971a342a03_60 : Cases norm_c0971a342a03_60 .aligned .opposed := obligation _ _

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
-/
/- 原文节选　第三条　县级以上人民政府应当加强对税费保障工作的领导，建立健全税费保障工作机制，组织有关部门、单位依据自身职责落实税费保障措施，协调解决税费保障工作中的重大问题。 -/
def norm_10edd4804f41_3 : Norm := ⟨"县级以上人民政府", "加强对税费保障工作的领导，建立健全税费保障工作机制，组织有关部门、单位依据自身职责落实税费保障措施，协调解决税费保障工作中的重大问题", .require⟩
theorem cases_10edd4804f41_3 : Cases norm_10edd4804f41_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　税务机关应当运用大数据、云计算、人工智能、区块链、移动互联网等现代信息技术，推进智慧税务建设，完善对纳税缴费的数字化、智能化管理，提高税费服务和监管能力。 -/
def norm_10edd4804f41_4 : Norm := ⟨"税务机关", "运用大数据、云计算、人工智能、区块链、移动互联网等现代信息技术，推进智慧税务建设，完善对纳税缴费的数字化、智能化管理，提高税费服务和监管能力", .require⟩
theorem cases_10edd4804f41_4 : Cases norm_10edd4804f41_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当根据实际情况组织税务机关服务窗口进驻政务服务中心，实现税费业务与政府其他政务服务事项集中办理。 -/
def norm_10edd4804f41_7 : Norm := ⟨"各级人民政府", "根据实际情况组织税务机关服务窗口进驻政务服务中心，实现税费业务与政府其他政务服务事项集中办理", .require⟩
theorem cases_10edd4804f41_7 : Cases norm_10edd4804f41_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　税务机关应当落实首问责任、一次性告知、容缺办理、告知承诺等服务制度，完善预约、延时、错时等服务措施，精简税费资料、优化办事流程、压缩办理时间，降低办税缴费成本。 -/
def norm_10edd4804f41_8 : Norm := ⟨"税务机关", "落实首问责任、一次性告知、容缺办理、告知承诺等服务制度，完善预约、延时、错时等服务措施，精简税费资料、优化办事流程、压缩办理时间，降低办税缴费成本", .require⟩
theorem cases_10edd4804f41_8 : Cases norm_10edd4804f41_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　税务机关应当依法公开职责权限、税费政策、办税缴费程序、服务规范、权利救济、监督渠道等事项，依法保障纳税人、缴费人和扣缴义务人的知情权、参与权、监督权和获得救济的权利。 -/
def norm_10edd4804f41_9 : Norm := ⟨"税务机关", "依法公开职责权限、税费政策、办税缴费程序、服务规范、权利救济、监督渠道等事项，依法保障纳税人、缴费人和扣缴义务人的知情权、参与权、监督权和获得救济的权利", .require⟩
theorem cases_10edd4804f41_9 : Cases norm_10edd4804f41_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　税务机关应当持续完善税费服务方式，推进税费事项的网上办理和终端办理，逐步扩大税费事项同城通办、全省通办范围，落实税费事项全国通办要求。 -/
def norm_10edd4804f41_10 : Norm := ⟨"税务机关", "持续完善税费服务方式，推进税费事项的网上办理和终端办理，逐步扩大税费事项同城通办、全省通办范围，落实税费事项全国通办要求", .require⟩
theorem cases_10edd4804f41_10 : Cases norm_10edd4804f41_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　税务机关应当推进电子发票的应用，为纳税人提供电子发票申领、开具、交付、查验等服务。 -/
def norm_10edd4804f41_11 : Norm := ⟨"税务机关", "推进电子发票的应用，为纳税人提供电子发票申领、开具、交付、查验等服务", .require⟩
theorem cases_10edd4804f41_11 : Cases norm_10edd4804f41_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　税务机关应当会同有关部门、单位建立税费优惠政策落实机制，提高政策落实效率，保障纳税人、缴费人及时享受税费优惠。 -/
def norm_10edd4804f41_12 : Norm := ⟨"税务机关", "会同有关部门、单位建立税费优惠政策落实机制，提高政策落实效率，保障纳税人、缴费人及时享受税费优惠", .require⟩
theorem cases_10edd4804f41_12 : Cases norm_10edd4804f41_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　税务机关应当与银行业金融机构加强工作联系，支持银行业金融机构依据纳税缴费信息完善中小微企业授信机制。 -/
def norm_10edd4804f41_13 : Norm := ⟨"税务机关", "与银行业金融机构加强工作联系，支持银行业金融机构依据纳税缴费信息完善中小微企业授信机制", .require⟩
theorem cases_10edd4804f41_13 : Cases norm_10edd4804f41_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行业协会应当发挥督促指导作用，加强行业诚信建设和自律管理，反映行业和会员涉税涉费诉求，维护会员合法权益。 -/
def norm_10edd4804f41_18 : Norm := ⟨"行业协会", "发挥督促指导作用，加强行业诚信建设和自律管理，反映行业和会员涉税涉费诉求，维护会员合法权益", .require⟩
theorem cases_10edd4804f41_18 : Cases norm_10edd4804f41_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　税务机关应当会同有关部门、单位完善自然人税费服务与监管体系，依法加强自然人纳税人税费管理。 -/
def norm_10edd4804f41_22 : Norm := ⟨"税务机关", "会同有关部门、单位完善自然人税费服务与监管体系，依法加强自然人纳税人税费管理", .require⟩
theorem cases_10edd4804f41_22 : Cases norm_10edd4804f41_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　税务机关与司法机关应当依法加强协作，确保行政执法与刑事司法有效衔接。 -/
def norm_10edd4804f41_30 : Norm := ⟨"税务机关与司法机关", "依法加强协作，确保行政执法与刑事司法有效衔接", .require⟩
theorem cases_10edd4804f41_30 : Cases norm_10edd4804f41_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当健全派驻税务机关联络机制，加强警税协作，实行警税制度化、信息化、常态化联合办案。 -/
def norm_10edd4804f41_31 : Norm := ⟨"公安机关", "健全派驻税务机关联络机制，加强警税协作，实行警税制度化、信息化、常态化联合办案", .require⟩
theorem cases_10edd4804f41_31 : Cases norm_10edd4804f41_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当建立健全涉税涉费信息共享机制，保障涉税涉费信息获取，实现税务机关和有关部门、单位之间涉税涉费信息汇聚共享。 -/
def norm_10edd4804f41_33 : Norm := ⟨"县级以上人民政府", "建立健全涉税涉费信息共享机制，保障涉税涉费信息获取，实现税务机关和有关部门、单位之间涉税涉费信息汇聚共享", .require⟩
theorem cases_10edd4804f41_33 : Cases norm_10edd4804f41_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　税务机关应当建立税费征收风险管控机制，根据税务登记、纳税申报、财务会计、资料备案等信息，分析纳税缴费风险情况，针对纳税人、缴费人不同类型不同等级的税费征收风险，分别采取提示、评估、稽查等措施，防范税费征收风险。 -/
def norm_10edd4804f41_40 : Norm := ⟨"税务机关", "建立税费征收风险管控机制，根据税务登记、纳税申报、财务会计、资料备案等信息，分析纳税缴费风险情况，针对纳税人、缴费人不同类型不同等级的税费征收风险，分别采取提示、评估、稽查等措施，防范税费征收风险", .require⟩
theorem cases_10edd4804f41_40 : Cases norm_10edd4804f41_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　税务机关应当健全纳税信用和实名办税制度，依法开展纳税人信息采集、信用评价和信用修复，推进纳税人信用动态监管，推动实现与省公共信用信息平台信息共享，按照规定公布重大税收违法失信主体信息并及时告知财政等有关部门，根据信用评价结果联合有关部门、单位依法实施守信激励和失信惩戒措施。 -/
def norm_10edd4804f41_42 : Norm := ⟨"税务机关", "健全纳税信用和实名办税制度，依法开展纳税人信息采集、信用评价和信用修复，推进纳税人信用动态监管，推动实现与省公共信用信息平台信息共享，按照规定公布重大税收违法失信主体信息并及时告知财政等有关部门，根据信用评价结果联合有关部门、单位依法实施守信激励和失信惩戒措施", .require⟩
theorem cases_10edd4804f41_42 : Cases norm_10edd4804f41_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当组织税务机关、人力资源社会保障、医疗保障等部门建立健全社会保险费争议预防和化解机制。 -/
def norm_10edd4804f41_43 : Norm := ⟨"县级以上人民政府", "组织税务机关、人力资源社会保障、医疗保障等部门建立健全社会保险费争议预防和化解机制", .require⟩
theorem cases_10edd4804f41_43 : Cases norm_10edd4804f41_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　税务机关应当向社会公布受理税收违法行为检举的机构和渠道。 -/
def norm_10edd4804f41_45 : Norm := ⟨"税务机关", "向社会公布受理税收违法行为检举的机构和渠道", .require⟩
theorem cases_10edd4804f41_45 : Cases norm_10edd4804f41_45 .aligned .opposed := obligation _ _

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
-/
/- 原文节选　第七条　县级以上人民政府应当健全基层应急管理组织体系，加强在人才、科技、装备、专业培训、业务指导等方面的支持，提升乡镇人民政府、街道办事处风险防范和应急处置能力。 -/
def norm_1732def05704_7 : Norm := ⟨"县级以上人民政府", "健全基层应急管理组织体系，加强在人才、科技、装备、专业培训、业务指导等方面的支持，提升乡镇人民政府、街道办事处风险防范和应急处置能力", .require⟩
theorem cases_1732def05704_7 : Cases norm_1732def05704_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当将突发事件应对工作所需经费列入本级财政预算，保障应急教育培训、应急救援物资储备、监测与预警体系建设、应急救援队伍建设、应急避难场所建设、应急处置救援、恢复重建、调查评估等所需费用，并加强资金管理，提高资金使用绩效。 -/
def norm_1732def05704_10 : Norm := ⟨"各级人民政府", "将突发事件应对工作所需经费列入本级财政预算，保障应急教育培训、应急救援物资储备、监测与预警体系建设、应急救援队伍建设、应急避难场所建设、应急处置救援、恢复重建、调查评估等所需费用，并加强资金管理，提高资金使用绩效", .require⟩
theorem cases_1732def05704_10 : Cases norm_1732def05704_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将突发事件应对工作纳入政府年度工作考核范围，对突发事件应对工作进行目标考核，实行责任追究制度。 -/
def norm_1732def05704_12 : Norm := ⟨"县级以上人民政府", "将突发事件应对工作纳入政府年度工作考核范围，对突发事件应对工作进行目标考核，实行责任追究制度", .require⟩
theorem cases_1732def05704_12 : Cases norm_1732def05704_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及有关部门应当在基础设施建设、重要工程布局和公共设施配置中，通过优化设计标准、提升工程设防等级、完善抗灾避险设施等方式，提升突发事件应对能力。 -/
def norm_1732def05704_14 : Norm := ⟨"县级以上人民政府及有关部门", "在基础设施建设、重要工程布局和公共设施配置中，通过优化设计标准、提升工程设防等级、完善抗灾避险设施等方式，提升突发事件应对能力", .require⟩
theorem cases_1732def05704_14 : Cases norm_1732def05704_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当对本行政区域内国家综合性消防救援队建设予以支持和保障。 -/
def norm_1732def05704_18 : Norm := ⟨"县级以上人民政府", "对本行政区域内国家综合性消防救援队建设予以支持和保障", .require⟩
theorem cases_1732def05704_18 : Cases norm_1732def05704_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当健全突发事件预警发布平台，利用广播、电视、互联网、手机短信、防空警报、户外终端显示设备等方式公开播发预警信息。 -/
def norm_1732def05704_23 : Norm := ⟨"县级以上人民政府", "健全突发事件预警发布平台，利用广播、电视、互联网、手机短信、防空警报、户外终端显示设备等方式公开播发预警信息", .require⟩
theorem cases_1732def05704_23 : Cases norm_1732def05704_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当健全突发事件的信息发布制度。 -/
def norm_1732def05704_28 : Norm := ⟨"县级以上人民政府", "健全突发事件的信息发布制度", .require⟩
theorem cases_1732def05704_28 : Cases norm_1732def05704_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当建立健全应急通信和交通运输保障体系。 -/
def norm_1732def05704_29 : Norm := ⟨"县级以上人民政府", "建立健全应急通信和交通运输保障体系", .require⟩
theorem cases_1732def05704_29 : Cases norm_1732def05704_29 .aligned .opposed := obligation _ _

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
-/
/- 原文节选　第八十三条　省人民代表大会常务委员会法制工作机构应当定期将已公布施行的地方性法规汇编成册。 -/
def norm_797d3d25c0f4_83 : Norm := ⟨"省人民代表大会常务委员会法制工作机构", "定期将已公布施行的地方性法规汇编成册", .require⟩
theorem cases_797d3d25c0f4_83 : Cases norm_797d3d25c0f4_83 .aligned .opposed := obligation _ _

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
-/
/- 原文节选　第七条　统计人员应当保持相对稳定。 -/
def norm_a56f8a6a5c0d_7 : Norm := ⟨"统计人员", "保持相对稳定", .require⟩
theorem cases_a56f8a6a5c0d_7 : Cases norm_a56f8a6a5c0d_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　统计机构及统计人员必须会同有关职能机构加强计量、检测、原始记录等基础工作，建立健全统计管理制度和数字质量检查制度，保证统计数据的准确性。 -/
def norm_a56f8a6a5c0d_8 : Norm := ⟨"统计机构及统计人员", "会同有关职能机构加强计量、检测、原始记录等基础工作，建立健全统计管理制度和数字质量检查制度，保证统计数据的准确性", .require⟩
theorem cases_a56f8a6a5c0d_8 : Cases norm_a56f8a6a5c0d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当加强统计信息自动化系统建设，根据统计任务的需要配备数据处理和数据传输设备，建立健全现代化统计信息管理系统。 -/
def norm_a56f8a6a5c0d_9 : Norm := ⟨"各级人民政府及其有关部门", "加强统计信息自动化系统建设，根据统计任务的需要配备数据处理和数据传输设备，建立健全现代化统计信息管理系统", .require⟩
theorem cases_a56f8a6a5c0d_9 : Cases norm_a56f8a6a5c0d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府统计机构应当建立本行政区域内统一的基本单位名录库，作为政府统计调查的基础。 -/
def norm_a56f8a6a5c0d_12 : Norm := ⟨"县级以上人民政府统计机构", "建立本行政区域内统一的基本单位名录库，作为政府统计调查的基础", .require⟩
theorem cases_a56f8a6a5c0d_12 : Cases norm_a56f8a6a5c0d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　新开工的固定资产投资建设项目的建设单位应当按照国家有关规定，向所在地人民政府统计机构及时报送统计资料。 -/
def norm_a56f8a6a5c0d_14 : Norm := ⟨"新开工的固定资产投资建设项目的建设单位", "按照国家有关规定，向所在地人民政府统计机构及时报送统计资料", .require⟩
theorem cases_a56f8a6a5c0d_14 : Cases norm_a56f8a6a5c0d_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府统计机构必须建立统计资料分级负责审核制度，按照国家有关规定定期公布统计资料。 -/
def norm_a56f8a6a5c0d_21 : Norm := ⟨"县级以上人民政府统计机构", "建立统计资料分级负责审核制度，按照国家有关规定定期公布统计资料", .require⟩
theorem cases_a56f8a6a5c0d_21 : Cases norm_a56f8a6a5c0d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府统计机构应当建立健全统计数据质量监控和评估制度，加强对重要统计数据的监控和评估。 -/
def norm_a56f8a6a5c0d_22 : Norm := ⟨"县级以上人民政府统计机构", "建立健全统计数据质量监控和评估制度，加强对重要统计数据的监控和评估", .require⟩
theorem cases_a56f8a6a5c0d_22 : Cases norm_a56f8a6a5c0d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府统计机构和有关部门应当充分利用社会经济统计信息，依法做好统计信息公开、咨询服务工作。 -/
def norm_a56f8a6a5c0d_24 : Norm := ⟨"县级以上人民政府统计机构和有关部门", "充分利用社会经济统计信息，依法做好统计信息公开、咨询服务工作", .require⟩
theorem cases_a56f8a6a5c0d_24 : Cases norm_a56f8a6a5c0d_24 .aligned .opposed := obligation _ _

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
-/
/- 原文节选　第五条　各级人民政府应当采取措施，实施职业资格证书制度，推动考核鉴定工作，鼓励劳动者提高职业技能水平。 -/
def norm_1ca409835cf5_5 : Norm := ⟨"各级人民政府", "采取措施，实施职业资格证书制度，推动考核鉴定工作，鼓励劳动者提高职业技能水平", .require⟩
theorem cases_1ca409835cf5_5 : Cases norm_1ca409835cf5_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　劳动保障行政部门应当加强对考核鉴定机构的监督管理。 -/
def norm_1ca409835cf5_17 : Norm := ⟨"劳动保障行政部门", "加强对考核鉴定机构的监督管理", .require⟩
theorem cases_1ca409835cf5_17 : Cases norm_1ca409835cf5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　劳动保障行政部门应当定期将依法取得许可的考核鉴定机构的名称、地址、考核鉴定的职业和等级等有关信息向社会公布。 -/
def norm_1ca409835cf5_18 : Norm := ⟨"劳动保障行政部门", "定期将依法取得许可的考核鉴定机构的名称、地址、考核鉴定的职业和等级等有关信息向社会公布", .require⟩
theorem cases_1ca409835cf5_18 : Cases norm_1ca409835cf5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　考评人员应当按照国家职业技能标准，对考核鉴定对象所具备的职业能力进行考核、评审，客观、公正、独立地评分，并对所作出的评分结果承担责任。 -/
def norm_1ca409835cf5_21 : Norm := ⟨"考评人员", "按照国家职业技能标准，对考核鉴定对象所具备的职业能力进行考核、评审，客观、公正、独立地评分，并对所作出的评分结果承担责任", .require⟩
theorem cases_1ca409835cf5_21 : Cases norm_1ca409835cf5_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　考核鉴定机构应当按照本条例第五章规定的申请条件，对劳动者进行资格审查。 -/
def norm_1ca409835cf5_33 : Norm := ⟨"考核鉴定机构", "按照本条例第五章规定的申请条件，对劳动者进行资格审查", .require⟩
theorem cases_1ca409835cf5_33 : Cases norm_1ca409835cf5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　考核鉴定机构应当根据参加考核鉴定的人数和职业、等级，确定考评人员，并于考核鉴定的七个工作日前，将考核鉴定时间及考评人员、参加考核鉴定的人员情况报许可其设立的劳动保障行政部门备案。 -/
def norm_1ca409835cf5_34 : Norm := ⟨"考核鉴定机构", "根据参加考核鉴定的人数和职业、等级，确定考评人员，并于考核鉴定的七个工作日前，将考核鉴定时间及考评人员、参加考核鉴定的人员情况报许可其设立的劳动保障行政部门备案", .require⟩
theorem cases_1ca409835cf5_34 : Cases norm_1ca409835cf5_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　劳动保障行政部门应当对职业资格证书申领人提交的申请材料进行审查。 -/
def norm_1ca409835cf5_42 : Norm := ⟨"劳动保障行政部门", "对职业资格证书申领人提交的申请材料进行审查", .require⟩
theorem cases_1ca409835cf5_42 : Cases norm_1ca409835cf5_42 .aligned .opposed := obligation _ _

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
-/
/- 原文节选　第七条　企业应当依法建立工会，开展工会活动，维护职工的合法权益，并为工会开展活动提供必要的条件。 -/
def norm_05dc7d1961b0_7 : Norm := ⟨"企业", "依法建立工会，开展工会活动，维护职工的合法权益，并为工会开展活动提供必要的条件", .require⟩
theorem cases_05dc7d1961b0_7 : Cases norm_05dc7d1961b0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当依法与职工个人签订劳动合同，建立劳动关系。 -/
def norm_05dc7d1961b0_14 : Norm := ⟨"企业", "依法与职工个人签订劳动合同，建立劳动关系", .require⟩
theorem cases_05dc7d1961b0_14 : Cases norm_05dc7d1961b0_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　股份合作企业的职工必须按章程规定认购一定数额的股金。 -/
def norm_05dc7d1961b0_32 : Norm := ⟨"股份合作企业的职工", "按章程规定认购一定数额的股金", .require⟩
theorem cases_05dc7d1961b0_32 : Cases norm_05dc7d1961b0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　股份合作企业应当建立股权管理制度，对股权证发放、登记、转移、退股及红利分配等情况进行管理。 -/
def norm_05dc7d1961b0_34 : Norm := ⟨"股份合作企业", "建立股权管理制度，对股权证发放、登记、转移、退股及红利分配等情况进行管理", .require⟩
theorem cases_05dc7d1961b0_34 : Cases norm_05dc7d1961b0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　企业应当根据经济效益，合理确定发展生产基金和分红基金的比例。 -/
def norm_05dc7d1961b0_39 : Norm := ⟨"企业", "根据经济效益，合理确定发展生产基金和分红基金的比例", .require⟩
theorem cases_05dc7d1961b0_39 : Cases norm_05dc7d1961b0_39 .aligned .opposed := obligation _ _

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
-/
/- 原文节选　第三条　县级以上人民政府应当加强对自然资源监督检查工作的领导，组织、协调、督促有关部门做好自然资源监督检查工作，保障自然资源监督检查必要的工作经费。 -/
def norm_b5ac868be2cc_3 : Norm := ⟨"县级以上人民政府", "加强对自然资源监督检查工作的领导，组织、协调、督促有关部门做好自然资源监督检查工作，保障自然资源监督检查必要的工作经费", .require⟩
theorem cases_b5ac868be2cc_3 : Cases norm_b5ac868be2cc_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当组织本级人民政府自然资源、农业农村、林业、水行政、应急管理、生态环境、公安等部门，建立健全自然资源监督检查联合会商、通报等机制，实现监督检查信息共享、标准互通、线索移送，共同做好自然资源监督检查工作。 -/
def norm_b5ac868be2cc_5 : Norm := ⟨"县级以上人民政府", "组织本级人民政府自然资源、农业农村、林业、水行政、应急管理、生态环境、公安等部门，建立健全自然资源监督检查联合会商、通报等机制，实现监督检查信息共享、标准互通、线索移送，共同做好自然资源监督检查工作", .require⟩
theorem cases_b5ac868be2cc_5 : Cases norm_b5ac868be2cc_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府负有自然资源监督检查职责的部门应当加强人工智能、视频监控、卫星遥感、无人机航拍等信息化技术的运用和共享，推进自然资源监督检查与数字技术应用融合，提高监督检查效能。 -/
def norm_b5ac868be2cc_6 : Norm := ⟨"县级以上人民政府负有自然资源监督检查职责的部门", "加强人工智能、视频监控、卫星遥感、无人机航拍等信息化技术的运用和共享，推进自然资源监督检查与数字技术应用融合，提高监督检查效能", .require⟩
theorem cases_b5ac868be2cc_6 : Cases norm_b5ac868be2cc_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府负有自然资源监督检查职责的部门应当按照本条例第四条规定的分工，制定本系统自然资源监督检查事项清单，并向社会公布。 -/
def norm_b5ac868be2cc_7 : Norm := ⟨"省人民政府负有自然资源监督检查职责的部门", "按照本条例第四条规定的分工，制定本系统自然资源监督检查事项清单，并向社会公布", .require⟩
theorem cases_b5ac868be2cc_7 : Cases norm_b5ac868be2cc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府自然资源主管部门应当根据督察情况，向被督察的设区的市、县级人民政府下达督察意见书，指出发现的问题，提出整改意见。 -/
def norm_b5ac868be2cc_12 : Norm := ⟨"省人民政府自然资源主管部门", "根据督察情况，向被督察的设区的市、县级人民政府下达督察意见书，指出发现的问题，提出整改意见", .require⟩
theorem cases_b5ac868be2cc_12 : Cases norm_b5ac868be2cc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府负有自然资源监督检查职责的部门应当定期总结自然资源监督检查成果并加强运用，推动完善自然资源管理制度，规范自然资源管理。 -/
def norm_b5ac868be2cc_13 : Norm := ⟨"县级以上人民政府负有自然资源监督检查职责的部门", "定期总结自然资源监督检查成果并加强运用，推动完善自然资源管理制度，规范自然资源管理", .require⟩
theorem cases_b5ac868be2cc_13 : Cases norm_b5ac868be2cc_13 .aligned .opposed := obligation _ _

end LocalLaw.Duty
