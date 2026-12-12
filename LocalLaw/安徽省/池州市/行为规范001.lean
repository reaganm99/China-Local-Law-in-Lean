import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
-/
/- 原文节选　第六条　市人民政府应当组织编制九华黄精产业发展规划，明确发展目标、产业布局、重点任务和保障措施，促进九华黄精产业规模化、标准化、集群化、品牌化、链条化发展。 -/
def norm_0d26eba84595_6 : Norm := ⟨"市人民政府", "组织编制九华黄精产业发展规划，明确发展目标、产业布局、重点任务和保障措施，促进九华黄精产业规模化、标准化、集群化、品牌化、链条化发展", .require⟩
theorem cases_0d26eba84595_6 : Cases norm_0d26eba84595_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和县区人民政府应当推进九华黄精保障性种苗生产基地、标准化种植示范基地建设。 -/
def norm_0d26eba84595_8 : Norm := ⟨"市和县区人民政府", "推进九华黄精保障性种苗生产基地、标准化种植示范基地建设", .require⟩
theorem cases_0d26eba84595_8 : Cases norm_0d26eba84595_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市农业农村主管部门应当组织制定九华黄精种植技术规程，加强对九华黄精种植的指导，积极推广测土配方施肥、绿肥控草改土、病虫害绿色防控等技术。 -/
def norm_0d26eba84595_9 : Norm := ⟨"市农业农村主管部门", "组织制定九华黄精种植技术规程，加强对九华黄精种植的指导，积极推广测土配方施肥、绿肥控草改土、病虫害绿色防控等技术", .require⟩
theorem cases_0d26eba84595_9 : Cases norm_0d26eba84595_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市和县区人民政府应当推进九华黄精生产、加工、仓储等标准化建设和检验检测规范化建设，支持行业协会、企业等制定有关团体标准、企业标准。 -/
def norm_0d26eba84595_11 : Norm := ⟨"市和县区人民政府", "推进九华黄精生产、加工、仓储等标准化建设和检验检测规范化建设，支持行业协会、企业等制定有关团体标准、企业标准", .require⟩
theorem cases_0d26eba84595_11 : Cases norm_0d26eba84595_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市和县区人民政府及其有关部门应当支持加大九华黄精产业研发投入，搭建九华黄精产业技术合作平台，推进产学研用对接。 -/
def norm_0d26eba84595_14 : Norm := ⟨"市和县区人民政府及其有关部门", "支持加大九华黄精产业研发投入，搭建九华黄精产业技术合作平台，推进产学研用对接", .require⟩
theorem cases_0d26eba84595_14 : Cases norm_0d26eba84595_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市和县区人民政府及其有关部门应当通过组织引导、政策激励等措施培育九华黄精龙头企业和示范性农民专业合作社、家庭农场等生产经营主体，鼓励生产经营主体建立与农户的利益联结机制，提升联农带农水平。 -/
def norm_0d26eba84595_15 : Norm := ⟨"市和县区人民政府及其有关部门", "通过组织引导、政策激励等措施培育九华黄精龙头企业和示范性农民专业合作社、家庭农场等生产经营主体，鼓励生产经营主体建立与农户的利益联结机制，提升联农带农水平", .require⟩
theorem cases_0d26eba84595_15 : Cases norm_0d26eba84595_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市和县区人民政府及其有关部门应当建立九华黄精产业人才引进、培养、激励保障等机制，引导组织从业人员参加职业技能等级认定。 -/
def norm_0d26eba84595_18 : Norm := ⟨"市和县区人民政府及其有关部门", "建立九华黄精产业人才引进、培养、激励保障等机制，引导组织从业人员参加职业技能等级认定", .require⟩
theorem cases_0d26eba84595_18 : Cases norm_0d26eba84595_18 .aligned .opposed := obligation _ _

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
-/
/- 原文节选　第九条　物业管理行业协会应当加强行业自律，规范行业经营行为。 -/
def norm_d5f2004d02a6_9 : Norm := ⟨"物业管理行业协会", "加强行业自律，规范行业经营行为", .require⟩
theorem cases_d5f2004d02a6_9 : Cases norm_d5f2004d02a6_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　建设单位应当提供前期物业管理开办费，用于购买物业办公设备等固定资产。 -/
def norm_d5f2004d02a6_28 : Norm := ⟨"建设单位", "提供前期物业管理开办费，用于购买物业办公设备等固定资产", .require⟩
theorem cases_d5f2004d02a6_28 : Cases norm_d5f2004d02a6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　物业服务企业应当具备独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力。 -/
def norm_d5f2004d02a6_32 : Norm := ⟨"物业服务企业", "具备独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力", .require⟩
theorem cases_d5f2004d02a6_32 : Cases norm_d5f2004d02a6_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　物业服务企业应当将不低于实收物业服务费百分之十的比例独立建账，专项用于物业共用部位、共用设施设备的维修养护，每年公布一次收支使用情况，接受业主监督。 -/
def norm_d5f2004d02a6_41 : Norm := ⟨"物业服务企业", "将不低于实收物业服务费百分之十的比例独立建账，专项用于物业共用部位、共用设施设备的维修养护，每年公布一次收支使用情况，接受业主监督", .require⟩
theorem cases_d5f2004d02a6_41 : Cases norm_d5f2004d02a6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　业主应当根据物业服务合同的约定交纳物业服务费。 -/
def norm_d5f2004d02a6_42 : Norm := ⟨"业主", "根据物业服务合同的约定交纳物业服务费", .require⟩
theorem cases_d5f2004d02a6_42 : Cases norm_d5f2004d02a6_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　业主应当按照国家、省有关规定交纳专项维修资金。 -/
def norm_d5f2004d02a6_50 : Norm := ⟨"业主", "按照国家、省有关规定交纳专项维修资金", .require⟩
theorem cases_d5f2004d02a6_50 : Cases norm_d5f2004d02a6_50 .aligned .opposed := obligation _ _

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
-/
/- 原文节选　第五条　有关电梯行业协会应当加强行业自律管理，推进行业诚信体系建设，根据需要发布行业信息，提供安全和技能培训、宣传教育等服务，促进行业有序竞争、规范经营和健康发展。 -/
def norm_2f5904455293_5 : Norm := ⟨"有关电梯行业协会", "加强行业自律管理，推进行业诚信体系建设，根据需要发布行业信息，提供安全和技能培训、宣传教育等服务，促进行业有序竞争、规范经营和健康发展", .require⟩
theorem cases_2f5904455293_5 : Cases norm_2f5904455293_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市场监督管理部门应当加强住宅电梯安全法律、法规的宣传教育，普及安全知识，增强社会公众的安全意识和自我保护能力。 -/
def norm_2f5904455293_6 : Norm := ⟨"市场监督管理部门", "加强住宅电梯安全法律、法规的宣传教育，普及安全知识，增强社会公众的安全意识和自我保护能力", .require⟩
theorem cases_2f5904455293_6 : Cases norm_2f5904455293_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市市场监督管理部门应当会同市住房和城乡建设等部门按照法律、法规、规章的规定以及相关技术规范、标准，结合本市实际，组织制定住宅电梯选型配置的指导意见。 -/
def norm_2f5904455293_8 : Norm := ⟨"市市场监督管理部门", "会同市住房和城乡建设等部门按照法律、法规、规章的规定以及相关技术规范、标准，结合本市实际，组织制定住宅电梯选型配置的指导意见", .require⟩
theorem cases_2f5904455293_8 : Cases norm_2f5904455293_8 .aligned .opposed := obligation _ _

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
-/
/- 原文节选　第十九条　公安部门应当建立养犬管理信息系统，与城市管理行政执法、农业农村、卫生健康等部门实行信息共享，提供相关服务。 -/
def norm_97f30cab418c_19 : Norm := ⟨"公安部门", "建立养犬管理信息系统，与城市管理行政执法、农业农村、卫生健康等部门实行信息共享，提供相关服务", .require⟩
theorem cases_97f30cab418c_19 : Cases norm_97f30cab418c_19 .aligned .opposed := obligation _ _

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
-/
/- 原文节选　第六条　水行政主管部门应当编制农村供水规划，报本级人民政府批准后实施。 -/
def norm_6ff258f3d1be_6 : Norm := ⟨"水行政主管部门", "编制农村供水规划，报本级人民政府批准后实施", .require⟩
theorem cases_6ff258f3d1be_6 : Cases norm_6ff258f3d1be_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　水行政主管部门应当加强农村供水信息化建设，推进智能化管理。 -/
def norm_6ff258f3d1be_12 : Norm := ⟨"水行政主管部门", "加强农村供水信息化建设，推进智能化管理", .require⟩
theorem cases_6ff258f3d1be_12 : Cases norm_6ff258f3d1be_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　供水单位应当对供水水质负责，保证供水水质符合国家有关标准。 -/
def norm_6ff258f3d1be_16 : Norm := ⟨"供水单位", "对供水水质负责，保证供水水质符合国家有关标准", .require⟩
theorem cases_6ff258f3d1be_16 : Cases norm_6ff258f3d1be_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水行政主管部门应当划定农村供水工程设施保护范围，经批准后予以公布。 -/
def norm_6ff258f3d1be_19 : Norm := ⟨"水行政主管部门", "划定农村供水工程设施保护范围，经批准后予以公布", .require⟩
theorem cases_6ff258f3d1be_19 : Cases norm_6ff258f3d1be_19 .aligned .opposed := obligation _ _

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
-/
/- 原文节选　第九条　乡镇人民政府应当依法组织编制村庄规划。 -/
def norm_ae117bee136b_9 : Norm := ⟨"乡镇人民政府", "依法组织编制村庄规划", .require⟩
theorem cases_ae117bee136b_9 : Cases norm_ae117bee136b_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　乡镇人民政府应当建立农村宅基地和农村村民住房建设管理审查报批一站式服务和联合审核工作机制，公布办理流程和材料以及农村村民住房建设通用图集，并及时公布审批结果。 -/
def norm_ae117bee136b_24 : Norm := ⟨"乡镇人民政府", "建立农村宅基地和农村村民住房建设管理审查报批一站式服务和联合审核工作机制，公布办理流程和材料以及农村村民住房建设通用图集，并及时公布审批结果", .require⟩
theorem cases_ae117bee136b_24 : Cases norm_ae117bee136b_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　住房城乡建设部门和乡镇人民政府以及村民委员会应当加强对农村村民住房建设质量安全、施工安全的监督，及时制止不规范的施工行为，督促消除安全隐患。 -/
def norm_ae117bee136b_33 : Norm := ⟨"住房城乡建设部门和乡镇人民政府以及村民委员会", "加强对农村村民住房建设质量安全、施工安全的监督，及时制止不规范的施工行为，督促消除安全隐患", .require⟩
theorem cases_ae117bee136b_33 : Cases norm_ae117bee136b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　住房城乡建设部门应当会同人力资源社会保障部门对农村建筑工匠免费提供专业技能、安全知识等培训，建立建筑工匠质量安全责任追究和公示制度。 -/
def norm_ae117bee136b_35 : Norm := ⟨"住房城乡建设部门", "会同人力资源社会保障部门对农村建筑工匠免费提供专业技能、安全知识等培训，建立建筑工匠质量安全责任追究和公示制度", .require⟩
theorem cases_ae117bee136b_35 : Cases norm_ae117bee136b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　乡镇人民政府应当将农村村民住房建设从申请到竣工验收全过程管理资料及时归档，建立一户一档。 -/
def norm_ae117bee136b_36 : Norm := ⟨"乡镇人民政府", "将农村村民住房建设从申请到竣工验收全过程管理资料及时归档，建立一户一档", .require⟩
theorem cases_ae117bee136b_36 : Cases norm_ae117bee136b_36 .aligned .opposed := obligation _ _

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
-/
/- 原文节选　第二十六条　文化旅游主管部门应当会同应急管理、住房城乡建设、自然资源规划、消防救援等部门和单位，加强古建筑消防工作监督管理，制定消防安全整治方案，组织开展古建筑消防安全排查整治，消除火灾隐患。 -/
def norm_d8df5b731ae0_26 : Norm := ⟨"文化旅游主管部门", "会同应急管理、住房城乡建设、自然资源规划、消防救援等部门和单位，加强古建筑消防工作监督管理，制定消防安全整治方案，组织开展古建筑消防安全排查整治，消除火灾隐患", .require⟩
theorem cases_d8df5b731ae0_26 : Cases norm_d8df5b731ae0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　文化旅游主管部门应当会同住房城乡建设等部门加强对古建筑的白蚁、粉蠹等有害生物的防治，确保古建筑安全。 -/
def norm_d8df5b731ae0_27 : Norm := ⟨"文化旅游主管部门", "会同住房城乡建设等部门加强对古建筑的白蚁、粉蠹等有害生物的防治，确保古建筑安全", .require⟩
theorem cases_d8df5b731ae0_27 : Cases norm_d8df5b731ae0_27 .aligned .opposed := obligation _ _

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
-/
/- 原文节选　第十二条　各级人民政府及其相关部门应当引导、鼓励和支持公众有序参与城市管理，广泛宣传与城市管理有关的法律、法规和规章，为公众参与城市管理提供物质、制度等保障。 -/
def norm_9ddf1a8e5ec8_12 : Norm := ⟨"各级人民政府及其相关部门", "引导、鼓励和支持公众有序参与城市管理，广泛宣传与城市管理有关的法律、法规和规章，为公众参与城市管理提供物质、制度等保障", .require⟩
theorem cases_9ddf1a8e5ec8_12 : Cases norm_9ddf1a8e5ec8_12 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城市管理行政主管部门应当依照法律规定采用直接送达、留置送达或者邮寄送达等方式送达行政执法文书。 -/
def norm_9ddf1a8e5ec8_52 : Norm := ⟨"城市管理行政主管部门", "依照法律规定采用直接送达、留置送达或者邮寄送达等方式送达行政执法文书", .require⟩
theorem cases_9ddf1a8e5ec8_52 : Cases norm_9ddf1a8e5ec8_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　城市管理行政主管部门和相关行政管理部门应当接受舆论监督，对新闻媒体反映的情况和问题，及时调查核实，依法作出处理，并将处理情况向社会公布。 -/
def norm_9ddf1a8e5ec8_55 : Norm := ⟨"城市管理行政主管部门和相关行政管理部门", "接受舆论监督，对新闻媒体反映的情况和问题，及时调查核实，依法作出处理，并将处理情况向社会公布", .require⟩
theorem cases_9ddf1a8e5ec8_55 : Cases norm_9ddf1a8e5ec8_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　城市管理行政主管部门和相关行政管理部门应当主动公开其职责范围、执法依据、执法程序、执法标准和监督方式等，接受社会监督。 -/
def norm_9ddf1a8e5ec8_56 : Norm := ⟨"城市管理行政主管部门和相关行政管理部门", "主动公开其职责范围、执法依据、执法程序、执法标准和监督方式等，接受社会监督", .require⟩
theorem cases_9ddf1a8e5ec8_56 : Cases norm_9ddf1a8e5ec8_56 .aligned .opposed := obligation _ _

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
-/
/- 原文节选　第十条　民政部门应当会同自然资源和规划等部门编制养老服务设施专项规划，报本级人民政府批准后实施。 -/
def norm_a25ae08e6792_10 : Norm := ⟨"民政部门", "会同自然资源和规划等部门编制养老服务设施专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_a25ae08e6792_10 : Cases norm_a25ae08e6792_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自拆除配套建设的居家养老服务设施或者改变其用途。 -/
def norm_a25ae08e6792_16 : Norm := ⟨"任何单位和个人", "擅自拆除配套建设的居家养老服务设施或者改变其用途", .forbid⟩
theorem cases_a25ae08e6792_16 : Cases norm_a25ae08e6792_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　县区人民政府应当根据辖区老年人口规模、就餐需求等情况，完善助餐服务网络，引导、支持社会力量开展助餐服务。 -/
def norm_a25ae08e6792_21 : Norm := ⟨"县区人民政府", "根据辖区老年人口规模、就餐需求等情况，完善助餐服务网络，引导、支持社会力量开展助餐服务", .require⟩
theorem cases_a25ae08e6792_21 : Cases norm_a25ae08e6792_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　居家养老服务机构应当配备与服务规模相适应的人员、场所和设施设备，建立服务对象档案，规范服务流程，并制定突发事件应急预案，开展常态化安全检查、应急演练，提升应急处置能力。 -/
def norm_a25ae08e6792_35 : Norm := ⟨"居家养老服务机构", "配备与服务规模相适应的人员、场所和设施设备，建立服务对象档案，规范服务流程，并制定突发事件应急预案，开展常态化安全检查、应急演练，提升应急处置能力", .require⟩
theorem cases_a25ae08e6792_35 : Cases norm_a25ae08e6792_35 .aligned .opposed := obligation _ _

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
-/
/- 原文节选　第八条　公民应当遵纪守法、明礼尚德，做到爱国、敬业、诚信、友善，遵守文明行为规范，践行社会公德、职业道德、家庭美德，提升个人品德。 -/
def norm_13d2d2e04aa2_8 : Norm := ⟨"公民", "遵纪守法、明礼尚德，做到爱国、敬业、诚信、友善，遵守文明行为规范，践行社会公德、职业道德、家庭美德，提升个人品德", .require⟩
theorem cases_13d2d2e04aa2_8 : Cases norm_13d2d2e04aa2_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　教育行政部门和教育机构应当推进文明校园建设，建立健全校园文明行为规范，将文明行为规范纳入学校法治和德育教育范围，加强师德师风建设，培育优良校风、教风、学风。 -/
def norm_13d2d2e04aa2_24 : Norm := ⟨"教育行政部门和教育机构", "推进文明校园建设，建立健全校园文明行为规范，将文明行为规范纳入学校法治和德育教育范围，加强师德师风建设，培育优良校风、教风、学风", .require⟩
theorem cases_13d2d2e04aa2_24 : Cases norm_13d2d2e04aa2_24 .aligned .opposed := obligation _ _

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
-/
/- 原文节选　第十条　松材线虫病疫区的县级林业行政主管部门应当根据疫情制定松材线虫病除治方案，按照相关规定报经批准后实施。 -/
def norm_18ad8f5e61a1_10 : Norm := ⟨"松材线虫病疫区的县级林业行政主管部门", "根据疫情制定松材线虫病除治方案，按照相关规定报经批准后实施", .require⟩
theorem cases_18ad8f5e61a1_10 : Cases norm_18ad8f5e61a1_10 .aligned .opposed := obligation _ _

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
-/
/- 原文节选　第十五条　建设单位应当按照规划和设计要求以及施工技术规范，科学合理统筹施工，按照国家有关规定办理工程质量监督手续和施工许可证。 -/
def norm_6f9b970f7a58_15 : Norm := ⟨"建设单位", "按照规划和设计要求以及施工技术规范，科学合理统筹施工，按照国家有关规定办理工程质量监督手续和施工许可证", .require⟩
theorem cases_6f9b970f7a58_15 : Cases norm_6f9b970f7a58_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　建设单位应当在建设工程项目验收合格后三个月内，向城市建设档案行政主管部门报送项目档案资料。 -/
def norm_6f9b970f7a58_21 : Norm := ⟨"建设单位", "在建设工程项目验收合格后三个月内，向城市建设档案行政主管部门报送项目档案资料", .require⟩
theorem cases_6f9b970f7a58_21 : Cases norm_6f9b970f7a58_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　海绵城市建设项目运营维护单位应当建立健全管理制度，加强日常巡查、维修和养护，保障设施正常运行。 -/
def norm_6f9b970f7a58_23 : Norm := ⟨"海绵城市建设项目运营维护单位", "建立健全管理制度，加强日常巡查、维修和养护，保障设施正常运行", .require⟩
theorem cases_6f9b970f7a58_23 : Cases norm_6f9b970f7a58_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施。 -/
def norm_6f9b970f7a58_25 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施", .forbid⟩
theorem cases_6f9b970f7a58_25 : Cases norm_6f9b970f7a58_25 .opposed .aligned := prohibition _ _

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
-/
/- 原文节选　第三条　市人民政府应当加强全市燃放经营烟花爆竹的管理工作，建立烟花爆竹管理联席会议制度和联防联控长效工作机制，完善燃放经营烟花爆竹工作责任制。 -/
def norm_1295ef560f3e_3 : Norm := ⟨"市人民政府", "加强全市燃放经营烟花爆竹的管理工作，建立烟花爆竹管理联席会议制度和联防联控长效工作机制，完善燃放经营烟花爆竹工作责任制", .require⟩
theorem cases_1295ef560f3e_3 : Cases norm_1295ef560f3e_3 .aligned .opposed := obligation _ _

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
-/
/- 原文节选　第十四条　卫生健康主管部门应当加强对传染病、慢性非传染性疾病、地方病等疾病预防知识宣传和预防技能培训，发挥中医药在疾病预防、养生保健、康复服务中的独特作用。 -/
def norm_1d40e6196a55_14 : Norm := ⟨"卫生健康主管部门", "加强对传染病、慢性非传染性疾病、地方病等疾病预防知识宣传和预防技能培训，发挥中医药在疾病预防、养生保健、康复服务中的独特作用", .require⟩
theorem cases_1d40e6196a55_14 : Cases norm_1d40e6196a55_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty
