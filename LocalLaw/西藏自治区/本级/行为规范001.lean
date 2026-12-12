import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
-/
/- 原文节选　第五条　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动和座谈、走访等多种形式，深入实际，深入基层，了解自治区和本行政区域内的重要情况和问题，听取原选举单位和人民群众的意见和要求，在此基础上认真提出建议、批评和意见。 -/
def norm_845ea936d5af_5 : Norm := ⟨"代表", "坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动和座谈、走访等多种形式，深入实际，深入基层，了解自治区和本行政区域内的重要情况和问题，听取原选举单位和人民群众的意见和要求，在此基础上认真提出建议、批评和意见", .require⟩
theorem cases_845ea936d5af_5 : Cases norm_845ea936d5af_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　承办单位应当认真负责地办理代表建议、批评和意见。 -/
def norm_845ea936d5af_8 : Norm := ⟨"承办单位", "认真负责地办理代表建议、批评和意见", .require⟩
theorem cases_845ea936d5af_8 : Cases norm_845ea936d5af_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　承办单位应当建立健全办理代表建议、批评和意见的工作制度，实行单位主要领导、分管领导、具体承办人员分级负责制度和办理工作考核制度，加强同代表的联系，通过多种形式征询代表对办理工作的意见，完善工作台账，规范办理程序，推动问题解决，提高办理工作的质量和效率。 -/
def norm_845ea936d5af_9 : Norm := ⟨"承办单位", "建立健全办理代表建议、批评和意见的工作制度，实行单位主要领导、分管领导、具体承办人员分级负责制度和办理工作考核制度，加强同代表的联系，通过多种形式征询代表对办理工作的意见，完善工作台账，规范办理程序，推动问题解决，提高办理工作的质量和效率", .require⟩
theorem cases_845ea936d5af_9 : Cases norm_845ea936d5af_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　自治区人大常委会代表工作机构应当加强与承办单位和代表的联系，通过通报办理进展情况、开展办理工作培训、召开办理工作座谈会、组织代表调研检查办理工作情况等形式，督促代表建议、批评和意见办理工作的落实。 -/
def norm_845ea936d5af_17 : Norm := ⟨"自治区人大常委会代表工作机构", "加强与承办单位和代表的联系，通过通报办理进展情况、开展办理工作培训、召开办理工作座谈会、组织代表调研检查办理工作情况等形式，督促代表建议、批评和意见办理工作的落实", .require⟩
theorem cases_845ea936d5af_17 : Cases norm_845ea936d5af_17 .aligned .opposed := obligation _ _

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
-/
/- 原文节选　第十二条　被评议单位应当根据专项工作评议的内容和要求，写出专项工作报告，征求有关专门委员会和常务委员会工作机构的意见，并在常务委员会专项工作评议会议前一个月将专项工作报告报送自治区人民代表大会常务委员会。 -/
def norm_015693da6be6_12 : Norm := ⟨"被评议单位", "根据专项工作评议的内容和要求，写出专项工作报告，征求有关专门委员会和常务委员会工作机构的意见，并在常务委员会专项工作评议会议前一个月将专项工作报告报送自治区人民代表大会常务委员会", .require⟩
theorem cases_015693da6be6_12 : Cases norm_015693da6be6_12 .aligned .opposed := obligation _ _

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
-/
/- 原文节选　第十七条　自治区人民代表大会常务委员会办事机构应当组织好执法检查宣传报道，必要时可就执法检查举行新闻发布会。 -/
def norm_f30a440b444a_17 : Norm := ⟨"自治区人民代表大会常务委员会办事机构", "组织好执法检查宣传报道，必要时可就执法检查举行新闻发布会", .require⟩
theorem cases_f30a440b444a_17 : Cases norm_f30a440b444a_17 .aligned .opposed := obligation _ _

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
-/
/- 原文节选　第十四条　自治区人民代表大会常务委员会应当加强对关于重大事项的决议、决定执行情况的监督检查。 -/
def norm_b64dcdc4c1c4_14 : Norm := ⟨"自治区人民代表大会常务委员会", "加强对关于重大事项的决议、决定执行情况的监督检查", .require⟩
theorem cases_b64dcdc4c1c4_14 : Cases norm_b64dcdc4c1c4_14 .aligned .opposed := obligation _ _

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
-/
/- 原文节选　第五条　自治区人民代表大会代表应当按时出席自治区人民代表大会会议。 -/
def norm_e0f536742ce6_5 : Norm := ⟨"自治区人民代表大会代表", "按时出席自治区人民代表大会会议", .require⟩
theorem cases_e0f536742ce6_5 : Cases norm_e0f536742ce6_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　调查委员会应当向自治区人民代表大会提出调查报告。 -/
def norm_e0f536742ce6_53 : Norm := ⟨"调查委员会", "向自治区人民代表大会提出调查报告", .require⟩
theorem cases_e0f536742ce6_53 : Cases norm_e0f536742ce6_53 .aligned .opposed := obligation _ _

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域的大气环境质量负责，制定规划，采取措施，控制大气污染物的排放量，使大气环境质量达到规定标准并逐步改善。 -/
def norm_1c5e40ec8ca9_4 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境质量负责，制定规划，采取措施，控制大气污染物的排放量，使大气环境质量达到规定标准并逐步改善", .require⟩
theorem cases_1c5e40ec8ca9_4 : Cases norm_1c5e40ec8ca9_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_1c5e40ec8ca9_8 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_1c5e40ec8ca9_8 : Cases norm_1c5e40ec8ca9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自治区人民政府生态环境主管部门应当在其网站上公布大气环境质量标准、大气污染物排放标准，供公众免费查阅、下载。 -/
def norm_1c5e40ec8ca9_9 : Norm := ⟨"自治区人民政府生态环境主管部门", "在其网站上公布大气环境质量标准、大气污染物排放标准，供公众免费查阅、下载", .require⟩
theorem cases_1c5e40ec8ca9_9 : Cases norm_1c5e40ec8ca9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自治区人民政府应当按照国务院下达的重点大气污染物排放总量控制目标，控制或者逐步削减本行政区域的重点大气污染物排放总量。 -/
def norm_1c5e40ec8ca9_13 : Norm := ⟨"自治区人民政府", "按照国务院下达的重点大气污染物排放总量控制目标，控制或者逐步削减本行政区域的重点大气污染物排放总量", .require⟩
theorem cases_1c5e40ec8ca9_13 : Cases norm_1c5e40ec8ca9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地（市）级以上人民政府生态环境主管部门应当按照规定确定重点排污单位名录，并向社会公布。 -/
def norm_1c5e40ec8ca9_16 : Norm := ⟨"地（市）级以上人民政府生态环境主管部门", "按照规定确定重点排污单位名录，并向社会公布", .require⟩
theorem cases_1c5e40ec8ca9_16 : Cases norm_1c5e40ec8ca9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　自治区人民政府生态环境主管部门应当建立大气污染物排放企业环保信用评价体系，将评价结果纳入社会诚信体系，并向社会公开。 -/
def norm_1c5e40ec8ca9_17 : Norm := ⟨"自治区人民政府生态环境主管部门", "建立大气污染物排放企业环保信用评价体系，将评价结果纳入社会诚信体系，并向社会公开", .require⟩
theorem cases_1c5e40ec8ca9_17 : Cases norm_1c5e40ec8ca9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当采取植树造林、人工种草、退耕还林还草、退牧还草还湿、冰川保护、水土流失治理等措施，开展山水林田湖草综合治理。 -/
def norm_1c5e40ec8ca9_23 : Norm := ⟨"各级人民政府", "采取植树造林、人工种草、退耕还林还草、退牧还草还湿、冰川保护、水土流失治理等措施，开展山水林田湖草综合治理", .require⟩
theorem cases_1c5e40ec8ca9_23 : Cases norm_1c5e40ec8ca9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当按照防沙治沙规划，采取封禁保护、封沙育林育草等措施，开展土地沙化和荒漠化防治工作，提高植被覆盖率和地表稳定度。 -/
def norm_1c5e40ec8ca9_24 : Norm := ⟨"各级人民政府", "按照防沙治沙规划，采取封禁保护、封沙育林育草等措施，开展土地沙化和荒漠化防治工作，提高植被覆盖率和地表稳定度", .require⟩
theorem cases_1c5e40ec8ca9_24 : Cases norm_1c5e40ec8ca9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当建设沿江、沿河、铁路公路沿线绿色生态廊道。 -/
def norm_1c5e40ec8ca9_25 : Norm := ⟨"各级人民政府", "建设沿江、沿河、铁路公路沿线绿色生态廊道", .require⟩
theorem cases_1c5e40ec8ca9_25 : Cases norm_1c5e40ec8ca9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当推行清洁动力机械化清扫等低尘作业方式，防治沙（扬）尘污染。 -/
def norm_1c5e40ec8ca9_30 : Norm := ⟨"县级以上人民政府", "推行清洁动力机械化清扫等低尘作业方式，防治沙（扬）尘污染", .require⟩
theorem cases_1c5e40ec8ca9_30 : Cases norm_1c5e40ec8ca9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　自治区人民政府生态环境主管部门应当建立统一的机动车排放管理信息化平台，会同公安机关交通管理部门建立信息数据互联机制，依照有关规定实现信息数据共享。 -/
def norm_1c5e40ec8ca9_32 : Norm := ⟨"自治区人民政府生态环境主管部门", "建立统一的机动车排放管理信息化平台，会同公安机关交通管理部门建立信息数据互联机制，依照有关规定实现信息数据共享", .require⟩
theorem cases_1c5e40ec8ca9_32 : Cases norm_1c5e40ec8ca9_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当采取措施，调整能源结构，推广太阳能、风能、天然气、液化石油气等清洁能源的生产使用和资源循环利用，逐步减少煤炭等化石燃料使用量，控制大气污染物排放。 -/
def norm_1c5e40ec8ca9_41 : Norm := ⟨"县级以上人民政府", "采取措施，调整能源结构，推广太阳能、风能、天然气、液化石油气等清洁能源的生产使用和资源循环利用，逐步减少煤炭等化石燃料使用量，控制大气污染物排放", .require⟩
theorem cases_1c5e40ec8ca9_41 : Cases norm_1c5e40ec8ca9_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府及其农业农村等有关部门应当指导农牧业生产经营者科学处置秸秆、落叶等产生烟尘污染的物质。 -/
def norm_1c5e40ec8ca9_48 : Norm := ⟨"各级人民政府及其农业农村等有关部门", "指导农牧业生产经营者科学处置秸秆、落叶等产生烟尘污染的物质", .require⟩
theorem cases_1c5e40ec8ca9_48 : Cases norm_1c5e40ec8ca9_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级人民政府应当实施规模化畜禽养殖场、养殖小区分类管理，加强督促检查，防止畜禽养殖对大气环境的污染。 -/
def norm_1c5e40ec8ca9_49 : Norm := ⟨"县级人民政府", "实施规模化畜禽养殖场、养殖小区分类管理，加强督促检查，防止畜禽养殖对大气环境的污染", .require⟩
theorem cases_1c5e40ec8ca9_49 : Cases norm_1c5e40ec8ca9_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　任何单位和个人不得在城镇建成区、人口集中区域和医院、学校、幼儿园、养老院等其他需要特殊保护的区域及其周边露天焚烧落叶、枯草、垃圾、电子废物、油毡、废油渣、沥青、橡胶、塑料、皮革以及其他可能产生有毒有害烟尘和恶臭气体的物质。 -/
def norm_1c5e40ec8ca9_50 : Norm := ⟨"任何单位和个人", "在城镇建成区、人口集中区域和医院、学校、幼儿园、养老院等其他需要特殊保护的区域及其周边露天焚烧落叶、枯草、垃圾、电子废物、油毡、废油渣、沥青、橡胶、塑料、皮革以及其他可能产生有毒有害烟尘和恶臭气体的物质", .forbid⟩
theorem cases_1c5e40ec8ca9_50 : Cases norm_1c5e40ec8ca9_50 .opposed .aligned := prohibition _ _

/- 原文节选　第五十一条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的正常生活环境造成污染。 -/
def norm_1c5e40ec8ca9_51 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_1c5e40ec8ca9_51 : Cases norm_1c5e40ec8ca9_51 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
-/
/- 原文节选　第五条　各级人民政府应当加强科技、财政、投资、税收、人才、产业、金融、政府采购、军民融合等政策协同，为科技成果转化创造良好环境。 -/
def norm_62a7c8aac3fc_5 : Norm := ⟨"各级人民政府", "加强科技、财政、投资、税收、人才、产业、金融、政府采购、军民融合等政策协同，为科技成果转化创造良好环境", .require⟩
theorem cases_62a7c8aac3fc_5 : Cases norm_62a7c8aac3fc_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当将科技成果转化纳入国民经济和社会发展计划，并组织协调实施有关科技成果的转化，对重点科技成果转化项目，在计划实施、人才培训和资金投入等方面给予重点扶持。 -/
def norm_62a7c8aac3fc_7 : Norm := ⟨"县级以上人民政府", "将科技成果转化纳入国民经济和社会发展计划，并组织协调实施有关科技成果的转化，对重点科技成果转化项目，在计划实施、人才培训和资金投入等方面给予重点扶持", .require⟩
theorem cases_62a7c8aac3fc_7 : Cases norm_62a7c8aac3fc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自治区科学技术主管部门应当会同其他有关部门建立、完善科技报告制度和科技成果信息系统，向社会公布科技项目实施情况以及科技成果和相关知识产权信息，提供科技成果信息查询、筛选等公益服务。 -/
def norm_62a7c8aac3fc_10 : Norm := ⟨"自治区科学技术主管部门", "会同其他有关部门建立、完善科技报告制度和科技成果信息系统，向社会公布科技项目实施情况以及科技成果和相关知识产权信息，提供科技成果信息查询、筛选等公益服务", .require⟩
theorem cases_62a7c8aac3fc_10 : Cases norm_62a7c8aac3fc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及有关部门应当鼓励和支持研究开发机构、高等院校、企业参与军民融合的科技创新活动，加快军用与民用技术项目相互转移转化。 -/
def norm_62a7c8aac3fc_14 : Norm := ⟨"县级以上人民政府及有关部门", "鼓励和支持研究开发机构、高等院校、企业参与军民融合的科技创新活动，加快军用与民用技术项目相互转移转化", .require⟩
theorem cases_62a7c8aac3fc_14 : Cases norm_62a7c8aac3fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　国有企业应当建立科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。 -/
def norm_62a7c8aac3fc_23 : Norm := ⟨"国有企业", "建立科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化", .require⟩
theorem cases_62a7c8aac3fc_23 : Cases norm_62a7c8aac3fc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　国有资产监督管理部门应当将国有及国有控股科技型企业研究开发投入、科技成果转化绩效等指标列入企业负责人经营业绩考核范围。 -/
def norm_62a7c8aac3fc_24 : Norm := ⟨"国有资产监督管理部门", "将国有及国有控股科技型企业研究开发投入、科技成果转化绩效等指标列入企业负责人经营业绩考核范围", .require⟩
theorem cases_62a7c8aac3fc_24 : Cases norm_62a7c8aac3fc_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强农牧业科技创新和推广体系、能力建设，促进青稞、牦牛和饲草等特色农畜品种选育，饲草种植、牦牛养殖、农畜产品精深加工、农畜产品安全与标准化生产、农牧业高新技术及其产业化等方面的科学研究、技术开发、成果引进和转化，发展现代农牧业。 -/
def norm_62a7c8aac3fc_30 : Norm := ⟨"县级以上人民政府", "加强农牧业科技创新和推广体系、能力建设，促进青稞、牦牛和饲草等特色农畜品种选育，饲草种植、牦牛养殖、农畜产品精深加工、农畜产品安全与标准化生产、农牧业高新技术及其产业化等方面的科学研究、技术开发、成果引进和转化，发展现代农牧业", .require⟩
theorem cases_62a7c8aac3fc_30 : Cases norm_62a7c8aac3fc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当安排必要的经费，用于科技成果转化的引导资金、贷款贴息、补助资金和风险投资以及其他促进科技成果转化的支出。 -/
def norm_62a7c8aac3fc_35 : Norm := ⟨"县级以上人民政府", "安排必要的经费，用于科技成果转化的引导资金、贷款贴息、补助资金和风险投资以及其他促进科技成果转化的支出", .require⟩
theorem cases_62a7c8aac3fc_35 : Cases norm_62a7c8aac3fc_35 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
-/
/- 原文节选　第八条　县级以上人民政府应当将国防教育经费列入同级财政预算，保障国防教育所需经费。 -/
def norm_0d8d622ac03a_8 : Norm := ⟨"县级以上人民政府", "将国防教育经费列入同级财政预算，保障国防教育所需经费", .require⟩
theorem cases_0d8d622ac03a_8 : Cases norm_0d8d622ac03a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当设立与国防教育工作相适应的机构，配备相应人员，负责本级国防教育具体工作。 -/
def norm_0d8d622ac03a_11 : Norm := ⟨"县级以上人民政府", "设立与国防教育工作相适应的机构，配备相应人员，负责本级国防教育具体工作", .require⟩
theorem cases_0d8d622ac03a_11 : Cases norm_0d8d622ac03a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上国防教育工作机构应当聘请具备国防教育经验的专家、教授、教师、现役军人、退役军官组成国防教育讲师团，组织开展国防教育宣讲活动。 -/
def norm_0d8d622ac03a_15 : Norm := ⟨"县级以上国防教育工作机构", "聘请具备国防教育经验的专家、教授、教师、现役军人、退役军官组成国防教育讲师团，组织开展国防教育宣讲活动", .require⟩
theorem cases_0d8d622ac03a_15 : Cases norm_0d8d622ac03a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当根据学生的生理和心理特点，合理安排军事活动的时间、科目和强度，制定安全预案，采取安全防护措施，保障学生人身安全。 -/
def norm_0d8d622ac03a_19 : Norm := ⟨"学校", "根据学生的生理和心理特点，合理安排军事活动的时间、科目和强度，制定安全预案，采取安全防护措施，保障学生人身安全", .require⟩
theorem cases_0d8d622ac03a_19 : Cases norm_0d8d622ac03a_19 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
-/
/- 原文节选　第十一条　职工代表大会中妇女代表应当占本单位女职工总人数的百分之二十以上。 -/
def norm_c06d4353a3e2_11 : Norm := ⟨"职工代表大会中妇女代表", "占本单位女职工总人数的百分之二十以上", .require⟩
theorem cases_c06d4353a3e2_11 : Cases norm_c06d4353a3e2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当根据城乡妇女的不同特点和需要，开展妇女成人教育、职业教育、社区教育，建立妇女终身教育体系。 -/
def norm_c06d4353a3e2_16 : Norm := ⟨"县级以上人民政府", "根据城乡妇女的不同特点和需要，开展妇女成人教育、职业教育、社区教育，建立妇女终身教育体系", .require⟩
theorem cases_c06d4353a3e2_16 : Cases norm_c06d4353a3e2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公共卫生服务组织应当开展妇女生理、心理卫生知识的宣传教育。 -/
def norm_c06d4353a3e2_18 : Norm := ⟨"公共卫生服务组织", "开展妇女生理、心理卫生知识的宣传教育", .require⟩
theorem cases_c06d4353a3e2_18 : Cases norm_c06d4353a3e2_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当保障妇女享有与男子平等的劳动和社会保障权益。 -/
def norm_c06d4353a3e2_19 : Norm := ⟨"各级人民政府", "保障妇女享有与男子平等的劳动和社会保障权益", .require⟩
theorem cases_c06d4353a3e2_19 : Cases norm_c06d4353a3e2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府及其有关部门应当完善保障妇女平等就业的政策措施，并将妇女就业纳入整体就业规划，对就业困难的妇女提供必要的就业指导和援助。 -/
def norm_c06d4353a3e2_20 : Norm := ⟨"各级人民政府及其有关部门", "完善保障妇女平等就业的政策措施，并将妇女就业纳入整体就业规划，对就业困难的妇女提供必要的就业指导和援助", .require⟩
theorem cases_c06d4353a3e2_20 : Cases norm_c06d4353a3e2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用人单位应当严格遵守和执行国家在劳动保护、妇女保健和社会保险等方面的规定,改善女职工劳动安全和卫生条件，提供劳动保障措施，逐步提高医疗卫生保健水平。 -/
def norm_c06d4353a3e2_23 : Norm := ⟨"用人单位", "严格遵守和执行国家在劳动保护、妇女保健和社会保险等方面的规定,改善女职工劳动安全和卫生条件，提供劳动保障措施，逐步提高医疗卫生保健水平", .require⟩
theorem cases_c06d4353a3e2_23 : Cases norm_c06d4353a3e2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加大对生育保障的投入，逐步完善生育保险制度，全面推行住院分娩。 -/
def norm_c06d4353a3e2_24 : Norm := ⟨"县级以上人民政府", "加大对生育保障的投入，逐步完善生育保险制度，全面推行住院分娩", .require⟩
theorem cases_c06d4353a3e2_24 : Cases norm_c06d4353a3e2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当建立城乡妇女的常见病普查和乳腺癌、宫颈癌的筛查制度。 -/
def norm_c06d4353a3e2_25 : Norm := ⟨"县级以上人民政府", "建立城乡妇女的常见病普查和乳腺癌、宫颈癌的筛查制度", .require⟩
theorem cases_c06d4353a3e2_25 : Cases norm_c06d4353a3e2_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何组织和个人不得以妇女未婚、结婚、离婚、丧偶为由阻挠或者强迫妇女迁移户籍。 -/
def norm_c06d4353a3e2_32 : Norm := ⟨"任何组织和个人", "以妇女未婚、结婚、离婚、丧偶为由阻挠或者强迫妇女迁移户籍", .forbid⟩
theorem cases_c06d4353a3e2_32 : Cases norm_c06d4353a3e2_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　任何单位和个人不得以任何理由非法检查、搜查妇女身体。 -/
def norm_c06d4353a3e2_36 : Norm := ⟨"任何单位和个人", "以任何理由非法检查、搜查妇女身体", .forbid⟩
theorem cases_c06d4353a3e2_36 : Cases norm_c06d4353a3e2_36 .opposed .aligned := prohibition _ _

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
-/
/- 原文节选　第六条　县级以上人民政府应当制定教师队伍建设规划，并负责组织实施，对实施规划所需经费予以保障。 -/
def norm_6ebbc5830e5a_6 : Norm := ⟨"县级以上人民政府", "制定教师队伍建设规划，并负责组织实施，对实施规划所需经费予以保障", .require⟩
theorem cases_6ebbc5830e5a_6 : Cases norm_6ebbc5830e5a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自治区教育行政部门应当制定教师考核的原则、内容、标准、程序和方法，对考核工作进行指导、监督。 -/
def norm_6ebbc5830e5a_12 : Norm := ⟨"自治区教育行政部门", "制定教师考核的原则、内容、标准、程序和方法，对考核工作进行指导、监督", .require⟩
theorem cases_6ebbc5830e5a_12 : Cases norm_6ebbc5830e5a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府及其有关部门应当将教师住宅建设纳入城乡基本建设规划，集中一定财力，为教师建设住房，努力改善教师住房条件。 -/
def norm_6ebbc5830e5a_20 : Norm := ⟨"各级人民政府及其有关部门", "将教师住宅建设纳入城乡基本建设规划，集中一定财力，为教师建设住房，努力改善教师住房条件", .require⟩
theorem cases_6ebbc5830e5a_20 : Cases norm_6ebbc5830e5a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级各类学校和其他教育机构应当组织年满40岁或教龄20年以上以及具有中级以上教师职务的教师一般每三年最长不超过五年进行一次身体健康检查，所需经费由各级人民政府或者办学单位予以保障。 -/
def norm_6ebbc5830e5a_24 : Norm := ⟨"各级各类学校和其他教育机构", "组织年满40岁或教龄20年以上以及具有中级以上教师职务的教师一般每三年最长不超过五年进行一次身体健康检查，所需经费由各级人民政府或者办学单位予以保障", .require⟩
theorem cases_6ebbc5830e5a_24 : Cases norm_6ebbc5830e5a_24 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
-/
/- 原文节选　第六条　县级以上人民政府应当根据国民经济和社会发展规划，制定本行政区域的残疾人事业发展实施规划和年度计划，保障残疾人事业与经济、社会协调发展。 -/
def norm_1dfd55235607_6 : Norm := ⟨"县级以上人民政府", "根据国民经济和社会发展规划，制定本行政区域的残疾人事业发展实施规划和年度计划，保障残疾人事业与经济、社会协调发展", .require⟩
theorem cases_1dfd55235607_6 : Cases norm_1dfd55235607_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当设立残疾人工作委员会，负责组织、协调、指导、督促有关部门依法做好残疾人工作，研究解决残疾人工作中的重大问题。 -/
def norm_1dfd55235607_7 : Norm := ⟨"县级以上人民政府", "设立残疾人工作委员会，负责组织、协调、指导、督促有关部门依法做好残疾人工作，研究解决残疾人工作中的重大问题", .require⟩
theorem cases_1dfd55235607_7 : Cases norm_1dfd55235607_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当逐步设立机构单列的残疾人联合会。 -/
def norm_1dfd55235607_8 : Norm := ⟨"县级以上人民政府", "逐步设立机构单列的残疾人联合会", .require⟩
theorem cases_1dfd55235607_8 : Cases norm_1dfd55235607_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府和有关部门应当对做出显著成绩的残疾人、对维护残疾人合法权益、发展残疾人事业和为残疾人服务做出显著成绩的单位和个人给予表彰和奖励。 -/
def norm_1dfd55235607_14 : Norm := ⟨"各级人民政府和有关部门", "对做出显著成绩的残疾人、对维护残疾人合法权益、发展残疾人事业和为残疾人服务做出显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_1dfd55235607_14 : Cases norm_1dfd55235607_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府和有关部门应当加强对残疾预防工作的领导，制定实施残疾预防计划，建立和完善以社区、农牧区为基础、以一级预防为重点的三级残疾预防体系。 -/
def norm_1dfd55235607_16 : Norm := ⟨"县级以上人民政府和有关部门", "加强对残疾预防工作的领导，制定实施残疾预防计划，建立和完善以社区、农牧区为基础、以一级预防为重点的三级残疾预防体系", .require⟩
theorem cases_1dfd55235607_16 : Cases norm_1dfd55235607_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当根据残疾人康复需要，有计划地建立残疾人康复中心。 -/
def norm_1dfd55235607_18 : Norm := ⟨"各级人民政府", "根据残疾人康复需要，有计划地建立残疾人康复中心", .require⟩
theorem cases_1dfd55235607_18 : Cases norm_1dfd55235607_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当进一步加大对残疾人康复事业的投入，以地市为统筹单位，按所覆盖人口每人每年不少于一元的标准落实投入经费，用于残疾人康复服务，并随着经济社会发展逐步提高。 -/
def norm_1dfd55235607_19 : Norm := ⟨"县级以上人民政府", "进一步加大对残疾人康复事业的投入，以地市为统筹单位，按所覆盖人口每人每年不少于一元的标准落实投入经费，用于残疾人康复服务，并随着经济社会发展逐步提高", .require⟩
theorem cases_1dfd55235607_19 : Cases norm_1dfd55235607_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当将残疾人教育纳入国民教育发展总体规划，完善残疾人特殊教育政策，加大残疾人特殊教育学校的投入，加强学校基础设施建设，让残疾人享有平等接受教育的权利。 -/
def norm_1dfd55235607_22 : Norm := ⟨"县级以上人民政府", "将残疾人教育纳入国民教育发展总体规划，完善残疾人特殊教育政策，加大残疾人特殊教育学校的投入，加强学校基础设施建设，让残疾人享有平等接受教育的权利", .require⟩
theorem cases_1dfd55235607_22 : Cases norm_1dfd55235607_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府和有关部门应当开展残疾人学前教育，普及残疾人义务教育，推进残疾人高等教育发展，不断提高残疾人素质。 -/
def norm_1dfd55235607_23 : Norm := ⟨"县级以上人民政府和有关部门", "开展残疾人学前教育，普及残疾人义务教育，推进残疾人高等教育发展，不断提高残疾人素质", .require⟩
theorem cases_1dfd55235607_23 : Cases norm_1dfd55235607_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府和教育主管部门应当根据当地残疾儿童、少年的数量、分布状况和残疾类别等因素，采取建立特殊教育学校、普通学校附设特殊教育班以及合作建校、委托培养等形式，保障本行政区域内适龄残疾儿童、少年就学。 -/
def norm_1dfd55235607_25 : Norm := ⟨"县级以上人民政府和教育主管部门", "根据当地残疾儿童、少年的数量、分布状况和残疾类别等因素，采取建立特殊教育学校、普通学校附设特殊教育班以及合作建校、委托培养等形式，保障本行政区域内适龄残疾儿童、少年就学", .require⟩
theorem cases_1dfd55235607_25 : Cases norm_1dfd55235607_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当在职业教育经费预算中设置残疾人特殊教育职教专项经费。 -/
def norm_1dfd55235607_27 : Norm := ⟨"县级以上人民政府", "在职业教育经费预算中设置残疾人特殊教育职教专项经费", .require⟩
theorem cases_1dfd55235607_27 : Cases norm_1dfd55235607_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府和有关部门应当采取措施，开发适合残疾人就业的工作岗位，用于安排残疾人就业。 -/
def norm_1dfd55235607_34 : Norm := ⟨"县级以上人民政府和有关部门", "采取措施，开发适合残疾人就业的工作岗位，用于安排残疾人就业", .require⟩
theorem cases_1dfd55235607_34 : Cases norm_1dfd55235607_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当鼓励、扶持社会力量兴办集中安排残疾人就业的基地、福利企业、盲人按摩机构、工（农）疗机构、辅助性工场、残疾人托养机构和其他集中安置残疾人就业的福利性单位，并按照有关规定减免税费。 -/
def norm_1dfd55235607_37 : Norm := ⟨"各级人民政府", "鼓励、扶持社会力量兴办集中安排残疾人就业的基地、福利企业、盲人按摩机构、工（农）疗机构、辅助性工场、残疾人托养机构和其他集中安置残疾人就业的福利性单位，并按照有关规定减免税费", .require⟩
theorem cases_1dfd55235607_37 : Cases norm_1dfd55235607_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府和有关部门应当采取资金扶持、贷款贴息、经营场所扶持、社会保险补贴、税收优惠等措施，鼓励和扶持残疾人自主创业。 -/
def norm_1dfd55235607_38 : Norm := ⟨"县级以上人民政府和有关部门", "采取资金扶持、贷款贴息、经营场所扶持、社会保险补贴、税收优惠等措施，鼓励和扶持残疾人自主创业", .require⟩
theorem cases_1dfd55235607_38 : Cases norm_1dfd55235607_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府和有关部门应当鼓励和帮助残疾人参加各种文艺、体育、娱乐活动，并创造条件，丰富残疾人精神文化生活。 -/
def norm_1dfd55235607_42 : Norm := ⟨"各级人民政府和有关部门", "鼓励和帮助残疾人参加各种文艺、体育、娱乐活动，并创造条件，丰富残疾人精神文化生活", .require⟩
theorem cases_1dfd55235607_42 : Cases norm_1dfd55235607_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当鼓励开展残疾人群众性体育健身活动，研发推广残疾人群众性体育健身项目，增强残疾人体质。 -/
def norm_1dfd55235607_45 : Norm := ⟨"各级人民政府", "鼓励开展残疾人群众性体育健身活动，研发推广残疾人群众性体育健身项目，增强残疾人体质", .require⟩
theorem cases_1dfd55235607_45 : Cases norm_1dfd55235607_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当建立和完善覆盖城乡残疾人的各项社会保障制度，不断改善残疾人的生活。 -/
def norm_1dfd55235607_48 : Norm := ⟨"各级人民政府", "建立和完善覆盖城乡残疾人的各项社会保障制度，不断改善残疾人的生活", .require⟩
theorem cases_1dfd55235607_48 : Cases norm_1dfd55235607_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　残疾人联合会和残疾人就业服务机构应当在政策宣传、补助申请的受理、参保组织实施等方面提供及时服务，应指定专人负责残疾人参保工作，对行动不便的重度残疾人要主动上门服务。 -/
def norm_1dfd55235607_52 : Norm := ⟨"残疾人联合会和残疾人就业服务机构", "在政策宣传、补助申请的受理、参保组织实施等方面提供及时服务，应指定专人负责残疾人参保工作，对行动不便的重度残疾人要主动上门服务", .require⟩
theorem cases_1dfd55235607_52 : Cases norm_1dfd55235607_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府应当做好残疾人法律服务、法律援助工作，协调有关部门依法查处侵害残疾人合法权益的行为。 -/
def norm_1dfd55235607_54 : Norm := ⟨"县级以上人民政府", "做好残疾人法律服务、法律援助工作，协调有关部门依法查处侵害残疾人合法权益的行为", .require⟩
theorem cases_1dfd55235607_54 : Cases norm_1dfd55235607_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府应当加快推进与残疾人日常生活、工作密切相关的住宅、社区、学校、福利机构、公共服务场所和设施的无障碍建设和改造，逐步推广小城镇、农村和残疾人住宅无障碍设施的建设和改造，并对贫困残疾人家庭住宅无障碍改造提供资助。 -/
def norm_1dfd55235607_56 : Norm := ⟨"各级人民政府", "加快推进与残疾人日常生活、工作密切相关的住宅、社区、学校、福利机构、公共服务场所和设施的无障碍建设和改造，逐步推广小城镇、农村和残疾人住宅无障碍设施的建设和改造，并对贫困残疾人家庭住宅无障碍改造提供资助", .require⟩
theorem cases_1dfd55235607_56 : Cases norm_1dfd55235607_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府和有关部门应当积极推进残疾人信息交流无障碍建设。 -/
def norm_1dfd55235607_58 : Norm := ⟨"县级以上人民政府和有关部门", "积极推进残疾人信息交流无障碍建设", .require⟩
theorem cases_1dfd55235607_58 : Cases norm_1dfd55235607_58 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
-/
/- 原文节选　第三条　自治区人民政府应当根据乡村振兴战略和农业、林草业发展需要，制定种业发展规划并组织实施。 -/
def norm_ff32757226c4_3 : Norm := ⟨"自治区人民政府", "根据乡村振兴战略和农业、林草业发展需要，制定种业发展规划并组织实施", .require⟩
theorem cases_ff32757226c4_3 : Cases norm_ff32757226c4_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当加强对种子工作的组织领导，建立健全工作保障机制，加强政策引导，突出发展本地优势特色品种，提升种业科技创新能力，强化种子市场监管，保障生产用种安全，推动现代种业健康发展。 -/
def norm_ff32757226c4_4 : Norm := ⟨"县级以上人民政府", "加强对种子工作的组织领导，建立健全工作保障机制，加强政策引导，突出发展本地优势特色品种，提升种业科技创新能力，强化种子市场监管，保障生产用种安全，推动现代种业健康发展", .require⟩
theorem cases_ff32757226c4_4 : Cases norm_ff32757226c4_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　自治区人民政府应当建立种子储备制度。 -/
def norm_ff32757226c4_6 : Norm := ⟨"自治区人民政府", "建立种子储备制度", .require⟩
theorem cases_ff32757226c4_6 : Cases norm_ff32757226c4_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当鼓励和支持种子生产基地建设，推进种子标准化生产，提高种子质量。 -/
def norm_ff32757226c4_26 : Norm := ⟨"县级以上人民政府", "鼓励和支持种子生产基地建设，推进种子标准化生产，提高种子质量", .require⟩
theorem cases_ff32757226c4_26 : Cases norm_ff32757226c4_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立健全部门联合执法机制，加强对种质资源保护、品种选育和种子生产经营等活动的监督管理，依法规范维护种子市场秩序，保障品种权人、种子生产经营者、使用者合法权益。 -/
def norm_ff32757226c4_35 : Norm := ⟨"县级以上人民政府", "建立健全部门联合执法机制，加强对种质资源保护、品种选育和种子生产经营等活动的监督管理，依法规范维护种子市场秩序，保障品种权人、种子生产经营者、使用者合法权益", .require⟩
theorem cases_ff32757226c4_35 : Cases norm_ff32757226c4_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强现代种业政策支持与资金保障，健全农业支持保护补贴政策，强化资源保护、科学研究和技术研发、良种选育、试验示范、良种繁育基地建设、良种推广和种子安全管理等方面的工作。 -/
def norm_ff32757226c4_41 : Norm := ⟨"县级以上人民政府", "加强现代种业政策支持与资金保障，健全农业支持保护补贴政策，强化资源保护、科学研究和技术研发、良种选育、试验示范、良种繁育基地建设、良种推广和种子安全管理等方面的工作", .require⟩
theorem cases_ff32757226c4_41 : Cases norm_ff32757226c4_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当将青稞良种繁育基地内的耕地，划入永久基本农田保护区，实行特殊保护。 -/
def norm_ff32757226c4_44 : Norm := ⟨"县级以上人民政府", "将青稞良种繁育基地内的耕地，划入永久基本农田保护区，实行特殊保护", .require⟩
theorem cases_ff32757226c4_44 : Cases norm_ff32757226c4_44 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
-/
/- 原文节选　第七条　县级以上人民政府应当将科普经费列入同级财政预算，专款专用，随着财政收入的增长逐步增加科普投入，保障科普工作顺利开展。 -/
def norm_e2d48b415f45_7 : Norm := ⟨"县级以上人民政府", "将科普经费列入同级财政预算，专款专用，随着财政收入的增长逐步增加科普投入，保障科普工作顺利开展", .require⟩
theorem cases_e2d48b415f45_7 : Cases norm_e2d48b415f45_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当鼓励和支持社会力量兴办科普事业，鼓励多渠道筹措资金开展多种形式的科普活动。 -/
def norm_e2d48b415f45_10 : Norm := ⟨"各级人民政府", "鼓励和支持社会力量兴办科普事业，鼓励多渠道筹措资金开展多种形式的科普活动", .require⟩
theorem cases_e2d48b415f45_10 : Cases norm_e2d48b415f45_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和有关部门应当采取有效措施，改善科普工作者的工作和生活条件。 -/
def norm_e2d48b415f45_13 : Norm := ⟨"各级人民政府和有关部门", "采取有效措施，改善科普工作者的工作和生活条件", .require⟩
theorem cases_e2d48b415f45_13 : Cases norm_e2d48b415f45_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　企业应当结合技术创新和职工技能培训开展科普活动。 -/
def norm_e2d48b415f45_19 : Norm := ⟨"企业", "结合技术创新和职工技能培训开展科普活动", .require⟩
theorem cases_e2d48b415f45_19 : Cases norm_e2d48b415f45_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农村基层组织应当利用科技下乡等活动，根据当地经济与社会发展的需要，围绕科学生产、文明生活，发挥乡镇科普组织、农村学校的作用，开展科普工作。 -/
def norm_e2d48b415f45_20 : Norm := ⟨"农村基层组织", "利用科技下乡等活动，根据当地经济与社会发展的需要，围绕科学生产、文明生活，发挥乡镇科普组织、农村学校的作用，开展科普工作", .require⟩
theorem cases_e2d48b415f45_20 : Cases norm_e2d48b415f45_20 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
-/
/- 原文节选　第四条　县级以上人民政府应当将老年事业纳入当地国民经济和社会发展规划和计划，根据当地经济发展水平和老年人口规模，将老年事业经费纳入财政预算，使老年事业与经济、社会协调发展。 -/
def norm_d526e8aaf9ea_4 : Norm := ⟨"县级以上人民政府", "将老年事业纳入当地国民经济和社会发展规划和计划，根据当地经济发展水平和老年人口规模，将老年事业经费纳入财政预算，使老年事业与经济、社会协调发展", .require⟩
theorem cases_d526e8aaf9ea_4 : Cases norm_d526e8aaf9ea_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当协调有关部门做好老年人权益保障工作，并对保障老年人合法权益做出显著成绩的单位、家庭和个人给予表彰奖励。 -/
def norm_d526e8aaf9ea_5 : Norm := ⟨"县级以上人民政府", "协调有关部门做好老年人权益保障工作，并对保障老年人合法权益做出显著成绩的单位、家庭和个人给予表彰奖励", .require⟩
theorem cases_d526e8aaf9ea_5 : Cases norm_d526e8aaf9ea_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当鼓励、引导老年人生活用品的生产、经营，发展为老年人服务的产业，方便老年人的生活。 -/
def norm_d526e8aaf9ea_16 : Norm := ⟨"各级人民政府", "鼓励、引导老年人生活用品的生产、经营，发展为老年人服务的产业，方便老年人的生活", .require⟩
theorem cases_d526e8aaf9ea_16 : Cases norm_d526e8aaf9ea_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府及其有关部门应当逐步建立和完善农牧区医疗制度。 -/
def norm_d526e8aaf9ea_23 : Norm := ⟨"各级人民政府及其有关部门", "逐步建立和完善农牧区医疗制度", .require⟩
theorem cases_d526e8aaf9ea_23 : Cases norm_d526e8aaf9ea_23 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
-/
/- 原文节选　第三条　县级以上人民政府应当重视发展职业教育，加强对职业教育工作的领导，把发展职业教育纳入本地区国民经济和社会发展规划，优化教育资源，加强对职业教育的统筹协调和督导评估。 -/
def norm_35d7427320a8_3 : Norm := ⟨"县级以上人民政府", "重视发展职业教育，加强对职业教育工作的领导，把发展职业教育纳入本地区国民经济和社会发展规划，优化教育资源，加强对职业教育的统筹协调和督导评估", .require⟩
theorem cases_35d7427320a8_3 : Cases norm_35d7427320a8_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　自治区人民政府应当举办发挥骨干和示范作用的职业学校和职业培训机构，市(地)人民政府重点举办中等职业学校。 -/
def norm_35d7427320a8_5 : Norm := ⟨"自治区人民政府", "举办发挥骨干和示范作用的职业学校和职业培训机构，市(地)人民政府重点举办中等职业学校", .require⟩
theorem cases_35d7427320a8_5 : Cases norm_35d7427320a8_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　职业学校和职业培训机构应当组织学生参加职业资格考核、鉴定。 -/
def norm_35d7427320a8_9 : Norm := ⟨"职业学校和职业培训机构", "组织学生参加职业资格考核、鉴定", .require⟩
theorem cases_35d7427320a8_9 : Cases norm_35d7427320a8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其有关部门应当采取有效措施，为职业学校和职业培训机构的毕业生提供就业条件。 -/
def norm_35d7427320a8_11 : Norm := ⟨"县级以上人民政府及其有关部门", "采取有效措施，为职业学校和职业培训机构的毕业生提供就业条件", .require⟩
theorem cases_35d7427320a8_11 : Cases norm_35d7427320a8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当根据科学技术开发、技术推广、扶贫经费的有关使用规定，安排适当的资金用于农牧区实用技术培训。 -/
def norm_35d7427320a8_17 : Norm := ⟨"县级以上人民政府及其有关部门", "根据科学技术开发、技术推广、扶贫经费的有关使用规定，安排适当的资金用于农牧区实用技术培训", .require⟩
theorem cases_35d7427320a8_17 : Cases norm_35d7427320a8_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及其有关部门应当把职业学校的基本建设纳入城乡建设规划，统筹安排。 -/
def norm_35d7427320a8_18 : Norm := ⟨"县级以上人民政府及其有关部门", "把职业学校的基本建设纳入城乡建设规划，统筹安排", .require⟩
theorem cases_35d7427320a8_18 : Cases norm_35d7427320a8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当支持职业学校、职业培训机构兴办企业，开展社会服务，所得收入主要用于发展职业教育。 -/
def norm_35d7427320a8_20 : Norm := ⟨"各级人民政府", "支持职业学校、职业培训机构兴办企业，开展社会服务，所得收入主要用于发展职业教育", .require⟩
theorem cases_35d7427320a8_20 : Cases norm_35d7427320a8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　自治区人民政府应当加强职业教育师资培训基地建设。 -/
def norm_35d7427320a8_21 : Norm := ⟨"自治区人民政府", "加强职业教育师资培训基地建设", .require⟩
theorem cases_35d7427320a8_21 : Cases norm_35d7427320a8_21 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
-/
/- 原文节选　第八条　易涝地区的人民政府应当制定本行政区域的除涝治涝规划，并组织有关部门采取相应的治理措施，完善排涝系统，减轻洪涝灾害的损失。 -/
def norm_ccf0a55f88fc_8 : Norm := ⟨"易涝地区的人民政府", "制定本行政区域的除涝治涝规划，并组织有关部门采取相应的治理措施，完善排涝系统，减轻洪涝灾害的损失", .require⟩
theorem cases_ccf0a55f88fc_8 : Cases norm_ccf0a55f88fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水文管理机构应当根据水文测验技术标准，依法在测验河段的上下游划定水文测报设施保护区，由县级以上人民政府公告，并在河段保护区上下界处设立地面标志。 -/
def norm_ccf0a55f88fc_17 : Norm := ⟨"水文管理机构", "根据水文测验技术标准，依法在测验河段的上下游划定水文测报设施保护区，由县级以上人民政府公告，并在河段保护区上下界处设立地面标志", .require⟩
theorem cases_ccf0a55f88fc_17 : Cases norm_ccf0a55f88fc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当组织水行政主管部门和有关部门定期对防洪工程设施进行检查。 -/
def norm_ccf0a55f88fc_19 : Norm := ⟨"各级人民政府", "组织水行政主管部门和有关部门定期对防洪工程设施进行检查", .require⟩
theorem cases_ccf0a55f88fc_19 : Cases norm_ccf0a55f88fc_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当根据防汛工作的需要，建立并实施防汛物资储备制度。 -/
def norm_ccf0a55f88fc_31 : Norm := ⟨"县级以上人民政府", "根据防汛工作的需要，建立并实施防汛物资储备制度", .require⟩
theorem cases_ccf0a55f88fc_31 : Cases norm_ccf0a55f88fc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当对防洪、救灾资金的使用实行严格的审计和财政监督，保证专款专用。 -/
def norm_ccf0a55f88fc_32 : Norm := ⟨"各级人民政府", "对防洪、救灾资金的使用实行严格的审计和财政监督，保证专款专用", .require⟩
theorem cases_ccf0a55f88fc_32 : Cases norm_ccf0a55f88fc_32 .aligned .opposed := obligation _ _

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
-/
/- 原文节选　第十条　自治区人民政府应当将专门教育发展和专门学校建设纳入经济社会发展规划和教育发展规划，统筹专门学校规划布局和建设。 -/
def norm_b7d1c1323c52_10 : Norm := ⟨"自治区人民政府", "将专门教育发展和专门学校建设纳入经济社会发展规划和教育发展规划，统筹专门学校规划布局和建设", .require⟩
theorem cases_b7d1c1323c52_10 : Cases norm_b7d1c1323c52_10 .aligned .opposed := obligation _ _

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
-/
/- 原文节选　第五条　县级以上人民政府应当将平安建设工作纳入国民经济和社会发展总体规划。 -/
def norm_80f33d97f99c_5 : Norm := ⟨"县级以上人民政府", "将平安建设工作纳入国民经济和社会发展总体规划", .require⟩
theorem cases_80f33d97f99c_5 : Cases norm_80f33d97f99c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级平安建设组织协调机构应当根据平安建设工作需要，确定本区域内的有关国家机关、武装力量、人民团体、企业事业单位以及其他社会组织等作为平安建设成员单位。 -/
def norm_80f33d97f99c_11 : Norm := ⟨"各级平安建设组织协调机构", "根据平安建设工作需要，确定本区域内的有关国家机关、武装力量、人民团体、企业事业单位以及其他社会组织等作为平安建设成员单位", .require⟩
theorem cases_80f33d97f99c_11 : Cases norm_80f33d97f99c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　成员单位应当建立健全本行业本系统平安建设工作制度，制定平安建设工作计划并组织实施，履行平安建设工作职责，指导、督促、检查、考核本行业本系统平安建设工作。 -/
def norm_80f33d97f99c_12 : Norm := ⟨"成员单位", "建立健全本行业本系统平安建设工作制度，制定平安建设工作计划并组织实施，履行平安建设工作职责，指导、督促、检查、考核本行业本系统平安建设工作", .require⟩
theorem cases_80f33d97f99c_12 : Cases norm_80f33d97f99c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　人力资源社会保障主管部门应当建立劳动争议风险防范机制，依法及时处理劳动争议。 -/
def norm_80f33d97f99c_21 : Norm := ⟨"人力资源社会保障主管部门", "建立劳动争议风险防范机制，依法及时处理劳动争议", .require⟩
theorem cases_80f33d97f99c_21 : Cases norm_80f33d97f99c_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当建立健全社会治安形势预警机制，及时向社会发布预警，指导公众采取有效措施预防和应对。 -/
def norm_80f33d97f99c_31 : Norm := ⟨"公安机关", "建立健全社会治安形势预警机制，及时向社会发布预警，指导公众采取有效措施预防和应对", .require⟩
theorem cases_80f33d97f99c_31 : Cases norm_80f33d97f99c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　司法行政机关应当加强对平安建设法治宣传教育的督导、协调，依法做好法律援助工作，指导、协调有关单位做好刑满释放人员安置帮教和社区矫正对象的监督管理、教育帮扶工作，指导基层人民调解组织开展人民调解工作。 -/
def norm_80f33d97f99c_33 : Norm := ⟨"司法行政机关", "加强对平安建设法治宣传教育的督导、协调，依法做好法律援助工作，指导、协调有关单位做好刑满释放人员安置帮教和社区矫正对象的监督管理、教育帮扶工作，指导基层人民调解组织开展人民调解工作", .require⟩
theorem cases_80f33d97f99c_33 : Cases norm_80f33d97f99c_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级人民政府应当建立健全县（区）、乡（镇）、村（社区）宗教工作机制，落实乡（镇）、村（社区）宗教工作责任制。 -/
def norm_80f33d97f99c_41 : Norm := ⟨"县级人民政府", "建立健全县（区）、乡（镇）、村（社区）宗教工作机制，落实乡（镇）、村（社区）宗教工作责任制", .require⟩
theorem cases_80f33d97f99c_41 : Cases norm_80f33d97f99c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　宗教事务部门必须加强宗教活动场所和宗教教职人员的法治宣传教育，增强宗教教职人员的法治观念，督促指导落实宗教活动场所分级和属地化管理原则，推进藏传佛教等宗教中国化，积极引导宗教与社会主义社会相适应。 -/
def norm_80f33d97f99c_43 : Norm := ⟨"宗教事务部门", "加强宗教活动场所和宗教教职人员的法治宣传教育，增强宗教教职人员的法治观念，督促指导落实宗教活动场所分级和属地化管理原则，推进藏传佛教等宗教中国化，积极引导宗教与社会主义社会相适应", .require⟩
theorem cases_80f33d97f99c_43 : Cases norm_80f33d97f99c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　民族事务部门必须依法管理民族事务，加强民族团结进步模范区创建工作，大力宣传民族团结进步模范典型，促进各民族交往交流交融，铸牢中华民族共同体意识。 -/
def norm_80f33d97f99c_44 : Norm := ⟨"民族事务部门", "依法管理民族事务，加强民族团结进步模范区创建工作，大力宣传民族团结进步模范典型，促进各民族交往交流交融，铸牢中华民族共同体意识", .require⟩
theorem cases_80f33d97f99c_44 : Cases norm_80f33d97f99c_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　旅游发展部门应当加强旅游设施、旅游场所和旅游从业人员的管理，会同有关部门查处旅游行业危害公共安全、破坏治安秩序等违法犯罪行为，建立健全旅游投诉受理机制。 -/
def norm_80f33d97f99c_50 : Norm := ⟨"旅游发展部门", "加强旅游设施、旅游场所和旅游从业人员的管理，会同有关部门查处旅游行业危害公共安全、破坏治安秩序等违法犯罪行为，建立健全旅游投诉受理机制", .require⟩
theorem cases_80f33d97f99c_50 : Cases norm_80f33d97f99c_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　消防救援机构应当检查督促国家机关、人民团体、企业事业单位以及其他社会组织落实消防安全责任制情况，组织开展火灾隐患排查。 -/
def norm_80f33d97f99c_54 : Norm := ⟨"消防救援机构", "检查督促国家机关、人民团体、企业事业单位以及其他社会组织落实消防安全责任制情况，组织开展火灾隐患排查", .require⟩
theorem cases_80f33d97f99c_54 : Cases norm_80f33d97f99c_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级平安建设组织协调机构应当统筹协调各方力量，组织动员村（居）民委员会、宗教活动场所管理组织、双联户、企业、驻村（居）单位等参与基层平安建设，落实平安建设责任。 -/
def norm_80f33d97f99c_62 : Norm := ⟨"县级平安建设组织协调机构", "统筹协调各方力量，组织动员村（居）民委员会、宗教活动场所管理组织、双联户、企业、驻村（居）单位等参与基层平安建设，落实平安建设责任", .require⟩
theorem cases_80f33d97f99c_62 : Cases norm_80f33d97f99c_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　住房城乡建设等部门应当引导鼓励物业服务企业参与平安建设工作，充分发挥物业服务企业在基层社会治理中的作用。 -/
def norm_80f33d97f99c_65 : Norm := ⟨"住房城乡建设等部门", "引导鼓励物业服务企业参与平安建设工作，充分发挥物业服务企业在基层社会治理中的作用", .require⟩
theorem cases_80f33d97f99c_65 : Cases norm_80f33d97f99c_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　家庭成员应当树立家庭美德，遵守社会公德，妥善处理家庭关系和邻里关系。 -/
def norm_80f33d97f99c_69 : Norm := ⟨"家庭成员", "树立家庭美德，遵守社会公德，妥善处理家庭关系和邻里关系", .require⟩
theorem cases_80f33d97f99c_69 : Cases norm_80f33d97f99c_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　公民应当自觉维护社会治安秩序，加强自身和家庭的安全防范，勇于同各种违法犯罪行为作斗争。 -/
def norm_80f33d97f99c_71 : Norm := ⟨"公民", "自觉维护社会治安秩序，加强自身和家庭的安全防范，勇于同各种违法犯罪行为作斗争", .require⟩
theorem cases_80f33d97f99c_71 : Cases norm_80f33d97f99c_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　各级平安建设组织协调机构应当建立健全平安建设考核评价制度机制，每年开展平安建设考核评价工作。 -/
def norm_80f33d97f99c_73 : Norm := ⟨"各级平安建设组织协调机构", "建立健全平安建设考核评价制度机制，每年开展平安建设考核评价工作", .require⟩
theorem cases_80f33d97f99c_73 : Cases norm_80f33d97f99c_73 .aligned .opposed := obligation _ _

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
-/
/- 原文节选　第三条　各级人民政府应当加强对气象工作的领导和协调，发展地方气象事业，健全地方气象服务体系，根据地方气象事业发展的需要，逐步增加对地方气象事业项目的投入。 -/
def norm_dab0a617fa17_3 : Norm := ⟨"各级人民政府", "加强对气象工作的领导和协调，发展地方气象事业，健全地方气象服务体系，根据地方气象事业发展的需要，逐步增加对地方气象事业项目的投入", .require⟩
theorem cases_dab0a617fa17_3 : Cases norm_dab0a617fa17_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　自治区气象主管机构应当组织有关部门编制地方气象设施建设规划，报自治区人民政府批准后实施。 -/
def norm_dab0a617fa17_6 : Norm := ⟨"自治区气象主管机构", "组织有关部门编制地方气象设施建设规划，报自治区人民政府批准后实施", .require⟩
theorem cases_dab0a617fa17_6 : Cases norm_dab0a617fa17_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当依法保护气象探测环境，并按照国家规定标准将划定的气象探测环境保护范围纳入城镇规划。 -/
def norm_dab0a617fa17_8 : Norm := ⟨"各级人民政府", "依法保护气象探测环境，并按照国家规定标准将划定的气象探测环境保护范围纳入城镇规划", .require⟩
theorem cases_dab0a617fa17_8 : Cases norm_dab0a617fa17_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级气象主管机构应当为农牧、旅游、藏药材能源等产业的综合开发项目，进行气候可行性论证。 -/
def norm_dab0a617fa17_15 : Norm := ⟨"各级气象主管机构", "为农牧、旅游、藏药材能源等产业的综合开发项目，进行气候可行性论证", .require⟩
theorem cases_dab0a617fa17_15 : Cases norm_dab0a617fa17_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当加强气象灾害预警系统以及其他气象防灾减灾工程和基础设施的建设，建立健全气象灾害防御体系，组织有关部门编制气象灾害防御规划，并根据防御气象灾害需要，制定和组织实施气象灾害防御方案。 -/
def norm_dab0a617fa17_20 : Norm := ⟨"县级以上人民政府", "加强气象灾害预警系统以及其他气象防灾减灾工程和基础设施的建设，建立健全气象灾害防御体系，组织有关部门编制气象灾害防御规划，并根据防御气象灾害需要，制定和组织实施气象灾害防御方案", .require⟩
theorem cases_dab0a617fa17_20 : Cases norm_dab0a617fa17_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　自治区气象主管机构应当加快高原气象科技创新体系建设，发挥自治区气象科研机构的作用，加强对重大灾害性天气成因的研究。 -/
def norm_dab0a617fa17_21 : Norm := ⟨"自治区气象主管机构", "加快高原气象科技创新体系建设，发挥自治区气象科研机构的作用，加强对重大灾害性天气成因的研究", .require⟩
theorem cases_dab0a617fa17_21 : Cases norm_dab0a617fa17_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级气象主管机构应当加强对本行政区域内的防雷减灾工作的组织管理和指导，负责组织当地雷电灾害的监测、调查、统计、鉴定和当地雷电防护装置检测的监管工作。 -/
def norm_dab0a617fa17_24 : Norm := ⟨"各级气象主管机构", "加强对本行政区域内的防雷减灾工作的组织管理和指导，负责组织当地雷电灾害的监测、调查、统计、鉴定和当地雷电防护装置检测的监管工作", .require⟩
theorem cases_dab0a617fa17_24 : Cases norm_dab0a617fa17_24 .aligned .opposed := obligation _ _

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
-/
/- 原文节选　第十六条　各级人民政府应当加快推进农牧区商贸物流行业发展，构建覆盖所有村镇、线上线下融合、快速便捷高效的现代物流体系，畅通工业品下乡和农畜产品进城的双向流通渠道。 -/
def norm_6de1e1ec983d_16 : Norm := ⟨"各级人民政府", "加快推进农牧区商贸物流行业发展，构建覆盖所有村镇、线上线下融合、快速便捷高效的现代物流体系，畅通工业品下乡和农畜产品进城的双向流通渠道", .require⟩
theorem cases_6de1e1ec983d_16 : Cases norm_6de1e1ec983d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当建立健全绿色农产品产业链，支持绿色农产品、有机农产品、地理标志农产品认证，建立健全农产品品牌目录、扶贫产品目录等制度。 -/
def norm_6de1e1ec983d_17 : Norm := ⟨"县级以上人民政府", "建立健全绿色农产品产业链，支持绿色农产品、有机农产品、地理标志农产品认证，建立健全农产品品牌目录、扶贫产品目录等制度", .require⟩
theorem cases_6de1e1ec983d_17 : Cases norm_6de1e1ec983d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当优先发展生态循环农牧业，支持农牧业投入品减量化、生产清洁化、废弃物资源化、产业模式生态化、消费低碳化，引导农牧区形成生态环境友好、资源循环利用的生产生活方式。 -/
def norm_6de1e1ec983d_19 : Norm := ⟨"各级人民政府", "优先发展生态循环农牧业，支持农牧业投入品减量化、生产清洁化、废弃物资源化、产业模式生态化、消费低碳化，引导农牧区形成生态环境友好、资源循环利用的生产生活方式", .require⟩
theorem cases_6de1e1ec983d_19 : Cases norm_6de1e1ec983d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及有关部门应当统筹山水林田湖草沙冰系统治理，落实河湖长制、林长制和冰川资源保护制度，开展重点区域国土绿化和条件适宜乡村“四旁”植树行动，巩固退耕还林还草成果。 -/
def norm_6de1e1ec983d_20 : Norm := ⟨"县级以上人民政府及有关部门", "统筹山水林田湖草沙冰系统治理，落实河湖长制、林长制和冰川资源保护制度，开展重点区域国土绿化和条件适宜乡村“四旁”植树行动，巩固退耕还林还草成果", .require⟩
theorem cases_6de1e1ec983d_20 : Cases norm_6de1e1ec983d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强村镇地质灾害风险评估和排查，持续推进极高海拔生态搬迁，做好后续服务保障工作。 -/
def norm_6de1e1ec983d_23 : Norm := ⟨"县级以上人民政府", "加强村镇地质灾害风险评估和排查，持续推进极高海拔生态搬迁，做好后续服务保障工作", .require⟩
theorem cases_6de1e1ec983d_23 : Cases norm_6de1e1ec983d_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当健全农牧区治安管理机制，巩固完善双联户管理制度，开展常态化扫黑除恶斗争，提升治安管理水平。 -/
def norm_6de1e1ec983d_34 : Norm := ⟨"各级人民政府", "健全农牧区治安管理机制，巩固完善双联户管理制度，开展常态化扫黑除恶斗争，提升治安管理水平", .require⟩
theorem cases_6de1e1ec983d_34 : Cases norm_6de1e1ec983d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当依托边境地区资源禀赋，研究制定产业发展、科技创新、品牌建设、融资担保等方面的扶持政策，构建以沟域生态经济区、河谷流域经济走廊、农畜产品生产加工基地、特色旅游乡村为重点的边境产业发展格局。 -/
def norm_6de1e1ec983d_37 : Norm := ⟨"各级人民政府", "依托边境地区资源禀赋，研究制定产业发展、科技创新、品牌建设、融资担保等方面的扶持政策，构建以沟域生态经济区、河谷流域经济走廊、农畜产品生产加工基地、特色旅游乡村为重点的边境产业发展格局", .require⟩
theorem cases_6de1e1ec983d_37 : Cases norm_6de1e1ec983d_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　自治区人民政府应当加强边境口岸建设，规范边民互市贸易区（点），打造边境重点开发试验区和边境经济合作区，构建覆盖边境地区村镇的商贸物流、电子商务、供销合作社等经营服务体系，发展边境贸易。 -/
def norm_6de1e1ec983d_39 : Norm := ⟨"自治区人民政府", "加强边境口岸建设，规范边民互市贸易区（点），打造边境重点开发试验区和边境经济合作区，构建覆盖边境地区村镇的商贸物流、电子商务、供销合作社等经营服务体系，发展边境贸易", .require⟩
theorem cases_6de1e1ec983d_39 : Cases norm_6de1e1ec983d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府应当完善落实边境村镇优惠政策，优先保障边境乡镇教育、医疗、社会保障事业发展，促进边民就业，加强边境搬迁群众保障性住房建设，改善边民生产生活条件，完善边民补助动态调整机制，确保边民人均可支配收入高于全区平均水平。 -/
def norm_6de1e1ec983d_40 : Norm := ⟨"各级人民政府", "完善落实边境村镇优惠政策，优先保障边境乡镇教育、医疗、社会保障事业发展，促进边民就业，加强边境搬迁群众保障性住房建设，改善边民生产生活条件，完善边民补助动态调整机制，确保边民人均可支配收入高于全区平均水平", .require⟩
theorem cases_6de1e1ec983d_40 : Cases norm_6de1e1ec983d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府应当促进城乡基础设施统一规划、统一建设、统一管护，完善农牧区水、电、路、气、通信、广播电视、物流等基础设施，推进城乡互联互通。 -/
def norm_6de1e1ec983d_43 : Norm := ⟨"县级以上人民政府", "促进城乡基础设施统一规划、统一建设、统一管护，完善农牧区水、电、路、气、通信、广播电视、物流等基础设施，推进城乡互联互通", .require⟩
theorem cases_6de1e1ec983d_43 : Cases norm_6de1e1ec983d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当促进教育、就业、医疗、卫生、文化、体育、科技、养老、托幼、技能培训等资源向农牧区倾斜，逐步建立健全城乡一体、全民覆盖、均衡发展、普惠共享的基本公共服务体系。 -/
def norm_6de1e1ec983d_44 : Norm := ⟨"县级以上人民政府", "促进教育、就业、医疗、卫生、文化、体育、科技、养老、托幼、技能培训等资源向农牧区倾斜，逐步建立健全城乡一体、全民覆盖、均衡发展、普惠共享的基本公共服务体系", .require⟩
theorem cases_6de1e1ec983d_44 : Cases norm_6de1e1ec983d_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当加强农牧区教育工作统筹，优先发展教育事业，持续推动县域内城乡义务教育一体化均衡发展，落实义务教育政策，提高农牧区基础教育质量。 -/
def norm_6de1e1ec983d_45 : Norm := ⟨"各级人民政府", "加强农牧区教育工作统筹，优先发展教育事业，持续推动县域内城乡义务教育一体化均衡发展，落实义务教育政策，提高农牧区基础教育质量", .require⟩
theorem cases_6de1e1ec983d_45 : Cases norm_6de1e1ec983d_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　自治区人民政府应当完善城乡居民基本医疗保险、大病保险和基本养老保险等制度，落实城乡居民基本养老保险待遇确定和基础养老金调整机制。 -/
def norm_6de1e1ec983d_46 : Norm := ⟨"自治区人民政府", "完善城乡居民基本医疗保险、大病保险和基本养老保险等制度，落实城乡居民基本养老保险待遇确定和基础养老金调整机制", .require⟩
theorem cases_6de1e1ec983d_46 : Cases norm_6de1e1ec983d_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当健全农牧区社会救助及最低生活保障制度，提高农牧区特困人员救助供养和孤儿集中收养等社会救助水平，逐步完善农牧区妇女、老年人、困境儿童和残疾人关爱保护服务体系。 -/
def norm_6de1e1ec983d_47 : Norm := ⟨"各级人民政府", "健全农牧区社会救助及最低生活保障制度，提高农牧区特困人员救助供养和孤儿集中收养等社会救助水平，逐步完善农牧区妇女、老年人、困境儿童和残疾人关爱保护服务体系", .require⟩
theorem cases_6de1e1ec983d_47 : Cases norm_6de1e1ec983d_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当健全乡村便民服务领导体系、组织机构、设施平台和运行机制，完善促进在城镇稳定就业和生活的农牧民自愿有序进城落户政策，建立平等竞争、规范有序、城乡统一的公共就业创业机制和人力资源市场，统筹推进农牧区劳动力转移就业和就地创业。 -/
def norm_6de1e1ec983d_48 : Norm := ⟨"各级人民政府", "健全乡村便民服务领导体系、组织机构、设施平台和运行机制，完善促进在城镇稳定就业和生活的农牧民自愿有序进城落户政策，建立平等竞争、规范有序、城乡统一的公共就业创业机制和人力资源市场，统筹推进农牧区劳动力转移就业和就地创业", .require⟩
theorem cases_6de1e1ec983d_48 : Cases norm_6de1e1ec983d_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当坚持内育与外引相结合的方式，加强乡村振兴人才队伍建设，培养和引进农牧业生产经营、产业发展、公共服务、科技创新等人才。 -/
def norm_6de1e1ec983d_49 : Norm := ⟨"各级人民政府", "坚持内育与外引相结合的方式，加强乡村振兴人才队伍建设，培养和引进农牧业生产经营、产业发展、公共服务、科技创新等人才", .require⟩
theorem cases_6de1e1ec983d_49 : Cases norm_6de1e1ec983d_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当加大职业教育和继续教育支持力度，组织开展职业培训和专业技术培训，培育乡村实用人才，壮大乡村民族手工业、民间文艺等乡土人才队伍，为乡村振兴提供人才支撑。 -/
def norm_6de1e1ec983d_50 : Norm := ⟨"各级人民政府", "加大职业教育和继续教育支持力度，组织开展职业培训和专业技术培训，培育乡村实用人才，壮大乡村民族手工业、民间文艺等乡土人才队伍，为乡村振兴提供人才支撑", .require⟩
theorem cases_6de1e1ec983d_50 : Cases norm_6de1e1ec983d_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　各级人民政府应当全面推进乡村教师支持计划，实施乡村教师生活补助政策，优先补充乡村教师，提高乡村教师整体素质和乡村教育现代化水平。 -/
def norm_6de1e1ec983d_51 : Norm := ⟨"各级人民政府", "全面推进乡村教师支持计划，实施乡村教师生活补助政策，优先补充乡村教师，提高乡村教师整体素质和乡村教育现代化水平", .require⟩
theorem cases_6de1e1ec983d_51 : Cases norm_6de1e1ec983d_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当采取措施加强农牧区基层医疗卫生队伍建设，建立县乡村上下贯通的医疗卫生人员职业发展机制，改善农牧区医疗卫生人员待遇。 -/
def norm_6de1e1ec983d_52 : Norm := ⟨"各级人民政府", "采取措施加强农牧区基层医疗卫生队伍建设，建立县乡村上下贯通的医疗卫生人员职业发展机制，改善农牧区医疗卫生人员待遇", .require⟩
theorem cases_6de1e1ec983d_52 : Cases norm_6de1e1ec983d_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当加强农牧业科研和技术推广人才队伍建设，完善农牧业技术推广服务体系，实施基层技术人员素质提升工程，加强科技特派员技术技能培训，改善科技人员待遇。 -/
def norm_6de1e1ec983d_53 : Norm := ⟨"各级人民政府", "加强农牧业科研和技术推广人才队伍建设，完善农牧业技术推广服务体系，实施基层技术人员素质提升工程，加强科技特派员技术技能培训，改善科技人员待遇", .require⟩
theorem cases_6de1e1ec983d_53 : Cases norm_6de1e1ec983d_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府应当支持各类专业人才和退役军人等返乡入乡人员在乡村创业就业，支持引导社会各界人士积极参与乡村振兴促进活动。 -/
def norm_6de1e1ec983d_54 : Norm := ⟨"各级人民政府", "支持各类专业人才和退役军人等返乡入乡人员在乡村创业就业，支持引导社会各界人士积极参与乡村振兴促进活动", .require⟩
theorem cases_6de1e1ec983d_54 : Cases norm_6de1e1ec983d_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府及有关部门应当持续加大乡村基础设施、公共服务和产业发展的投入，确保资金投入与乡村振兴目标任务相适应。 -/
def norm_6de1e1ec983d_55 : Norm := ⟨"各级人民政府及有关部门", "持续加大乡村基础设施、公共服务和产业发展的投入，确保资金投入与乡村振兴目标任务相适应", .require⟩
theorem cases_6de1e1ec983d_55 : Cases norm_6de1e1ec983d_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当将乡村振兴财政资金纳入预算，建立健全乡村振兴财政投入优先保障和持续增长机制。 -/
def norm_6de1e1ec983d_56 : Norm := ⟨"县级以上人民政府", "将乡村振兴财政资金纳入预算，建立健全乡村振兴财政投入优先保障和持续增长机制", .require⟩
theorem cases_6de1e1ec983d_56 : Cases norm_6de1e1ec983d_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府及相关部门应当健全适合农牧业农牧区特点的金融服务体系，完善涉农贴息贷款政策，支持各类银行服务网点建设，服务农牧区经济社会发展。 -/
def norm_6de1e1ec983d_57 : Norm := ⟨"县级以上人民政府及相关部门", "健全适合农牧业农牧区特点的金融服务体系，完善涉农贴息贷款政策，支持各类银行服务网点建设，服务农牧区经济社会发展", .require⟩
theorem cases_6de1e1ec983d_57 : Cases norm_6de1e1ec983d_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　各级人民政府应当健全防止返贫动态监测和帮扶机制，建立健全防止返贫大数据监测平台，加强部门数据共享和帮扶协作，实现易返贫致贫人口的快速发现和响应帮扶，实施监测帮扶对象动态管理、动态清零。 -/
def norm_6de1e1ec983d_58 : Norm := ⟨"各级人民政府", "健全防止返贫动态监测和帮扶机制，建立健全防止返贫大数据监测平台，加强部门数据共享和帮扶协作，实现易返贫致贫人口的快速发现和响应帮扶，实施监测帮扶对象动态管理、动态清零", .require⟩
theorem cases_6de1e1ec983d_58 : Cases norm_6de1e1ec983d_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　各级人民政府应当坚持农牧区基本经营制度，依法维护农牧民土地承包经营权、宅基地使用权、集体收益分配权等权益，深化农牧区集体产权制度改革，加快推进集体林权制度改革，推进农村宅基地制度改革。 -/
def norm_6de1e1ec983d_59 : Norm := ⟨"各级人民政府", "坚持农牧区基本经营制度，依法维护农牧民土地承包经营权、宅基地使用权、集体收益分配权等权益，深化农牧区集体产权制度改革，加快推进集体林权制度改革，推进农村宅基地制度改革", .require⟩
theorem cases_6de1e1ec983d_59 : Cases norm_6de1e1ec983d_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　县级以上人民政府应当推进节约集约用地，开展闲置土地整治，统筹使用新增和存量建设用地，保障乡村产业发展、村镇基础和公共服务设施建设、农牧民住宅建设合理用地需求，并公开有序分配。 -/
def norm_6de1e1ec983d_60 : Norm := ⟨"县级以上人民政府", "推进节约集约用地，开展闲置土地整治，统筹使用新增和存量建设用地，保障乡村产业发展、村镇基础和公共服务设施建设、农牧民住宅建设合理用地需求，并公开有序分配", .require⟩
theorem cases_6de1e1ec983d_60 : Cases norm_6de1e1ec983d_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府应当健全乡村振兴受援工作机制，统筹援藏人才、资金、项目、技术向乡村振兴促进工作倾斜，持续推进医疗和教育人才组团式援藏服务农牧区。 -/
def norm_6de1e1ec983d_61 : Norm := ⟨"县级以上人民政府", "健全乡村振兴受援工作机制，统筹援藏人才、资金、项目、技术向乡村振兴促进工作倾斜，持续推进医疗和教育人才组团式援藏服务农牧区", .require⟩
theorem cases_6de1e1ec983d_61 : Cases norm_6de1e1ec983d_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府应当落实生态保护补偿机制，加大对重点生态功能区生态补偿和转移支付力度。 -/
def norm_6de1e1ec983d_62 : Norm := ⟨"县级以上人民政府", "落实生态保护补偿机制，加大对重点生态功能区生态补偿和转移支付力度", .require⟩
theorem cases_6de1e1ec983d_62 : Cases norm_6de1e1ec983d_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　各级人民政府应当每年向上一级人民政府报告乡村振兴促进工作情况。 -/
def norm_6de1e1ec983d_66 : Norm := ⟨"各级人民政府", "每年向上一级人民政府报告乡村振兴促进工作情况", .require⟩
theorem cases_6de1e1ec983d_66 : Cases norm_6de1e1ec983d_66 .aligned .opposed := obligation _ _

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
-/
/- 原文节选　第四条　县级以上人民政府应当将人力资源市场发展纳入本级国民经济和社会发展规划，加强统筹协调和政策引导，建立统一开放、竞争有序的人力资源市场，促进人力资源服务业高质量发展。 -/
def norm_be873c80843f_4 : Norm := ⟨"县级以上人民政府", "将人力资源市场发展纳入本级国民经济和社会发展规划，加强统筹协调和政策引导，建立统一开放、竞争有序的人力资源市场，促进人力资源服务业高质量发展", .require⟩
theorem cases_be873c80843f_4 : Cases norm_be873c80843f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　人力资源服务行业协会应当依照法律、法规、规章及其章程的规定，制定行业自律规范，推进行业诚信建设，对会员的人力资源服务活动进行指导和监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争。 -/
def norm_be873c80843f_6 : Norm := ⟨"人力资源服务行业协会", "依照法律、法规、规章及其章程的规定，制定行业自律规范，推进行业诚信建设，对会员的人力资源服务活动进行指导和监督，依法维护会员合法权益，反映会员诉求，促进行业公平竞争", .require⟩
theorem cases_be873c80843f_6 : Cases norm_be873c80843f_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当培育和发展人力资源市场，建立政府宏观调控、市场公平竞争、单位自主用人、个人自主择业、人力资源服务机构诚信服务的人力资源流动配置机制，促进人力资源自由有序流动。 -/
def norm_be873c80843f_8 : Norm := ⟨"县级以上人民政府", "培育和发展人力资源市场，建立政府宏观调控、市场公平竞争、单位自主用人、个人自主择业、人力资源服务机构诚信服务的人力资源流动配置机制，促进人力资源自由有序流动", .require⟩
theorem cases_be873c80843f_8 : Cases norm_be873c80843f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当制定和落实促进人力资源服务业发展的区域、产业、土地、教育、财政、金融、就业创业等政策，培育发展人力资源市场，推动人力资源服务与本地区经济社会、重点产业融合。 -/
def norm_be873c80843f_9 : Norm := ⟨"县级以上人民政府", "制定和落实促进人力资源服务业发展的区域、产业、土地、教育、财政、金融、就业创业等政策，培育发展人力资源市场，推动人力资源服务与本地区经济社会、重点产业融合", .require⟩
theorem cases_be873c80843f_9 : Cases norm_be873c80843f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当按照规定统筹使用财政资金，扶持人力资源服务业发展。 -/
def norm_be873c80843f_10 : Norm := ⟨"县级以上人民政府", "按照规定统筹使用财政资金，扶持人力资源服务业发展", .require⟩
theorem cases_be873c80843f_10 : Cases norm_be873c80843f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当建立覆盖城乡和各行业的人力资源市场供求信息系统，做好人力资源信息采集、归集和发布工作，实现政府各有关部门、用人单位、人力资源服务机构之间的信息共享。 -/
def norm_be873c80843f_11 : Norm := ⟨"县级以上人民政府", "建立覆盖城乡和各行业的人力资源市场供求信息系统，做好人力资源信息采集、归集和发布工作，实现政府各有关部门、用人单位、人力资源服务机构之间的信息共享", .require⟩
theorem cases_be873c80843f_11 : Cases norm_be873c80843f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府及其有关部门应当引导人力资源在机关、企业、事业单位、社会组织之间以及不同地区之间合理流动，鼓励和支持人才向优先发展行业、艰苦边远地区和基层一线流动，服务边境建设和乡村振兴。 -/
def norm_be873c80843f_15 : Norm := ⟨"县级以上人民政府及其有关部门", "引导人力资源在机关、企业、事业单位、社会组织之间以及不同地区之间合理流动，鼓励和支持人才向优先发展行业、艰苦边远地区和基层一线流动，服务边境建设和乡村振兴", .require⟩
theorem cases_be873c80843f_15 : Cases norm_be873c80843f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　人力资源社会保障行政部门应当组织开展人力资源服务供需对接活动，集中推介人力资源服务产品，为人力资源服务机构与用人单位合作提供平台。 -/
def norm_be873c80843f_17 : Norm := ⟨"人力资源社会保障行政部门", "组织开展人力资源服务供需对接活动，集中推介人力资源服务产品，为人力资源服务机构与用人单位合作提供平台", .require⟩
theorem cases_be873c80843f_17 : Cases norm_be873c80843f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当加强公共人力资源服务机构建设，建立线上线下一站式服务平台，推进公共人力资源服务均等化、信息化、标准化和便民化。 -/
def norm_be873c80843f_19 : Norm := ⟨"县级以上人民政府", "加强公共人力资源服务机构建设，建立线上线下一站式服务平台，推进公共人力资源服务均等化、信息化、标准化和便民化", .require⟩
theorem cases_be873c80843f_19 : Cases norm_be873c80843f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公共人力资源服务机构应当按照国家和自治区有关规定，执行统一的服务规范，提供人力资源服务。 -/
def norm_be873c80843f_20 : Norm := ⟨"公共人力资源服务机构", "按照国家和自治区有关规定，执行统一的服务规范，提供人力资源服务", .require⟩
theorem cases_be873c80843f_20 : Cases norm_be873c80843f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当将公共人力资源服务经费纳入本级财政预算。 -/
def norm_be873c80843f_21 : Norm := ⟨"县级以上人民政府", "将公共人力资源服务经费纳入本级财政预算", .require⟩
theorem cases_be873c80843f_21 : Cases norm_be873c80843f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公共人力资源服务机构应当完善服务功能，规范服务内容，公开服务事项、服务流程和监督渠道，接受相关部门和社会公众监督。 -/
def norm_be873c80843f_22 : Norm := ⟨"公共人力资源服务机构", "完善服务功能，规范服务内容，公开服务事项、服务流程和监督渠道，接受相关部门和社会公众监督", .require⟩
theorem cases_be873c80843f_22 : Cases norm_be873c80843f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　人力资源社会保障行政部门应当通过政府网站等，将人力资源服务许可和备案的依据、程序、期限、条件、需要提交的材料目录以及取得行政许可或者经过备案的经营性人力资源服务机构名单及其变更、延续等情况，向社会公布。 -/
def norm_be873c80843f_24 : Norm := ⟨"人力资源社会保障行政部门", "通过政府网站等，将人力资源服务许可和备案的依据、程序、期限、条件、需要提交的材料目录以及取得行政许可或者经过备案的经营性人力资源服务机构名单及其变更、延续等情况，向社会公布", .require⟩
theorem cases_be873c80843f_24 : Cases norm_be873c80843f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　人力资源服务机构应当加强内部制度建设，建立健全财务管理、服务台账等制度，完善服务功能，优化服务流程，提高服务质量和效率。 -/
def norm_be873c80843f_35 : Norm := ⟨"人力资源服务机构", "加强内部制度建设，建立健全财务管理、服务台账等制度，完善服务功能，优化服务流程，提高服务质量和效率", .require⟩
theorem cases_be873c80843f_35 : Cases norm_be873c80843f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当建立健全人力资源市场监督管理体系，完善监督管理协调机制，规范人力资源市场活动，支持诚信守法的人力资源服务机构发展，营造规范有序的市场环境。 -/
def norm_be873c80843f_36 : Norm := ⟨"县级以上人民政府", "建立健全人力资源市场监督管理体系，完善监督管理协调机制，规范人力资源市场活动，支持诚信守法的人力资源服务机构发展，营造规范有序的市场环境", .require⟩
theorem cases_be873c80843f_36 : Cases norm_be873c80843f_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　人力资源社会保障行政部门应当加强人力资源市场诚信建设，将用人单位、求职者和经营性人力资源服务机构的信用数据和失信情况等纳入市场诚信建设体系，建立守信激励和失信惩戒机制，针对不同信用等级的监管对象采取差异化分类监管措施。 -/
def norm_be873c80843f_40 : Norm := ⟨"人力资源社会保障行政部门", "加强人力资源市场诚信建设，将用人单位、求职者和经营性人力资源服务机构的信用数据和失信情况等纳入市场诚信建设体系，建立守信激励和失信惩戒机制，针对不同信用等级的监管对象采取差异化分类监管措施", .require⟩
theorem cases_be873c80843f_40 : Cases norm_be873c80843f_40 .aligned .opposed := obligation _ _

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
-/
/- 原文节选　第五条　常委会组成人员应当忠于宪法，弘扬宪法精神，维护宪法权威，模范遵守宪法和法律、法规，维护社会主义法治的统一、尊严和权威，着力推进依法治藏，加快建设法治西藏。 -/
def norm_ab20a864266f_5 : Norm := ⟨"常委会组成人员", "忠于宪法，弘扬宪法精神，维护宪法权威，模范遵守宪法和法律、法规，维护社会主义法治的统一、尊严和权威，着力推进依法治藏，加快建设法治西藏", .require⟩
theorem cases_ab20a864266f_5 : Cases norm_ab20a864266f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常委会组成人员应当坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题。 -/
def norm_ab20a864266f_6 : Norm := ⟨"常委会组成人员", "坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题", .require⟩
theorem cases_ab20a864266f_6 : Cases norm_ab20a864266f_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常委会组成人员应当加强履行职责的学习，积极参加常委会安排的业务培训等学习活动，坚持学以致用、知行合一，不断提高履行职责能力和水平。 -/
def norm_ab20a864266f_8 : Norm := ⟨"常委会组成人员", "加强履行职责的学习，积极参加常委会安排的业务培训等学习活动，坚持学以致用、知行合一，不断提高履行职责能力和水平", .require⟩
theorem cases_ab20a864266f_8 : Cases norm_ab20a864266f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常委会组成人员应当出席常委会会议。 -/
def norm_ab20a864266f_9 : Norm := ⟨"常委会组成人员", "出席常委会会议", .require⟩
theorem cases_ab20a864266f_9 : Cases norm_ab20a864266f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常委会组成人员应当按照常委会的统一安排，参加执法检查、专题调研、视察等活动。 -/
def norm_ab20a864266f_11 : Norm := ⟨"常委会组成人员", "按照常委会的统一安排，参加执法检查、专题调研、视察等活动", .require⟩
theorem cases_ab20a864266f_11 : Cases norm_ab20a864266f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常委会组成人员应当坚持党的群众路线，落实“两个联系”工作要求，采取各种途径和形式密切同自治区人大代表和人民群众的联系，充分听取意见建议，及时向常委会反映情况。 -/
def norm_ab20a864266f_12 : Norm := ⟨"常委会组成人员", "坚持党的群众路线，落实“两个联系”工作要求，采取各种途径和形式密切同自治区人大代表和人民群众的联系，充分听取意见建议，及时向常委会反映情况", .require⟩
theorem cases_ab20a864266f_12 : Cases norm_ab20a864266f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　常委会组成人员应当积极宣传人民代表大会制度及其在西藏的光辉历程，宣传全过程人民民主在西藏的生动实践，讲好人大故事、讲好西藏民主法治故事。 -/
def norm_ab20a864266f_16 : Norm := ⟨"常委会组成人员", "积极宣传人民代表大会制度及其在西藏的光辉历程，宣传全过程人民民主在西藏的生动实践，讲好人大故事、讲好西藏民主法治故事", .require⟩
theorem cases_ab20a864266f_16 : Cases norm_ab20a864266f_16 .aligned .opposed := obligation _ _

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
-/
/- 原文节选　第三十六条　常务委员会组成人员应当认真准备审议意见。 -/
def norm_fa0928595963_36 : Norm := ⟨"常务委员会组成人员", "认真准备审议意见", .require⟩
theorem cases_fa0928595963_36 : Cases norm_fa0928595963_36 .aligned .opposed := obligation _ _

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
-/
/- 原文节选　第十二条　人民调解组织应当使用规范的名称、标牌标识、印章及文书，公开人民调解员名单、调解规则、工作纪律等信息。 -/
def norm_396b79cd5006_12 : Norm := ⟨"人民调解组织", "使用规范的名称、标牌标识、印章及文书，公开人民调解员名单、调解规则、工作纪律等信息", .require⟩
theorem cases_396b79cd5006_12 : Cases norm_396b79cd5006_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级人民政府司法行政部门应当建立健全人民调解组织和调解员名册管理制度，将人民调解组织和调解员情况及时通报所在地基层人民法院，并向社会公开，接受社会监督。 -/
def norm_396b79cd5006_20 : Norm := ⟨"县级人民政府司法行政部门", "建立健全人民调解组织和调解员名册管理制度，将人民调解组织和调解员情况及时通报所在地基层人民法院，并向社会公开，接受社会监督", .require⟩
theorem cases_396b79cd5006_20 : Cases norm_396b79cd5006_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　人民调解组织应当优化人民调解员队伍结构，注重吸纳人大代表、政协委员和法律工作者、医生、教师等社会专业人士以及双联户代表、德高望重人士等人员担任人民调解员。 -/
def norm_396b79cd5006_24 : Norm := ⟨"人民调解组织", "优化人民调解员队伍结构，注重吸纳人大代表、政协委员和法律工作者、医生、教师等社会专业人士以及双联户代表、德高望重人士等人员担任人民调解员", .require⟩
theorem cases_396b79cd5006_24 : Cases norm_396b79cd5006_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当建立人民调解经费保障机制，将人民调解经费列入同级财政预算，落实人民调解指导工作经费、人民调解委员会工作补助经费、人民调解员补贴经费、专职人民调解员聘用经费等，并根据经济社会发展水平和财力状况，建立专职人民调解员聘用经费动态增长机制。 -/
def norm_396b79cd5006_49 : Norm := ⟨"县级以上人民政府", "建立人民调解经费保障机制，将人民调解经费列入同级财政预算，落实人民调解指导工作经费、人民调解委员会工作补助经费、人民调解员补贴经费、专职人民调解员聘用经费等，并根据经济社会发展水平和财力状况，建立专职人民调解员聘用经费动态增长机制", .require⟩
theorem cases_396b79cd5006_49 : Cases norm_396b79cd5006_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府司法行政部门应当建立人民调解组织和人民调解员考核评价机制。 -/
def norm_396b79cd5006_53 : Norm := ⟨"县级以上人民政府司法行政部门", "建立人民调解组织和人民调解员考核评价机制", .require⟩
theorem cases_396b79cd5006_53 : Cases norm_396b79cd5006_53 .aligned .opposed := obligation _ _

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
-/
/- 原文节选　第四条　县级以上人民政府应当加强对优化营商环境工作的组织领导，完善优化营商环境政策措施，建立健全优化营商环境工作协调机制，统筹推进优化营商环境工作，及时协调解决优化营商环境工作中的重大问题，督促落实支持市场主体发展的政策措施，维护市场主体合法权益。 -/
def norm_dcc6233eef38_4 : Norm := ⟨"县级以上人民政府", "加强对优化营商环境工作的组织领导，完善优化营商环境政策措施，建立健全优化营商环境工作协调机制，统筹推进优化营商环境工作，及时协调解决优化营商环境工作中的重大问题，督促落实支持市场主体发展的政策措施，维护市场主体合法权益", .require⟩
theorem cases_dcc6233eef38_4 : Cases norm_dcc6233eef38_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当在门户网站、自治区一体化政务服务平台等的醒目位置设置惠企政策专区，通过媒体宣传本地区、本领域的惠企政策、首创经验和典型做法以及涉及市场主体的法律法规，营造良好氛围。 -/
def norm_dcc6233eef38_8 : Norm := ⟨"县级以上人民政府及其有关部门", "在门户网站、自治区一体化政务服务平台等的醒目位置设置惠企政策专区，通过媒体宣传本地区、本领域的惠企政策、首创经验和典型做法以及涉及市场主体的法律法规，营造良好氛围", .require⟩
theorem cases_dcc6233eef38_8 : Cases norm_dcc6233eef38_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自治区人民政府优化营商环境主管部门应当完善以市场主体和社会公众满意度为导向的营商环境评价体系，定期组织开展营商环境评价，发挥营商环境评价对优化营商环境的引领和督促作用。 -/
def norm_dcc6233eef38_10 : Norm := ⟨"自治区人民政府优化营商环境主管部门", "完善以市场主体和社会公众满意度为导向的营商环境评价体系，定期组织开展营商环境评价，发挥营商环境评价对优化营商环境的引领和督促作用", .require⟩
theorem cases_dcc6233eef38_10 : Cases norm_dcc6233eef38_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其有关部门应当保障各类市场主体依法公平参与市场竞争，平等适用国家及自治区支持发展的各类优惠政策，平等使用资金、土地使用权、技术、人力资源、数据资源、水电气网等各类生产要素和公共服务资源。 -/
def norm_dcc6233eef38_14 : Norm := ⟨"县级以上人民政府及其有关部门", "保障各类市场主体依法公平参与市场竞争，平等适用国家及自治区支持发展的各类优惠政策，平等使用资金、土地使用权、技术、人力资源、数据资源、水电气网等各类生产要素和公共服务资源", .require⟩
theorem cases_dcc6233eef38_14 : Cases norm_dcc6233eef38_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当根据“证照分离”改革要求，建立涉企经营许可事项清单管理制度，依法采取实行告知承诺、优化审批服务等方式进行分类管理。 -/
def norm_dcc6233eef38_17 : Norm := ⟨"县级以上人民政府及其有关部门", "根据“证照分离”改革要求，建立涉企经营许可事项清单管理制度，依法采取实行告知承诺、优化审批服务等方式进行分类管理", .require⟩
theorem cases_dcc6233eef38_17 : Cases norm_dcc6233eef38_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府市场监督管理部门和其他有关部门应当优化市场主体设立登记的服务流程，推动企业登记注册、公章刻制、申领发票和税控设备、参保登记、住房公积金企业缴存登记、银行开户等开办事项实行一窗受理、一表提交、一次办结。 -/
def norm_dcc6233eef38_18 : Norm := ⟨"县级以上人民政府市场监督管理部门和其他有关部门", "优化市场主体设立登记的服务流程，推动企业登记注册、公章刻制、申领发票和税控设备、参保登记、住房公积金企业缴存登记、银行开户等开办事项实行一窗受理、一表提交、一次办结", .require⟩
theorem cases_dcc6233eef38_18 : Cases norm_dcc6233eef38_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及其有关部门应当加强对招标代理机构的指导、管理和监督，公开招标代理机构服务质量，保障招标人自主选择代理机构。 -/
def norm_dcc6233eef38_24 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对招标代理机构的指导、管理和监督，公开招标代理机构服务质量，保障招标人自主选择代理机构", .require⟩
theorem cases_dcc6233eef38_24 : Cases norm_dcc6233eef38_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　金融管理部门应当鼓励和引导各类金融机构，在符合国家金融政策的前提下，增加对民营企业、中小微企业、个体工商户、农牧民专业合作社等市场主体的信贷投放和其他金融支持，对信用良好符合条件的市场主体开通绿色通道，简化贷款手续，提供免评估、免抵押、免担保等融资服务，降低市场主体融资成本。 -/
def norm_dcc6233eef38_25 : Norm := ⟨"金融管理部门", "鼓励和引导各类金融机构，在符合国家金融政策的前提下，增加对民营企业、中小微企业、个体工商户、农牧民专业合作社等市场主体的信贷投放和其他金融支持，对信用良好符合条件的市场主体开通绿色通道，简化贷款手续，提供免评估、免抵押、免担保等融资服务，降低市场主体融资成本", .require⟩
theorem cases_dcc6233eef38_25 : Cases norm_dcc6233eef38_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当建立健全政府性融资担保体系，推动政府性融资担保机构建设，建立政府、银行业金融机构、融资担保公司合作机制。 -/
def norm_dcc6233eef38_27 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全政府性融资担保体系，推动政府性融资担保机构建设，建立政府、银行业金融机构、融资担保公司合作机制", .require⟩
theorem cases_dcc6233eef38_27 : Cases norm_dcc6233eef38_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府及其有关部门应当建立健全人才培养、引进、评价激励等机制，创新人才政策措施，推动人力资源服务业发展，开展人才开放和合作交流，在职称评定、薪酬分配、医疗保险、住房安置、子女入学、配偶就业等方面给予保障或者提供便利。 -/
def norm_dcc6233eef38_29 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全人才培养、引进、评价激励等机制，创新人才政策措施，推动人力资源服务业发展，开展人才开放和合作交流，在职称评定、薪酬分配、医疗保险、住房安置、子女入学、配偶就业等方面给予保障或者提供便利", .require⟩
theorem cases_dcc6233eef38_29 : Cases norm_dcc6233eef38_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府市场监督管理和其他有关部门应当优化市场主体注销办理流程，精简申请材料、压缩办理时间、降低注销成本。 -/
def norm_dcc6233eef38_30 : Norm := ⟨"县级以上人民政府市场监督管理和其他有关部门", "优化市场主体注销办理流程，精简申请材料、压缩办理时间、降低注销成本", .require⟩
theorem cases_dcc6233eef38_30 : Cases norm_dcc6233eef38_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　自治区人民政府应当完善自治区一体化政务服务平台功能，优化操作流程，提供操作指南，为市场主体提供高效便捷的线上政务服务。 -/
def norm_dcc6233eef38_33 : Norm := ⟨"自治区人民政府", "完善自治区一体化政务服务平台功能，优化操作流程，提供操作指南，为市场主体提供高效便捷的线上政务服务", .require⟩
theorem cases_dcc6233eef38_33 : Cases norm_dcc6233eef38_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其有关部门应当依托门户网站、自治区一体化政务服务平台，及时集中公开涉及市场主体的规划、产业、融资、创业、创新、人才以及国家和自治区为促进市场主体发展制定的行政事业性收费减免、财政奖励、税收优惠等政策，指导和帮助市场主体充分享受优惠政策。 -/
def norm_dcc6233eef38_34 : Norm := ⟨"县级以上人民政府及其有关部门", "依托门户网站、自治区一体化政务服务平台，及时集中公开涉及市场主体的规划、产业、融资、创业、创新、人才以及国家和自治区为促进市场主体发展制定的行政事业性收费减免、财政奖励、税收优惠等政策，指导和帮助市场主体充分享受优惠政策", .require⟩
theorem cases_dcc6233eef38_34 : Cases norm_dcc6233eef38_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府不动产登记机构应当实行不动产登记、交易和缴税一窗受理、并行办理，压减办理时间，降低办理成本。 -/
def norm_dcc6233eef38_38 : Norm := ⟨"县级以上人民政府不动产登记机构", "实行不动产登记、交易和缴税一窗受理、并行办理，压减办理时间，降低办理成本", .require⟩
theorem cases_dcc6233eef38_38 : Cases norm_dcc6233eef38_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　税务机关应当统筹税收、社会保险费、非税收入服务，完善税费服务一体化机制，推进税费业务跨区域通办，优化办税缴费方式和流程，简并报送资料和次数，推行网上办、掌上办、自助办、邮寄办等非接触式办税缴费方式，推动电子发票的应用及服务供给，为纳税人、缴费人提供便捷高效服务。 -/
def norm_dcc6233eef38_40 : Norm := ⟨"税务机关", "统筹税收、社会保险费、非税收入服务，完善税费服务一体化机制，推进税费业务跨区域通办，优化办税缴费方式和流程，简并报送资料和次数，推行网上办、掌上办、自助办、邮寄办等非接触式办税缴费方式，推动电子发票的应用及服务供给，为纳税人、缴费人提供便捷高效服务", .require⟩
theorem cases_dcc6233eef38_40 : Cases norm_dcc6233eef38_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当建立健全损害营商环境行为投诉举报机制，设立营商环境投诉举报受理窗口，发挥政务服务便民热线和政务服务平台等渠道作用，及时查处市场主体和群众反映的不作为、慢作为、乱作为等问题。 -/
def norm_dcc6233eef38_42 : Norm := ⟨"县级以上人民政府", "建立健全损害营商环境行为投诉举报机制，设立营商环境投诉举报受理窗口，发挥政务服务便民热线和政务服务平台等渠道作用，及时查处市场主体和群众反映的不作为、慢作为、乱作为等问题", .require⟩
theorem cases_dcc6233eef38_42 : Cases norm_dcc6233eef38_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府及其有关部门应当依法履行监管职责，创新监管方式，完善公平公正监管、信用监管、综合监管、包容审慎监管机制，做到严格规范公正文明执法。 -/
def norm_dcc6233eef38_43 : Norm := ⟨"县级以上人民政府及其有关部门", "依法履行监管职责，创新监管方式，完善公平公正监管、信用监管、综合监管、包容审慎监管机制，做到严格规范公正文明执法", .require⟩
theorem cases_dcc6233eef38_43 : Cases norm_dcc6233eef38_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当依法编制监管事项清单，明确监管事项、主体、依据、程序和处罚措施等内容，向社会公布并适时调整。 -/
def norm_dcc6233eef38_44 : Norm := ⟨"县级以上人民政府", "依法编制监管事项清单，明确监管事项、主体、依据、程序和处罚措施等内容，向社会公布并适时调整", .require⟩
theorem cases_dcc6233eef38_44 : Cases norm_dcc6233eef38_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府及其有关部门应当建立守信激励和失信约束的信用监管机制，对不同信用状况和风险程度的市场主体采取差异化监管措施。 -/
def norm_dcc6233eef38_46 : Norm := ⟨"县级以上人民政府及其有关部门", "建立守信激励和失信约束的信用监管机制，对不同信用状况和风险程度的市场主体采取差异化监管措施", .require⟩
theorem cases_dcc6233eef38_46 : Cases norm_dcc6233eef38_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府及其有关部门应当推行包容审慎监管，制定发布包容免罚清单，落实首违免罚、轻微不罚等监管政策。 -/
def norm_dcc6233eef38_47 : Norm := ⟨"县级以上人民政府及其有关部门", "推行包容审慎监管，制定发布包容免罚清单，落实首违免罚、轻微不罚等监管政策", .require⟩
theorem cases_dcc6233eef38_47 : Cases norm_dcc6233eef38_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府司法行政部门应当对行政执法机关严格规范公正文明执法等情况实施监督检查。 -/
def norm_dcc6233eef38_49 : Norm := ⟨"县级以上人民政府司法行政部门", "对行政执法机关严格规范公正文明执法等情况实施监督检查", .require⟩
theorem cases_dcc6233eef38_49 : Cases norm_dcc6233eef38_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府及其有关部门应当完善重大决策、规范性文件合法性审查机制，落实公平竞争审查制度，加强公平竞争审查刚性约束，强化反垄断和反不正当竞争，清理和废除妨碍全国统一市场和公平竞争的政策措施。 -/
def norm_dcc6233eef38_51 : Norm := ⟨"县级以上人民政府及其有关部门", "完善重大决策、规范性文件合法性审查机制，落实公平竞争审查制度，加强公平竞争审查刚性约束，强化反垄断和反不正当竞争，清理和废除妨碍全国统一市场和公平竞争的政策措施", .require⟩
theorem cases_dcc6233eef38_51 : Cases norm_dcc6233eef38_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府及其人力资源和社会保障等部门应当严格执行劳动人事争议仲裁导诉服务制度、举证告知制度、案件公开审理制度，建立完善多元化劳资纠纷解决机制，畅通劳动者维权渠道，及时处理、化解矛盾纠纷，依法保护劳动者及市场主体合法权益。 -/
def norm_dcc6233eef38_54 : Norm := ⟨"县级以上人民政府及其人力资源和社会保障等部门", "严格执行劳动人事争议仲裁导诉服务制度、举证告知制度、案件公开审理制度，建立完善多元化劳资纠纷解决机制，畅通劳动者维权渠道，及时处理、化解矛盾纠纷，依法保护劳动者及市场主体合法权益", .require⟩
theorem cases_dcc6233eef38_54 : Cases norm_dcc6233eef38_54 .aligned .opposed := obligation _ _

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
-/
/- 原文节选　第五条　县级以上人民政府统计部门应当严格落实中小企业统计监测制度，加强对中小企业统计调查和监测分析，定期发布有关信息。 -/
def norm_f0133d5db50e_5 : Norm := ⟨"县级以上人民政府统计部门", "严格落实中小企业统计监测制度，加强对中小企业统计调查和监测分析，定期发布有关信息", .require⟩
theorem cases_f0133d5db50e_5 : Cases norm_f0133d5db50e_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当根据实际情况，在本级财政预算中安排中小企业发展专项资金，并逐步扩大资金规模、完善支持方式、加大支持力度。 -/
def norm_f0133d5db50e_8 : Norm := ⟨"县级以上人民政府", "根据实际情况，在本级财政预算中安排中小企业发展专项资金，并逐步扩大资金规模、完善支持方式、加大支持力度", .require⟩
theorem cases_f0133d5db50e_8 : Cases norm_f0133d5db50e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　金融机构应当改善中小企业融资环境，简化中小企业贷款流程，在财务咨询、信贷、结算、投资管理等方面为中小企业提供高效、公平、便捷的服务。 -/
def norm_f0133d5db50e_13 : Norm := ⟨"金融机构", "改善中小企业融资环境，简化中小企业贷款流程，在财务咨询、信贷、结算、投资管理等方面为中小企业提供高效、公平、便捷的服务", .require⟩
theorem cases_f0133d5db50e_13 : Cases norm_f0133d5db50e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当推动建立政府、金融机构、中小企业三方会商机制，研究、协调中小企业融资问题，促进产业和金融合作，为中小企业提供融资支持。 -/
def norm_f0133d5db50e_14 : Norm := ⟨"县级以上人民政府", "推动建立政府、金融机构、中小企业三方会商机制，研究、协调中小企业融资问题，促进产业和金融合作，为中小企业提供融资支持", .require⟩
theorem cases_f0133d5db50e_14 : Cases norm_f0133d5db50e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当建立中小企业政策性信用担保体系，推动政府性融资担保机构建设，通过风险补偿、资本注入等方式，加大对政府性融资担保机构的扶持力度，为中小企业提供低成本、高效率的担保服务。 -/
def norm_f0133d5db50e_15 : Norm := ⟨"县级以上人民政府", "建立中小企业政策性信用担保体系，推动政府性融资担保机构建设，通过风险补偿、资本注入等方式，加大对政府性融资担保机构的扶持力度，为中小企业提供低成本、高效率的担保服务", .require⟩
theorem cases_f0133d5db50e_15 : Cases norm_f0133d5db50e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当支持小型微型企业创业创新基地、众创空间、孵化基地等创业创新载体建设，在用地、场所、基础设施、公共服务等方面按照有关规定减免税费、给予资金扶持，降低小型微型企业初创成本，提高入驻企业孵化成功率。 -/
def norm_f0133d5db50e_19 : Norm := ⟨"县级以上人民政府及其有关部门", "支持小型微型企业创业创新基地、众创空间、孵化基地等创业创新载体建设，在用地、场所、基础设施、公共服务等方面按照有关规定减免税费、给予资金扶持，降低小型微型企业初创成本，提高入驻企业孵化成功率", .require⟩
theorem cases_f0133d5db50e_19 : Cases norm_f0133d5db50e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及其有关部门应当及时对涉及中小企业的法律、法规、政策进行解读和宣传，并通过政府网站、公共服务平台、宣传资料、培训讲座等形式，为创业人员免费提供市场监管、财税、金融、生态环境、安全生产、劳动用工、社会保障等方面的法律政策咨询和公共信息服务。 -/
def norm_f0133d5db50e_21 : Norm := ⟨"县级以上人民政府及其有关部门", "及时对涉及中小企业的法律、法规、政策进行解读和宣传，并通过政府网站、公共服务平台、宣传资料、培训讲座等形式，为创业人员免费提供市场监管、财税、金融、生态环境、安全生产、劳动用工、社会保障等方面的法律政策咨询和公共信息服务", .require⟩
theorem cases_f0133d5db50e_21 : Cases norm_f0133d5db50e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当为中小企业科技研究开发和科技成果转化提供基础条件、技术服务和支撑，支持各类创新服务机构为中小企业提供技术信息、研发设计与应用、质量标准、实验试验、检验检测、技术转让、技术培训等服务，促进科技成果转化，推动企业技术、产品升级。 -/
def norm_f0133d5db50e_25 : Norm := ⟨"县级以上人民政府及其有关部门", "为中小企业科技研究开发和科技成果转化提供基础条件、技术服务和支撑，支持各类创新服务机构为中小企业提供技术信息、研发设计与应用、质量标准、实验试验、检验检测、技术转让、技术培训等服务，促进科技成果转化，推动企业技术、产品升级", .require⟩
theorem cases_f0133d5db50e_25 : Cases norm_f0133d5db50e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当鼓励大型企业与中小企业融通发展，组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，引导中小企业与大型企业配套协作和协同创新，促进中小企业的产品和服务进入大型企业的产业链、供应链、创新链。 -/
def norm_f0133d5db50e_28 : Norm := ⟨"县级以上人民政府", "鼓励大型企业与中小企业融通发展，组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，引导中小企业与大型企业配套协作和协同创新，促进中小企业的产品和服务进入大型企业的产业链、供应链、创新链", .require⟩
theorem cases_f0133d5db50e_28 : Cases norm_f0133d5db50e_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府有关部门应当组织专门面向中小企业的展览展销活动，为中小企业搭建展示、交易、合作、交流的平台，帮助中小企业建立供需对接渠道，提高市场开拓能力。 -/
def norm_f0133d5db50e_30 : Norm := ⟨"县级以上人民政府有关部门", "组织专门面向中小企业的展览展销活动，为中小企业搭建展示、交易、合作、交流的平台，帮助中小企业建立供需对接渠道，提高市场开拓能力", .require⟩
theorem cases_f0133d5db50e_30 : Cases norm_f0133d5db50e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当简政放权、放管结合，主动服务中小企业，简化企业申报审批手续，推行网上审批和服务，降低制度性交易成本，实行公平统一的市场监管制度，营造稳定、透明、可预期和公平竞争的营商环境。 -/
def norm_f0133d5db50e_32 : Norm := ⟨"县级以上人民政府", "简政放权、放管结合，主动服务中小企业，简化企业申报审批手续，推行网上审批和服务，降低制度性交易成本，实行公平统一的市场监管制度，营造稳定、透明、可预期和公平竞争的营商环境", .require⟩
theorem cases_f0133d5db50e_32 : Cases norm_f0133d5db50e_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当推动中小企业公共服务体系建设，根据实际需要建立和完善中小企业公共服务机构，增强服务能力，提高服务质量。 -/
def norm_f0133d5db50e_33 : Norm := ⟨"县级以上人民政府", "推动中小企业公共服务体系建设，根据实际需要建立和完善中小企业公共服务机构，增强服务能力，提高服务质量", .require⟩
theorem cases_f0133d5db50e_33 : Cases norm_f0133d5db50e_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府负责中小企业促进工作综合管理的部门应当建立健全跨部门的政策信息互联网发布平台，及时汇集涉及中小企业的法律、法规、创业创新、财政税收、融资服务、市场、劳动用工、社会保障、权益保护等各类政府服务信息，并编制惠企政策清单和涉企公共服务清单，为中小企业提供便捷无偿服务。 -/
def norm_f0133d5db50e_34 : Norm := ⟨"县级以上人民政府负责中小企业促进工作综合管理的部门", "建立健全跨部门的政策信息互联网发布平台，及时汇集涉及中小企业的法律、法规、创业创新、财政税收、融资服务、市场、劳动用工、社会保障、权益保护等各类政府服务信息，并编制惠企政策清单和涉企公共服务清单，为中小企业提供便捷无偿服务", .require⟩
theorem cases_f0133d5db50e_34 : Cases norm_f0133d5db50e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府负责中小企业促进工作综合管理的部门应当有计划地组织实施中小企业经营管理人员培训，建立健全中小企业管理咨询专家库，为中小企业提供智力支撑。 -/
def norm_f0133d5db50e_35 : Norm := ⟨"县级以上人民政府负责中小企业促进工作综合管理的部门", "有计划地组织实施中小企业经营管理人员培训，建立健全中小企业管理咨询专家库，为中小企业提供智力支撑", .require⟩
theorem cases_f0133d5db50e_35 : Cases norm_f0133d5db50e_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府及其有关部门应当整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，建立中小企业法律服务队伍，为中小企业维护合法权益提供法律服务。 -/
def norm_f0133d5db50e_36 : Norm := ⟨"县级以上人民政府及其有关部门", "整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，建立中小企业法律服务队伍，为中小企业维护合法权益提供法律服务", .require⟩
theorem cases_f0133d5db50e_36 : Cases norm_f0133d5db50e_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当建立健全中小企业帮扶纾困和风险应对机制。 -/
def norm_f0133d5db50e_37 : Norm := ⟨"县级以上人民政府", "建立健全中小企业帮扶纾困和风险应对机制", .require⟩
theorem cases_f0133d5db50e_37 : Cases norm_f0133d5db50e_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府及其有关部门应当鼓励和支持各类服务机构为中小企业提供创业培训与辅导、知识产权保护、管理咨询、信息咨询、信用服务、市场营销、项目开发、投资融资、财会税务、产权交易、技术支持、人才引进、对外合作、展览展销、法律咨询等服务。 -/
def norm_f0133d5db50e_38 : Norm := ⟨"县级以上人民政府及其有关部门", "鼓励和支持各类服务机构为中小企业提供创业培训与辅导、知识产权保护、管理咨询、信息咨询、信用服务、市场营销、项目开发、投资融资、财会税务、产权交易、技术支持、人才引进、对外合作、展览展销、法律咨询等服务", .require⟩
theorem cases_f0133d5db50e_38 : Cases norm_f0133d5db50e_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　行业组织应当依法维护中小企业合法权益，反映中小企业的诉求和建议，加强行业指导和自律管理，为中小企业创业创新、开拓市场等提供服务。 -/
def norm_f0133d5db50e_39 : Norm := ⟨"行业组织", "依法维护中小企业合法权益，反映中小企业的诉求和建议，加强行业指导和自律管理，为中小企业创业创新、开拓市场等提供服务", .require⟩
theorem cases_f0133d5db50e_39 : Cases norm_f0133d5db50e_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府负责中小企业促进工作综合管理的部门应当建立政企沟通联系机制，听取中小企业及其行业组织对政府相关管理工作的意见和建议，并及时向有关部门反馈，督促改进。 -/
def norm_f0133d5db50e_40 : Norm := ⟨"县级以上人民政府负责中小企业促进工作综合管理的部门", "建立政企沟通联系机制，听取中小企业及其行业组织对政府相关管理工作的意见和建议，并及时向有关部门反馈，督促改进", .require⟩
theorem cases_f0133d5db50e_40 : Cases norm_f0133d5db50e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府及其有关部门应当持续推进政务诚信建设，保持政策的连续和稳定。 -/
def norm_f0133d5db50e_42 : Norm := ⟨"各级人民政府及其有关部门", "持续推进政务诚信建设，保持政策的连续和稳定", .require⟩
theorem cases_f0133d5db50e_42 : Cases norm_f0133d5db50e_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当定期组织开展对中小企业发展专项资金使用效果的企业评价、社会评价和资金使用动态评估，并将评价和评估情况及时向社会公布，接受社会监督。 -/
def norm_f0133d5db50e_48 : Norm := ⟨"县级以上人民政府", "定期组织开展对中小企业发展专项资金使用效果的企业评价、社会评价和资金使用动态评估，并将评价和评估情况及时向社会公布，接受社会监督", .require⟩
theorem cases_f0133d5db50e_48 : Cases norm_f0133d5db50e_48 .aligned .opposed := obligation _ _

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
-/
/- 原文节选　第四条　县级以上人民政府应当将辅警队伍建设纳入本级国民经济和社会发展规划，科学配置并严格控制辅警规模，加强组织领导，强化监督检查，落实保障措施。 -/
def norm_07d966e92372_4 : Norm := ⟨"县级以上人民政府", "将辅警队伍建设纳入本级国民经济和社会发展规划，科学配置并严格控制辅警规模，加强组织领导，强化监督检查，落实保障措施", .require⟩
theorem cases_07d966e92372_4 : Cases norm_07d966e92372_4 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公安机关应当按照《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律法规与辅警签订劳动合同，依法确定工作期限、劳动保护、工资待遇以及社会保险等相关事项。 -/
def norm_07d966e92372_19 : Norm := ⟨"公安机关", "按照《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律法规与辅警签订劳动合同，依法确定工作期限、劳动保护、工资待遇以及社会保险等相关事项", .require⟩
theorem cases_07d966e92372_19 : Cases norm_07d966e92372_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　自治区公安机关应当按照国家有关规定建立健全辅警层级管理、日常管理、考核奖惩等制度。 -/
def norm_07d966e92372_20 : Norm := ⟨"自治区公安机关", "按照国家有关规定建立健全辅警层级管理、日常管理、考核奖惩等制度", .require⟩
theorem cases_07d966e92372_20 : Cases norm_07d966e92372_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关应当根据不同岗位要求，定期对辅警进行岗位技能、法律知识、专门业务知识培训，加强思想政治、纪律作风、保密等教育。 -/
def norm_07d966e92372_22 : Norm := ⟨"公安机关", "根据不同岗位要求，定期对辅警进行岗位技能、法律知识、专门业务知识培训，加强思想政治、纪律作风、保密等教育", .require⟩
theorem cases_07d966e92372_22 : Cases norm_07d966e92372_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公安机关应当按照公开、公平、公正的原则，对辅警的工作绩效、遵章守纪、教育培训等情况进行考核。 -/
def norm_07d966e92372_23 : Norm := ⟨"公安机关", "按照公开、公平、公正的原则，对辅警的工作绩效、遵章守纪、教育培训等情况进行考核", .require⟩
theorem cases_07d966e92372_23 : Cases norm_07d966e92372_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关应当对履行职责表现突出、有显著成绩和突出贡献的辅警给予表彰奖励。 -/
def norm_07d966e92372_24 : Norm := ⟨"公安机关", "对履行职责表现突出、有显著成绩和突出贡献的辅警给予表彰奖励", .require⟩
theorem cases_07d966e92372_24 : Cases norm_07d966e92372_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　自治区公安机关应当会同同级财政、人力资源社会保障部门根据经济社会发展情况、财政状况等因素合理确定辅警薪酬标准，并建立动态调整机制。 -/
def norm_07d966e92372_26 : Norm := ⟨"自治区公安机关", "会同同级财政、人力资源社会保障部门根据经济社会发展情况、财政状况等因素合理确定辅警薪酬标准，并建立动态调整机制", .require⟩
theorem cases_07d966e92372_26 : Cases norm_07d966e92372_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关应当依法为辅警办理基本养老、基本医疗、工伤、失业、生育等社会保险，缴存住房公积金，并购买人身意外伤害保险。 -/
def norm_07d966e92372_27 : Norm := ⟨"公安机关", "依法为辅警办理基本养老、基本医疗、工伤、失业、生育等社会保险，缴存住房公积金，并购买人身意外伤害保险", .require⟩
theorem cases_07d966e92372_27 : Cases norm_07d966e92372_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将辅警的教育培训、表彰奖励、装备被装以及日常管理等相关经费纳入本级财政预算，予以全额保障。 -/
def norm_07d966e92372_28 : Norm := ⟨"县级以上人民政府", "将辅警的教育培训、表彰奖励、装备被装以及日常管理等相关经费纳入本级财政预算，予以全额保障", .require⟩
theorem cases_07d966e92372_28 : Cases norm_07d966e92372_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当建立辅警健康档案，每年组织辅警参加健康检查。 -/
def norm_07d966e92372_32 : Norm := ⟨"公安机关", "建立辅警健康档案，每年组织辅警参加健康检查", .require⟩
theorem cases_07d966e92372_32 : Cases norm_07d966e92372_32 .aligned .opposed := obligation _ _

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
-/
/- 原文节选　第五条　县级以上人民政府应当将公路发展纳入国民经济和社会发展规划，采取有力措施促进公路建设，鼓励、引导国内外经济组织或民间资本依法投资建设、经营公路。 -/
def norm_e82a8b2dd0b1_5 : Norm := ⟨"县级以上人民政府", "将公路发展纳入国民经济和社会发展规划，采取有力措施促进公路建设，鼓励、引导国内外经济组织或民间资本依法投资建设、经营公路", .require⟩
theorem cases_e82a8b2dd0b1_5 : Cases norm_e82a8b2dd0b1_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府交通主管部门应当依据职责维护公路建设秩序，加强对公路建设程序、投资、质量、安全、环保和劳务用工的监督管理，依法查处公路建设中的违法行为。 -/
def norm_e82a8b2dd0b1_12 : Norm := ⟨"县级以上人民政府交通主管部门", "依据职责维护公路建设秩序，加强对公路建设程序、投资、质量、安全、环保和劳务用工的监督管理，依法查处公路建设中的违法行为", .require⟩
theorem cases_e82a8b2dd0b1_12 : Cases norm_e82a8b2dd0b1_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　监理单位应当依照法律、法规以及有关公路技术规范、设计文件和公路工程承包合同、监理服务合同，对施工质量、进度、费用和合同管理等实施全过程监理，并承担相应的法律责任。 -/
def norm_e82a8b2dd0b1_22 : Norm := ⟨"监理单位", "依照法律、法规以及有关公路技术规范、设计文件和公路工程承包合同、监理服务合同，对施工质量、进度、费用和合同管理等实施全过程监理，并承担相应的法律责任", .require⟩
theorem cases_e82a8b2dd0b1_22 : Cases norm_e82a8b2dd0b1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　施工单位应当在设计指定的地点取料、弃料。 -/
def norm_e82a8b2dd0b1_24 : Norm := ⟨"施工单位", "在设计指定的地点取料、弃料", .require⟩
theorem cases_e82a8b2dd0b1_24 : Cases norm_e82a8b2dd0b1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公路建设从业单位应当严格执行国家有关安全生产的法律、法规以及国家标准和行业标准，建立健全安全生产的各项规章制度。 -/
def norm_e82a8b2dd0b1_26 : Norm := ⟨"公路建设从业单位", "严格执行国家有关安全生产的法律、法规以及国家标准和行业标准，建立健全安全生产的各项规章制度", .require⟩
theorem cases_e82a8b2dd0b1_26 : Cases norm_e82a8b2dd0b1_26 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县级以上人民政府交通主管部门应当对有关公路建设、管理、养护的法律、法规执行情况进行监督检查。 -/
def norm_e82a8b2dd0b1_54 : Norm := ⟨"县级以上人民政府交通主管部门", "对有关公路建设、管理、养护的法律、法规执行情况进行监督检查", .require⟩
theorem cases_e82a8b2dd0b1_54 : Cases norm_e82a8b2dd0b1_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　交通行政执法人员应当定期接受法律、法规、职业道德、业务知识培训，并定期进行考核。 -/
def norm_e82a8b2dd0b1_56 : Norm := ⟨"交通行政执法人员", "定期接受法律、法规、职业道德、业务知识培训，并定期进行考核", .require⟩
theorem cases_e82a8b2dd0b1_56 : Cases norm_e82a8b2dd0b1_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　交通行政执法机构及其执法人员应当依据法定的职权和程序秉公执法，公开办事制度，接受社会监督。 -/
def norm_e82a8b2dd0b1_57 : Norm := ⟨"交通行政执法机构及其执法人员", "依据法定的职权和程序秉公执法，公开办事制度，接受社会监督", .require⟩
theorem cases_e82a8b2dd0b1_57 : Cases norm_e82a8b2dd0b1_57 .aligned .opposed := obligation _ _

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
-/
/- 原文节选　第四条　冰川所在地县级以上人民政府应当将冰川保护工作纳入国民经济和社会发展规划，加强对冰川保护工作的领导。 -/
def norm_3f3efb4dc3c9_4 : Norm := ⟨"冰川所在地县级以上人民政府", "将冰川保护工作纳入国民经济和社会发展规划，加强对冰川保护工作的领导", .require⟩
theorem cases_3f3efb4dc3c9_4 : Cases norm_3f3efb4dc3c9_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　冰川所在地县级以上人民政府应当建立冰川保护工作协调机制，统筹指导、综合协调本行政区域内的冰川保护工作，协调跨地区、跨部门重大问题，督促检查冰川保护相关重要工作的落实情况。 -/
def norm_3f3efb4dc3c9_5 : Norm := ⟨"冰川所在地县级以上人民政府", "建立冰川保护工作协调机制，统筹指导、综合协调本行政区域内的冰川保护工作，协调跨地区、跨部门重大问题，督促检查冰川保护相关重要工作的落实情况", .require⟩
theorem cases_3f3efb4dc3c9_5 : Cases norm_3f3efb4dc3c9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　冰川所在地县级以上人民政府应当加大对冰川保护的财政投入，积极探索多渠道多元化的投融资模式，建立健全政府、企业、公众共同参与的冰川保护资金保障长效机制。 -/
def norm_3f3efb4dc3c9_7 : Norm := ⟨"冰川所在地县级以上人民政府", "加大对冰川保护的财政投入，积极探索多渠道多元化的投融资模式，建立健全政府、企业、公众共同参与的冰川保护资金保障长效机制", .require⟩
theorem cases_3f3efb4dc3c9_7 : Cases norm_3f3efb4dc3c9_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自治区人民政府应当组织有关部门编制冰川保护规划。 -/
def norm_3f3efb4dc3c9_9 : Norm := ⟨"自治区人民政府", "组织有关部门编制冰川保护规划", .require⟩
theorem cases_3f3efb4dc3c9_9 : Cases norm_3f3efb4dc3c9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自治区人民政府自然资源主管部门应当会同有关部门，定期组织开展冰川、冰湖调查，掌握冰川、冰湖及其周边区域自然资源、生态环境、人类活动等现状及动态变化情况，建立包括冰川和冰湖的类型、分布、数量、面积、储量、保护、利用和动态变化等内容的冰川、冰湖档案。 -/
def norm_3f3efb4dc3c9_12 : Norm := ⟨"自治区人民政府自然资源主管部门", "会同有关部门，定期组织开展冰川、冰湖调查，掌握冰川、冰湖及其周边区域自然资源、生态环境、人类活动等现状及动态变化情况，建立包括冰川和冰湖的类型、分布、数量、面积、储量、保护、利用和动态变化等内容的冰川、冰湖档案", .require⟩
theorem cases_3f3efb4dc3c9_12 : Cases norm_3f3efb4dc3c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　自治区人民政府应当将大型冰帽冰川、小规模冰川群等划入生态保护红线，对重要冰川实施封禁保护，采取有效措施，严格控制人为扰动。 -/
def norm_3f3efb4dc3c9_18 : Norm := ⟨"自治区人民政府", "将大型冰帽冰川、小规模冰川群等划入生态保护红线，对重要冰川实施封禁保护，采取有效措施，严格控制人为扰动", .require⟩
theorem cases_3f3efb4dc3c9_18 : Cases norm_3f3efb4dc3c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　冰川所在地人民政府应当加强森林、草原、湿地、河流、湖泊的保护，充分发挥森林、草原、湿地、河流、湖泊在维持生态平衡、涵养水源、调节气候、水土保持、防沙固土等防止冰川消融方面的功能。 -/
def norm_3f3efb4dc3c9_21 : Norm := ⟨"冰川所在地人民政府", "加强森林、草原、湿地、河流、湖泊的保护，充分发挥森林、草原、湿地、河流、湖泊在维持生态平衡、涵养水源、调节气候、水土保持、防沙固土等防止冰川消融方面的功能", .require⟩
theorem cases_3f3efb4dc3c9_21 : Cases norm_3f3efb4dc3c9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　冰川所在地县级以上人民政府应当对因冰川保护而增加支出或者付出成本的主体给予补偿。 -/
def norm_3f3efb4dc3c9_23 : Norm := ⟨"冰川所在地县级以上人民政府", "对因冰川保护而增加支出或者付出成本的主体给予补偿", .require⟩
theorem cases_3f3efb4dc3c9_23 : Cases norm_3f3efb4dc3c9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　冰川所在地县级以上人民政府应当对本行政区域内容易引发冰川泥石流、冰雪洪水、雪崩、冰崩、冰湖溃决等相关自然灾害的危险源、危险区域依法进行调查、登记、风险评估，组织开展检查、监控，并责令有关单位采取安全防控措施。 -/
def norm_3f3efb4dc3c9_24 : Norm := ⟨"冰川所在地县级以上人民政府", "对本行政区域内容易引发冰川泥石流、冰雪洪水、雪崩、冰崩、冰湖溃决等相关自然灾害的危险源、危险区域依法进行调查、登记、风险评估，组织开展检查、监控，并责令有关单位采取安全防控措施", .require⟩
theorem cases_3f3efb4dc3c9_24 : Cases norm_3f3efb4dc3c9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　冰川所在地县级以上人民政府及其有关部门应当建立健全冰川保护违法行为投诉举报制度，公布投诉举报电话、网站等。 -/
def norm_3f3efb4dc3c9_25 : Norm := ⟨"冰川所在地县级以上人民政府及其有关部门", "建立健全冰川保护违法行为投诉举报制度，公布投诉举报电话、网站等", .require⟩
theorem cases_3f3efb4dc3c9_25 : Cases norm_3f3efb4dc3c9_25 .aligned .opposed := obligation _ _

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
-/
/- 原文节选　第十六条　县级以上人民政府应当对厨余垃圾实施全链条监管，农业农村、住房城乡建设、城市管理部门分别负责养殖环节和统一收集、无害化处理环节监管工作。 -/
def norm_9996afb87eda_16 : Norm := ⟨"县级以上人民政府", "对厨余垃圾实施全链条监管，农业农村、住房城乡建设、城市管理部门分别负责养殖环节和统一收集、无害化处理环节监管工作", .require⟩
theorem cases_9996afb87eda_16 : Cases norm_9996afb87eda_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　饲养犬只的单位和个人应当按照规定对犬只定期免疫接种狂犬病疫苗，凭动物诊疗机构出具的免疫证明向所在地养犬登记机关申请登记，并实施驱虫、排泄物处置等疫病预防措施。 -/
def norm_9996afb87eda_17 : Norm := ⟨"饲养犬只的单位和个人", "按照规定对犬只定期免疫接种狂犬病疫苗，凭动物诊疗机构出具的免疫证明向所在地养犬登记机关申请登记，并实施驱虫、排泄物处置等疫病预防措施", .require⟩
theorem cases_9996afb87eda_17 : Cases norm_9996afb87eda_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府农业农村主管部门应当根据检疫工作需要、动物养殖规模、分布和地域环境，合理设置动物检疫申报点，加强动物检疫申报点的建设和管理，并向社会公布动物检疫申报点、检疫范围、检疫对象。 -/
def norm_9996afb87eda_20 : Norm := ⟨"县级以上人民政府农业农村主管部门", "根据检疫工作需要、动物养殖规模、分布和地域环境，合理设置动物检疫申报点，加强动物检疫申报点的建设和管理，并向社会公布动物检疫申报点、检疫范围、检疫对象", .require⟩
theorem cases_9996afb87eda_20 : Cases norm_9996afb87eda_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府财政部门应当保障村级动物防疫员基本报酬。 -/
def norm_9996afb87eda_30 : Norm := ⟨"县级以上人民政府财政部门", "保障村级动物防疫员基本报酬", .require⟩
theorem cases_9996afb87eda_30 : Cases norm_9996afb87eda_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
