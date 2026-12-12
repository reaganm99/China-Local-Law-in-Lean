import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
-/
/- 原文节选　第五条　本市各级人民政府应当加强有关法律法规的宣传教育，制定乡村房屋建设管理和农村建筑工匠培训制度，加强对乡镇规划建设管理工作人员和农村建筑工匠的业务培训。 -/
def norm_60a7b5b6846c_5 : Norm := ⟨"本市各级人民政府", "加强有关法律法规的宣传教育，制定乡村房屋建设管理和农村建筑工匠培训制度，加强对乡镇规划建设管理工作人员和农村建筑工匠的业务培训", .require⟩
theorem cases_60a7b5b6846c_5 : Cases norm_60a7b5b6846c_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级人民政府城乡建设主管部门应当按照技术规范和标准，组织编制乡村住房设计通用示范图集，免费提供给农村居民选择使用。 -/
def norm_60a7b5b6846c_15 : Norm := ⟨"县级人民政府城乡建设主管部门", "按照技术规范和标准，组织编制乡村住房设计通用示范图集，免费提供给农村居民选择使用", .require⟩
theorem cases_60a7b5b6846c_15 : Cases norm_60a7b5b6846c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　乡镇人民政府应当加强对乡村房屋建设的管理和监督工作，做到选址、放线和竣工核实到场，确保房屋建设与乡村建设规划许可证和建设用地批准书内容一致。 -/
def norm_60a7b5b6846c_18 : Norm := ⟨"乡镇人民政府", "加强对乡村房屋建设的管理和监督工作，做到选址、放线和竣工核实到场，确保房屋建设与乡村建设规划许可证和建设用地批准书内容一致", .require⟩
theorem cases_60a7b5b6846c_18 : Cases norm_60a7b5b6846c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府有关部门应当加强乡村房屋的管理工作，指导乡镇人民政府落实有关安全监督管理职责。 -/
def norm_60a7b5b6846c_22 : Norm := ⟨"县级以上人民政府有关部门", "加强乡村房屋的管理工作，指导乡镇人民政府落实有关安全监督管理职责", .require⟩
theorem cases_60a7b5b6846c_22 : Cases norm_60a7b5b6846c_22 .aligned .opposed := obligation _ _

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_bb2df585d2b3_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_bb2df585d2b3_5 : Cases norm_bb2df585d2b3_5 .aligned .opposed := obligation _ _

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
-/
/- 原文节选　第三条　本市各级人民政府应当将公园广场事业纳入国民经济和社会发展计划，按照依法批准的土地用途和规划进行建设，严格保护绿线，并为公园和广场的管理提供必要的经费，鼓励社会各方参与，促进公园和广场事业的健康发展。 -/
def norm_d0707bcd21d7_3 : Norm := ⟨"本市各级人民政府", "将公园广场事业纳入国民经济和社会发展计划，按照依法批准的土地用途和规划进行建设，严格保护绿线，并为公园和广场的管理提供必要的经费，鼓励社会各方参与，促进公园和广场事业的健康发展", .require⟩
theorem cases_d0707bcd21d7_3 : Cases norm_d0707bcd21d7_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公园和广场管理机构应当按照有关规定做好防风、防雷、防汛、防火和安全用电等工作。 -/
def norm_d0707bcd21d7_7 : Norm := ⟨"公园和广场管理机构", "按照有关规定做好防风、防雷、防汛、防火和安全用电等工作", .require⟩
theorem cases_d0707bcd21d7_7 : Cases norm_d0707bcd21d7_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公园和广场管理机构应当制定突发事件应急预案，并定期组织演练。 -/
def norm_d0707bcd21d7_8 : Norm := ⟨"公园和广场管理机构", "制定突发事件应急预案，并定期组织演练", .require⟩
theorem cases_d0707bcd21d7_8 : Cases norm_d0707bcd21d7_8 .aligned .opposed := obligation _ _

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
-/
/- 原文节选　第十七条　市人民政府应当按照保护对象分类建立保护名录制度。 -/
def norm_a45f5beba1f6_17 : Norm := ⟨"市人民政府", "按照保护对象分类建立保护名录制度", .require⟩
theorem cases_a45f5beba1f6_17 : Cases norm_a45f5beba1f6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城乡规划行政主管部门应当根据历史建筑维护修缮的需要，组织编制维护修缮计划，经本级人民政府批准后组织实施。 -/
def norm_a45f5beba1f6_25 : Norm := ⟨"城乡规划行政主管部门", "根据历史建筑维护修缮的需要，组织编制维护修缮计划，经本级人民政府批准后组织实施", .require⟩
theorem cases_a45f5beba1f6_25 : Cases norm_a45f5beba1f6_25 .aligned .opposed := obligation _ _

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
-/
/- 原文节选　第七条　县（区）古树名木行政主管部门应当每五年组织一次古树名木普查，对古树名木鉴定、登记、定级、编号、挂牌、建档。 -/
def norm_73df2149e8f0_7 : Norm := ⟨"县（区）古树名木行政主管部门", "每五年组织一次古树名木普查，对古树名木鉴定、登记、定级、编号、挂牌、建档", .require⟩
theorem cases_73df2149e8f0_7 : Cases norm_73df2149e8f0_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县（区）古树名木行政主管部门应当与养护责任人签订养护责任书，并报市古树名木行政主管部门备案。 -/
def norm_73df2149e8f0_9 : Norm := ⟨"县（区）古树名木行政主管部门", "与养护责任人签订养护责任书，并报市古树名木行政主管部门备案", .require⟩
theorem cases_73df2149e8f0_9 : Cases norm_73df2149e8f0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　古树名木行政主管部门应当按有关技术规范和标准划定古树名木的保护范围，并向社会公布。 -/
def norm_73df2149e8f0_11 : Norm := ⟨"古树名木行政主管部门", "按有关技术规范和标准划定古树名木的保护范围，并向社会公布", .require⟩
theorem cases_73df2149e8f0_11 : Cases norm_73df2149e8f0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自移植古树名木。 -/
def norm_73df2149e8f0_16 : Norm := ⟨"任何单位和个人", "擅自移植古树名木", .forbid⟩
theorem cases_73df2149e8f0_16 : Cases norm_73df2149e8f0_16 .opposed .aligned := prohibition _ _

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
-/
/- 原文节选　第五条　各级人民政府应当按照属地管理原则，加强对农贸市场建设管理工作的领导和协调。 -/
def norm_24c5a6cae68f_5 : Norm := ⟨"各级人民政府", "按照属地管理原则，加强对农贸市场建设管理工作的领导和协调", .require⟩
theorem cases_24c5a6cae68f_5 : Cases norm_24c5a6cae68f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理部门应当对农贸市场及其周边市容和环境卫生进行监督管理，加强监管信息化建设，逐步将农贸市场及其周边纳入数字化城管监督范围，实行实时动态监管，依法查处有关违法行为。 -/
def norm_24c5a6cae68f_19 : Norm := ⟨"城市管理部门", "对农贸市场及其周边市容和环境卫生进行监督管理，加强监管信息化建设，逐步将农贸市场及其周边纳入数字化城管监督范围，实行实时动态监管，依法查处有关违法行为", .require⟩
theorem cases_24c5a6cae68f_19 : Cases norm_24c5a6cae68f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业农村部门应当做好重大动物疫情防控工作，对农贸市场动物防疫条件、防疫措施等情况进行监督检查，针对重大动物疫情对市场环境进行监测，依法查处有关违法行为。 -/
def norm_24c5a6cae68f_20 : Norm := ⟨"农业农村部门", "做好重大动物疫情防控工作，对农贸市场动物防疫条件、防疫措施等情况进行监督检查，针对重大动物疫情对市场环境进行监测，依法查处有关违法行为", .require⟩
theorem cases_24c5a6cae68f_20 : Cases norm_24c5a6cae68f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　卫生健康部门应当对农贸市场开展病媒生物预防控制工作进行监督管理和技术指导，依法查处有关违法行为。 -/
def norm_24c5a6cae68f_21 : Norm := ⟨"卫生健康部门", "对农贸市场开展病媒生物预防控制工作进行监督管理和技术指导，依法查处有关违法行为", .require⟩
theorem cases_24c5a6cae68f_21 : Cases norm_24c5a6cae68f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安机关应当对农贸市场及其周边治安秩序、农贸市场周边道路停车行为进行监督管理，依法查处有关违法行为。 -/
def norm_24c5a6cae68f_22 : Norm := ⟨"公安机关", "对农贸市场及其周边治安秩序、农贸市场周边道路停车行为进行监督管理，依法查处有关违法行为", .require⟩
theorem cases_24c5a6cae68f_22 : Cases norm_24c5a6cae68f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　应急管理部门应当会同有关部门对农贸市场遵守安全生产等法律、法规情况进行监督检查，依法查处有关违法行为。 -/
def norm_24c5a6cae68f_23 : Norm := ⟨"应急管理部门", "会同有关部门对农贸市场遵守安全生产等法律、法规情况进行监督检查，依法查处有关违法行为", .require⟩
theorem cases_24c5a6cae68f_23 : Cases norm_24c5a6cae68f_23 .aligned .opposed := obligation _ _

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
-/
/- 原文节选　第六条　城市管理部门应当建立健全各项制度，实行执法责任制和行政过错责任追究制，规范执法行为，坚持严格、规范、公正、文明执法。 -/
def norm_4d364b380e72_6 : Norm := ⟨"城市管理部门", "建立健全各项制度，实行执法责任制和行政过错责任追究制，规范执法行为，坚持严格、规范、公正、文明执法", .require⟩
theorem cases_4d364b380e72_6 : Cases norm_4d364b380e72_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。 -/
def norm_4d364b380e72_27 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", .forbid⟩
theorem cases_4d364b380e72_27 : Cases norm_4d364b380e72_27 .opposed .aligned := prohibition _ _

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
-/
/- 原文节选　第七条　公民应当践行社会主义核心价值观，遵守法律法规，恪守社会主义道德要求，维护公序良俗，不断提升个人文明素养，推动新时代社会文明进步。 -/
def norm_3ac8cd2d41a5_7 : Norm := ⟨"公民", "践行社会主义核心价值观，遵守法律法规，恪守社会主义道德要求，维护公序良俗，不断提升个人文明素养，推动新时代社会文明进步", .require⟩
theorem cases_3ac8cd2d41a5_7 : Cases norm_3ac8cd2d41a5_7 .aligned .opposed := obligation _ _

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
-/
/- 原文节选　第六条　县级人民政府应当推动乡（镇）、村（社区）建立联防工作机制，鼓励村（居）民委员会将绿色祭祀、文明祭祀、安全祭祀等纳入村规民约，推行鲜花祭祀、带水祭祀，落实群防群治和网格化管理措施，加强森林防火区火源管理。 -/
def norm_0fd0789217bb_6 : Norm := ⟨"县级人民政府", "推动乡（镇）、村（社区）建立联防工作机制，鼓励村（居）民委员会将绿色祭祀、文明祭祀、安全祭祀等纳入村规民约，推行鲜花祭祀、带水祭祀，落实群防群治和网格化管理措施，加强森林防火区火源管理", .require⟩
theorem cases_0fd0789217bb_6 : Cases norm_0fd0789217bb_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级人民政府应当组织林业、应急管理、农业农村、交通运输、生态环境、气象、消防等部门，在确保安全的情况下，采取计划烧除方式，清除林缘易燃物，消除火灾隐患。 -/
def norm_0fd0789217bb_7 : Norm := ⟨"县级人民政府", "组织林业、应急管理、农业农村、交通运输、生态环境、气象、消防等部门，在确保安全的情况下，采取计划烧除方式，清除林缘易燃物，消除火灾隐患", .require⟩
theorem cases_0fd0789217bb_7 : Cases norm_0fd0789217bb_7 .aligned .opposed := obligation _ _

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
-/
/- 原文节选　第七条　单位和个人应当遵守生活垃圾分类管理规定，自觉履行生活垃圾源头减量和分类投放义务。 -/
def norm_e5618af11904_7 : Norm := ⟨"单位和个人", "遵守生活垃圾分类管理规定，自觉履行生活垃圾源头减量和分类投放义务", .require⟩
theorem cases_e5618af11904_7 : Cases norm_e5618af11904_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理和综合执法部门应当会同公安机关交通管理部门协商确定生活垃圾收集、运输作业时间和运输路线，避开城市交通高峰期和拥堵路段。 -/
def norm_e5618af11904_19 : Norm := ⟨"城市管理和综合执法部门", "会同公安机关交通管理部门协商确定生活垃圾收集、运输作业时间和运输路线，避开城市交通高峰期和拥堵路段", .require⟩
theorem cases_e5618af11904_19 : Cases norm_e5618af11904_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理和综合执法部门应当建立和完善生活垃圾分类工作的监督检查制度，对生活垃圾分类管理责任人和从事生活垃圾分类收集、分类运输、分类处理服务的单位进行监督检查，并通报监督检查情况。 -/
def norm_e5618af11904_22 : Norm := ⟨"城市管理和综合执法部门", "建立和完善生活垃圾分类工作的监督检查制度，对生活垃圾分类管理责任人和从事生活垃圾分类收集、分类运输、分类处理服务的单位进行监督检查，并通报监督检查情况", .require⟩
theorem cases_e5618af11904_22 : Cases norm_e5618af11904_22 .aligned .opposed := obligation _ _

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
-/
/- 原文节选　第八条　舜帝陵管理机构应当建立安全巡查制度，按规定安装安全技术防范和消防等防护设施，保持正常使用。 -/
def norm_cf17ff6df55b_8 : Norm := ⟨"舜帝陵管理机构", "建立安全巡查制度，按规定安装安全技术防范和消防等防护设施，保持正常使用", .require⟩
theorem cases_cf17ff6df55b_8 : Cases norm_cf17ff6df55b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　宁远县人民政府应当制定舜帝陵安全应急预案。 -/
def norm_cf17ff6df55b_9 : Norm := ⟨"宁远县人民政府", "制定舜帝陵安全应急预案", .require⟩
theorem cases_cf17ff6df55b_9 : Cases norm_cf17ff6df55b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强对舜文化知识产权的保护力度，支持将舜文化保护传承标志、标识和艺术表现方法等通过申请专利、注册商标、登记著作权等方式加以保护。 -/
def norm_cf17ff6df55b_13 : Norm := ⟨"各级人民政府", "加强对舜文化知识产权的保护力度，支持将舜文化保护传承标志、标识和艺术表现方法等通过申请专利、注册商标、登记著作权等方式加以保护", .require⟩
theorem cases_cf17ff6df55b_13 : Cases norm_cf17ff6df55b_13 .aligned .opposed := obligation _ _

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
-/
/- 原文节选　第八条　各级人民政府应当在饮用水水源一级保护区、二级保护区、准保护区、涵养区，乡镇、村饮用水水源保护范围（以下统称保护区域），按规定设立明确的地理界标和明显的警示标志，以及必要的隔离防护设施。 -/
def norm_0c2142efe1a9_8 : Norm := ⟨"各级人民政府", "在饮用水水源一级保护区、二级保护区、准保护区、涵养区，乡镇、村饮用水水源保护范围（以下统称保护区域），按规定设立明确的地理界标和明显的警示标志，以及必要的隔离防护设施", .require⟩
theorem cases_0c2142efe1a9_8 : Cases norm_0c2142efe1a9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强饮用水水源地周边环境综合整治，完善污水、垃圾和病死畜禽的集中收集处理设施，防止污染水源。 -/
def norm_0c2142efe1a9_10 : Norm := ⟨"各级人民政府", "加强饮用水水源地周边环境综合整治，完善污水、垃圾和病死畜禽的集中收集处理设施，防止污染水源", .require⟩
theorem cases_0c2142efe1a9_10 : Cases norm_0c2142efe1a9_10 .aligned .opposed := obligation _ _

end LocalLaw.Duty
