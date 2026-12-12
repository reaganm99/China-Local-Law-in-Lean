import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
-/
/- 原文节选　第七条　市人民政府应当加强固体废物污染环境防治信息平台建设，提升监督管理数字化水平。 -/
def norm_d6def982a399_7 : Norm := ⟨"市人民政府", "加强固体废物污染环境防治信息平台建设，提升监督管理数字化水平", .require⟩
theorem cases_d6def982a399_7 : Cases norm_d6def982a399_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　矿山企业应当采取科学的开采方法和选矿工艺，减少尾矿、煤矸石、废石等矿业固体废物的产生量和贮存量。 -/
def norm_d6def982a399_11 : Norm := ⟨"矿山企业", "采取科学的开采方法和选矿工艺，减少尾矿、煤矸石、废石等矿业固体废物的产生量和贮存量", .require⟩
theorem cases_d6def982a399_11 : Cases norm_d6def982a399_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　医疗卫生机构应当依法分类收集本单位产生的医疗废物，交由医疗废物集中处置单位处置。 -/
def norm_d6def982a399_18 : Norm := ⟨"医疗卫生机构", "依法分类收集本单位产生的医疗废物，交由医疗废物集中处置单位处置", .require⟩
theorem cases_d6def982a399_18 : Cases norm_d6def982a399_18 .aligned .opposed := obligation _ _

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
-/
/- 原文节选　第五条　市人民政府公安机关应当建立全市统一的城市养犬管理公共服务平台，为公众提供相关信息和服务。 -/
def norm_b2a8e073894f_5 : Norm := ⟨"市人民政府公安机关", "建立全市统一的城市养犬管理公共服务平台，为公众提供相关信息和服务", .require⟩
theorem cases_b2a8e073894f_5 : Cases norm_b2a8e073894f_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　农业农村主管部门应当确定并公布犬只疫病免疫点。 -/
def norm_b2a8e073894f_7 : Norm := ⟨"农业农村主管部门", "确定并公布犬只疫病免疫点", .require⟩
theorem cases_b2a8e073894f_7 : Cases norm_b2a8e073894f_7 .aligned .opposed := obligation _ _

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
-/
/- 原文节选　第十九条　建设单位应当在施工现场醒目位置公示修建性详细规划或者建设工程设计方案总平面图，并注明城市居住区配套设施的名称、位置、建设规模等。 -/
def norm_dc5044daa8a9_19 : Norm := ⟨"建设单位", "在施工现场醒目位置公示修建性详细规划或者建设工程设计方案总平面图，并注明城市居住区配套设施的名称、位置、建设规模等", .require⟩
theorem cases_dc5044daa8a9_19 : Cases norm_dc5044daa8a9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当确定有关城市居住区配套设施的接收主体，制定移交标准，并向社会公布。 -/
def norm_dc5044daa8a9_24 : Norm := ⟨"市人民政府", "确定有关城市居住区配套设施的接收主体，制定移交标准，并向社会公布", .require⟩
theorem cases_dc5044daa8a9_24 : Cases norm_dc5044daa8a9_24 .aligned .opposed := obligation _ _

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
-/
/- 原文节选　第十八条　市人民政府应当组织编制户外广告设施设置规划。 -/
def norm_61f000019b6e_18 : Norm := ⟨"市人民政府", "组织编制户外广告设施设置规划", .require⟩
theorem cases_61f000019b6e_18 : Cases norm_61f000019b6e_18 .aligned .opposed := obligation _ _

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
-/
/- 原文节选　第八条　城市湖泊保护的主管部门应当建立城市湖泊保护违法行为举报制度，公布监督举报方式。 -/
def norm_a29c84314523_8 : Norm := ⟨"城市湖泊保护的主管部门", "建立城市湖泊保护违法行为举报制度，公布监督举报方式", .require⟩
theorem cases_a29c84314523_8 : Cases norm_a29c84314523_8 .aligned .opposed := obligation _ _

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
-/
/- 原文节选　第五条　城市绿化主管部门以及其他有关部门应当依法加强对城市绿化工作的监督检查，加强对城市绿化工程质量的监督管理，并建立健全投诉举报制度。 -/
def norm_f39c8fc309c3_5 : Norm := ⟨"城市绿化主管部门以及其他有关部门", "依法加强对城市绿化工作的监督检查，加强对城市绿化工程质量的监督管理，并建立健全投诉举报制度", .require⟩
theorem cases_f39c8fc309c3_5 : Cases norm_f39c8fc309c3_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市绿化主管部门应当会同自然资源主管部门依据国土空间总体规划要求，共同编制城市绿地系统规划，经本级人民政府批准后实施。 -/
def norm_f39c8fc309c3_8 : Norm := ⟨"城市绿化主管部门", "会同自然资源主管部门依据国土空间总体规划要求，共同编制城市绿地系统规划，经本级人民政府批准后实施", .require⟩
theorem cases_f39c8fc309c3_8 : Cases norm_f39c8fc309c3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自然资源主管部门应当会同城市绿化主管部门根据城市绿地系统规划划定城市绿线，经本级人民政府批准后向社会公布，接受公众监督。 -/
def norm_f39c8fc309c3_9 : Norm := ⟨"自然资源主管部门", "会同城市绿化主管部门根据城市绿地系统规划划定城市绿线，经本级人民政府批准后向社会公布，接受公众监督", .require⟩
theorem cases_f39c8fc309c3_9 : Cases norm_f39c8fc309c3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市绿化主管部门应当依法有序对城市绿地进行改造提升，推广市树、市花的应用，科学配置乔木、灌木、花卉和地被植物，呈现植物群落的多样性和城市绿化的地域性特点，实现绿化、彩化与美化相协调。 -/
def norm_f39c8fc309c3_12 : Norm := ⟨"城市绿化主管部门", "依法有序对城市绿地进行改造提升，推广市树、市花的应用，科学配置乔木、灌木、花卉和地被植物，呈现植物群落的多样性和城市绿化的地域性特点，实现绿化、彩化与美化相协调", .require⟩
theorem cases_f39c8fc309c3_12 : Cases norm_f39c8fc309c3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_f39c8fc309c3_18 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_f39c8fc309c3_18 : Cases norm_f39c8fc309c3_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得擅自砍伐、移植城市树木。 -/
def norm_f39c8fc309c3_19 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植城市树木", .forbid⟩
theorem cases_f39c8fc309c3_19 : Cases norm_f39c8fc309c3_19 .opposed .aligned := prohibition _ _

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
-/
/- 原文节选　第十九条　城市管理等部门应当根据需要在人行道上科学合理施划非机动车、电动车、摩托车停放地点。 -/
def norm_b8255bb92e67_19 : Norm := ⟨"城市管理等部门", "根据需要在人行道上科学合理施划非机动车、电动车、摩托车停放地点", .require⟩
theorem cases_b8255bb92e67_19 : Cases norm_b8255bb92e67_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　邮政管理部门应当会同公安机关交通管理等部门，依法规范快递服务车辆的管理和使用，对快递服务车辆的行驶时速、装载质量等作出规定，并对快递服务车辆加强统一编号和标识管理。 -/
def norm_b8255bb92e67_33 : Norm := ⟨"邮政管理部门", "会同公安机关交通管理等部门，依法规范快递服务车辆的管理和使用，对快递服务车辆的行驶时速、装载质量等作出规定，并对快递服务车辆加强统一编号和标识管理", .require⟩
theorem cases_b8255bb92e67_33 : Cases norm_b8255bb92e67_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　公安机关交通管理部门应当加强路面巡查，纠正和查处城市道路通行安全违法行为。 -/
def norm_b8255bb92e67_50 : Norm := ⟨"公安机关交通管理部门", "加强路面巡查，纠正和查处城市道路通行安全违法行为", .require⟩
theorem cases_b8255bb92e67_50 : Cases norm_b8255bb92e67_50 .aligned .opposed := obligation _ _

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
-/
/- 原文节选　第二十条　城市管理区内饲养犬只的个人应当具有完全民事行为能力和独立居所，并到所在县（市、区）公安机关指定地点办理养犬登记，同时提交犬只狂犬病免疫证明和住所证明。 -/
def norm_d3719e2a9378_20 : Norm := ⟨"城市管理区内饲养犬只的个人", "具有完全民事行为能力和独立居所，并到所在县（市、区）公安机关指定地点办理养犬登记，同时提交犬只狂犬病免疫证明和住所证明", .require⟩
theorem cases_d3719e2a9378_20 : Cases norm_d3719e2a9378_20 .aligned .opposed := obligation _ _

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
-/
/- 原文节选　第七条　新建物业的建设单位应当按照国家、江西省有关规划、设计规范和工程标准，建设物业基础设施和配套公共服务设施。 -/
def norm_5bcb7bb5ae93_7 : Norm := ⟨"新建物业的建设单位", "按照国家、江西省有关规划、设计规范和工程标准，建设物业基础设施和配套公共服务设施", .require⟩
theorem cases_5bcb7bb5ae93_7 : Cases norm_5bcb7bb5ae93_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当在物业管理区域内配置物业服务用房。 -/
def norm_5bcb7bb5ae93_9 : Norm := ⟨"建设单位", "在物业管理区域内配置物业服务用房", .require⟩
theorem cases_5bcb7bb5ae93_9 : Cases norm_5bcb7bb5ae93_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当在新建物业交付使用十五日前，与前期物业服务人完成对物业共有部位、共用设施设备的承接查验工作。 -/
def norm_5bcb7bb5ae93_11 : Norm := ⟨"建设单位", "在新建物业交付使用十五日前，与前期物业服务人完成对物业共有部位、共用设施设备的承接查验工作", .require⟩
theorem cases_5bcb7bb5ae93_11 : Cases norm_5bcb7bb5ae93_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　业主应当按照国家和江西省有关规定足额交纳住宅专项维修资金。 -/
def norm_5bcb7bb5ae93_37 : Norm := ⟨"业主", "按照国家和江西省有关规定足额交纳住宅专项维修资金", .require⟩
theorem cases_5bcb7bb5ae93_37 : Cases norm_5bcb7bb5ae93_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　物业服务行业协会应当依法加强行业自律管理，规范行业行为，维护市场秩序和公平竞争，促进物业服务企业和从业人员依法经营、诚信服务，推动物业服务行业健康发展。 -/
def norm_5bcb7bb5ae93_44 : Norm := ⟨"物业服务行业协会", "依法加强行业自律管理，规范行业行为，维护市场秩序和公平竞争，促进物业服务企业和从业人员依法经营、诚信服务，推动物业服务行业健康发展", .require⟩
theorem cases_5bcb7bb5ae93_44 : Cases norm_5bcb7bb5ae93_44 .aligned .opposed := obligation _ _

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
-/
/- 原文节选　第五十一条　市人民代表大会常务委员会法制工作机构应当对有关具体问题的地方性法规询问，进行研究予以答复，并报市人民代表大会常务委员会备案。 -/
def norm_ea03e2b1a720_51 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "对有关具体问题的地方性法规询问，进行研究予以答复，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_ea03e2b1a720_51 : Cases norm_ea03e2b1a720_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民代表大会常务委员会应当坚持民主立法、科学立法、依法立法，拓宽公民有序参与立法途径，建立基层立法联系点、地方立法研究院，发挥高校、基层单位、社会团体、行业组织和公民在立法中的作用。 -/
def norm_ea03e2b1a720_57 : Norm := ⟨"市人民代表大会常务委员会", "坚持民主立法、科学立法、依法立法，拓宽公民有序参与立法途径，建立基层立法联系点、地方立法研究院，发挥高校、基层单位、社会团体、行业组织和公民在立法中的作用", .require⟩
theorem cases_ea03e2b1a720_57 : Cases norm_ea03e2b1a720_57 .aligned .opposed := obligation _ _

end LocalLaw.Duty
