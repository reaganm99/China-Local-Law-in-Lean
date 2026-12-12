import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
-/
/- 原文节选　第六条　传统村落所在地村（居）民委员会应当参与传统村落保护发展规划的编制和实施，组织村（居）民会议或者村（居）民代表会议将传统村落保护事项纳入村规民约、居民公约，组织、引导村（居）民参与传统村落保护和利用，协助政府及有关部门开展相关工作。 -/
def norm_da5f5b2408cd_6 : Norm := ⟨"传统村落所在地村（居）民委员会", "参与传统村落保护发展规划的编制和实施，组织村（居）民会议或者村（居）民代表会议将传统村落保护事项纳入村规民约、居民公约，组织、引导村（居）民参与传统村落保护和利用，协助政府及有关部门开展相关工作", .require⟩
theorem cases_da5f5b2408cd_6 : Cases norm_da5f5b2408cd_6 .aligned .opposed := obligation _ _

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
-/
/- 原文节选　第七条　村（居）民委员会应当协助、配合镇、民族乡人民政府开展农村住房建设管理工作。 -/
def norm_3b9c2e28eaf3_7 : Norm := ⟨"村（居）民委员会", "协助、配合镇、民族乡人民政府开展农村住房建设管理工作", .require⟩
theorem cases_3b9c2e28eaf3_7 : Cases norm_3b9c2e28eaf3_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城镇居民不得以购买、交换、抵债或者其他非法形式使用农村宅基地建设住房。 -/
def norm_3b9c2e28eaf3_31 : Norm := ⟨"城镇居民", "以购买、交换、抵债或者其他非法形式使用农村宅基地建设住房", .forbid⟩
theorem cases_3b9c2e28eaf3_31 : Cases norm_3b9c2e28eaf3_31 .opposed .aligned := prohibition _ _

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
-/
/- 原文节选　第十五条　镇（乡）人民政府应当加强农村电动自行车、电动摩托车和电动汽车集中停放和充电场所的消防安全设施建设。 -/
def norm_61f57272cf02_15 : Norm := ⟨"镇（乡）人民政府", "加强农村电动自行车、电动摩托车和电动汽车集中停放和充电场所的消防安全设施建设", .require⟩
theorem cases_61f57272cf02_15 : Cases norm_61f57272cf02_15 .aligned .opposed := obligation _ _

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
-/
/- 原文节选　第四条　市人民政府应当建立健全农村饮用水水源保护评价考核机制，将农村饮用水水源保护工作纳入乡村振兴实绩考核内容。 -/
def norm_8221f45b0d5c_4 : Norm := ⟨"市人民政府", "建立健全农村饮用水水源保护评价考核机制，将农村饮用水水源保护工作纳入乡村振兴实绩考核内容", .require⟩
theorem cases_8221f45b0d5c_4 : Cases norm_8221f45b0d5c_4 .aligned .opposed := obligation _ _

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
-/
/- 原文节选　第十条　市人民代表大会常务委员会法制工作机构应当根据代表议案和建议等方面意见以及论证的情况，根据经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域立法的要求，提出立法规划草案和立法计划草案。 -/
def norm_a8ca1805338b_10 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "根据代表议案和建议等方面意见以及论证的情况，根据经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域立法的要求，提出立法规划草案和立法计划草案", .require⟩
theorem cases_a8ca1805338b_10 : Cases norm_a8ca1805338b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　有关部门和单位应当根据立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作，按时提出地方性法规草案。 -/
def norm_a8ca1805338b_14 : Norm := ⟨"有关部门和单位", "根据立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作，按时提出地方性法规草案", .require⟩
theorem cases_a8ca1805338b_14 : Cases norm_a8ca1805338b_14 .aligned .opposed := obligation _ _

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
-/
/- 原文节选　第二十二条　城市园林绿化行政主管部门应当建立城市绿地数字化管理平台，将城市绿地质量、苗木更新、病虫害防治、养护质量等工作纳入城市绿地数字化平台管理。 -/
def norm_381d4f5ef043_22 : Norm := ⟨"城市园林绿化行政主管部门", "建立城市绿地数字化管理平台，将城市绿地质量、苗木更新、病虫害防治、养护质量等工作纳入城市绿地数字化平台管理", .require⟩
theorem cases_381d4f5ef043_22 : Cases norm_381d4f5ef043_22 .aligned .opposed := obligation _ _

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
-/
/- 原文节选　第十一条　施工单位应当编制建筑垃圾处理方案，采取污染防治措施，报环境卫生行政主管部门备案。 -/
def norm_48c968b262ab_11 : Norm := ⟨"施工单位", "编制建筑垃圾处理方案，采取污染防治措施，报环境卫生行政主管部门备案", .require⟩
theorem cases_48c968b262ab_11 : Cases norm_48c968b262ab_11 .aligned .opposed := obligation _ _

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
-/
/- 原文节选　第十条　公共服务机构应当制定服务标准，明示办事程序，公开服务承诺，落实便民措施，提供文明优质服务。 -/
def norm_f2c5ccbe066d_10 : Norm := ⟨"公共服务机构", "制定服务标准，明示办事程序，公开服务承诺，落实便民措施，提供文明优质服务", .require⟩
theorem cases_f2c5ccbe066d_10 : Cases norm_f2c5ccbe066d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　国家机关工作人员应当模范遵守宪法和法律法规，践行社会主义核心价值观，遵循公序良俗及其他文明行为规范，积极参与社会公德、职业道德和家庭美德建设，树立全心全意为人民服务的宗旨意识，在文明行为促进活动中发挥引领示范作用。 -/
def norm_f2c5ccbe066d_11 : Norm := ⟨"国家机关工作人员", "模范遵守宪法和法律法规，践行社会主义核心价值观，遵循公序良俗及其他文明行为规范，积极参与社会公德、职业道德和家庭美德建设，树立全心全意为人民服务的宗旨意识，在文明行为促进活动中发挥引领示范作用", .require⟩
theorem cases_f2c5ccbe066d_11 : Cases norm_f2c5ccbe066d_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　学校应当把社会主义核心价值观融入校园文化建设，制定校园文明行为规范，加强师德师风建设，开展文明行为教育和实践活动，提升学生文明素养，培育优良校风、教风、学风。 -/
def norm_f2c5ccbe066d_37 : Norm := ⟨"学校", "把社会主义核心价值观融入校园文化建设，制定校园文明行为规范，加强师德师风建设，开展文明行为教育和实践活动，提升学生文明素养，培育优良校风、教风、学风", .require⟩
theorem cases_f2c5ccbe066d_37 : Cases norm_f2c5ccbe066d_37 .aligned .opposed := obligation _ _

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
-/
/- 原文节选　第七条　安全生产监督管理部门应当建立烟花爆竹采购、储存、运输、经营的流向信息管理和烟花爆竹安全管理信息共享制度。 -/
def norm_394524b89665_7 : Norm := ⟨"安全生产监督管理部门", "建立烟花爆竹采购、储存、运输、经营的流向信息管理和烟花爆竹安全管理信息共享制度", .require⟩
theorem cases_394524b89665_7 : Cases norm_394524b89665_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　烟花爆竹相关行业协会应当加强行业自律管理，组织制定并公布行业自律管理制度，加强行业公共安全的自身监督检查,引导烟花爆竹经营者依法经营，宣传燃放烟花爆竹相关规定和安全知识，开展烟花爆竹安全教育培训。 -/
def norm_394524b89665_10 : Norm := ⟨"烟花爆竹相关行业协会", "加强行业自律管理，组织制定并公布行业自律管理制度，加强行业公共安全的自身监督检查,引导烟花爆竹经营者依法经营，宣传燃放烟花爆竹相关规定和安全知识，开展烟花爆竹安全教育培训", .require⟩
theorem cases_394524b89665_10 : Cases norm_394524b89665_10 .aligned .opposed := obligation _ _

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
-/
/- 原文节选　第五条　燃气经营者应当建立健全燃气安全管理制度，加强燃气设施安全检查和维护管理，按照法律法规规定和合同约定向燃气用户提供安全供气服务。 -/
def norm_696130ab9e2d_5 : Norm := ⟨"燃气经营者", "建立健全燃气安全管理制度，加强燃气设施安全检查和维护管理，按照法律法规规定和合同约定向燃气用户提供安全供气服务", .require⟩
theorem cases_696130ab9e2d_5 : Cases norm_696130ab9e2d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　燃气行业协会应当制定燃气行业行为准则和服务规范，加强行业自律管理，引导燃气经营者依法经营。 -/
def norm_696130ab9e2d_6 : Norm := ⟨"燃气行业协会", "制定燃气行业行为准则和服务规范，加强行业自律管理，引导燃气经营者依法经营", .require⟩
theorem cases_696130ab9e2d_6 : Cases norm_696130ab9e2d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　燃气经营者应当按照有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，采取措施及时消除燃气安全事故隐患，确保燃气设施的安全运行。 -/
def norm_696130ab9e2d_13 : Norm := ⟨"燃气经营者", "按照有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，采取措施及时消除燃气安全事故隐患，确保燃气设施的安全运行", .require⟩
theorem cases_696130ab9e2d_13 : Cases norm_696130ab9e2d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得侵占、毁损、擅自拆除、移动燃气设施或者擅自改动市政燃气设施。 -/
def norm_696130ab9e2d_17 : Norm := ⟨"任何单位和个人", "侵占、毁损、擅自拆除、移动燃气设施或者擅自改动市政燃气设施", .forbid⟩
theorem cases_696130ab9e2d_17 : Cases norm_696130ab9e2d_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　市人民政府应当组织燃气管理、交通运输、公安等部门制定瓶装燃气配送服务相关制度，明确配送服务相关安全要求，加强对瓶装燃气配送服务安全的监督管理。 -/
def norm_696130ab9e2d_21 : Norm := ⟨"市人民政府", "组织燃气管理、交通运输、公安等部门制定瓶装燃气配送服务相关制度，明确配送服务相关安全要求，加强对瓶装燃气配送服务安全的监督管理", .require⟩
theorem cases_696130ab9e2d_21 : Cases norm_696130ab9e2d_21 .aligned .opposed := obligation _ _

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
-/
/- 原文节选　第五条　韶关市人民政府及有关行政主管部门应当在其职责范围内对珠玑古巷历史文化资源保护、管理、利用等工作进行指导和监督。 -/
def norm_53ddcadd0308_5 : Norm := ⟨"韶关市人民政府及有关行政主管部门", "在其职责范围内对珠玑古巷历史文化资源保护、管理、利用等工作进行指导和监督", .require⟩
theorem cases_53ddcadd0308_5 : Cases norm_53ddcadd0308_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　南雄市人民政府应当根据实际情况将珠玑古巷历史文化资源保护资金列入本级财政预算，统筹解决珠玑古巷保护、管理、利用中的重大问题。 -/
def norm_53ddcadd0308_6 : Norm := ⟨"南雄市人民政府", "根据实际情况将珠玑古巷历史文化资源保护资金列入本级财政预算，统筹解决珠玑古巷保护、管理、利用中的重大问题", .require⟩
theorem cases_53ddcadd0308_6 : Cases norm_53ddcadd0308_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　南雄市人民政府应当编制珠玑古巷历史文化资源保护规划，按照规定程序报经批准后向社会公布。 -/
def norm_53ddcadd0308_11 : Norm := ⟨"南雄市人民政府", "编制珠玑古巷历史文化资源保护规划，按照规定程序报经批准后向社会公布", .require⟩
theorem cases_53ddcadd0308_11 : Cases norm_53ddcadd0308_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　南雄市人民政府应当建立珠玑古巷历史文化资源保护名录和数字化平台，对珠玑古巷历史文化资源保护对象进行分类分级登记。 -/
def norm_53ddcadd0308_14 : Norm := ⟨"南雄市人民政府", "建立珠玑古巷历史文化资源保护名录和数字化平台，对珠玑古巷历史文化资源保护对象进行分类分级登记", .require⟩
theorem cases_53ddcadd0308_14 : Cases norm_53ddcadd0308_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　南雄市人民政府应当设立珠玑古巷历史文化资源保护资金。 -/
def norm_53ddcadd0308_21 : Norm := ⟨"南雄市人民政府", "设立珠玑古巷历史文化资源保护资金", .require⟩
theorem cases_53ddcadd0308_21 : Cases norm_53ddcadd0308_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　南雄市人民政府应当支持利用珠玑古巷历史文化街区、传统村落、历史建筑、古祠堂等历史文化资源开展文化旅游活动，发展文化旅游产业。 -/
def norm_53ddcadd0308_24 : Norm := ⟨"南雄市人民政府", "支持利用珠玑古巷历史文化街区、传统村落、历史建筑、古祠堂等历史文化资源开展文化旅游活动，发展文化旅游产业", .require⟩
theorem cases_53ddcadd0308_24 : Cases norm_53ddcadd0308_24 .aligned .opposed := obligation _ _

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
-/
/- 原文节选　第十条　市文化行政主管部门应当会同住房和城乡建设行政主管部门、退役军人事务行政主管部门、党史地方志工作机构，制定全市红色资源分类分级认定标准和认定程序，报市人民政府批准。 -/
def norm_6ed8869a1378_10 : Norm := ⟨"市文化行政主管部门", "会同住房和城乡建设行政主管部门、退役军人事务行政主管部门、党史地方志工作机构，制定全市红色资源分类分级认定标准和认定程序，报市人民政府批准", .require⟩
theorem cases_6ed8869a1378_10 : Cases norm_6ed8869a1378_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市文化行政主管部门应当制定红色资源保护标志标准。 -/
def norm_6ed8869a1378_22 : Norm := ⟨"市文化行政主管部门", "制定红色资源保护标志标准", .require⟩
theorem cases_6ed8869a1378_22 : Cases norm_6ed8869a1378_22 .aligned .opposed := obligation _ _

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
-/
/- 原文节选　第八条　各级人民政府应当开展有关法律法规的宣传教育活动，普及野外用火安全和森林防火专业知识。 -/
def norm_3abda6679910_8 : Norm := ⟨"各级人民政府", "开展有关法律法规的宣传教育活动，普及野外用火安全和森林防火专业知识", .require⟩
theorem cases_3abda6679910_8 : Cases norm_3abda6679910_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府应当引导农业经营企业及经营者利用秸秆腐化、氨化等技术综合利用秸秆，并将秸秆利用的技术、设备、项目纳入资金扶持范围。 -/
def norm_3abda6679910_16 : Norm := ⟨"县级人民政府", "引导农业经营企业及经营者利用秸秆腐化、氨化等技术综合利用秸秆，并将秸秆利用的技术、设备、项目纳入资金扶持范围", .require⟩
theorem cases_3abda6679910_16 : Cases norm_3abda6679910_16 .aligned .opposed := obligation _ _

end LocalLaw.Duty
