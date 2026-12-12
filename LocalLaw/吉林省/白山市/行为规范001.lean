import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
-/
/- 原文节选　第三十八条　常务委员会法制工作机构应当加强与有关的专门委员会、常务委员会工作机构及市人民政府法制部门的沟通协调，指导、督促立法规划和年度立法计划的落实。 -/
def norm_443cceb2e3e1_38 : Norm := ⟨"常务委员会法制工作机构", "加强与有关的专门委员会、常务委员会工作机构及市人民政府法制部门的沟通协调，指导、督促立法规划和年度立法计划的落实", .require⟩
theorem cases_443cceb2e3e1_38 : Cases norm_443cceb2e3e1_38 .aligned .opposed := obligation _ _

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
-/
/- 原文节选　第七条　公安机关应当设立养犬违法行为投诉举报电话，及时处理投诉举报内容，并为投诉人、举报人保密。 -/
def norm_95e45d76a4ab_7 : Norm := ⟨"公安机关", "设立养犬违法行为投诉举报电话，及时处理投诉举报内容，并为投诉人、举报人保密", .require⟩
theorem cases_95e45d76a4ab_7 : Cases norm_95e45d76a4ab_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当与农业农村、城市管理行政执法、市场监督管理、卫生健康等部门实行养犬登记、免疫、监管等信息共享，为社会公众提供相关管理和服务信息。 -/
def norm_95e45d76a4ab_17 : Norm := ⟨"公安机关", "与农业农村、城市管理行政执法、市场监督管理、卫生健康等部门实行养犬登记、免疫、监管等信息共享，为社会公众提供相关管理和服务信息", .require⟩
theorem cases_95e45d76a4ab_17 : Cases norm_95e45d76a4ab_17 .aligned .opposed := obligation _ _

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
-/
/- 原文节选　第七条　各级人民政府及其相关部门应当将改善农村人居环境纳入公益性宣传范围，充分借助广播电视、报纸杂志等传统媒体，创新利用新媒体平台，深入开展宣传报道。 -/
def norm_1b4b68a579c9_7 : Norm := ⟨"各级人民政府及其相关部门", "将改善农村人居环境纳入公益性宣传范围，充分借助广播电视、报纸杂志等传统媒体，创新利用新媒体平台，深入开展宣传报道", .require⟩
theorem cases_1b4b68a579c9_7 : Cases norm_1b4b68a579c9_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当对农村人居环境治理工作中成绩显著的单位和个人，按照国家和省有关规定给予表彰和奖励。 -/
def norm_1b4b68a579c9_9 : Norm := ⟨"各级人民政府", "对农村人居环境治理工作中成绩显著的单位和个人，按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_1b4b68a579c9_9 : Cases norm_1b4b68a579c9_9 .aligned .opposed := obligation _ _

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
-/
/- 原文节选　第十二条　城市供水企业应当建立健全水质检测制度，确保城市供水的水质符合国家规定的饮用水卫生标准。 -/
def norm_7c72b167ed04_12 : Norm := ⟨"城市供水企业", "建立健全水质检测制度，确保城市供水的水质符合国家规定的饮用水卫生标准", .require⟩
theorem cases_7c72b167ed04_12 : Cases norm_7c72b167ed04_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市供水企业应当保持不间断供水。 -/
def norm_7c72b167ed04_13 : Norm := ⟨"城市供水企业", "保持不间断供水", .require⟩
theorem cases_7c72b167ed04_13 : Cases norm_7c72b167ed04_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市公共供水企业应当定期抄录用户水表读数，准确计算用户的实际用水量，并按照水价标准向用户收取水费。 -/
def norm_7c72b167ed04_14 : Norm := ⟨"城市公共供水企业", "定期抄录用户水表读数，准确计算用户的实际用水量，并按照水价标准向用户收取水费", .require⟩
theorem cases_7c72b167ed04_14 : Cases norm_7c72b167ed04_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市供水行政主管部门应当会同有关部门划定城市公共供水管道及其附属设施的地面和地下的安全保护范围。 -/
def norm_7c72b167ed04_20 : Norm := ⟨"城市供水行政主管部门", "会同有关部门划定城市公共供水管道及其附属设施的地面和地下的安全保护范围", .require⟩
theorem cases_7c72b167ed04_20 : Cases norm_7c72b167ed04_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市供水企业应当制定城市供水设施冲洗规划，并按照规划对管网、集水井、清水池、储水池等城市供水设施进行涂衬、清洗、消毒。 -/
def norm_7c72b167ed04_24 : Norm := ⟨"城市供水企业", "制定城市供水设施冲洗规划，并按照规划对管网、集水井、清水池、储水池等城市供水设施进行涂衬、清洗、消毒", .require⟩
theorem cases_7c72b167ed04_24 : Cases norm_7c72b167ed04_24 .aligned .opposed := obligation _ _

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
-/
/- 原文节选　第五条　城市管理行政主管部门应当同有关部门建立重要事项联络会商制度，及时处理户外广告和招牌设置中遇到的重要事项。 -/
def norm_966d6c2c0b57_5 : Norm := ⟨"城市管理行政主管部门", "同有关部门建立重要事项联络会商制度，及时处理户外广告和招牌设置中遇到的重要事项", .require⟩
theorem cases_966d6c2c0b57_5 : Cases norm_966d6c2c0b57_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市管理行政主管部门应当会同城乡规划等相关行政主管部门编制户外广告设置规划，依照法定程序报请批准后予以公布。 -/
def norm_966d6c2c0b57_7 : Norm := ⟨"城市管理行政主管部门", "会同城乡规划等相关行政主管部门编制户外广告设置规划，依照法定程序报请批准后予以公布", .require⟩
theorem cases_966d6c2c0b57_7 : Cases norm_966d6c2c0b57_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市管理行政主管部门应当根据国家行业标准、户外广告设置规划等，编制户外广告和招牌技术规范并公布。 -/
def norm_966d6c2c0b57_8 : Norm := ⟨"城市管理行政主管部门", "根据国家行业标准、户外广告设置规划等，编制户外广告和招牌技术规范并公布", .require⟩
theorem cases_966d6c2c0b57_8 : Cases norm_966d6c2c0b57_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理行政主管部门应当建立户外广告和招牌设置举报投诉受理制度。 -/
def norm_966d6c2c0b57_19 : Norm := ⟨"城市管理行政主管部门", "建立户外广告和招牌设置举报投诉受理制度", .require⟩
theorem cases_966d6c2c0b57_19 : Cases norm_966d6c2c0b57_19 .aligned .opposed := obligation _ _

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
-/
/- 原文节选　第四条　市人民政府应当制定环境卫生质量标准，报省建设行政主管部门备案。 -/
def norm_042c20f82110_4 : Norm := ⟨"市人民政府", "制定环境卫生质量标准，报省建设行政主管部门备案", .require⟩
theorem cases_042c20f82110_4 : Cases norm_042c20f82110_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市市容和环境卫生行政主管部门应当与责任人签定《环境卫生责任告知书》。 -/
def norm_042c20f82110_10 : Norm := ⟨"城市市容和环境卫生行政主管部门", "与责任人签定《环境卫生责任告知书》", .require⟩
theorem cases_042c20f82110_10 : Cases norm_042c20f82110_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　环境卫生保洁作业单位应当保持环境卫生设施的整洁、完好，及时更新、维护环境卫生设施。 -/
def norm_042c20f82110_11 : Norm := ⟨"环境卫生保洁作业单位", "保持环境卫生设施的整洁、完好，及时更新、维护环境卫生设施", .require⟩
theorem cases_042c20f82110_11 : Cases norm_042c20f82110_11 .aligned .opposed := obligation _ _

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
-/
/- 原文节选　第五条　城市管理行政执法部门应当加强城市管理法律法规的宣传普及工作，增强全民守法意识，共同维护城市管理秩序。 -/
def norm_081176c8c6fd_5 : Norm := ⟨"城市管理行政执法部门", "加强城市管理法律法规的宣传普及工作，增强全民守法意识，共同维护城市管理秩序", .require⟩
theorem cases_081176c8c6fd_5 : Cases norm_081176c8c6fd_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市管理行政执法人员应当依法、全面、客观、公正、文明执法，严格履行法定程序。 -/
def norm_081176c8c6fd_10 : Norm := ⟨"城市管理行政执法人员", "依法、全面、客观、公正、文明执法，严格履行法定程序", .require⟩
theorem cases_081176c8c6fd_10 : Cases norm_081176c8c6fd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市管理行政执法部门应当依法制定权力清单和责任清单，将职责范围、执法依据、执法程序、处罚标准、救济途径和监督方式等向社会公开，接受监督。 -/
def norm_081176c8c6fd_11 : Norm := ⟨"城市管理行政执法部门", "依法制定权力清单和责任清单，将职责范围、执法依据、执法程序、处罚标准、救济途径和监督方式等向社会公开，接受监督", .require⟩
theorem cases_081176c8c6fd_11 : Cases norm_081176c8c6fd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市管理行政执法部门应当根据行为人违法行为的性质、情节和危害后果依法给予相应的行政处罚。 -/
def norm_081176c8c6fd_12 : Norm := ⟨"城市管理行政执法部门", "根据行为人违法行为的性质、情节和危害后果依法给予相应的行政处罚", .require⟩
theorem cases_081176c8c6fd_12 : Cases norm_081176c8c6fd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市管理行政执法部门应当建立健全行政执法责任制，落实行政执法公示、行政执法全过程记录、重大执法决定法制审核等制度。 -/
def norm_081176c8c6fd_13 : Norm := ⟨"城市管理行政执法部门", "建立健全行政执法责任制，落实行政执法公示、行政执法全过程记录、重大执法决定法制审核等制度", .require⟩
theorem cases_081176c8c6fd_13 : Cases norm_081176c8c6fd_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理行政执法部门应当建立日常巡查制度，及时发现、制止和查处城市管理违法违规行为。 -/
def norm_081176c8c6fd_19 : Norm := ⟨"城市管理行政执法部门", "建立日常巡查制度，及时发现、制止和查处城市管理违法违规行为", .require⟩
theorem cases_081176c8c6fd_19 : Cases norm_081176c8c6fd_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市管理行政执法部门应当加强执法队伍建设，组织开展业务培训和考核，增强城市管理行政执法能力。 -/
def norm_081176c8c6fd_21 : Norm := ⟨"城市管理行政执法部门", "加强执法队伍建设，组织开展业务培训和考核，增强城市管理行政执法能力", .require⟩
theorem cases_081176c8c6fd_21 : Cases norm_081176c8c6fd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理行政执法部门应当推动建立城市管理行政执法联席会议制度，加强城市管理行政执法部门和相关行政主管部门之间的协作。 -/
def norm_081176c8c6fd_24 : Norm := ⟨"城市管理行政执法部门", "推动建立城市管理行政执法联席会议制度，加强城市管理行政执法部门和相关行政主管部门之间的协作", .require⟩
theorem cases_081176c8c6fd_24 : Cases norm_081176c8c6fd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市管理行政执法部门和相关行政主管部门应当建立健全信息互通共享机制，促进信息交流和资源共享。 -/
def norm_081176c8c6fd_25 : Norm := ⟨"城市管理行政执法部门和相关行政主管部门", "建立健全信息互通共享机制，促进信息交流和资源共享", .require⟩
theorem cases_081176c8c6fd_25 : Cases norm_081176c8c6fd_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理行政执法部门应当建立行政违法案件移送制度。 -/
def norm_081176c8c6fd_27 : Norm := ⟨"城市管理行政执法部门", "建立行政违法案件移送制度", .require⟩
theorem cases_081176c8c6fd_27 : Cases norm_081176c8c6fd_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市管理行政执法部门应当建立投拆举报机制，向社会公布投拆举报联系方式。 -/
def norm_081176c8c6fd_29 : Norm := ⟨"城市管理行政执法部门", "建立投拆举报机制，向社会公布投拆举报联系方式", .require⟩
theorem cases_081176c8c6fd_29 : Cases norm_081176c8c6fd_29 .aligned .opposed := obligation _ _

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
-/
/- 原文节选　第十三条　城市绿化主管部门应当依法有序对城市绿地进行改造提升，优先选用适应本市自然条件、符合本市地域特色、经济合理的植物种类，科学配置乔木、亚乔木、灌木、地被植物及花卉，推广使用下沉式绿地，呈现植物群落的多样性、合理性。 -/
def norm_a3f9aa505df8_13 : Norm := ⟨"城市绿化主管部门", "依法有序对城市绿地进行改造提升，优先选用适应本市自然条件、符合本市地域特色、经济合理的植物种类，科学配置乔木、亚乔木、灌木、地被植物及花卉，推广使用下沉式绿地，呈现植物群落的多样性、合理性", .require⟩
theorem cases_a3f9aa505df8_13 : Cases norm_a3f9aa505df8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城市绿化主管部门应当对绿地、树木的管护给予技术指导。 -/
def norm_a3f9aa505df8_15 : Norm := ⟨"城市绿化主管部门", "对绿地、树木的管护给予技术指导", .require⟩
theorem cases_a3f9aa505df8_15 : Cases norm_a3f9aa505df8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自砍伐、移植城市树木。 -/
def norm_a3f9aa505df8_16 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植城市树木", .forbid⟩
theorem cases_a3f9aa505df8_16 : Cases norm_a3f9aa505df8_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_a3f9aa505df8_19 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_a3f9aa505df8_19 : Cases norm_a3f9aa505df8_19 .opposed .aligned := prohibition _ _

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
-/
/- 原文节选　第十二条　设施维护管理单位应当建立健全室外公共体育设施日常管理和维护制度，配备维护管理责任人，公布联系方式。 -/
def norm_c542d4b2f023_12 : Norm := ⟨"设施维护管理单位", "建立健全室外公共体育设施日常管理和维护制度，配备维护管理责任人，公布联系方式", .require⟩
theorem cases_c542d4b2f023_12 : Cases norm_c542d4b2f023_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　设施维护管理单位应当加强室外公共体育设施的日常管理，定期开展巡查，对损坏设施的行为及时予以劝阻和纠正。 -/
def norm_c542d4b2f023_13 : Norm := ⟨"设施维护管理单位", "加强室外公共体育设施的日常管理，定期开展巡查，对损坏设施的行为及时予以劝阻和纠正", .require⟩
theorem cases_c542d4b2f023_13 : Cases norm_c542d4b2f023_13 .aligned .opposed := obligation _ _

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
-/
/- 原文节选　第八条　市政设施行政主管部门应当编制应急预案。 -/
def norm_d42ab9f75bbe_8 : Norm := ⟨"市政设施行政主管部门", "编制应急预案", .require⟩
theorem cases_d42ab9f75bbe_8 : Cases norm_d42ab9f75bbe_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　施工单位应当按照批准的施工方案施工。 -/
def norm_d42ab9f75bbe_24 : Norm := ⟨"施工单位", "按照批准的施工方案施工", .require⟩
theorem cases_d42ab9f75bbe_24 : Cases norm_d42ab9f75bbe_24 .aligned .opposed := obligation _ _

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
-/
/- 原文节选　第五条　各级人民政府应当加强组织领导，建立部门联动机制，统筹文明祭祀管理工作中的重大事项。 -/
def norm_4dbe3a627dbe_5 : Norm := ⟨"各级人民政府", "加强组织领导，建立部门联动机制，统筹文明祭祀管理工作中的重大事项", .require⟩
theorem cases_4dbe3a627dbe_5 : Cases norm_4dbe3a627dbe_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　国家公职人员应当发挥表率作用，带动家庭、亲属和周边群众开展文明祭祀。 -/
def norm_4dbe3a627dbe_7 : Norm := ⟨"国家公职人员", "发挥表率作用，带动家庭、亲属和周边群众开展文明祭祀", .require⟩
theorem cases_4dbe3a627dbe_7 : Cases norm_4dbe3a627dbe_7 .aligned .opposed := obligation _ _

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
-/
/- 原文节选　第四条　市人民政府及其相关部门应当加强对杨靖宇将军殉国地保护工作的监督指导。 -/
def norm_a37af1cb31b6_4 : Norm := ⟨"市人民政府及其相关部门", "加强对杨靖宇将军殉国地保护工作的监督指导", .require⟩
theorem cases_a37af1cb31b6_4 : Cases norm_a37af1cb31b6_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　靖宇县人民政府文物保护主管部门应当设立杨靖宇将军殉国地保护标志和界桩。 -/
def norm_a37af1cb31b6_9 : Norm := ⟨"靖宇县人民政府文物保护主管部门", "设立杨靖宇将军殉国地保护标志和界桩", .require⟩
theorem cases_a37af1cb31b6_9 : Cases norm_a37af1cb31b6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　靖宇县人民政府应当建立杨靖宇将军殉国地保护管理等记录档案，落实档案管理责任制。 -/
def norm_a37af1cb31b6_18 : Norm := ⟨"靖宇县人民政府", "建立杨靖宇将军殉国地保护管理等记录档案，落实档案管理责任制", .require⟩
theorem cases_a37af1cb31b6_18 : Cases norm_a37af1cb31b6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　杨靖宇将军殉国地保护工作机构应当为传承和弘扬东北抗联精神的活动提供支持、帮助。 -/
def norm_a37af1cb31b6_22 : Norm := ⟨"杨靖宇将军殉国地保护工作机构", "为传承和弘扬东北抗联精神的活动提供支持、帮助", .require⟩
theorem cases_a37af1cb31b6_22 : Cases norm_a37af1cb31b6_22 .aligned .opposed := obligation _ _

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
-/
/- 原文节选　第七条　各级人民政府应当加强浑江流域水环境保护宣传教育引导，支持水环境保护科学技术研究，推广先进适用的水环境保护技术和装备。 -/
def norm_d69535dbb2d1_7 : Norm := ⟨"各级人民政府", "加强浑江流域水环境保护宣传教育引导，支持水环境保护科学技术研究，推广先进适用的水环境保护技术和装备", .require⟩
theorem cases_d69535dbb2d1_7 : Cases norm_d69535dbb2d1_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门应当加强排污口监督管理，建立本行政区域内入河排污口档案，定期开展浑江流域排污口检查，取缔非法排污口。 -/
def norm_d69535dbb2d1_24 : Norm := ⟨"生态环境主管部门", "加强排污口监督管理，建立本行政区域内入河排污口档案，定期开展浑江流域排污口检查，取缔非法排污口", .require⟩
theorem cases_d69535dbb2d1_24 : Cases norm_d69535dbb2d1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当对农村污水处理设施实行城乡统筹规划、统一建设和管理，逐步扩大污水收集管网覆盖面，推进农村污水集中处理。 -/
def norm_d69535dbb2d1_26 : Norm := ⟨"各级人民政府", "对农村污水处理设施实行城乡统筹规划、统一建设和管理，逐步扩大污水收集管网覆盖面，推进农村污水集中处理", .require⟩
theorem cases_d69535dbb2d1_26 : Cases norm_d69535dbb2d1_26 .aligned .opposed := obligation _ _

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
-/
/- 原文节选　第十六条　运营维护单位应当建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对设施进行监测评估，保障设施正常运行。 -/
def norm_521d6bdf6a3e_16 : Norm := ⟨"运营维护单位", "建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对设施进行监测评估，保障设施正常运行", .require⟩
theorem cases_521d6bdf6a3e_16 : Cases norm_521d6bdf6a3e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得非法侵占、损毁海绵城市设施。 -/
def norm_521d6bdf6a3e_18 : Norm := ⟨"任何单位和个人", "非法侵占、损毁海绵城市设施", .forbid⟩
theorem cases_521d6bdf6a3e_18 : Cases norm_521d6bdf6a3e_18 .opposed .aligned := prohibition _ _

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
-/
/- 原文节选　第五条　市人民政府应当将生态文明建设放在突出的战略位置，统一领导、统筹规划、组织协调、监督考核生态文明建设工作，保障全市生态文明建设有序推进。 -/
def norm_5aec7c0eed10_5 : Norm := ⟨"市人民政府", "将生态文明建设放在突出的战略位置，统一领导、统筹规划、组织协调、监督考核生态文明建设工作，保障全市生态文明建设有序推进", .require⟩
theorem cases_5aec7c0eed10_5 : Cases norm_5aec7c0eed10_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当加强对生态保护红线的管控。 -/
def norm_5aec7c0eed10_16 : Norm := ⟨"各级人民政府", "加强对生态保护红线的管控", .require⟩
theorem cases_5aec7c0eed10_16 : Cases norm_5aec7c0eed10_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当将生态环境监管纳入网格化管理，加强生态环境保护监管力度。 -/
def norm_5aec7c0eed10_34 : Norm := ⟨"各级人民政府", "将生态环境监管纳入网格化管理，加强生态环境保护监管力度", .require⟩
theorem cases_5aec7c0eed10_34 : Cases norm_5aec7c0eed10_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当依法加强生态环境行政执法与刑事司法的衔接，建立案件移送、案情通报、信息共享等制度。 -/
def norm_5aec7c0eed10_35 : Norm := ⟨"各级人民政府", "依法加强生态环境行政执法与刑事司法的衔接，建立案件移送、案情通报、信息共享等制度", .require⟩
theorem cases_5aec7c0eed10_35 : Cases norm_5aec7c0eed10_35 .aligned .opposed := obligation _ _

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
-/
/- 原文节选　第九条　江源区文物主管部门应当设立石人血泪山保护标志和界桩。 -/
def norm_97fb5d52596e_9 : Norm := ⟨"江源区文物主管部门", "设立石人血泪山保护标志和界桩", .require⟩
theorem cases_97fb5d52596e_9 : Cases norm_97fb5d52596e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　江源区文物主管部门应当依法建立石人血泪山保护记录档案，落实档案管理责任制。 -/
def norm_97fb5d52596e_18 : Norm := ⟨"江源区文物主管部门", "依法建立石人血泪山保护记录档案，落实档案管理责任制", .require⟩
theorem cases_97fb5d52596e_18 : Cases norm_97fb5d52596e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　石人血泪山保护工作机构应当建立讲解员服务制度，组织编写规范的讲解词，配备专职讲解员和义务讲解员队伍并加强业务培训。 -/
def norm_97fb5d52596e_21 : Norm := ⟨"石人血泪山保护工作机构", "建立讲解员服务制度，组织编写规范的讲解词，配备专职讲解员和义务讲解员队伍并加强业务培训", .require⟩
theorem cases_97fb5d52596e_21 : Cases norm_97fb5d52596e_21 .aligned .opposed := obligation _ _

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
-/
/- 原文节选　第五条　市人民政府应当将西北岔水库饮用水水源保护工作纳入国民经济和社会发展规划，并与土地利用总体规划、城乡规划、水污染防治规划相衔接。 -/
def norm_4c3cfbd4396d_5 : Norm := ⟨"市人民政府", "将西北岔水库饮用水水源保护工作纳入国民经济和社会发展规划，并与土地利用总体规划、城乡规划、水污染防治规划相衔接", .require⟩
theorem cases_4c3cfbd4396d_5 : Cases norm_4c3cfbd4396d_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当对西北岔水库饮用水水源保护管理工作做出显著贡献的单位和个人给予表彰奖励。 -/
def norm_4c3cfbd4396d_7 : Norm := ⟨"市人民政府", "对西北岔水库饮用水水源保护管理工作做出显著贡献的单位和个人给予表彰奖励", .require⟩
theorem cases_4c3cfbd4396d_7 : Cases norm_4c3cfbd4396d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立饮用水水源水质监测预警预报系统和饮用水水源水量、水质信息管理数据库系统。 -/
def norm_4c3cfbd4396d_16 : Norm := ⟨"市人民政府", "建立饮用水水源水质监测预警预报系统和饮用水水源水量、水质信息管理数据库系统", .require⟩
theorem cases_4c3cfbd4396d_16 : Cases norm_4c3cfbd4396d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府水行政部门应当制定科学开发利用饮用水资源的规划，加强对饮用水水源的保护。 -/
def norm_4c3cfbd4396d_18 : Norm := ⟨"市人民政府水行政部门", "制定科学开发利用饮用水资源的规划，加强对饮用水水源的保护", .require⟩
theorem cases_4c3cfbd4396d_18 : Cases norm_4c3cfbd4396d_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
