import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
-/
/- 原文节选　第十一条　市人民代表大会常务委员会应当自收到重大事项的报告之日起两个月内进行审议。 -/
def norm_b0c5f2f61d67_11 : Norm := ⟨"市人民代表大会常务委员会", "自收到重大事项的报告之日起两个月内进行审议", .require⟩
theorem cases_b0c5f2f61d67_11 : Cases norm_b0c5f2f61d67_11 .aligned .opposed := obligation _ _

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
-/
/- 原文节选　第十条　市人民政府应当拓宽中小企业融资渠道，鼓励和支持中小企业通过上市和发行集合债券等方式直接融资。 -/
def norm_0463d0d9bf6c_10 : Norm := ⟨"市人民政府", "拓宽中小企业融资渠道，鼓励和支持中小企业通过上市和发行集合债券等方式直接融资", .require⟩
theorem cases_0463d0d9bf6c_10 : Cases norm_0463d0d9bf6c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　金融机构应当加强和改善对中小企业的金融服务，创新金融产品，满足企业融资需要。 -/
def norm_0463d0d9bf6c_12 : Norm := ⟨"金融机构", "加强和改善对中小企业的金融服务，创新金融产品，满足企业融资需要", .require⟩
theorem cases_0463d0d9bf6c_12 : Cases norm_0463d0d9bf6c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　政府采购行政主管部门应当及时在政府网站上公布采购信息，为符合条件的中小企业参与政府采购提供指导和服务。 -/
def norm_0463d0d9bf6c_25 : Norm := ⟨"政府采购行政主管部门", "及时在政府网站上公布采购信息，为符合条件的中小企业参与政府采购提供指导和服务", .require⟩
theorem cases_0463d0d9bf6c_25 : Cases norm_0463d0d9bf6c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府及其有关部门应当建立和完善产业损害预警机制，监测、分析和应对国际贸易中的突发和异常情况，指导和帮助中小企业及时运用世界贸易组织规则允许的贸易救济措施，维护企业合法权益，保护产业安全。 -/
def norm_0463d0d9bf6c_27 : Norm := ⟨"市人民政府及其有关部门", "建立和完善产业损害预警机制，监测、分析和应对国际贸易中的突发和异常情况，指导和帮助中小企业及时运用世界贸易组织规则允许的贸易救济措施，维护企业合法权益，保护产业安全", .require⟩
theorem cases_0463d0d9bf6c_27 : Cases norm_0463d0d9bf6c_27 .aligned .opposed := obligation _ _

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_61235a447140_6 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_61235a447140_6 : Cases norm_61235a447140_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，自行或者委托有资质的监测机构对其排放的工业废气和国家有毒有害大气污染物名录中的大气污染物实施监测。 -/
def norm_61235a447140_12 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，自行或者委托有资质的监测机构对其排放的工业废气和国家有毒有害大气污染物名录中的大气污染物实施监测", .require⟩
theorem cases_61235a447140_12 : Cases norm_61235a447140_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市生态环境主管部门和其他负有监督管理职责的部门应当鼓励全社会积极参与大气污染防治工作，公布统一的举报电话、电子信箱等，保证举报渠道畅通。 -/
def norm_61235a447140_14 : Norm := ⟨"市生态环境主管部门和其他负有监督管理职责的部门", "鼓励全社会积极参与大气污染防治工作，公布统一的举报电话、电子信箱等，保证举报渠道畅通", .require⟩
theorem cases_61235a447140_14 : Cases norm_61235a447140_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　燃煤单位应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。 -/
def norm_61235a447140_18 : Norm := ⟨"燃煤单位", "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施", .require⟩
theorem cases_61235a447140_18 : Cases norm_61235a447140_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生态环境主管部门应当会同有关部门按照国家和省的规定，制定燃煤锅炉整治计划，报本级人民政府批准后组织实施。 -/
def norm_61235a447140_19 : Norm := ⟨"生态环境主管部门", "会同有关部门按照国家和省的规定，制定燃煤锅炉整治计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_61235a447140_19 : Cases norm_61235a447140_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市生态环境主管部门应当会同气象等有关部门建立预警预报机制。 -/
def norm_61235a447140_37 : Norm := ⟨"市生态环境主管部门", "会同气象等有关部门建立预警预报机制", .require⟩
theorem cases_61235a447140_37 : Cases norm_61235a447140_37 .aligned .opposed := obligation _ _

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
-/
/- 原文节选　第十三条　志愿服务组织应当建立注册志愿者信息库，制定志愿者服务时间累计和评价制度。 -/
def norm_984b0df7da74_13 : Norm := ⟨"志愿服务组织", "建立注册志愿者信息库，制定志愿者服务时间累计和评价制度", .require⟩
theorem cases_984b0df7da74_13 : Cases norm_984b0df7da74_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　志愿服务组织应当对志愿者进行必要的知识技能培训和安全教育。 -/
def norm_984b0df7da74_14 : Norm := ⟨"志愿服务组织", "对志愿者进行必要的知识技能培训和安全教育", .require⟩
theorem cases_984b0df7da74_14 : Cases norm_984b0df7da74_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何组织和个人不得利用志愿服务组织、志愿者、志愿服务标识或者以志愿服务组织、志愿者的名义，从事营利性及与志愿服务无关的活动。 -/
def norm_984b0df7da74_27 : Norm := ⟨"任何组织和个人", "利用志愿服务组织、志愿者、志愿服务标识或者以志愿服务组织、志愿者的名义，从事营利性及与志愿服务无关的活动", .forbid⟩
theorem cases_984b0df7da74_27 : Cases norm_984b0df7da74_27 .opposed .aligned := prohibition _ _

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
-/
/- 原文节选　第四条　县级以上人民政府及其有关部门应当采取多种形式，加强水土保持宣传和教育工作，将水土保持纳入公益性宣传和国民素质教育范围，普及水土保持科学知识，增强公众的水土保持意识。 -/
def norm_bb56fd22be1f_4 : Norm := ⟨"县级以上人民政府及其有关部门", "采取多种形式，加强水土保持宣传和教育工作，将水土保持纳入公益性宣传和国民素质教育范围，普及水土保持科学知识，增强公众的水土保持意识", .require⟩
theorem cases_bb56fd22be1f_4 : Cases norm_bb56fd22be1f_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当加强对水土保持工作的统一领导，实行责任目标行政首长负责制，建立健全工作协调机制和考核奖惩制度，将水土保持工作纳入本级国民经济和社会发展规划，保障资金投入。 -/
def norm_bb56fd22be1f_5 : Norm := ⟨"县级以上人民政府", "加强对水土保持工作的统一领导，实行责任目标行政首长负责制，建立健全工作协调机制和考核奖惩制度，将水土保持工作纳入本级国民经济和社会发展规划，保障资金投入", .require⟩
theorem cases_bb56fd22be1f_5 : Cases norm_bb56fd22be1f_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当在财政预算中安排水土保持资金，用于水土流失的预防和治理。 -/
def norm_bb56fd22be1f_9 : Norm := ⟨"县级以上人民政府", "在财政预算中安排水土保持资金，用于水土流失的预防和治理", .require⟩
theorem cases_bb56fd22be1f_9 : Cases norm_bb56fd22be1f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当依据水土流失调查结果划定水土流失重点预防区和重点治理区。 -/
def norm_bb56fd22be1f_11 : Norm := ⟨"县级以上人民政府", "依据水土流失调查结果划定水土流失重点预防区和重点治理区", .require⟩
theorem cases_bb56fd22be1f_11 : Cases norm_bb56fd22be1f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　开办生产建设项目的单位和个人应当交纳的水土保持补偿费，由市、县水行政主管部门负责征收。 -/
def norm_bb56fd22be1f_18 : Norm := ⟨"开办生产建设项目的单位和个人", "交纳的水土保持补偿费，由市、县水行政主管部门负责征收", .require⟩
theorem cases_bb56fd22be1f_18 : Cases norm_bb56fd22be1f_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当培育、引进和扶持与水土保持密切相关的产业，制定资金补助、项目扶持、技术培训推广等方面的优惠政策，鼓励和支持农民、专业合作社等社会组织和个人采取承包、投资入股等方式参与水土流失治理。 -/
def norm_bb56fd22be1f_19 : Norm := ⟨"县级以上人民政府", "培育、引进和扶持与水土保持密切相关的产业，制定资金补助、项目扶持、技术培训推广等方面的优惠政策，鼓励和支持农民、专业合作社等社会组织和个人采取承包、投资入股等方式参与水土流失治理", .require⟩
theorem cases_bb56fd22be1f_19 : Cases norm_bb56fd22be1f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强水土保持监测工作，建立健全监测机构，将监测工作经费列入同级财政预算。 -/
def norm_bb56fd22be1f_23 : Norm := ⟨"县级以上人民政府", "加强水土保持监测工作，建立健全监测机构，将监测工作经费列入同级财政预算", .require⟩
theorem cases_bb56fd22be1f_23 : Cases norm_bb56fd22be1f_23 .aligned .opposed := obligation _ _

/- 《鞍山市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
-/
/- 原文节选　第五条　各级人民政府应当将社会治安综合治理纳入本行政区域经济社会发展的总体规划和年度工作计划，并结合本地实际制定社会治安综合治理工作目标。 -/
def norm_83dc7b79cd7f_5 : Norm := ⟨"各级人民政府", "将社会治安综合治理纳入本行政区域经济社会发展的总体规划和年度工作计划，并结合本地实际制定社会治安综合治理工作目标", .require⟩
theorem cases_83dc7b79cd7f_5 : Cases norm_83dc7b79cd7f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当积极参与社会治安综合治理工作，加强自身安全防范，自觉遵守国家法律和社会公德，维护社会治安秩序。 -/
def norm_83dc7b79cd7f_15 : Norm := ⟨"公民", "积极参与社会治安综合治理工作，加强自身安全防范，自觉遵守国家法律和社会公德，维护社会治安秩序", .require⟩
theorem cases_83dc7b79cd7f_15 : Cases norm_83dc7b79cd7f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当从人力、物力、财力等方面对社会治安综合治理工作给予保障。 -/
def norm_83dc7b79cd7f_16 : Norm := ⟨"各级人民政府", "从人力、物力、财力等方面对社会治安综合治理工作给予保障", .require⟩
theorem cases_83dc7b79cd7f_16 : Cases norm_83dc7b79cd7f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　监察部门应当加强对影响社会治安稳定重大案件的调查，及时查处领导干部失职、渎职和工作人员的不作为行为。 -/
def norm_83dc7b79cd7f_19 : Norm := ⟨"监察部门", "加强对影响社会治安稳定重大案件的调查，及时查处领导干部失职、渎职和工作人员的不作为行为", .require⟩
theorem cases_83dc7b79cd7f_19 : Cases norm_83dc7b79cd7f_19 .aligned .opposed := obligation _ _

