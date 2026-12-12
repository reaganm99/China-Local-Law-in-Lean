import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
-/
/- 原文节选　第六条　市人民政府应当将山体保护工作纳入国民经济和社会发展规划，组织制定和实施山体保护规划，建立督查考核工作机制，保障经费投入。 -/
def norm_7adbee12c46d_6 : Norm := ⟨"市人民政府", "将山体保护工作纳入国民经济和社会发展规划，组织制定和实施山体保护规划，建立督查考核工作机制，保障经费投入", .require⟩
theorem cases_7adbee12c46d_6 : Cases norm_7adbee12c46d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立山体保护协调工作机构，具体负责中心城区内山体保护工作的统筹、组织、协调、督查和考核。 -/
def norm_7adbee12c46d_9 : Norm := ⟨"市人民政府", "建立山体保护协调工作机构，具体负责中心城区内山体保护工作的统筹、组织、协调、督查和考核", .require⟩
theorem cases_7adbee12c46d_9 : Cases norm_7adbee12c46d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　山体保护主管部门应当对纳入规划保护的山体设立保护标志，标明保护范围和责任单位。 -/
def norm_7adbee12c46d_18 : Norm := ⟨"山体保护主管部门", "对纳入规划保护的山体设立保护标志，标明保护范围和责任单位", .require⟩
theorem cases_7adbee12c46d_18 : Cases norm_7adbee12c46d_18 .aligned .opposed := obligation _ _

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当恪守以民为本、立法为民理念，发挥在立法工作中的主导作用，推进科学立法、民主立法，加强立法工作组织协调，提高立法质量。 -/
def norm_e85621a53e60_5 : Norm := ⟨"市人民代表大会及其常务委员会", "恪守以民为本、立法为民理念，发挥在立法工作中的主导作用，推进科学立法、民主立法，加强立法工作组织协调，提高立法质量", .require⟩
theorem cases_e85621a53e60_5 : Cases norm_e85621a53e60_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　常务委员会应当编制年度立法计划，根据需要编制本届任期内的立法规划。 -/
def norm_e85621a53e60_6 : Norm := ⟨"常务委员会", "编制年度立法计划，根据需要编制本届任期内的立法规划", .require⟩
theorem cases_e85621a53e60_6 : Cases norm_e85621a53e60_6 .aligned .opposed := obligation _ _

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
-/
/- 原文节选　第八条　物业服务行业协会应当加强行业自律，促进物业服务行业规范经营、诚信服务、健康发展。 -/
def norm_2c1429b4073b_8 : Norm := ⟨"物业服务行业协会", "加强行业自律，促进物业服务行业规范经营、诚信服务、健康发展", .require⟩
theorem cases_2c1429b4073b_8 : Cases norm_2c1429b4073b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当按照建设工程规划配置位于地面以上的物业服务用房，配置独立合格的水、电等计量装置。 -/
def norm_2c1429b4073b_10 : Norm := ⟨"建设单位", "按照建设工程规划配置位于地面以上的物业服务用房，配置独立合格的水、电等计量装置", .require⟩
theorem cases_2c1429b4073b_10 : Cases norm_2c1429b4073b_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　房屋主管部门应当发布住宅小区物业服务项目清单，明确物业服务内容和标准。 -/
def norm_2c1429b4073b_35 : Norm := ⟨"房屋主管部门", "发布住宅小区物业服务项目清单，明确物业服务内容和标准", .require⟩
theorem cases_2c1429b4073b_35 : Cases norm_2c1429b4073b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　房屋主管部门应当建立健全物业服务质量评价机制，制定物业服务评价具体办法，会同街道办事处、乡镇人民政府，组织业主以及第三方对物业服务质量每年评价不少于两次。 -/
def norm_2c1429b4073b_37 : Norm := ⟨"房屋主管部门", "建立健全物业服务质量评价机制，制定物业服务评价具体办法，会同街道办事处、乡镇人民政府，组织业主以及第三方对物业服务质量每年评价不少于两次", .require⟩
theorem cases_2c1429b4073b_37 : Cases norm_2c1429b4073b_37 .aligned .opposed := obligation _ _

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
-/
/- 原文节选　第七条　各级人民政府及其有关部门应当广泛宣传农业面源污染防治法律法规，增强公众农业面源污染防治意识，普及防治知识和技术，引导公众依法参与和监督农业面源污染防治工作。 -/
def norm_2fa121d39c19_7 : Norm := ⟨"各级人民政府及其有关部门", "广泛宣传农业面源污染防治法律法规，增强公众农业面源污染防治意识，普及防治知识和技术，引导公众依法参与和监督农业面源污染防治工作", .require⟩
theorem cases_2fa121d39c19_7 : Cases norm_2fa121d39c19_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　农业农村主管部门应当指导农膜使用者科学使用农膜，推进农膜覆盖技术合理应用。 -/
def norm_2fa121d39c19_11 : Norm := ⟨"农业农村主管部门", "指导农膜使用者科学使用农膜，推进农膜覆盖技术合理应用", .require⟩
theorem cases_2fa121d39c19_11 : Cases norm_2fa121d39c19_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业生产经营者应当对菌糠、菌渣等食用菌生产废弃物进行资源化利用。 -/
def norm_2fa121d39c19_20 : Norm := ⟨"农业生产经营者", "对菌糠、菌渣等食用菌生产废弃物进行资源化利用", .require⟩
theorem cases_2fa121d39c19_20 : Cases norm_2fa121d39c19_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　农业农村主管部门应当指导农业生产经营者通过加施多元素肥、品种优化、水分调控、土壤钝化与调理、微生物修复、种植结构调整等方式，推进农用地土壤污染治理与修复。 -/
def norm_2fa121d39c19_21 : Norm := ⟨"农业农村主管部门", "指导农业生产经营者通过加施多元素肥、品种优化、水分调控、土壤钝化与调理、微生物修复、种植结构调整等方式，推进农用地土壤污染治理与修复", .require⟩
theorem cases_2fa121d39c19_21 : Cases norm_2fa121d39c19_21 .aligned .opposed := obligation _ _

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
-/
/- 原文节选　第八条　市自然资源主管部门应当在全市范围内组织开展恐龙地质遗迹资源普查，查明恐龙地质遗迹赋存的地理范围、地质层位，开展保护等级评价，公布重点保护名录和集中产地名录。 -/
def norm_3641c42cccde_8 : Norm := ⟨"市自然资源主管部门", "在全市范围内组织开展恐龙地质遗迹资源普查，查明恐龙地质遗迹赋存的地理范围、地质层位，开展保护等级评价，公布重点保护名录和集中产地名录", .require⟩
theorem cases_3641c42cccde_8 : Cases norm_3641c42cccde_8 .aligned .opposed := obligation _ _

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
-/
/- 原文节选　第六条　广告行业组织应当建立监督机制，加强自律，倡导信用，营造良好的市场环境。 -/
def norm_cc817380cd62_6 : Norm := ⟨"广告行业组织", "建立监督机制，加强自律，倡导信用，营造良好的市场环境", .require⟩
theorem cases_cc817380cd62_6 : Cases norm_cc817380cd62_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得转让大型户外广告设置许可。 -/
def norm_cc817380cd62_18 : Norm := ⟨"任何单位和个人", "转让大型户外广告设置许可", .forbid⟩
theorem cases_cc817380cd62_18 : Cases norm_cc817380cd62_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　城市管理执法主管部门应当在人流密集区设置适当数量的公共信息栏，供市民依法免费发布信息，并负责日常管理和保持整洁。 -/
def norm_cc817380cd62_25 : Norm := ⟨"城市管理执法主管部门", "在人流密集区设置适当数量的公共信息栏，供市民依法免费发布信息，并负责日常管理和保持整洁", .require⟩
theorem cases_cc817380cd62_25 : Cases norm_cc817380cd62_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理执法主管部门应当加强户外广告和招牌设置工作的监督检查，建立行政执法公示、执法全过程记录、执法巡查和安全检查、执法监督制度，及时查处户外广告和招牌设置过程中的违法行为。 -/
def norm_cc817380cd62_31 : Norm := ⟨"城市管理执法主管部门", "加强户外广告和招牌设置工作的监督检查，建立行政执法公示、执法全过程记录、执法巡查和安全检查、执法监督制度，及时查处户外广告和招牌设置过程中的违法行为", .require⟩
theorem cases_cc817380cd62_31 : Cases norm_cc817380cd62_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市管理执法主管部门和其他主管部门应当建立户外广告和招牌设置的举报、投诉处理制度，按照管理职责受理举报并查处，对举报人的信息予以保密。 -/
def norm_cc817380cd62_32 : Norm := ⟨"城市管理执法主管部门和其他主管部门", "建立户外广告和招牌设置的举报、投诉处理制度，按照管理职责受理举报并查处，对举报人的信息予以保密", .require⟩
theorem cases_cc817380cd62_32 : Cases norm_cc817380cd62_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　负有户外广告和招牌设置管理职责的相关主管部门应当建立信息互通机制，实现信息共享。 -/
def norm_cc817380cd62_33 : Norm := ⟨"负有户外广告和招牌设置管理职责的相关主管部门", "建立信息互通机制，实现信息共享", .require⟩
theorem cases_cc817380cd62_33 : Cases norm_cc817380cd62_33 .aligned .opposed := obligation _ _

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
-/
/- 原文节选　第十条　各级人民政府及相关主管部门应当加强扬尘污染防治法律法规的宣传教育，增强公众自觉防治扬尘污染的意识。 -/
def norm_9ac9a2dbc9d8_10 : Norm := ⟨"各级人民政府及相关主管部门", "加强扬尘污染防治法律法规的宣传教育，增强公众自觉防治扬尘污染的意识", .require⟩
theorem cases_9ac9a2dbc9d8_10 : Cases norm_9ac9a2dbc9d8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　工程监理单位应当按照有关的技术标准将扬尘污染防治纳入工程监理范围。 -/
def norm_9ac9a2dbc9d8_13 : Norm := ⟨"工程监理单位", "按照有关的技术标准将扬尘污染防治纳入工程监理范围", .require⟩
theorem cases_9ac9a2dbc9d8_13 : Cases norm_9ac9a2dbc9d8_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　生态环境主管部门应当会同相关扬尘污染防治监督管理部门，定期分析城市环境空气颗粒物来源，根据行业特点、气候环境、污染程度等，确定并公布重点扬尘污染源，并对其进行重点监管。 -/
def norm_9ac9a2dbc9d8_30 : Norm := ⟨"生态环境主管部门", "会同相关扬尘污染防治监督管理部门，定期分析城市环境空气颗粒物来源，根据行业特点、气候环境、污染程度等，确定并公布重点扬尘污染源，并对其进行重点监管", .require⟩
theorem cases_9ac9a2dbc9d8_30 : Cases norm_9ac9a2dbc9d8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　扬尘污染防治监督管理部门应当建立日常巡查制度，加强对扬尘污染的日常监管和现场检查，并根据执法需要组织联合执法检查。 -/
def norm_9ac9a2dbc9d8_32 : Norm := ⟨"扬尘污染防治监督管理部门", "建立日常巡查制度，加强对扬尘污染的日常监管和现场检查，并根据执法需要组织联合执法检查", .require⟩
theorem cases_9ac9a2dbc9d8_32 : Cases norm_9ac9a2dbc9d8_32 .aligned .opposed := obligation _ _

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
-/
/- 原文节选　第十九条　武当山等旅游景区（点）管理机构应当加强文明旅游建设，根据游客需要完善旅游设施设备，设置多语种的游览导向、注意事项等标识，加强巡查管理和客流调控，规范旅游从业人员经营服务行为，及时查处虚假宣传、强制消费、欺客宰客等举报投诉。 -/
def norm_5a029a726531_19 : Norm := ⟨"武当山等旅游景区（点）管理机构", "加强文明旅游建设，根据游客需要完善旅游设施设备，设置多语种的游览导向、注意事项等标识，加强巡查管理和客流调控，规范旅游从业人员经营服务行为，及时查处虚假宣传、强制消费、欺客宰客等举报投诉", .require⟩
theorem cases_5a029a726531_19 : Cases norm_5a029a726531_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　政府相关职能部门应当依法加强对互联网租赁非机动车的行业管理。 -/
def norm_5a029a726531_24 : Norm := ⟨"政府相关职能部门", "依法加强对互联网租赁非机动车的行业管理", .require⟩
theorem cases_5a029a726531_24 : Cases norm_5a029a726531_24 .aligned .opposed := obligation _ _

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
-/
/- 原文节选　第十四条　燃气经营者应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和醒目的安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_0a8b83b4af27_14 : Norm := ⟨"燃气经营者", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和醒目的安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_0a8b83b4af27_14 : Cases norm_0a8b83b4af27_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　燃气经营者应当落实安全生产主体责任，严格执行相关法律、法规和标准、规范，维护责任范围内燃气设施安全，保障燃气供应和服务质量。 -/
def norm_0a8b83b4af27_19 : Norm := ⟨"燃气经营者", "落实安全生产主体责任，严格执行相关法律、法规和标准、规范，维护责任范围内燃气设施安全，保障燃气供应和服务质量", .require⟩
theorem cases_0a8b83b4af27_19 : Cases norm_0a8b83b4af27_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　燃气主管部门应当根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估，并将评估情况向社会公开。 -/
def norm_0a8b83b4af27_24 : Norm := ⟨"燃气主管部门", "根据特许经营协议和城乡建设发展趋势，对管道燃气经营者经营情况进行中期评估，并将评估情况向社会公开", .require⟩
theorem cases_0a8b83b4af27_24 : Cases norm_0a8b83b4af27_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　瓶装燃气气瓶检验机构应当按照特种设备安全技术规范和相关标准对瓶装燃气经营者送检的气瓶进行检验，确保检验完成后气瓶的信息标志完好且与气瓶瓶体相对应，并按照要求更新信息标志中的气瓶检验信息。 -/
def norm_0a8b83b4af27_27 : Norm := ⟨"瓶装燃气气瓶检验机构", "按照特种设备安全技术规范和相关标准对瓶装燃气经营者送检的气瓶进行检验，确保检验完成后气瓶的信息标志完好且与气瓶瓶体相对应，并按照要求更新信息标志中的气瓶检验信息", .require⟩
theorem cases_0a8b83b4af27_27 : Cases norm_0a8b83b4af27_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市燃气主管部门应当制定燃气使用安全指南，指导和规范燃气用户安全使用燃气。 -/
def norm_0a8b83b4af27_30 : Norm := ⟨"市燃气主管部门", "制定燃气使用安全指南，指导和规范燃气用户安全使用燃气", .require⟩
theorem cases_0a8b83b4af27_30 : Cases norm_0a8b83b4af27_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　燃气经营者应当依法与燃气用户签订供用气合同，建立用户档案和台账，指导燃气用户安全用气、节约用气。 -/
def norm_0a8b83b4af27_31 : Norm := ⟨"燃气经营者", "依法与燃气用户签订供用气合同，建立用户档案和台账，指导燃气用户安全用气、节约用气", .require⟩
theorem cases_0a8b83b4af27_31 : Cases norm_0a8b83b4af27_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　燃气经营者应当畅通燃气用户咨询、投诉服务渠道，全天二十四小时受理燃气用户燃气故障报修，建立快速反应处置机制，按照其承诺的时限或者与燃气用户约定的时间派人到现场维修。 -/
def norm_0a8b83b4af27_42 : Norm := ⟨"燃气经营者", "畅通燃气用户咨询、投诉服务渠道，全天二十四小时受理燃气用户燃气故障报修，建立快速反应处置机制，按照其承诺的时限或者与燃气用户约定的时间派人到现场维修", .require⟩
theorem cases_0a8b83b4af27_42 : Cases norm_0a8b83b4af27_42 .aligned .opposed := obligation _ _

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
-/
/- 原文节选　第十五条　林业主管部门应当持续推进植树造林、封山育林、退耕还林还草、林相改造等措施，加强森林防火和病虫害防治，提高森林质量，维护森林生态系统健康。 -/
def norm_c55f873407d4_15 : Norm := ⟨"林业主管部门", "持续推进植树造林、封山育林、退耕还林还草、林相改造等措施，加强森林防火和病虫害防治，提高森林质量，维护森林生态系统健康", .require⟩
theorem cases_c55f873407d4_15 : Cases norm_c55f873407d4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理执法主管部门应当加强城市绿化规划的组织实施，加强城市绿地的建设和保护。 -/
def norm_c55f873407d4_19 : Norm := ⟨"城市管理执法主管部门", "加强城市绿化规划的组织实施，加强城市绿地的建设和保护", .require⟩
theorem cases_c55f873407d4_19 : Cases norm_c55f873407d4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　自然资源主管部门应当加强对绿松石等本市重要矿产资源的监管保护，严格审批矿产资源勘探开采项目，严格限制勘探开采新矿种。 -/
def norm_c55f873407d4_20 : Norm := ⟨"自然资源主管部门", "加强对绿松石等本市重要矿产资源的监管保护，严格审批矿产资源勘探开采项目，严格限制勘探开采新矿种", .require⟩
theorem cases_c55f873407d4_20 : Cases norm_c55f873407d4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门应当加强大气污染防治，建立动态监管体系，严格控制主要污染物的排放。 -/
def norm_c55f873407d4_22 : Norm := ⟨"生态环境主管部门", "加强大气污染防治，建立动态监管体系，严格控制主要污染物的排放", .require⟩
theorem cases_c55f873407d4_22 : Cases norm_c55f873407d4_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当把资源消耗、生态环境损害、生态效益等指标纳入经济社会发展综合评价体系，将生态文明建设纳入重大事项督查范围，加强日常督查。 -/
def norm_c55f873407d4_41 : Norm := ⟨"市人民政府", "把资源消耗、生态环境损害、生态效益等指标纳入经济社会发展综合评价体系，将生态文明建设纳入重大事项督查范围，加强日常督查", .require⟩
theorem cases_c55f873407d4_41 : Cases norm_c55f873407d4_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　行政执法机关应当加大对生态环境的保护力度，加强生态环境行政执法与刑事司法的衔接，建立案件移送、联合调查、会商督办、信息共享制度。 -/
def norm_c55f873407d4_46 : Norm := ⟨"行政执法机关", "加大对生态环境的保护力度，加强生态环境行政执法与刑事司法的衔接，建立案件移送、联合调查、会商督办、信息共享制度", .require⟩
theorem cases_c55f873407d4_46 : Cases norm_c55f873407d4_46 .aligned .opposed := obligation _ _

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
-/
/- 原文节选　第十三条　人力资源和社会保障部门应当会同有关部门、受委托的服务机构建立社会保障卡一卡通诚信档案。 -/
def norm_60a17cdb9197_13 : Norm := ⟨"人力资源和社会保障部门", "会同有关部门、受委托的服务机构建立社会保障卡一卡通诚信档案", .require⟩
theorem cases_60a17cdb9197_13 : Cases norm_60a17cdb9197_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　人力资源和社会保障部门应当会同有关部门、受委托的服务机构通过报刊、广播、电视和网络媒介，对社会保障卡一卡通的应用载体、适用范围、用卡规范和服务流程等开展宣传，引导持卡人积极使用，营造良好的应用服务环境。 -/
def norm_60a17cdb9197_14 : Norm := ⟨"人力资源和社会保障部门", "会同有关部门、受委托的服务机构通过报刊、广播、电视和网络媒介，对社会保障卡一卡通的应用载体、适用范围、用卡规范和服务流程等开展宣传，引导持卡人积极使用，营造良好的应用服务环境", .require⟩
theorem cases_60a17cdb9197_14 : Cases norm_60a17cdb9197_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty
