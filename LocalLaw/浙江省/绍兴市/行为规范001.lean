import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
-/
/- 原文节选　第五条　市人民政府应当依法组织编制古香榧群保护规划，并与城乡规划、土地利用总体规划和生态环境保护规划相衔接。 -/
def norm_f2245953167f_5 : Norm := ⟨"市人民政府", "依法组织编制古香榧群保护规划，并与城乡规划、土地利用总体规划和生态环境保护规划相衔接", .require⟩
theorem cases_f2245953167f_5 : Cases norm_f2245953167f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市林业行政主管部门应当根据省古树名木养护技术规范要求和古榧树的特点，制定并公布古榧树养护技术规范。 -/
def norm_f2245953167f_13 : Norm := ⟨"市林业行政主管部门", "根据省古树名木养护技术规范要求和古榧树的特点，制定并公布古榧树养护技术规范", .require⟩
theorem cases_f2245953167f_13 : Cases norm_f2245953167f_13 .aligned .opposed := obligation _ _

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
-/
/- 原文节选　第九条　市人民政府应当统筹古城保护利用所需资金，需财政预算安排部分由市人民政府和越城区人民政府根据职责安排。 -/
def norm_d94837381a7b_9 : Norm := ⟨"市人民政府", "统筹古城保护利用所需资金，需财政预算安排部分由市人民政府和越城区人民政府根据职责安排", .require⟩
theorem cases_d94837381a7b_9 : Cases norm_d94837381a7b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　越城区人民政府应当建立包含地理、历史文化、规划设计、保护名录、地名等信息在内的古城保护利用信息管理系统，提高保护利用工作的智能化水平。 -/
def norm_d94837381a7b_10 : Norm := ⟨"越城区人民政府", "建立包含地理、历史文化、规划设计、保护名录、地名等信息在内的古城保护利用信息管理系统，提高保护利用工作的智能化水平", .require⟩
theorem cases_d94837381a7b_10 : Cases norm_d94837381a7b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当根据城市总体规划和历史文化名城保护规划，制定古城保护利用总体设计方案。 -/
def norm_d94837381a7b_13 : Norm := ⟨"市人民政府", "根据城市总体规划和历史文化名城保护规划，制定古城保护利用总体设计方案", .require⟩
theorem cases_d94837381a7b_13 : Cases norm_d94837381a7b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当建立古城保护对象名录制度。 -/
def norm_d94837381a7b_15 : Norm := ⟨"市人民政府", "建立古城保护对象名录制度", .require⟩
theorem cases_d94837381a7b_15 : Cases norm_d94837381a7b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　越城区人民政府应当对符合历史文化街区认定标准的历史地段提出申报建议方案，由市人民政府依照《浙江省历史文化名城名镇名村保护条例》规定报省人民政府审批。 -/
def norm_d94837381a7b_17 : Norm := ⟨"越城区人民政府", "对符合历史文化街区认定标准的历史地段提出申报建议方案，由市人民政府依照《浙江省历史文化名城名镇名村保护条例》规定报省人民政府审批", .require⟩
theorem cases_d94837381a7b_17 : Cases norm_d94837381a7b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市规划行政主管部门应当会同市住房和城乡建设、文物行政主管部门制定传统民居形制导则和图集，明确传统民居的建筑高度、体量、外观形象、色彩、材料、细部特征、工艺手法等要求。 -/
def norm_d94837381a7b_26 : Norm := ⟨"市规划行政主管部门", "会同市住房和城乡建设、文物行政主管部门制定传统民居形制导则和图集，明确传统民居的建筑高度、体量、外观形象、色彩、材料、细部特征、工艺手法等要求", .require⟩
theorem cases_d94837381a7b_26 : Cases norm_d94837381a7b_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当加强对越城区人民政府、市有关行政主管部门的古城保护利用具体工作的监督检查，对工作中存在的问题及时进行处理。 -/
def norm_d94837381a7b_41 : Norm := ⟨"市人民政府", "加强对越城区人民政府、市有关行政主管部门的古城保护利用具体工作的监督检查，对工作中存在的问题及时进行处理", .require⟩
theorem cases_d94837381a7b_41 : Cases norm_d94837381a7b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　越城区人民政府应当利用数字信息技术等手段加强对列入保护名录的各类保护对象的监测，及时发现、制止和处理破坏古城的违法行为。 -/
def norm_d94837381a7b_42 : Norm := ⟨"越城区人民政府", "利用数字信息技术等手段加强对列入保护名录的各类保护对象的监测，及时发现、制止和处理破坏古城的违法行为", .require⟩
theorem cases_d94837381a7b_42 : Cases norm_d94837381a7b_42 .aligned .opposed := obligation _ _

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
-/
/- 原文节选　第七条　各级人民政府和有关部门应当健全驻村指导员制度，建立驻村（社区）指导员、驻企服务员常态化联系服务机制。 -/
def norm_c7873ffdece3_7 : Norm := ⟨"各级人民政府和有关部门", "健全驻村指导员制度，建立驻村（社区）指导员、驻企服务员常态化联系服务机制", .require⟩
theorem cases_c7873ffdece3_7 : Cases norm_c7873ffdece3_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府和有关部门应当健全民情日记制度，建立民情收集、上报、交办、反馈闭环机制，加强社情民意分析研判，及时处理民意诉求，增强服务群众工作能力，提高精准化服务水平。 -/
def norm_c7873ffdece3_8 : Norm := ⟨"各级人民政府和有关部门", "健全民情日记制度，建立民情收集、上报、交办、反馈闭环机制，加强社情民意分析研判，及时处理民意诉求，增强服务群众工作能力，提高精准化服务水平", .require⟩
theorem cases_c7873ffdece3_8 : Cases norm_c7873ffdece3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　村（居）民委员会应当依法指导完善村民自治章程、村规民约、居民公约、业主管理规约等行为准则，落实涉村（社区）工作清单制度，按照重大事项决议公开、结果公开要求，促进村（居）民自治。 -/
def norm_c7873ffdece3_10 : Norm := ⟨"村（居）民委员会", "依法指导完善村民自治章程、村规民约、居民公约、业主管理规约等行为准则，落实涉村（社区）工作清单制度，按照重大事项决议公开、结果公开要求，促进村（居）民自治", .require⟩
theorem cases_c7873ffdece3_10 : Cases norm_c7873ffdece3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府和有关部门应当组织开展民主法治村（社区）建设，弘扬梁柏台红色法治文化，培育村（社区）法治带头人和法律明白人，健全村（社区）法律顾问制度，推进基层治理法治化。 -/
def norm_c7873ffdece3_11 : Norm := ⟨"各级人民政府和有关部门", "组织开展民主法治村（社区）建设，弘扬梁柏台红色法治文化，培育村（社区）法治带头人和法律明白人，健全村（社区）法律顾问制度，推进基层治理法治化", .require⟩
theorem cases_c7873ffdece3_11 : Cases norm_c7873ffdece3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府和有关部门应当以社会主义核心价值观为引领，加强精神文明建设和思想道德建设，弘扬孝德文化、乡贤文化、诚信文化、廉洁文化等优秀传统文化，培育文明乡风、良好家风、淳朴民风，提升群众精神面貌和社会文明程度。 -/
def norm_c7873ffdece3_12 : Norm := ⟨"各级人民政府和有关部门", "以社会主义核心价值观为引领，加强精神文明建设和思想道德建设，弘扬孝德文化、乡贤文化、诚信文化、廉洁文化等优秀传统文化，培育文明乡风、良好家风、淳朴民风，提升群众精神面貌和社会文明程度", .require⟩
theorem cases_c7873ffdece3_12 : Cases norm_c7873ffdece3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府和有关部门应当完善矛盾纠纷多元预防调处化解综合机制，加强县级社会治理中心建设，建立健全人民调解、行政调解、司法调解联动工作体系，培育行业性、专业性民间调解组织，依法及时化解矛盾纠纷。 -/
def norm_c7873ffdece3_15 : Norm := ⟨"各级人民政府和有关部门", "完善矛盾纠纷多元预防调处化解综合机制，加强县级社会治理中心建设，建立健全人民调解、行政调解、司法调解联动工作体系，培育行业性、专业性民间调解组织，依法及时化解矛盾纠纷", .require⟩
theorem cases_c7873ffdece3_15 : Cases norm_c7873ffdece3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府和有关部门应当依照各自职责，做好社区矫正、社区戒毒社区康复、刑满释放人员帮扶和失信主体信用修复等工作，保障相关人员及其子女依法享有的人身权利、财产权利和其他权利不受侵犯，在就业、就学和享受社会保障等方面不受歧视。 -/
def norm_c7873ffdece3_16 : Norm := ⟨"各级人民政府和有关部门", "依照各自职责，做好社区矫正、社区戒毒社区康复、刑满释放人员帮扶和失信主体信用修复等工作，保障相关人员及其子女依法享有的人身权利、财产权利和其他权利不受侵犯，在就业、就学和享受社会保障等方面不受歧视", .require⟩
theorem cases_c7873ffdece3_16 : Cases norm_c7873ffdece3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府和有关部门应当建立和完善社会风险防控工作体系，形成监测、预警、处置和反馈的风险闭环管控机制，全面落实重大决策社会风险评估制度，精准、高效防范和处置社会风险。 -/
def norm_c7873ffdece3_17 : Norm := ⟨"各级人民政府和有关部门", "建立和完善社会风险防控工作体系，形成监测、预警、处置和反馈的风险闭环管控机制，全面落实重大决策社会风险评估制度，精准、高效防范和处置社会风险", .require⟩
theorem cases_c7873ffdece3_17 : Cases norm_c7873ffdece3_17 .aligned .opposed := obligation _ _

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
-/
/- 原文节选　第八条　用人单位应当发挥在人才引进、培养、评价、使用、激励和服务中的主体作用，落实各项人才政策，为人才创造性劳动提供保障。 -/
def norm_cfb2d66d102a_8 : Norm := ⟨"用人单位", "发挥在人才引进、培养、评价、使用、激励和服务中的主体作用，落实各项人才政策，为人才创造性劳动提供保障", .require⟩
theorem cases_cfb2d66d102a_8 : Cases norm_cfb2d66d102a_8 .aligned .opposed := obligation _ _

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_1d643f0b43b8_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_1d643f0b43b8_5 : Cases norm_1d643f0b43b8_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民代表大会常务委员会应当根据需要及时组织开展地方性法规清理工作。 -/
def norm_1d643f0b43b8_54 : Norm := ⟨"市人民代表大会常务委员会", "根据需要及时组织开展地方性法规清理工作", .require⟩
theorem cases_1d643f0b43b8_54 : Cases norm_1d643f0b43b8_54 .aligned .opposed := obligation _ _

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
-/
/- 原文节选　第十一条　市文化旅游主管部门应当会同自然资源和规划、住房城乡建设、退役军人事务、档案、地方志等部门和单位根据普查和专项调查结果提出名人文化资源建议名录。 -/
def norm_2a953d9968cd_11 : Norm := ⟨"市文化旅游主管部门", "会同自然资源和规划、住房城乡建设、退役军人事务、档案、地方志等部门和单位根据普查和专项调查结果提出名人文化资源建议名录", .require⟩
theorem cases_2a953d9968cd_11 : Cases norm_2a953d9968cd_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　名人文化资源保护利用有关部门应当会同社会科学研究机构、高等学校、干部教育培训机构等，加强名人文化资源研究的整体统筹，挖掘名人文化资源的历史价值和时代内涵。 -/
def norm_2a953d9968cd_21 : Norm := ⟨"名人文化资源保护利用有关部门", "会同社会科学研究机构、高等学校、干部教育培训机构等，加强名人文化资源研究的整体统筹，挖掘名人文化资源的历史价值和时代内涵", .require⟩
theorem cases_2a953d9968cd_21 : Cases norm_2a953d9968cd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育主管部门应当将名人文化融入思想道德、文化知识、社会实践等教育教学内容，指导有条件的学校建设面向学生的名人文化资源校本课程。 -/
def norm_2a953d9968cd_23 : Norm := ⟨"教育主管部门", "将名人文化融入思想道德、文化知识、社会实践等教育教学内容，指导有条件的学校建设面向学生的名人文化资源校本课程", .require⟩
theorem cases_2a953d9968cd_23 : Cases norm_2a953d9968cd_23 .aligned .opposed := obligation _ _

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
-/
/- 原文节选　第六条　市人民政府应当组织编制城市轨道交通规划，将其纳入综合立体交通网规划，并与生态环境保护、历史文化保护、公共交通、公共服务、产业布局等相关规划相衔接。 -/
def norm_1cd8e404c84f_6 : Norm := ⟨"市人民政府", "组织编制城市轨道交通规划，将其纳入综合立体交通网规划，并与生态环境保护、历史文化保护、公共交通、公共服务、产业布局等相关规划相衔接", .require⟩
theorem cases_1cd8e404c84f_6 : Cases norm_1cd8e404c84f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市自然资源和规划部门应当按照城市轨道交通规划在城市轨道交通沿线及车站周边划定规划控制区，报市人民政府批准并向社会公布。 -/
def norm_1cd8e404c84f_7 : Norm := ⟨"市自然资源和规划部门", "按照城市轨道交通规划在城市轨道交通沿线及车站周边划定规划控制区，报市人民政府批准并向社会公布", .require⟩
theorem cases_1cd8e404c84f_7 : Cases norm_1cd8e404c84f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当对城市轨道交通沿线的地质状况、建筑物、构筑物、管线以及建设活动进行查勘、检测和监测。 -/
def norm_1cd8e404c84f_12 : Norm := ⟨"建设单位", "对城市轨道交通沿线的地质状况、建筑物、构筑物、管线以及建设活动进行查勘、检测和监测", .require⟩
theorem cases_1cd8e404c84f_12 : Cases norm_1cd8e404c84f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市自然资源和规划部门应当会同市住房和城乡建设、市交通运输、市公安机关交通管理等有关部门按照本条例第十七条规定，结合实际情况划定保护区具体范围，报市人民政府批准后向社会公布。 -/
def norm_1cd8e404c84f_18 : Norm := ⟨"市自然资源和规划部门", "会同市住房和城乡建设、市交通运输、市公安机关交通管理等有关部门按照本条例第十七条规定，结合实际情况划定保护区具体范围，报市人民政府批准后向社会公布", .require⟩
theorem cases_1cd8e404c84f_18 : Cases norm_1cd8e404c84f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　运营单位应当对城市轨道交通地面线路、车辆段、停车场实行封闭管理，在高架线路设施上设置警示标志。 -/
def norm_1cd8e404c84f_24 : Norm := ⟨"运营单位", "对城市轨道交通地面线路、车辆段、停车场实行封闭管理，在高架线路设施上设置警示标志", .require⟩
theorem cases_1cd8e404c84f_24 : Cases norm_1cd8e404c84f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市交通运输部门应当依法制定城市轨道交通运营服务规范，并向社会公布。 -/
def norm_1cd8e404c84f_25 : Norm := ⟨"市交通运输部门", "依法制定城市轨道交通运营服务规范，并向社会公布", .require⟩
theorem cases_1cd8e404c84f_25 : Cases norm_1cd8e404c84f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市交通运输部门应当制定城市轨道交通乘客守则，并通过便于公众知晓的方式进行宣传。 -/
def norm_1cd8e404c84f_29 : Norm := ⟨"市交通运输部门", "制定城市轨道交通乘客守则，并通过便于公众知晓的方式进行宣传", .require⟩
theorem cases_1cd8e404c84f_29 : Cases norm_1cd8e404c84f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市交通运输部门应当对运营单位服务质量进行监督考评。 -/
def norm_1cd8e404c84f_32 : Norm := ⟨"市交通运输部门", "对运营单位服务质量进行监督考评", .require⟩
theorem cases_1cd8e404c84f_32 : Cases norm_1cd8e404c84f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市交通运输部门和运营单位应当分别建立投诉处理制度。 -/
def norm_1cd8e404c84f_33 : Norm := ⟨"市交通运输部门和运营单位", "分别建立投诉处理制度", .require⟩
theorem cases_1cd8e404c84f_33 : Cases norm_1cd8e404c84f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设单位和运营单位应当配备专门的安全生产管理机构和人员，建立安全生产管理制度和操作规程，落实安全防范措施，保障建设和运营安全所必需的资金投入。 -/
def norm_1cd8e404c84f_39 : Norm := ⟨"建设单位和运营单位", "配备专门的安全生产管理机构和人员，建立安全生产管理制度和操作规程，落实安全防范措施，保障建设和运营安全所必需的资金投入", .require⟩
theorem cases_1cd8e404c84f_39 : Cases norm_1cd8e404c84f_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　运营单位应当加强城市轨道交通客流监测。 -/
def norm_1cd8e404c84f_44 : Norm := ⟨"运营单位", "加强城市轨道交通客流监测", .require⟩
theorem cases_1cd8e404c84f_44 : Cases norm_1cd8e404c84f_44 .aligned .opposed := obligation _ _

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
-/
/- 原文节选　第四条　市人民政府应当制定考核实施细则，对区、县（市）人民政府和市有关部门及其主要负责人完成大气污染防治重点任务和生态环境质量改善目标的情况进行考评。 -/
def norm_94a8a79196ed_4 : Norm := ⟨"市人民政府", "制定考核实施细则，对区、县（市）人民政府和市有关部门及其主要负责人完成大气污染防治重点任务和生态环境质量改善目标的情况进行考评", .require⟩
theorem cases_94a8a79196ed_4 : Cases norm_94a8a79196ed_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　生态环境主管部门应当会同有关部门建立大气污染防治监督管理协作机制。 -/
def norm_94a8a79196ed_5 : Norm := ⟨"生态环境主管部门", "会同有关部门建立大气污染防治监督管理协作机制", .require⟩
theorem cases_94a8a79196ed_5 : Cases norm_94a8a79196ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生态环境主管部门应当组织开展大气污染物排放清单调查，建立大气污染源排放清单数据库，实行动态更新管理，及时依法向社会公开。 -/
def norm_94a8a79196ed_11 : Norm := ⟨"生态环境主管部门", "组织开展大气污染物排放清单调查，建立大气污染源排放清单数据库，实行动态更新管理，及时依法向社会公开", .require⟩
theorem cases_94a8a79196ed_11 : Cases norm_94a8a79196ed_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　机动车维修单位应当按照大气污染防治的要求和国家有关技术规范对机动车排放控制系统进行维修。 -/
def norm_94a8a79196ed_20 : Norm := ⟨"机动车维修单位", "按照大气污染防治的要求和国家有关技术规范对机动车排放控制系统进行维修", .require⟩
theorem cases_94a8a79196ed_20 : Cases norm_94a8a79196ed_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当根据工程特点和生态环境影响评价情况，组织设计、施工、监理等单位制定完善的建设施工现场扬尘控制措施，将防治扬尘污染的费用纳入工程造价，并在工程承包合同中明确施工单位防治扬尘污染的责任。 -/
def norm_94a8a79196ed_22 : Norm := ⟨"建设单位", "根据工程特点和生态环境影响评价情况，组织设计、施工、监理等单位制定完善的建设施工现场扬尘控制措施，将防治扬尘污染的费用纳入工程造价，并在工程承包合同中明确施工单位防治扬尘污染的责任", .require⟩
theorem cases_94a8a79196ed_22 : Cases norm_94a8a79196ed_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市生态环境主管部门应当会同气象等有关部门建立本行政区域大气环境质量预报和监测预警制度，并统一向社会发布大气环境质量预报和监测信息。 -/
def norm_94a8a79196ed_31 : Norm := ⟨"市生态环境主管部门", "会同气象等有关部门建立本行政区域大气环境质量预报和监测预警制度，并统一向社会发布大气环境质量预报和监测信息", .require⟩
theorem cases_94a8a79196ed_31 : Cases norm_94a8a79196ed_31 .aligned .opposed := obligation _ _

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
-/
/- 原文节选　第六条　市人民政府应当建立大运河世界文化遗产保护专家咨询工作制度。 -/
def norm_635aa00eeb3c_6 : Norm := ⟨"市人民政府", "建立大运河世界文化遗产保护专家咨询工作制度", .require⟩
theorem cases_635aa00eeb3c_6 : Cases norm_635aa00eeb3c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文物主管部门应当会同市自然资源和规划等有关部门与区人民政府编制市大运河世界文化遗产保护规划，由市人民政府批准公布，并报上级文物主管部门备案。 -/
def norm_635aa00eeb3c_8 : Norm := ⟨"市文物主管部门", "会同市自然资源和规划等有关部门与区人民政府编制市大运河世界文化遗产保护规划，由市人民政府批准公布，并报上级文物主管部门备案", .require⟩
theorem cases_635aa00eeb3c_8 : Cases norm_635aa00eeb3c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立统一的大运河世界文化遗产保护名录制度。 -/
def norm_635aa00eeb3c_10 : Norm := ⟨"市人民政府", "建立统一的大运河世界文化遗产保护名录制度", .require⟩
theorem cases_635aa00eeb3c_10 : Cases norm_635aa00eeb3c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当建立大运河世界文化遗产监测预警机制。 -/
def norm_635aa00eeb3c_13 : Norm := ⟨"市人民政府", "建立大运河世界文化遗产监测预警机制", .require⟩
theorem cases_635aa00eeb3c_13 : Cases norm_635aa00eeb3c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市文物主管部门应当合理布点、规范设置大运河世界文化遗产标志和核心区、缓冲区的边界界桩。 -/
def norm_635aa00eeb3c_14 : Norm := ⟨"市文物主管部门", "合理布点、规范设置大运河世界文化遗产标志和核心区、缓冲区的边界界桩", .require⟩
theorem cases_635aa00eeb3c_14 : Cases norm_635aa00eeb3c_14 .aligned .opposed := obligation _ _

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
-/
/- 原文节选　第八条　自然资源和规划部门应当在新建住宅小区土地出让前将居家养老服务用房配套建设要求纳入规划条件，并在审查建设工程设计方案中的居家养老服务用房的面积、位置和结构等具体配置要求时，征求民政、住房和城乡建设部门以及乡镇人民政府、街道办事处的意见。 -/
def norm_289913d1a614_8 : Norm := ⟨"自然资源和规划部门", "在新建住宅小区土地出让前将居家养老服务用房配套建设要求纳入规划条件，并在审查建设工程设计方案中的居家养老服务用房的面积、位置和结构等具体配置要求时，征求民政、住房和城乡建设部门以及乡镇人民政府、街道办事处的意见", .require⟩
theorem cases_289913d1a614_8 : Cases norm_289913d1a614_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当在新建住宅小区竣工验收合格后三个月内按照土地使用权出让合同等约定将居家养老服务用房及其建筑工程资料全部无偿移交给乡镇人民政府、街道办事处。 -/
def norm_289913d1a614_10 : Norm := ⟨"建设单位", "在新建住宅小区竣工验收合格后三个月内按照土地使用权出让合同等约定将居家养老服务用房及其建筑工程资料全部无偿移交给乡镇人民政府、街道办事处", .require⟩
theorem cases_289913d1a614_10 : Cases norm_289913d1a614_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立健全居家养老服务需求评估制度。 -/
def norm_289913d1a614_31 : Norm := ⟨"市人民政府", "建立健全居家养老服务需求评估制度", .require⟩
theorem cases_289913d1a614_31 : Cases norm_289913d1a614_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市民政部门应当会同市市场监督管理等相关部门完善居家养老服务质量规范，对居家养老服务中心、养老机构以及其他养老服务组织的管理水平、服务质量等进行综合评估。 -/
def norm_289913d1a614_32 : Norm := ⟨"市民政部门", "会同市市场监督管理等相关部门完善居家养老服务质量规范，对居家养老服务中心、养老机构以及其他养老服务组织的管理水平、服务质量等进行综合评估", .require⟩
theorem cases_289913d1a614_32 : Cases norm_289913d1a614_32 .aligned .opposed := obligation _ _

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
-/
/- 原文节选　第六条　公民应当爱国、敬业、诚信、友善，遵纪守法、明礼尚德，遵守市民文明守则等文明行为基本规范，践行社会公德、职业道德、家庭美德，提升个人品德。 -/
def norm_77715e9478cf_6 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵纪守法、明礼尚德，遵守市民文明守则等文明行为基本规范，践行社会公德、职业道德、家庭美德，提升个人品德", .require⟩
theorem cases_77715e9478cf_6 : Cases norm_77715e9478cf_6 .aligned .opposed := obligation _ _

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
-/
/- 原文节选　第五条　村民委员会应当协助乡镇人民政府、街道办事处做好村庄规划建设工作，发挥村民自治组织的作用，组织村民参与村庄规划建设。 -/
def norm_bdb1d17e94fa_5 : Norm := ⟨"村民委员会", "协助乡镇人民政府、街道办事处做好村庄规划建设工作，发挥村民自治组织的作用，组织村民参与村庄规划建设", .require⟩
theorem cases_bdb1d17e94fa_5 : Cases norm_bdb1d17e94fa_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立统一的村庄规划建设信息系统，加强村庄规划和建设、村庄设施维护等相关信息的收集和应用，促进信息共享、提高管理效能。 -/
def norm_bdb1d17e94fa_6 : Norm := ⟨"市人民政府", "建立统一的村庄规划建设信息系统，加强村庄规划和建设、村庄设施维护等相关信息的收集和应用，促进信息共享、提高管理效能", .require⟩
theorem cases_bdb1d17e94fa_6 : Cases norm_bdb1d17e94fa_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　村民委员会应当根据村民的委托为其提供农村住房建设规划许可、用地审批、不动产登记等事项办理的便民服务。 -/
def norm_bdb1d17e94fa_35 : Norm := ⟨"村民委员会", "根据村民的委托为其提供农村住房建设规划许可、用地审批、不动产登记等事项办理的便民服务", .require⟩
theorem cases_bdb1d17e94fa_35 : Cases norm_bdb1d17e94fa_35 .aligned .opposed := obligation _ _

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
-/
/- 原文节选　第二十九条　水行政主管部门应当会同生态环境、自然资源和规划、住房和城乡建设、城市管理等行政主管部门建立数据互通机制，共享水质、水量、水土地理信息等涉及水资源保护方面的监测和统计数据。 -/
def norm_28af1bb4ab61_29 : Norm := ⟨"水行政主管部门", "会同生态环境、自然资源和规划、住房和城乡建设、城市管理等行政主管部门建立数据互通机制，共享水质、水量、水土地理信息等涉及水资源保护方面的监测和统计数据", .require⟩
theorem cases_28af1bb4ab61_29 : Cases norm_28af1bb4ab61_29 .aligned .opposed := obligation _ _

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
-/
/- 原文节选　第十二条　市文化旅游主管部门应当会同同级自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村等主管部门和地方志机构定期开展本行政区域内浙东唐诗之路文化资源的普查和专项调查，建立普查、专项调查档案和数据库。 -/
def norm_4f57cfc90048_12 : Norm := ⟨"市文化旅游主管部门", "会同同级自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村等主管部门和地方志机构定期开展本行政区域内浙东唐诗之路文化资源的普查和专项调查，建立普查、专项调查档案和数据库", .require⟩
theorem cases_4f57cfc90048_12 : Cases norm_4f57cfc90048_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市文化旅游主管部门应当根据普查和专项调查结果提出浙东唐诗之路文化资源建议名录，经专家咨询委员会评审、社会公示后，报市人民政府批准并公布。 -/
def norm_4f57cfc90048_13 : Norm := ⟨"市文化旅游主管部门", "根据普查和专项调查结果提出浙东唐诗之路文化资源建议名录，经专家咨询委员会评审、社会公示后，报市人民政府批准并公布", .require⟩
theorem cases_4f57cfc90048_13 : Cases norm_4f57cfc90048_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市文化旅游主管部门应当为浙东唐诗之路物质文化资源，设置统一的保护标志，划定必要的保护范围。 -/
def norm_4f57cfc90048_17 : Norm := ⟨"市文化旅游主管部门", "为浙东唐诗之路物质文化资源，设置统一的保护标志，划定必要的保护范围", .require⟩
theorem cases_4f57cfc90048_17 : Cases norm_4f57cfc90048_17 .aligned .opposed := obligation _ _

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
-/
/- 原文节选　第六条　居（村）民委员会应当指导、监督业主大会和业主委员会依法履行职责，协助有关行政主管部门和街道办事处、乡镇人民政府做好物业管理工作，引导业主参与支持物业管理，调解物业管理纠纷，协调推进物业管理与社区建设。 -/
def norm_c234ef54cf3c_6 : Norm := ⟨"居（村）民委员会", "指导、监督业主大会和业主委员会依法履行职责，协助有关行政主管部门和街道办事处、乡镇人民政府做好物业管理工作，引导业主参与支持物业管理，调解物业管理纠纷，协调推进物业管理与社区建设", .require⟩
theorem cases_c234ef54cf3c_6 : Cases norm_c234ef54cf3c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市住房和城乡建设行政主管部门应当建设统一的物业管理电子信息平台，用于物业交付统计、业主意见征求和投票、物业服务企业信用状况公示、物业服务规范和物业服务成本监测信息公告、物业管理法律法规和政策咨询、物业纠纷投诉处理等相关事项。 -/
def norm_c234ef54cf3c_7 : Norm := ⟨"市住房和城乡建设行政主管部门", "建设统一的物业管理电子信息平台，用于物业交付统计、业主意见征求和投票、物业服务企业信用状况公示、物业服务规范和物业服务成本监测信息公告、物业管理法律法规和政策咨询、物业纠纷投诉处理等相关事项", .require⟩
theorem cases_c234ef54cf3c_7 : Cases norm_c234ef54cf3c_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建设单位应当在办理商品房预售许可或者现房销售备案前，通过物业管理电子信息平台发布前期物业招标公告，公开选聘前期物业服务人。 -/
def norm_c234ef54cf3c_26 : Norm := ⟨"建设单位", "在办理商品房预售许可或者现房销售备案前，通过物业管理电子信息平台发布前期物业招标公告，公开选聘前期物业服务人", .require⟩
theorem cases_c234ef54cf3c_26 : Cases norm_c234ef54cf3c_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　业主委员会应当在县（市、区）住房和城乡建设行政主管部门、街道办事处、乡镇人民政府指导下，按照物业服务合同组织业主开展物业服务质量考核评价。 -/
def norm_c234ef54cf3c_38 : Norm := ⟨"业主委员会", "在县（市、区）住房和城乡建设行政主管部门、街道办事处、乡镇人民政府指导下，按照物业服务合同组织业主开展物业服务质量考核评价", .require⟩
theorem cases_c234ef54cf3c_38 : Cases norm_c234ef54cf3c_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　业主委员会应当经常听取、收集业主和物业使用人对物业服务的需求、物业服务质量的意见建议，及时与物业服务人磋商、沟通，解决物业服务过程中发生的问题。 -/
def norm_c234ef54cf3c_40 : Norm := ⟨"业主委员会", "经常听取、收集业主和物业使用人对物业服务的需求、物业服务质量的意见建议，及时与物业服务人磋商、沟通，解决物业服务过程中发生的问题", .require⟩
theorem cases_c234ef54cf3c_40 : Cases norm_c234ef54cf3c_40 .aligned .opposed := obligation _ _

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
-/
/- 原文节选　第五条　电梯行业协会应当加强行业自律管理，推进行业诚信体系建设，开展电梯安全宣传、咨询和教育培训，收集、发布电梯主要零部件、维护保养参考价格等行业信息。 -/
def norm_34aa106691ef_5 : Norm := ⟨"电梯行业协会", "加强行业自律管理，推进行业诚信体系建设，开展电梯安全宣传、咨询和教育培训，收集、发布电梯主要零部件、维护保养参考价格等行业信息", .require⟩
theorem cases_34aa106691ef_5 : Cases norm_34aa106691ef_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市场监督管理部门以及其他有关部门应当加强相关法律、法规的宣传，普及电梯安全知识，增强公众的电梯安全意识。 -/
def norm_34aa106691ef_7 : Norm := ⟨"市场监督管理部门以及其他有关部门", "加强相关法律、法规的宣传，普及电梯安全知识，增强公众的电梯安全意识", .require⟩
theorem cases_34aa106691ef_7 : Cases norm_34aa106691ef_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当按照法律、法规、安全技术规范和相关标准等要求组织开展电梯机房、井道、底坑、层站与救援通道等土建工程设计与施工，并组织土建工程施工、监理以及电梯制造、安装等单位对电梯土建工程进行检查，符合要求后方可进行电梯安装施工。 -/
def norm_34aa106691ef_10 : Norm := ⟨"建设单位", "按照法律、法规、安全技术规范和相关标准等要求组织开展电梯机房、井道、底坑、层站与救援通道等土建工程设计与施工，并组织土建工程施工、监理以及电梯制造、安装等单位对电梯土建工程进行检查，符合要求后方可进行电梯安装施工", .require⟩
theorem cases_34aa106691ef_10 : Cases norm_34aa106691ef_10 .aligned .opposed := obligation _ _

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
-/
/- 原文节选　第九条　负有知识产权保护职责的部门和其他有关部门应当建立知识产权违法案件快速协同查处机制，对知识产权侵权集中领域和风险易发区域进行联合监督检查。 -/
def norm_aeebc9a1b2d1_9 : Norm := ⟨"负有知识产权保护职责的部门和其他有关部门", "建立知识产权违法案件快速协同查处机制，对知识产权侵权集中领域和风险易发区域进行联合监督检查", .require⟩
theorem cases_aeebc9a1b2d1_9 : Cases norm_aeebc9a1b2d1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　负有知识产权保护职责的部门和其他有关部门应当建立知识产权保护预警机制，加强对知识产权发展现状、趋势和竞争态势的监测、研究，为有关产业和企业及时提供预警和引导服务。 -/
def norm_aeebc9a1b2d1_10 : Norm := ⟨"负有知识产权保护职责的部门和其他有关部门", "建立知识产权保护预警机制，加强对知识产权发展现状、趋势和竞争态势的监测、研究，为有关产业和企业及时提供预警和引导服务", .require⟩
theorem cases_aeebc9a1b2d1_10 : Cases norm_aeebc9a1b2d1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　知识产权主管部门应当加强知识产权维权援助机制建设，鼓励市场主体通过市场化方式设立知识产权保护维权互助基金，支持法律服务机构、知识产权服务机构开展公益维权援助服务。 -/
def norm_aeebc9a1b2d1_16 : Norm := ⟨"知识产权主管部门", "加强知识产权维权援助机制建设，鼓励市场主体通过市场化方式设立知识产权保护维权互助基金，支持法律服务机构、知识产权服务机构开展公益维权援助服务", .require⟩
theorem cases_aeebc9a1b2d1_16 : Cases norm_aeebc9a1b2d1_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　知识产权主管部门应当指导企业、高等院校、科研机构、行业组织等将知识产权与技术标准有效融合，支持知识产权权利人将自主知识产权转化为国际标准、国家标准、行业标准、地方标准或者团体标准。 -/
def norm_aeebc9a1b2d1_25 : Norm := ⟨"知识产权主管部门", "指导企业、高等院校、科研机构、行业组织等将知识产权与技术标准有效融合，支持知识产权权利人将自主知识产权转化为国际标准、国家标准、行业标准、地方标准或者团体标准", .require⟩
theorem cases_aeebc9a1b2d1_25 : Cases norm_aeebc9a1b2d1_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　负有知识产权保护职责的部门应当加强知识产权服务机构的引进、培育和监管，指导其依法规范执业、加强自律建设。 -/
def norm_aeebc9a1b2d1_30 : Norm := ⟨"负有知识产权保护职责的部门", "加强知识产权服务机构的引进、培育和监管，指导其依法规范执业、加强自律建设", .require⟩
theorem cases_aeebc9a1b2d1_30 : Cases norm_aeebc9a1b2d1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　知识产权主管部门应当会同有关部门按照规定在知识产权保护和促进工作中开展信用信息归集、评价、修复和激励惩戒等工作。 -/
def norm_aeebc9a1b2d1_31 : Norm := ⟨"知识产权主管部门", "会同有关部门按照规定在知识产权保护和促进工作中开展信用信息归集、评价、修复和激励惩戒等工作", .require⟩
theorem cases_aeebc9a1b2d1_31 : Cases norm_aeebc9a1b2d1_31 .aligned .opposed := obligation _ _

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
-/
/- 原文节选　第六条　越剧行业协会应当依法建立健全行业规范，加强行业自律，维护会员权益，服务越剧保护传承发展。 -/
def norm_da67583dbcee_6 : Norm := ⟨"越剧行业协会", "依法建立健全行业规范，加强行业自律，维护会员权益，服务越剧保护传承发展", .require⟩
theorem cases_da67583dbcee_6 : Cases norm_da67583dbcee_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当编制越剧保护传承发展规划，支持有关县（市、区）人民政府建设以越剧为核心的文化生态保护区，提升保护传承水平。 -/
def norm_da67583dbcee_9 : Norm := ⟨"市人民政府", "编制越剧保护传承发展规划，支持有关县（市、区）人民政府建设以越剧为核心的文化生态保护区，提升保护传承水平", .require⟩
theorem cases_da67583dbcee_9 : Cases norm_da67583dbcee_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文化旅游主管部门应当会同有关部门开展越剧资源调查，建立资料档案及数据库。 -/
def norm_da67583dbcee_11 : Norm := ⟨"文化旅游主管部门", "会同有关部门开展越剧资源调查，建立资料档案及数据库", .require⟩
theorem cases_da67583dbcee_11 : Cases norm_da67583dbcee_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　文化旅游主管部门应当建立健全越剧非物质文化遗产代表性传承人体系，依法认定越剧非物质文化遗产代表性传承人，支持越剧非物质文化遗产代表性传承人开展传承活动。 -/
def norm_da67583dbcee_13 : Norm := ⟨"文化旅游主管部门", "建立健全越剧非物质文化遗产代表性传承人体系，依法认定越剧非物质文化遗产代表性传承人，支持越剧非物质文化遗产代表性传承人开展传承活动", .require⟩
theorem cases_da67583dbcee_13 : Cases norm_da67583dbcee_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　越剧表演团体应当加强从业人员教育管理，完善分配机制和激励措施，适应市场需求，提高创作演出质量。 -/
def norm_da67583dbcee_20 : Norm := ⟨"越剧表演团体", "加强从业人员教育管理，完善分配机制和激励措施，适应市场需求，提高创作演出质量", .require⟩
theorem cases_da67583dbcee_20 : Cases norm_da67583dbcee_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　文化旅游主管部门应当会同人才工作综合主管部门制定越剧人才培养规划和计划，加强越剧编剧、导演、表演、音乐、舞美、研究、教学、策划、营销、管理等人才的培养教育，建立越剧人才库，推进越剧人才队伍建设。 -/
def norm_da67583dbcee_25 : Norm := ⟨"文化旅游主管部门", "会同人才工作综合主管部门制定越剧人才培养规划和计划，加强越剧编剧、导演、表演、音乐、舞美、研究、教学、策划、营销、管理等人才的培养教育，建立越剧人才库，推进越剧人才队伍建设", .require⟩
theorem cases_da67583dbcee_25 : Cases norm_da67583dbcee_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文化旅游主管部门应当会同有关部门，加强对越剧演出市场、演出内容的监督管理，保障越剧演出市场健康有序发展。 -/
def norm_da67583dbcee_28 : Norm := ⟨"文化旅游主管部门", "会同有关部门，加强对越剧演出市场、演出内容的监督管理，保障越剧演出市场健康有序发展", .require⟩
theorem cases_da67583dbcee_28 : Cases norm_da67583dbcee_28 .aligned .opposed := obligation _ _

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
-/
/- 原文节选　第十二条　市商务主管部门应当向被认定绍兴老字号的市场主体授予绍兴老字号称号，颁发证书、牌匾。 -/
def norm_bb72ebc40a63_12 : Norm := ⟨"市商务主管部门", "向被认定绍兴老字号的市场主体授予绍兴老字号称号，颁发证书、牌匾", .require⟩
theorem cases_bb72ebc40a63_12 : Cases norm_bb72ebc40a63_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市商务主管部门应当会同文化、文物等主管部门，开展老字号文化资源调查、整理工作，建立健全老字号名录体系，建立老字号信息化数字档案。 -/
def norm_bb72ebc40a63_16 : Norm := ⟨"市商务主管部门", "会同文化、文物等主管部门，开展老字号文化资源调查、整理工作，建立健全老字号名录体系，建立老字号信息化数字档案", .require⟩
theorem cases_bb72ebc40a63_16 : Cases norm_bb72ebc40a63_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　商务主管部门应当指导绍兴老字号市场主体建立完善品牌培育管理体系，通过技术创新、产品研发、文化塑造，提升老字号品牌价值。 -/
def norm_bb72ebc40a63_22 : Norm := ⟨"商务主管部门", "指导绍兴老字号市场主体建立完善品牌培育管理体系，通过技术创新、产品研发、文化塑造，提升老字号品牌价值", .require⟩
theorem cases_bb72ebc40a63_22 : Cases norm_bb72ebc40a63_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市场监督管理部门应当指导绍兴老字号市场主体开展标准化活动，支持绍兴老字号市场主体参与国家标准、行业标准、地方标准的制定。 -/
def norm_bb72ebc40a63_26 : Norm := ⟨"市场监督管理部门", "指导绍兴老字号市场主体开展标准化活动，支持绍兴老字号市场主体参与国家标准、行业标准、地方标准的制定", .require⟩
theorem cases_bb72ebc40a63_26 : Cases norm_bb72ebc40a63_26 .aligned .opposed := obligation _ _

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
-/
/- 原文节选　第三条　市人民政府应当加强领导，编制绍兴黄酒保护和发展规划，组织制定和实施相关政策措施，建立统筹协调机制，完善绍兴黄酒标准化体系建设，加强知识产权保护，推进绍兴黄酒产业振兴。 -/
def norm_6d4f9e0783da_3 : Norm := ⟨"市人民政府", "加强领导，编制绍兴黄酒保护和发展规划，组织制定和实施相关政策措施，建立统筹协调机制，完善绍兴黄酒标准化体系建设，加强知识产权保护，推进绍兴黄酒产业振兴", .require⟩
theorem cases_6d4f9e0783da_3 : Cases norm_6d4f9e0783da_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　绍兴市黄酒行业协会应当协助行政主管部门编制行业发展战略和规划，组织实施行业和产品整体宣传和品牌塑造，制定行业行为规范，引导会员自律，维护会员权益，服务绍兴黄酒产业发展。 -/
def norm_6d4f9e0783da_4 : Norm := ⟨"绍兴市黄酒行业协会", "协助行政主管部门编制行业发展战略和规划，组织实施行业和产品整体宣传和品牌塑造，制定行业行为规范，引导会员自律，维护会员权益，服务绍兴黄酒产业发展", .require⟩
theorem cases_6d4f9e0783da_4 : Cases norm_6d4f9e0783da_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　绍兴黄酒生产企业和经营者应当加强自律，诚信经营，守正创新，扩大绍兴黄酒影响力。 -/
def norm_6d4f9e0783da_5 : Norm := ⟨"绍兴黄酒生产企业和经营者", "加强自律，诚信经营，守正创新，扩大绍兴黄酒影响力", .require⟩
theorem cases_6d4f9e0783da_5 : Cases norm_6d4f9e0783da_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当建立绍兴黄酒历史文化保护名录。 -/
def norm_6d4f9e0783da_7 : Norm := ⟨"市人民政府", "建立绍兴黄酒历史文化保护名录", .require⟩
theorem cases_6d4f9e0783da_7 : Cases norm_6d4f9e0783da_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　绍兴黄酒生产企业和经营者应当加强自主创新，依法申请注册商标、专利，开展著作权登记、知识产权海关保护备案，对商业秘密采取合理保护措施，维护自身合法权益。 -/
def norm_6d4f9e0783da_11 : Norm := ⟨"绍兴黄酒生产企业和经营者", "加强自主创新，依法申请注册商标、专利，开展著作权登记、知识产权海关保护备案，对商业秘密采取合理保护措施，维护自身合法权益", .require⟩
theorem cases_6d4f9e0783da_11 : Cases norm_6d4f9e0783da_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当设立以地理标志产品绍兴酒的保护范围为重点的绍兴黄酒生产环境保护区，建立地理标志产品绍兴酒酿制用水管理制度，落实相应保护措施，确保鉴湖水域水质。 -/
def norm_6d4f9e0783da_12 : Norm := ⟨"市人民政府", "设立以地理标志产品绍兴酒的保护范围为重点的绍兴黄酒生产环境保护区，建立地理标志产品绍兴酒酿制用水管理制度，落实相应保护措施，确保鉴湖水域水质", .require⟩
theorem cases_6d4f9e0783da_12 : Cases norm_6d4f9e0783da_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　绍兴黄酒生产企业应当按照其公开执行的标准组织生产。 -/
def norm_6d4f9e0783da_13 : Norm := ⟨"绍兴黄酒生产企业", "按照其公开执行的标准组织生产", .require⟩
theorem cases_6d4f9e0783da_13 : Cases norm_6d4f9e0783da_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当制定绍兴黄酒产业发展行动方案，强化产业协同，推动集群发展。 -/
def norm_6d4f9e0783da_16 : Norm := ⟨"市人民政府", "制定绍兴黄酒产业发展行动方案，强化产业协同，推动集群发展", .require⟩
theorem cases_6d4f9e0783da_16 : Cases norm_6d4f9e0783da_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市场监督管理等部门应当加强对绍兴黄酒产品质量、知识产权等的监督管理，通过双随机抽查等方式，组织开展有针对性的专项检查并公布结果。 -/
def norm_6d4f9e0783da_24 : Norm := ⟨"市场监督管理等部门", "加强对绍兴黄酒产品质量、知识产权等的监督管理，通过双随机抽查等方式，组织开展有针对性的专项检查并公布结果", .require⟩
theorem cases_6d4f9e0783da_24 : Cases norm_6d4f9e0783da_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　绍兴市黄酒行业协会应当依法制定和完善证明商标使用管理规则，加强对证明商标使用的管理和证明商标商品的检验监督，协助相关部门开展地理标志使用管理。 -/
def norm_6d4f9e0783da_27 : Norm := ⟨"绍兴市黄酒行业协会", "依法制定和完善证明商标使用管理规则，加强对证明商标使用的管理和证明商标商品的检验监督，协助相关部门开展地理标志使用管理", .require⟩
theorem cases_6d4f9e0783da_27 : Cases norm_6d4f9e0783da_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