/- 《鞍山市预防和制止家庭暴力办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47
-/
/- 原文节选　第四条　各级人民政府应当为预防和制止家庭暴力工作提供经费保障。 -/
def norm_0fa431ffb03e_4 : Norm := ⟨"各级人民政府", "为预防和制止家庭暴力工作提供经费保障", .require⟩
theorem cases_0fa431ffb03e_4 : Cases norm_0fa431ffb03e_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村（居）民委员会应当采取措施，建立预防和制止家庭暴力维权网络，掌握村（居）民家庭矛盾状况，提供心理疏导、法律服务等多种帮助，化解家庭纠纷，预防家庭暴力的发生。 -/
def norm_0fa431ffb03e_6 : Norm := ⟨"村（居）民委员会", "采取措施，建立预防和制止家庭暴力维权网络，掌握村（居）民家庭矛盾状况，提供心理疏导、法律服务等多种帮助，化解家庭纠纷，预防家庭暴力的发生", .require⟩
theorem cases_0fa431ffb03e_6 : Cases norm_0fa431ffb03e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　家庭成员应当相互尊重，增强法律意识，化解家庭矛盾，预防家庭暴力的发生。 -/
def norm_0fa431ffb03e_7 : Norm := ⟨"家庭成员", "相互尊重，增强法律意识，化解家庭矛盾，预防家庭暴力的发生", .require⟩
theorem cases_0fa431ffb03e_7 : Cases norm_0fa431ffb03e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　医疗机构应当对家庭暴力受害人进行及时救治，做好诊疗记录，协助公安机关的调查。 -/
def norm_0fa431ffb03e_10 : Norm := ⟨"医疗机构", "对家庭暴力受害人进行及时救治，做好诊疗记录，协助公安机关的调查", .require⟩
theorem cases_0fa431ffb03e_10 : Cases norm_0fa431ffb03e_10 .aligned .opposed := obligation _ _

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当遵循宪法的规定、原则和精神，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威，倡导和弘扬社会主义核心价值观，践行全过程人民民主，适应经济社会发展和进一步全面深化改革的要求，突出地方特色，发挥地方性法规实施性、补充性、探索性作用。 -/
def norm_f9df89fcc933_4 : Norm := ⟨"市人民代表大会及其常务委员会", "遵循宪法的规定、原则和精神，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威，倡导和弘扬社会主义核心价值观，践行全过程人民民主，适应经济社会发展和进一步全面深化改革的要求，突出地方特色，发挥地方性法规实施性、补充性、探索性作用", .require⟩
theorem cases_f9df89fcc933_4 : Cases norm_f9df89fcc933_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常务委员会法制工作机构和有关的专门委员会应当按照常务委员会的要求，督促立法规划和年度立法计划的落实。 -/
def norm_f9df89fcc933_18 : Norm := ⟨"常务委员会法制工作机构和有关的专门委员会", "按照常务委员会的要求，督促立法规划和年度立法计划的落实", .require⟩
theorem cases_f9df89fcc933_18 : Cases norm_f9df89fcc933_18 .aligned .opposed := obligation _ _

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
-/
/- 原文节选　第二十五条　县人民政府应当在乡镇人民政府、街道办事处、村（居）民委员会设立便民服务中心（窗口），公示政务服务事项清单和办事指南，为自然人、法人和非法人组织就近办理政务服务事项提供便利。 -/
def norm_0935029951d5_25 : Norm := ⟨"县人民政府", "在乡镇人民政府、街道办事处、村（居）民委员会设立便民服务中心（窗口），公示政务服务事项清单和办事指南，为自然人、法人和非法人组织就近办理政务服务事项提供便利", .require⟩
theorem cases_0935029951d5_25 : Cases norm_0935029951d5_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　负有知识产权保护工作职责的相关部门应当建立知识产权新业态保护机制，开展新型知识产权保护试点，完善互联网信息等数字知识产权财产权益保护制度，积极探索推进互联网、云计算、人工智能、大数据、新商业模式、体育赛事转播等重点产业领域及其关键技术环节的知识产权保护。 -/
def norm_0935029951d5_43 : Norm := ⟨"负有知识产权保护工作职责的相关部门", "建立知识产权新业态保护机制，开展新型知识产权保护试点，完善互联网信息等数字知识产权财产权益保护制度，积极探索推进互联网、云计算、人工智能、大数据、新商业模式、体育赛事转播等重点产业领域及其关键技术环节的知识产权保护", .require⟩
theorem cases_0935029951d5_43 : Cases norm_0935029951d5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　营商环境建设主管部门应当完善处理损害营商环境投诉举报制度，制定损害营商环境投诉举报办法，对投诉举报实行统一受理、首办负责、按责转办、跟踪督办、限期办结等制度，并在规定的期限内向投诉举报人反馈。 -/
def norm_0935029951d5_48 : Norm := ⟨"营商环境建设主管部门", "完善处理损害营商环境投诉举报制度，制定损害营商环境投诉举报办法，对投诉举报实行统一受理、首办负责、按责转办、跟踪督办、限期办结等制度，并在规定的期限内向投诉举报人反馈", .require⟩
theorem cases_0935029951d5_48 : Cases norm_0935029951d5_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　营商环境建设主管部门应当建立营商环境监督员制度，邀请人大代表、政协委员和民主党派、工商联代表及律师、专家学者、企业经营者、城乡居民代表等担任营商环境监督员，协助开展营商环境监督工作。 -/
def norm_0935029951d5_50 : Norm := ⟨"营商环境建设主管部门", "建立营商环境监督员制度，邀请人大代表、政协委员和民主党派、工商联代表及律师、专家学者、企业经营者、城乡居民代表等担任营商环境监督员，协助开展营商环境监督工作", .require⟩
theorem cases_0935029951d5_50 : Cases norm_0935029951d5_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当建立完善社会信用信息共享平台。 -/
def norm_0935029951d5_56 : Norm := ⟨"市人民政府", "建立完善社会信用信息共享平台", .require⟩
theorem cases_0935029951d5_56 : Cases norm_0935029951d5_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　人力资源社会保障部门应当培育新就业形态,支持市场主体采用灵活用工机制,引导有需求的企业开展共享用工合作。 -/
def norm_0935029951d5_59 : Norm := ⟨"人力资源社会保障部门", "培育新就业形态,支持市场主体采用灵活用工机制,引导有需求的企业开展共享用工合作", .require⟩
theorem cases_0935029951d5_59 : Cases norm_0935029951d5_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　人力资源社会保障部门应当建立健全人力资源服务体制机制,加强人才大数据建设,建立人才区块链支撑平台、人才大数据标准规范体系和安全管理平台,提升人才服务业的精准服务能力。 -/
def norm_0935029951d5_60 : Norm := ⟨"人力资源社会保障部门", "建立健全人力资源服务体制机制,加强人才大数据建设,建立人才区块链支撑平台、人才大数据标准规范体系和安全管理平台,提升人才服务业的精准服务能力", .require⟩
theorem cases_0935029951d5_60 : Cases norm_0935029951d5_60 .aligned .opposed := obligation _ _

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
-/
/- 原文节选　第十条　单位应当到市管理中心办理缴存登记，并及时为本单位职工办理住房公积金账户设立手续。 -/
def norm_ed219cc9e0fa_10 : Norm := ⟨"单位", "到市管理中心办理缴存登记，并及时为本单位职工办理住房公积金账户设立手续", .require⟩
theorem cases_ed219cc9e0fa_10 : Cases norm_ed219cc9e0fa_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　单位应当定期公布住房公积金缴存情况，接受工会组织的监督。 -/
def norm_ed219cc9e0fa_36 : Norm := ⟨"单位", "定期公布住房公积金缴存情况，接受工会组织的监督", .require⟩
theorem cases_ed219cc9e0fa_36 : Cases norm_ed219cc9e0fa_36 .aligned .opposed := obligation _ _

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
-/
/- 原文节选　第六条　各级人民政府及其有关部门应当编制古树名木目录，发掘古树名木的历史和文化内涵，加强对古树名木保护的宣传教育，普及保护知识，鼓励和支持基层群众性自治组织、新闻媒体、林业企业事业单位、志愿者等开展古树名木资源保护宣传活动。 -/
def norm_9f8125b16bc6_6 : Norm := ⟨"各级人民政府及其有关部门", "编制古树名木目录，发掘古树名木的历史和文化内涵，加强对古树名木保护的宣传教育，普及保护知识，鼓励和支持基层群众性自治组织、新闻媒体、林业企业事业单位、志愿者等开展古树名木资源保护宣传活动", .require⟩
theorem cases_9f8125b16bc6_6 : Cases norm_9f8125b16bc6_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市古树名木保护主管部门应当定期组织专家对古树名木进行普查鉴定，依法报请确认备案后，建立古树名木名录，报市人民政府公布。 -/
def norm_9f8125b16bc6_9 : Norm := ⟨"市古树名木保护主管部门", "定期组织专家对古树名木进行普查鉴定，依法报请确认备案后，建立古树名木名录，报市人民政府公布", .require⟩
theorem cases_9f8125b16bc6_9 : Cases norm_9f8125b16bc6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　古树名木保护主管部门应当对古树名木按照保护等级划定相应保护范围。 -/
def norm_9f8125b16bc6_15 : Norm := ⟨"古树名木保护主管部门", "对古树名木按照保护等级划定相应保护范围", .require⟩
theorem cases_9f8125b16bc6_15 : Cases norm_9f8125b16bc6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　古树名木保护主管部门应当建立举报制度，公布投诉举报受理途径，对公众举报的损害古树名木的违法行为及时调查处理。 -/
def norm_9f8125b16bc6_20 : Norm := ⟨"古树名木保护主管部门", "建立举报制度，公布投诉举报受理途径，对公众举报的损害古树名木的违法行为及时调查处理", .require⟩
theorem cases_9f8125b16bc6_20 : Cases norm_9f8125b16bc6_20 .aligned .opposed := obligation _ _

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
-/
/- 原文节选　第十三条　地方铁路产权单位不得擅自拆除铁路专用线和专用铁路相关共用路段的线路、运输设施、设备。 -/
def norm_cb0a7a86f671_13 : Norm := ⟨"地方铁路产权单位", "擅自拆除铁路专用线和专用铁路相关共用路段的线路、运输设施、设备", .forbid⟩
theorem cases_cb0a7a86f671_13 : Cases norm_cb0a7a86f671_13 .opposed .aligned := prohibition _ _

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
-/
/- 原文节选　第十六条　本市各级人民政府应当依据近期建设规划，结合年度投资计划和年度土地供应计划，制定年度建设计划，并将年度建设计划的完成情况作为政府工作报告的内容向本级人民代表大会报告。 -/
def norm_57c46b0142f8_16 : Norm := ⟨"本市各级人民政府", "依据近期建设规划，结合年度投资计划和年度土地供应计划，制定年度建设计划，并将年度建设计划的完成情况作为政府工作报告的内容向本级人民代表大会报告", .require⟩
theorem cases_57c46b0142f8_16 : Cases norm_57c46b0142f8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城乡规划主管部门应当依据控制性详细规划、国家有关标准和技术规范的强制性内容，依法确定建设地块的规划条件（图则）。 -/
def norm_57c46b0142f8_28 : Norm := ⟨"城乡规划主管部门", "依据控制性详细规划、国家有关标准和技术规范的强制性内容，依法确定建设地块的规划条件（图则）", .require⟩
theorem cases_57c46b0142f8_28 : Cases norm_57c46b0142f8_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　本市各级人民政府以及城乡规划主管部门应当每年对本行政区域内城乡规划的编制、审批、实施、修改等情况进行监督检查和自检自查。 -/
def norm_57c46b0142f8_45 : Norm := ⟨"本市各级人民政府以及城乡规划主管部门", "每年对本行政区域内城乡规划的编制、审批、实施、修改等情况进行监督检查和自检自查", .require⟩
theorem cases_57c46b0142f8_45 : Cases norm_57c46b0142f8_45 .aligned .opposed := obligation _ _

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
-/
/- 原文节选　第二十四条　市人民政府应当建立政府热费救助补贴制度，专项用于城乡低保家庭、低保边缘家庭、分散供养特困人员、孤儿（事实无抚养儿童）和其他困难居民。 -/
def norm_320040013689_24 : Norm := ⟨"市人民政府", "建立政府热费救助补贴制度，专项用于城乡低保家庭、低保边缘家庭、分散供养特困人员、孤儿（事实无抚养儿童）和其他困难居民", .require⟩
theorem cases_320040013689_24 : Cases norm_320040013689_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热行政主管部门应当建立供用热举报和投诉制度，公布举报电话和电子信箱，接受举报和投诉。 -/
def norm_320040013689_33 : Norm := ⟨"供热行政主管部门", "建立供用热举报和投诉制度，公布举报电话和电子信箱，接受举报和投诉", .require⟩
theorem cases_320040013689_33 : Cases norm_320040013689_33 .aligned .opposed := obligation _ _

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
-/
/- 原文节选　第九条　任何单位和个人不得在城市道路两侧新建实体围墙。 -/
def norm_04c0d6be4552_9 : Norm := ⟨"任何单位和个人", "在城市道路两侧新建实体围墙", .forbid⟩
theorem cases_04c0d6be4552_9 : Cases norm_04c0d6be4552_9 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　任何单位和个人不得侵占、破坏和随意拆除、移动公共厕所、垃圾箱、垃圾转运站、公共卫生箱等环境卫生设施。 -/
def norm_04c0d6be4552_35 : Norm := ⟨"任何单位和个人", "侵占、破坏和随意拆除、移动公共厕所、垃圾箱、垃圾转运站、公共卫生箱等环境卫生设施", .forbid⟩
theorem cases_04c0d6be4552_35 : Cases norm_04c0d6be4552_35 .opposed .aligned := prohibition _ _

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
-/
/- 原文节选　第二十七条　房产交易当事人必须依法签订交易契约或合同，并持交易契约或合同文本向房产行政主管部门及其他有关部门申请办理登记手续。 -/
def norm_0b7d940cc60a_27 : Norm := ⟨"房产交易当事人", "依法签订交易契约或合同，并持交易契约或合同文本向房产行政主管部门及其他有关部门申请办理登记手续", .require⟩
theorem cases_0b7d940cc60a_27 : Cases norm_0b7d940cc60a_27 .aligned .opposed := obligation _ _

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
-/
/- 原文节选　第五条　市人民政府应当组织有关部门开展城市道路设施普查，建立设施信息动态更新机制，全面掌握现状底数和管养状况，建立统一的地下管线信息数据库，推进城市道路设施智能化建设和改造。 -/
def norm_b94fc1686d07_5 : Norm := ⟨"市人民政府", "组织有关部门开展城市道路设施普查，建立设施信息动态更新机制，全面掌握现状底数和管养状况，建立统一的地下管线信息数据库，推进城市道路设施智能化建设和改造", .require⟩
theorem cases_b94fc1686d07_5 : Cases norm_b94fc1686d07_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　挖掘单位应当按照道路挖掘许可批准的位置、面积、期限挖掘城市道路。 -/
def norm_b94fc1686d07_11 : Norm := ⟨"挖掘单位", "按照道路挖掘许可批准的位置、面积、期限挖掘城市道路", .require⟩
theorem cases_b94fc1686d07_11 : Cases norm_b94fc1686d07_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公安交通管理部门应当加强对挖掘城市道路的交通安全监督检查。 -/
def norm_b94fc1686d07_23 : Norm := ⟨"公安交通管理部门", "加强对挖掘城市道路的交通安全监督检查", .require⟩
theorem cases_b94fc1686d07_23 : Cases norm_b94fc1686d07_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市政管理部门应当对道路挖掘、修复实行监督管理。 -/
def norm_b94fc1686d07_24 : Norm := ⟨"市政管理部门", "对道路挖掘、修复实行监督管理", .require⟩
theorem cases_b94fc1686d07_24 : Cases norm_b94fc1686d07_24 .aligned .opposed := obligation _ _

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
-/
/- 原文节选　第十七条　燃气经营者应当具备符合国家规定的应急储气能力，承担燃气应急储备责任和调峰供气责任。 -/
def norm_8474f0cee302_17 : Norm := ⟨"燃气经营者", "具备符合国家规定的应急储气能力，承担燃气应急储备责任和调峰供气责任", .require⟩
theorem cases_8474f0cee302_17 : Cases norm_8474f0cee302_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　管道燃气经营者应当按照国家、省、市有关规定依法取得管道燃气特许经营权。 -/
def norm_8474f0cee302_22 : Norm := ⟨"管道燃气经营者", "按照国家、省、市有关规定依法取得管道燃气特许经营权", .require⟩
theorem cases_8474f0cee302_22 : Cases norm_8474f0cee302_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　燃气管理部门应当根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估。 -/
def norm_8474f0cee302_23 : Norm := ⟨"燃气管理部门", "根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估", .require⟩
theorem cases_8474f0cee302_23 : Cases norm_8474f0cee302_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　燃气经营者应当公示业务流程、服务承诺、收费标准、服务热线和抢险抢修电话等信息，建立二十四小时专人值班制度，设置综合服务网点，配备与经营规模相适应的服务人员，并按照国家燃气服务标准提供服务。 -/
def norm_8474f0cee302_25 : Norm := ⟨"燃气经营者", "公示业务流程、服务承诺、收费标准、服务热线和抢险抢修电话等信息，建立二十四小时专人值班制度，设置综合服务网点，配备与经营规模相适应的服务人员，并按照国家燃气服务标准提供服务", .require⟩
theorem cases_8474f0cee302_25 : Cases norm_8474f0cee302_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　瓶装燃气经营者应当对气瓶至配套的减压阀、自动切断阀承担检查、运行、维护、抢修和更新改造的责任。 -/
def norm_8474f0cee302_28 : Norm := ⟨"瓶装燃气经营者", "对气瓶至配套的减压阀、自动切断阀承担检查、运行、维护、抢修和更新改造的责任", .require⟩
theorem cases_8474f0cee302_28 : Cases norm_8474f0cee302_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　瓶装燃气经营者应当建立瓶装燃气智能管理系统，对气瓶进行动态溯源，实现气瓶在流通环节全跟踪管理。 -/
def norm_8474f0cee302_30 : Norm := ⟨"瓶装燃气经营者", "建立瓶装燃气智能管理系统，对气瓶进行动态溯源，实现气瓶在流通环节全跟踪管理", .require⟩
theorem cases_8474f0cee302_30 : Cases norm_8474f0cee302_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营者应当按照国家燃气相关技术规范要求，采取多种形式开展燃气安全用气的宣传，指导燃气用户安全用气、节约用气。 -/
def norm_8474f0cee302_36 : Norm := ⟨"燃气经营者", "按照国家燃气相关技术规范要求，采取多种形式开展燃气安全用气的宣传，指导燃气用户安全用气、节约用气", .require⟩
theorem cases_8474f0cee302_36 : Cases norm_8474f0cee302_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市场监管部门应当加强对本市销售燃气燃烧器具、燃气泄漏报警装置、燃气自动切断装置产品的监管。 -/
def norm_8474f0cee302_44 : Norm := ⟨"市场监管部门", "加强对本市销售燃气燃烧器具、燃气泄漏报警装置、燃气自动切断装置产品的监管", .require⟩
theorem cases_8474f0cee302_44 : Cases norm_8474f0cee302_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　燃气经营者应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离、防冻等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_8474f0cee302_46 : Norm := ⟨"燃气经营者", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离、防冻等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_8474f0cee302_46 : Cases norm_8474f0cee302_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　燃气经营者应当加强安全生产管理，承担安全生产主体责任，建立安全管理制度，按照规定设置安全管理机构、配备安全管理人员，保证安全生产投入，定期对职工进行安全教育和培训。 -/
def norm_8474f0cee302_51 : Norm := ⟨"燃气经营者", "加强安全生产管理，承担安全生产主体责任，建立安全管理制度，按照规定设置安全管理机构、配备安全管理人员，保证安全生产投入，定期对职工进行安全教育和培训", .require⟩
theorem cases_8474f0cee302_51 : Cases norm_8474f0cee302_51 .aligned .opposed := obligation _ _

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
-/
/- 原文节选　第二十五条　任何单位和个人不得擅自占用绿地。 -/
def norm_b6151985deb4_25 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_b6151985deb4_25 : Cases norm_b6151985deb4_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自在城镇公园绿地内开设商业、服务摊点。 -/
def norm_b6151985deb4_26 : Norm := ⟨"任何单位和个人", "擅自在城镇公园绿地内开设商业、服务摊点", .forbid⟩
theorem cases_b6151985deb4_26 : Cases norm_b6151985deb4_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自移植、砍伐树木。 -/
def norm_b6151985deb4_28 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐树木", .forbid⟩
theorem cases_b6151985deb4_28 : Cases norm_b6151985deb4_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　城镇绿化行政主管部门应当加强绿化植物的检疫和有害生物防治，建立有害生物疫情监测预报网络。 -/
def norm_b6151985deb4_36 : Norm := ⟨"城镇绿化行政主管部门", "加强绿化植物的检疫和有害生物防治，建立有害生物疫情监测预报网络", .require⟩
theorem cases_b6151985deb4_36 : Cases norm_b6151985deb4_36 .aligned .opposed := obligation _ _

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
-/
/- 原文节选　第八条　企业事业单位和其他生产经营者应当履行防治扬尘污染的法定义务，执行国家和省规定的扬尘污染物排放和控制标准，采取措施防治生产经营或者其他活动对大气环境造成的污染。 -/
def norm_d40a66d9fc36_8 : Norm := ⟨"企业事业单位和其他生产经营者", "履行防治扬尘污染的法定义务，执行国家和省规定的扬尘污染物排放和控制标准，采取措施防治生产经营或者其他活动对大气环境造成的污染", .require⟩
theorem cases_d40a66d9fc36_8 : Cases norm_d40a66d9fc36_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市生态环境主管部门应当会同有关部门制定扬尘污染防治总体方案，并报市人民政府批准后组织实施。 -/
def norm_d40a66d9fc36_9 : Norm := ⟨"市生态环境主管部门", "会同有关部门制定扬尘污染防治总体方案，并报市人民政府批准后组织实施", .require⟩
theorem cases_d40a66d9fc36_9 : Cases norm_d40a66d9fc36_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　生态环境主管部门应当建立扬尘污染环境监控制度和扬尘污染环境监测网络，定期公布扬尘污染状况的信息。 -/
def norm_d40a66d9fc36_10 : Norm := ⟨"生态环境主管部门", "建立扬尘污染环境监控制度和扬尘污染环境监测网络，定期公布扬尘污染状况的信息", .require⟩
theorem cases_d40a66d9fc36_10 : Cases norm_d40a66d9fc36_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，依法对容易产生扬尘污染的企业事业单位和其他生产经营者进行现场检查。 -/
def norm_d40a66d9fc36_13 : Norm := ⟨"生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度，依法对容易产生扬尘污染的企业事业单位和其他生产经营者进行现场检查", .require⟩
theorem cases_d40a66d9fc36_13 : Cases norm_d40a66d9fc36_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门和其他负有监督管理职责的部门应当鼓励全社会积极参与扬尘污染防治工作，公布统一的举报电话、电子信箱等，保证举报渠道畅通。 -/
def norm_d40a66d9fc36_15 : Norm := ⟨"生态环境主管部门和其他负有监督管理职责的部门", "鼓励全社会积极参与扬尘污染防治工作，公布统一的举报电话、电子信箱等，保证举报渠道畅通", .require⟩
theorem cases_d40a66d9fc36_15 : Cases norm_d40a66d9fc36_15 .aligned .opposed := obligation _ _

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
-/
/- 原文节选　第十条　市科学技术管理部门应当对当事人所提交的技术合同文本以及其他相关材料进行审查和认定登记。 -/
def norm_2b88db53c693_10 : Norm := ⟨"市科学技术管理部门", "对当事人所提交的技术合同文本以及其他相关材料进行审查和认定登记", .require⟩
theorem cases_2b88db53c693_10 : Cases norm_2b88db53c693_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市科学技术管理部门应当将技术市场管理服务职责、执法依据、办事程序等向社会公示，并建立投诉举报制度，接受社会和群众监督。 -/
def norm_2b88db53c693_26 : Norm := ⟨"市科学技术管理部门", "将技术市场管理服务职责、执法依据、办事程序等向社会公示，并建立投诉举报制度，接受社会和群众监督", .require⟩
theorem cases_2b88db53c693_26 : Cases norm_2b88db53c693_26 .aligned .opposed := obligation _ _

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
-/
/- 原文节选　第十九条　热线主管部门应当建立健全诉求督办制度，通过督办单、专题协调会、约谈提醒等方式，督促承办单位落实诉求办理工作。 -/
def norm_91d11344c4e4_19 : Norm := ⟨"热线主管部门", "建立健全诉求督办制度，通过督办单、专题协调会、约谈提醒等方式，督促承办单位落实诉求办理工作", .require⟩
theorem cases_91d11344c4e4_19 : Cases norm_91d11344c4e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市热线主管部门应当建立健全热线工作考评机制，加强对考核评价结果的综合运用。 -/
def norm_91d11344c4e4_21 : Norm := ⟨"市热线主管部门", "建立健全热线工作考评机制，加强对考核评价结果的综合运用", .require⟩
theorem cases_91d11344c4e4_21 : Cases norm_91d11344c4e4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　诉求办理工作相关人员应当依法履职、秉公用权、廉洁从政从业、遵守道德操守，根据有关规定，接受监察机关的监督检查。 -/
def norm_91d11344c4e4_23 : Norm := ⟨"诉求办理工作相关人员", "依法履职、秉公用权、廉洁从政从业、遵守道德操守，根据有关规定，接受监察机关的监督检查", .require⟩
theorem cases_91d11344c4e4_23 : Cases norm_91d11344c4e4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　热线工作机构应当建立完善知识库更新机制，做好知识库的归集、运行、管理和维护。 -/
def norm_91d11344c4e4_24 : Norm := ⟨"热线工作机构", "建立完善知识库更新机制，做好知识库的归集、运行、管理和维护", .require⟩
theorem cases_91d11344c4e4_24 : Cases norm_91d11344c4e4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　热线主管部门应当定期对诉求及其办理情况进行统计分析，建立健全热线与行政执法监督的信息共享工作机制，对公众反映强烈、关注度高的热点问题进行分析并提出预警、建议，及时向本级政府及其有关部门通报，为部门履行职责、事中事后监管、共性问题处置以及科学决策提供数据支撑。 -/
def norm_91d11344c4e4_25 : Norm := ⟨"热线主管部门", "定期对诉求及其办理情况进行统计分析，建立健全热线与行政执法监督的信息共享工作机制，对公众反映强烈、关注度高的热点问题进行分析并提出预警、建议，及时向本级政府及其有关部门通报，为部门履行职责、事中事后监管、共性问题处置以及科学决策提供数据支撑", .require⟩
theorem cases_91d11344c4e4_25 : Cases norm_91d11344c4e4_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　热线主管部门应当会同有关部门建立健全诉求信息安全制度，落实信息安全和保密责任，依法保护国家秘密、工作秘密、商业秘密、个人隐私、个人信息，加强业务系统访问查询、共享信息使用的全过程安全管理。 -/
def norm_91d11344c4e4_26 : Norm := ⟨"热线主管部门", "会同有关部门建立健全诉求信息安全制度，落实信息安全和保密责任，依法保护国家秘密、工作秘密、商业秘密、个人隐私、个人信息，加强业务系统访问查询、共享信息使用的全过程安全管理", .require⟩
theorem cases_91d11344c4e4_26 : Cases norm_91d11344c4e4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　热线工作机构应当加强热线工作队伍建设，通过组织分级分类培训、跟岗学习、工作指导交流、经验总结推广等方式，提升热线工作人员的业务素质和工作能力。 -/
def norm_91d11344c4e4_27 : Norm := ⟨"热线工作机构", "加强热线工作队伍建设，通过组织分级分类培训、跟岗学习、工作指导交流、经验总结推广等方式，提升热线工作人员的业务素质和工作能力", .require⟩
theorem cases_91d11344c4e4_27 : Cases norm_91d11344c4e4_27 .aligned .opposed := obligation _ _

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
-/
/- 原文节选　第七条　公民应当自觉践行社会主义核心价值观，遵守社会公德、职业道德、家庭美德、个人品德，不断提升道德素质和文明素养。 -/
def norm_b1296230f444_7 : Norm := ⟨"公民", "自觉践行社会主义核心价值观，遵守社会公德、职业道德、家庭美德、个人品德，不断提升道德素质和文明素养", .require⟩
theorem cases_b1296230f444_7 : Cases norm_b1296230f444_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市精神文明建设指导委员会应当确定年度社会文明促进主题，市精神文明建设指导委员会办事部门制定相应的工作计划并组织实施。 -/
def norm_b1296230f444_31 : Norm := ⟨"市精神文明建设指导委员会", "确定年度社会文明促进主题，市精神文明建设指导委员会办事部门制定相应的工作计划并组织实施", .require⟩
theorem cases_b1296230f444_31 : Cases norm_b1296230f444_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　教育行政管理部门和教育机构应当将文明行为规范纳入教育、教学内容，培养未成年人文明习惯和文明风气。 -/
def norm_b1296230f444_34 : Norm := ⟨"教育行政管理部门和教育机构", "将文明行为规范纳入教育、教学内容，培养未成年人文明习惯和文明风气", .require⟩
theorem cases_b1296230f444_34 : Cases norm_b1296230f444_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　卫生健康行政管理部门和医疗卫生机构应当将文明行医纳入医疗管理工作规范，加强医护人员职业道德建设，维护文明就医秩序。 -/
def norm_b1296230f444_35 : Norm := ⟨"卫生健康行政管理部门和医疗卫生机构", "将文明行医纳入医疗管理工作规范，加强医护人员职业道德建设，维护文明就医秩序", .require⟩
theorem cases_b1296230f444_35 : Cases norm_b1296230f444_35 .aligned .opposed := obligation _ _

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
-/
/- 原文节选　第三十条　学校应当在教育部门、气象主管机构的指导下，将气象灾害防御知识纳入安全教育内容，制定恶劣天气停课等应急预案，定期开展气象灾害防御知识宣传、应急演练等活动，培养和提高教职员工、学生的气象灾害防范意识，提高避险、避灾、自救、互救的应急能力。 -/
def norm_7edc535ebdf6_30 : Norm := ⟨"学校", "在教育部门、气象主管机构的指导下，将气象灾害防御知识纳入安全教育内容，制定恶劣天气停课等应急预案，定期开展气象灾害防御知识宣传、应急演练等活动，培养和提高教职员工、学生的气象灾害防范意识，提高避险、避灾、自救、互救的应急能力", .require⟩
theorem cases_7edc535ebdf6_30 : Cases norm_7edc535ebdf6_30 .aligned .opposed := obligation _ _

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
-/
/- 原文节选　第十一条　物业服务行业协会应当加强行业自律，规范服务行为，加强物业服务行业人员培训，促进物业服务企业诚信经营，开展行业守信激励和失信惩戒，推动行业健康有序发展。 -/
def norm_88c5a80c8c16_11 : Norm := ⟨"物业服务行业协会", "加强行业自律，规范服务行为，加强物业服务行业人员培训，促进物业服务企业诚信经营，开展行业守信激励和失信惩戒，推动行业健康有序发展", .require⟩
theorem cases_88c5a80c8c16_11 : Cases norm_88c5a80c8c16_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设单位应当按照国家、省规定的物业保修范围和保修期限，承担保修责任。 -/
def norm_88c5a80c8c16_39 : Norm := ⟨"建设单位", "按照国家、省规定的物业保修范围和保修期限，承担保修责任", .require⟩
theorem cases_88c5a80c8c16_39 : Cases norm_88c5a80c8c16_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　物业服务企业应当健全业主共有部分的管理养护制度，按照物业服务合同约定和国家有关物业服务标准和规范提供服务，加强物业共用部位、共用设施设备运行状况的日常检查，并做好记录。 -/
def norm_88c5a80c8c16_40 : Norm := ⟨"物业服务企业", "健全业主共有部分的管理养护制度，按照物业服务合同约定和国家有关物业服务标准和规范提供服务，加强物业共用部位、共用设施设备运行状况的日常检查，并做好记录", .require⟩
theorem cases_88c5a80c8c16_40 : Cases norm_88c5a80c8c16_40 .aligned .opposed := obligation _ _

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
-/
/- 原文节选　第六条　市人民政府应当加强对生活垃圾分类管理工作的领导，建立健全生活垃圾分类管理工作协调机制，将生活垃圾分类管理工作纳入国民经济和社会发展规划，确定生活垃圾分类管理目标，统筹设施规划布局，制定促进生活垃圾减量化、资源化、无害化的政策和措施，保障生活垃圾分类管理工作的资金投入。 -/
def norm_6b4fdfd03549_6 : Norm := ⟨"市人民政府", "加强对生活垃圾分类管理工作的领导，建立健全生活垃圾分类管理工作协调机制，将生活垃圾分类管理工作纳入国民经济和社会发展规划，确定生活垃圾分类管理目标，统筹设施规划布局，制定促进生活垃圾减量化、资源化、无害化的政策和措施，保障生活垃圾分类管理工作的资金投入", .require⟩
theorem cases_6b4fdfd03549_6 : Cases norm_6b4fdfd03549_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县（市）区人民政府应当结合经济社会发展实际情况和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处理分类管理模式。 -/
def norm_6b4fdfd03549_8 : Norm := ⟨"县（市）区人民政府", "结合经济社会发展实际情况和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处理分类管理模式", .require⟩
theorem cases_6b4fdfd03549_8 : Cases norm_6b4fdfd03549_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市环境卫生主管部门应当会同有关部门，按照便民、环保、经济、高效的原则，组织制定建设工程配套生活垃圾分类设施建设规范，并向社会公布。 -/
def norm_6b4fdfd03549_14 : Norm := ⟨"市环境卫生主管部门", "会同有关部门，按照便民、环保、经济、高效的原则，组织制定建设工程配套生活垃圾分类设施建设规范，并向社会公布", .require⟩
theorem cases_6b4fdfd03549_14 : Cases norm_6b4fdfd03549_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处理设施、场所。 -/
def norm_6b4fdfd03549_16 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处理设施、场所", .forbid⟩
theorem cases_6b4fdfd03549_16 : Cases norm_6b4fdfd03549_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　市环境卫生主管部门应当制定本市生活垃圾分类规范，明确生活垃圾分类标准、标识、投放规则等内容，并向社会公布。 -/
def norm_6b4fdfd03549_23 : Norm := ⟨"市环境卫生主管部门", "制定本市生活垃圾分类规范，明确生活垃圾分类标准、标识、投放规则等内容，并向社会公布", .require⟩
theorem cases_6b4fdfd03549_23 : Cases norm_6b4fdfd03549_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人应当依法在指定的地点分类投放生活垃圾。 -/
def norm_6b4fdfd03549_24 : Norm := ⟨"任何单位和个人", "依法在指定的地点分类投放生活垃圾", .require⟩
theorem cases_6b4fdfd03549_24 : Cases norm_6b4fdfd03549_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　生态环境主管部门应当按照有关规定对生活垃圾集中转运设施、终端处理设施以及生活垃圾分类处理企业进行监督管理，对产生的废水、废气、废渣、噪声等排放情况进行监测，并按规定向社会公布监测信息。 -/
def norm_6b4fdfd03549_35 : Norm := ⟨"生态环境主管部门", "按照有关规定对生活垃圾集中转运设施、终端处理设施以及生活垃圾分类处理企业进行监督管理，对产生的废水、废气、废渣、噪声等排放情况进行监测，并按规定向社会公布监测信息", .require⟩
theorem cases_6b4fdfd03549_35 : Cases norm_6b4fdfd03549_35 .aligned .opposed := obligation _ _

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
-/
/- 原文节选　第九条　矿产资源行政主管部门应当依据国家、省和矿产资源规划的有关规定，编制铁、菱镁、滑石、玉石等矿种的专项规划，对相关矿种的勘查、开发利用、矿山地质环境保护与土地复垦作出具体安排，明确发展思路、工作布局、重要举措和政策导向。 -/
def norm_4e0bb8463de4_9 : Norm := ⟨"矿产资源行政主管部门", "依据国家、省和矿产资源规划的有关规定，编制铁、菱镁、滑石、玉石等矿种的专项规划，对相关矿种的勘查、开发利用、矿山地质环境保护与土地复垦作出具体安排，明确发展思路、工作布局、重要举措和政策导向", .require⟩
theorem cases_4e0bb8463de4_9 : Cases norm_4e0bb8463de4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　采矿权人应当按照国家有关规定，建立健全开发利用和保护矿产资源的各项规章制度，采取合理的开采顺序、采矿方法和选矿工艺。 -/
def norm_4e0bb8463de4_16 : Norm := ⟨"采矿权人", "按照国家有关规定，建立健全开发利用和保护矿产资源的各项规章制度，采取合理的开采顺序、采矿方法和选矿工艺", .require⟩
theorem cases_4e0bb8463de4_16 : Cases norm_4e0bb8463de4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　矿山企业应当将矿山地质环境恢复治理情况作为矿山企业信息社会公示的重要内容和抽检内容。 -/
def norm_4e0bb8463de4_23 : Norm := ⟨"矿山企业", "将矿山地质环境恢复治理情况作为矿山企业信息社会公示的重要内容和抽检内容", .require⟩
theorem cases_4e0bb8463de4_23 : Cases norm_4e0bb8463de4_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　探矿权人应当按照勘查设计或者勘查实施方案施工，对勘查矿产资源遗留的钻孔、探井、探槽、巷道在停止使用前进行回填、封闭，对形成的危岩、危坡进行恢复治理，消除安全隐患。 -/
def norm_4e0bb8463de4_24 : Norm := ⟨"探矿权人", "按照勘查设计或者勘查实施方案施工，对勘查矿产资源遗留的钻孔、探井、探槽、巷道在停止使用前进行回填、封闭，对形成的危岩、危坡进行恢复治理，消除安全隐患", .require⟩
theorem cases_4e0bb8463de4_24 : Cases norm_4e0bb8463de4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　采矿权人应当按照国家有关规定妥善处置开采活动中产生的废气、废水、废渣和废石。 -/
def norm_4e0bb8463de4_25 : Norm := ⟨"采矿权人", "按照国家有关规定妥善处置开采活动中产生的废气、废水、废渣和废石", .require⟩
theorem cases_4e0bb8463de4_25 : Cases norm_4e0bb8463de4_25 .aligned .opposed := obligation _ _

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
-/
/- 原文节选　第五条　市人民政府应当加强对矿山地质环境治理恢复工作的统一领导和督促检查。 -/
def norm_cab53316512f_5 : Norm := ⟨"市人民政府", "加强对矿山地质环境治理恢复工作的统一领导和督促检查", .require⟩
theorem cases_cab53316512f_5 : Cases norm_cab53316512f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采矿权人应当严格执行经批准的矿山地质环境保护与土地复垦方案。 -/
def norm_cab53316512f_14 : Norm := ⟨"采矿权人", "严格执行经批准的矿山地质环境保护与土地复垦方案", .require⟩
theorem cases_cab53316512f_14 : Cases norm_cab53316512f_14 .aligned .opposed := obligation _ _

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
-/
/- 原文节选　第六条　矿山企业应当制定年度矿山扬尘治理工作方案，建立管理机制，实施常态化管理。 -/
def norm_4ef32c379922_6 : Norm := ⟨"矿山企业", "制定年度矿山扬尘治理工作方案，建立管理机制，实施常态化管理", .require⟩
theorem cases_4ef32c379922_6 : Cases norm_4ef32c379922_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　矿山企业应当在矿区外侧明显位置设置扬尘污染监督信息牌，公示矿山所属单位名称、责任人、扬尘污染防治措施和投诉电话等信息，自觉接受社会监督。 -/
def norm_4ef32c379922_7 : Norm := ⟨"矿山企业", "在矿区外侧明显位置设置扬尘污染监督信息牌，公示矿山所属单位名称、责任人、扬尘污染防治措施和投诉电话等信息，自觉接受社会监督", .require⟩
theorem cases_4ef32c379922_7 : Cases norm_4ef32c379922_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市生态环境主管部门应当会同市气象主管部门制定影响矿山扬尘污染防治的特殊气象条件提示信息发布机制，并及时发布矿山扬尘工作提示信息。 -/
def norm_4ef32c379922_11 : Norm := ⟨"市生态环境主管部门", "会同市气象主管部门制定影响矿山扬尘污染防治的特殊气象条件提示信息发布机制，并及时发布矿山扬尘工作提示信息", .require⟩
theorem cases_4ef32c379922_11 : Cases norm_4ef32c379922_11 .aligned .opposed := obligation _ _

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
-/
/- 原文节选　第十三条　市人民政府应当开展市级高新技术企业的认定工作，并予以必要的扶持。 -/
def norm_fa3276c16b72_13 : Norm := ⟨"市人民政府", "开展市级高新技术企业的认定工作，并予以必要的扶持", .require⟩
theorem cases_fa3276c16b72_13 : Cases norm_fa3276c16b72_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　国有企业应当建立健全技术创新制度和有利于技术创新的分配制度，完善技术创新的激励约束机制。 -/
def norm_fa3276c16b72_24 : Norm := ⟨"国有企业", "建立健全技术创新制度和有利于技术创新的分配制度，完善技术创新的激励约束机制", .require⟩
theorem cases_fa3276c16b72_24 : Cases norm_fa3276c16b72_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当支持国家农业科技园区及其他重点农业科技园区的建设发展，发挥其在本市农业科技园区中的引领、示范、聚集和辐射作用。 -/
def norm_fa3276c16b72_30 : Norm := ⟨"市人民政府", "支持国家农业科技园区及其他重点农业科技园区的建设发展，发挥其在本市农业科技园区中的引领、示范、聚集和辐射作用", .require⟩
theorem cases_fa3276c16b72_30 : Cases norm_fa3276c16b72_30 .aligned .opposed := obligation _ _

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
-/
/- 原文节选　第四条　各级人民政府应当把节约用水工作纳入国民经济和社会发展规划，建立和健全节约用水社会化服务体系，研制和推广节约用水新技术、新工艺、新设备，鼓励和扶持污水、雨水、中水等非常规水的开发、利用，培育和发展节水型工业、农业和服务业，建立节水型社会。 -/
def norm_28f13bc2917b_4 : Norm := ⟨"各级人民政府", "把节约用水工作纳入国民经济和社会发展规划，建立和健全节约用水社会化服务体系，研制和推广节约用水新技术、新工艺、新设备，鼓励和扶持污水、雨水、中水等非常规水的开发、利用，培育和发展节水型工业、农业和服务业，建立节水型社会", .require⟩
theorem cases_28f13bc2917b_4 : Cases norm_28f13bc2917b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当广泛开展节约用水的宣传教育，提高全民节约用水意识。 -/
def norm_28f13bc2917b_6 : Norm := ⟨"各级人民政府", "广泛开展节约用水的宣传教育，提高全民节约用水意识", .require⟩
theorem cases_28f13bc2917b_6 : Cases norm_28f13bc2917b_6 .aligned .opposed := obligation _ _

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
-/
/- 原文节选　第八条　用能单位应当加强能源计量管理，做好能源消耗原始记录，建立统计台帐，健全能源利用状况分析和能源消耗统计制度，并按照规定向统计和节能主管部门报送能源统计报表。 -/
def norm_8849bf7d82dd_8 : Norm := ⟨"用能单位", "加强能源计量管理，做好能源消耗原始记录，建立统计台帐，健全能源利用状况分析和能源消耗统计制度，并按照规定向统计和节能主管部门报送能源统计报表", .require⟩
theorem cases_8849bf7d82dd_8 : Cases norm_8849bf7d82dd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　用能单位应当按照国家有关规定和节能技术政策，采用节能新技术、新工艺、新产品、新材料，限制或者淘汰能耗高的老旧技术、工艺、设备和材料。 -/
def norm_8849bf7d82dd_10 : Norm := ⟨"用能单位", "按照国家有关规定和节能技术政策，采用节能新技术、新工艺、新产品、新材料，限制或者淘汰能耗高的老旧技术、工艺、设备和材料", .require⟩
theorem cases_8849bf7d82dd_10 : Cases norm_8849bf7d82dd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　节能管理机构应当对非工业生产用能单位的采暖、制冷、空调、电梯、照明等耗能设备实行监测。 -/
def norm_8849bf7d82dd_18 : Norm := ⟨"节能管理机构", "对非工业生产用能单位的采暖、制冷、空调、电梯、照明等耗能设备实行监测", .require⟩
theorem cases_8849bf7d82dd_18 : Cases norm_8849bf7d82dd_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　节能管理机构应当对能源生产经营单位提供的煤、油、气、电等供能技术指标进行监督，保障用能单位使用的能源产品符合国家的技术标准。 -/
def norm_8849bf7d82dd_19 : Norm := ⟨"节能管理机构", "对能源生产经营单位提供的煤、油、气、电等供能技术指标进行监督，保障用能单位使用的能源产品符合国家的技术标准", .require⟩
theorem cases_8849bf7d82dd_19 : Cases norm_8849bf7d82dd_19 .aligned .opposed := obligation _ _

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
-/
/- 原文节选　第七条　风景区内的单位和个人应当遵守经批准的风景名胜区规划，服从规划管理。 -/
def norm_f9b6e26766b2_7 : Norm := ⟨"风景区内的单位和个人", "遵守经批准的风景名胜区规划，服从规划管理", .require⟩
theorem cases_f9b6e26766b2_7 : Cases norm_f9b6e26766b2_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
