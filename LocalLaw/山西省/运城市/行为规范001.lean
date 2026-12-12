import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_5da7cfe53458_10 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_5da7cfe53458_10 : Cases norm_5da7cfe53458_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当将立法经费列入本级财政预算，并予以保障。 -/
def norm_5da7cfe53458_11 : Norm := ⟨"市人民政府", "将立法经费列入本级财政预算，并予以保障", .require⟩
theorem cases_5da7cfe53458_11 : Cases norm_5da7cfe53458_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民代表大会常务委员会应当在本届任期第一年的上半年编制五年立法规划，在每年的第四季度编制下一年度立法计划。 -/
def norm_5da7cfe53458_15 : Norm := ⟨"市人民代表大会常务委员会", "在本届任期第一年的上半年编制五年立法规划，在每年的第四季度编制下一年度立法计划", .require⟩
theorem cases_5da7cfe53458_15 : Cases norm_5da7cfe53458_15 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市人民代表大会常务委员会法制工作委员会应当在法规草案交付表决的三十日以前，将法规草案文本及其说明和相关资料报送省人民代表大会常务委员会法制工作委员会征求意见。 -/
def norm_5da7cfe53458_61 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "在法规草案交付表决的三十日以前，将法规草案文本及其说明和相关资料报送省人民代表大会常务委员会法制工作委员会征求意见", .require⟩
theorem cases_5da7cfe53458_61 : Cases norm_5da7cfe53458_61 .aligned .opposed := obligation _ _

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
-/
/- 原文节选　第四条　市人民政府应当加强对伍姓湖保护工作的领导，研究解决伍姓湖保护和管理中的重大问题，编制伍姓湖生态保护与修复规划，统筹开展伍姓湖综合治理工作，建立目标责任、评估考核、责任追究等制度，并加强监督检查。 -/
def norm_20af533136c1_4 : Norm := ⟨"市人民政府", "加强对伍姓湖保护工作的领导，研究解决伍姓湖保护和管理中的重大问题，编制伍姓湖生态保护与修复规划，统筹开展伍姓湖综合治理工作，建立目标责任、评估考核、责任追究等制度，并加强监督检查", .require⟩
theorem cases_20af533136c1_4 : Cases norm_20af533136c1_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府生态环境等有关主管部门应当按照伍姓湖生态保护与修复规划的标准要求，对伍姓湖保护范围以及主要径流区域的水体水质，采取相应的保护和污染防治措施。 -/
def norm_20af533136c1_15 : Norm := ⟨"市人民政府生态环境等有关主管部门", "按照伍姓湖生态保护与修复规划的标准要求，对伍姓湖保护范围以及主要径流区域的水体水质，采取相应的保护和污染防治措施", .require⟩
theorem cases_20af533136c1_15 : Cases norm_20af533136c1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　永济市人民政府住房和城乡建设主管部门应当对伍姓湖保护范围内的管网进行雨污分流改造，提高污水收集率和处理率。 -/
def norm_20af533136c1_17 : Norm := ⟨"永济市人民政府住房和城乡建设主管部门", "对伍姓湖保护范围内的管网进行雨污分流改造，提高污水收集率和处理率", .require⟩
theorem cases_20af533136c1_17 : Cases norm_20af533136c1_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　永济市人民政府住房和城乡建设主管部门应当在伍姓湖保护范围内建立以户分类、村庄收集、乡镇转运、县域统一处理的生活垃圾收运处置体系。 -/
def norm_20af533136c1_19 : Norm := ⟨"永济市人民政府住房和城乡建设主管部门", "在伍姓湖保护范围内建立以户分类、村庄收集、乡镇转运、县域统一处理的生活垃圾收运处置体系", .require⟩
theorem cases_20af533136c1_19 : Cases norm_20af533136c1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府生态环境主管部门应当加强伍姓湖保护范围周边畜禽养殖污染防治的监督管理，并会同农业农村主管部门合理划分规模畜禽养殖禁养区和限养区。 -/
def norm_20af533136c1_20 : Norm := ⟨"市人民政府生态环境主管部门", "加强伍姓湖保护范围周边畜禽养殖污染防治的监督管理，并会同农业农村主管部门合理划分规模畜禽养殖禁养区和限养区", .require⟩
theorem cases_20af533136c1_20 : Cases norm_20af533136c1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　永济市人民政府农业农村主管部门应当采取措施，指导伍姓湖保护范围周边农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，防止造成伍姓湖水体污染。 -/
def norm_20af533136c1_21 : Norm := ⟨"永济市人民政府农业农村主管部门", "采取措施，指导伍姓湖保护范围周边农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，防止造成伍姓湖水体污染", .require⟩
theorem cases_20af533136c1_21 : Cases norm_20af533136c1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当设置伍姓湖的最高和最低水位线，采取相应措施，保障伍姓湖的安全和水量。 -/
def norm_20af533136c1_25 : Norm := ⟨"市人民政府", "设置伍姓湖的最高和最低水位线，采取相应措施，保障伍姓湖的安全和水量", .require⟩
theorem cases_20af533136c1_25 : Cases norm_20af533136c1_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　永济市人民政府水行政主管部门应当加强伍姓湖水资源保护，坚持节水优先，对伍姓湖取水、用水和排水实行全过程管理，控制取水总量，维持合理水位。 -/
def norm_20af533136c1_26 : Norm := ⟨"永济市人民政府水行政主管部门", "加强伍姓湖水资源保护，坚持节水优先，对伍姓湖取水、用水和排水实行全过程管理，控制取水总量，维持合理水位", .require⟩
theorem cases_20af533136c1_26 : Cases norm_20af533136c1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府水行政主管部门应当对伍姓湖保护范围以及主要径流区域进行水生态系统综合治理，采取调水引流、河湖连通等措施，改善伍姓湖水环境，保护和修复水生态。 -/
def norm_20af533136c1_27 : Norm := ⟨"市人民政府水行政主管部门", "对伍姓湖保护范围以及主要径流区域进行水生态系统综合治理，采取调水引流、河湖连通等措施，改善伍姓湖水环境，保护和修复水生态", .require⟩
theorem cases_20af533136c1_27 : Cases norm_20af533136c1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　永济市人民政府有关行政主管部门应当采取措施，加强有害生物防治，严格控制引进外来生物，科学开展增殖放流，保护伍姓湖生态环境。 -/
def norm_20af533136c1_29 : Norm := ⟨"永济市人民政府有关行政主管部门", "采取措施，加强有害生物防治，严格控制引进外来生物，科学开展增殖放流，保护伍姓湖生态环境", .require⟩
theorem cases_20af533136c1_29 : Cases norm_20af533136c1_29 .aligned .opposed := obligation _ _

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
-/
/- 原文节选　第四条　市人民政府应当加强关圣文化建筑群的保护工作，将其纳入本级国民经济和社会发展规划以及城乡规划，并组织实施。 -/
def norm_4be78726363f_4 : Norm := ⟨"市人民政府", "加强关圣文化建筑群的保护工作，将其纳入本级国民经济和社会发展规划以及城乡规划，并组织实施", .require⟩
theorem cases_4be78726363f_4 : Cases norm_4be78726363f_4 .aligned .opposed := obligation _ _

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
-/
/- 原文节选　第六条　村民委员会应当通过制定村规民约、签订目标责任书等方式对涉及农村环境卫生等方面的具体事项作出约定，督促村庄内的单位和个人做好环境卫生工作。 -/
def norm_d49ce57f65e5_6 : Norm := ⟨"村民委员会", "通过制定村规民约、签订目标责任书等方式对涉及农村环境卫生等方面的具体事项作出约定，督促村庄内的单位和个人做好环境卫生工作", .require⟩
theorem cases_d49ce57f65e5_6 : Cases norm_d49ce57f65e5_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当对农村环境卫生管理所需经费给予补助。 -/
def norm_d49ce57f65e5_28 : Norm := ⟨"市人民政府", "对农村环境卫生管理所需经费给予补助", .require⟩
theorem cases_d49ce57f65e5_28 : Cases norm_d49ce57f65e5_28 .aligned .opposed := obligation _ _

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
-/
/- 原文节选　第十二条　利用古堆泉水资源的单位和个人应当遵守取水总量控制和定额管理要求，节约用水。 -/
def norm_a5a2842ebe55_12 : Norm := ⟨"利用古堆泉水资源的单位和个人", "遵守取水总量控制和定额管理要求，节约用水", .require⟩
theorem cases_a5a2842ebe55_12 : Cases norm_a5a2842ebe55_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　新绛县人民政府水行政主管部门应当对古堆泉地下水取水在线计量设施的安装和运行进行监督管理。 -/
def norm_a5a2842ebe55_14 : Norm := ⟨"新绛县人民政府水行政主管部门", "对古堆泉地下水取水在线计量设施的安装和运行进行监督管理", .require⟩
theorem cases_a5a2842ebe55_14 : Cases norm_a5a2842ebe55_14 .aligned .opposed := obligation _ _

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
-/
/- 原文节选　第九条　国家湿地公园管理机构应当制定保护管理制度，完善保护管理措施，保护水体、野生动物、植被、地形地貌和周边生态环境，保障各类公共设施的安全。 -/
def norm_e4ea228da7ef_9 : Norm := ⟨"国家湿地公园管理机构", "制定保护管理制度，完善保护管理措施，保护水体、野生动物、植被、地形地貌和周边生态环境，保障各类公共设施的安全", .require⟩
theorem cases_e4ea228da7ef_9 : Cases norm_e4ea228da7ef_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　国家湿地公园管理机构应当建立健全野生动物救护机制，对受伤、患病或者被困的野生动物采取紧急救护措施。 -/
def norm_e4ea228da7ef_11 : Norm := ⟨"国家湿地公园管理机构", "建立健全野生动物救护机制，对受伤、患病或者被困的野生动物采取紧急救护措施", .require⟩
theorem cases_e4ea228da7ef_11 : Cases norm_e4ea228da7ef_11 .aligned .opposed := obligation _ _

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
-/
/- 原文节选　第八条　市人民政府环境卫生主管部门应当建立全市建筑垃圾管理综合信息平台，推进建筑垃圾全过程监管和信息化追溯，并向社会公众提供信息发布和查询服务。 -/
def norm_0896c1ab7523_8 : Norm := ⟨"市人民政府环境卫生主管部门", "建立全市建筑垃圾管理综合信息平台，推进建筑垃圾全过程监管和信息化追溯，并向社会公众提供信息发布和查询服务", .require⟩
theorem cases_0896c1ab7523_8 : Cases norm_0896c1ab7523_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自倾倒、抛撒或者堆放建筑垃圾。 -/
def norm_0896c1ab7523_11 : Norm := ⟨"任何单位和个人", "擅自倾倒、抛撒或者堆放建筑垃圾", .forbid⟩
theorem cases_0896c1ab7523_11 : Cases norm_0896c1ab7523_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并报市、县（市、区）人民政府环境卫生主管部门备案。 -/
def norm_0896c1ab7523_18 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并报市、县（市、区）人民政府环境卫生主管部门备案", .require⟩
theorem cases_0896c1ab7523_18 : Cases norm_0896c1ab7523_18 .aligned .opposed := obligation _ _

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
-/
/- 原文节选　第四条　市人民政府应当根据国家和省有关规定制定具体考核办法，将大气污染防治重点任务和大气环境质量改善目标完成情况作为对县（市、区）人民政府和市人民政府有关部门及其主要负责人考核的重要内容。 -/
def norm_d04c33921bfa_4 : Norm := ⟨"市人民政府", "根据国家和省有关规定制定具体考核办法，将大气污染防治重点任务和大气环境质量改善目标完成情况作为对县（市、区）人民政府和市人民政府有关部门及其主要负责人考核的重要内容", .require⟩
theorem cases_d04c33921bfa_4 : Cases norm_d04c33921bfa_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当合理规划废弃物焚烧企业布局。 -/
def norm_d04c33921bfa_12 : Norm := ⟨"市人民政府", "合理规划废弃物焚烧企业布局", .require⟩
theorem cases_d04c33921bfa_12 : Cases norm_d04c33921bfa_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府交通运输主管部门应当会同生态环境主管部门建立并实施机动车排放检测和维修治理闭环管理制度。 -/
def norm_d04c33921bfa_14 : Norm := ⟨"市人民政府交通运输主管部门", "会同生态环境主管部门建立并实施机动车排放检测和维修治理闭环管理制度", .require⟩
theorem cases_d04c33921bfa_14 : Cases norm_d04c33921bfa_14 .aligned .opposed := obligation _ _

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
-/
/- 原文节选　第六条　物业服务行业协会应当发挥行业自律作用，制定居民住宅区物业消防安全管理行业公约，引导、督促物业服务企业遵守消防安全管理规定，提高消防安全服务水平。 -/
def norm_f236c8fc8fb0_6 : Norm := ⟨"物业服务行业协会", "发挥行业自律作用，制定居民住宅区物业消防安全管理行业公约，引导、督促物业服务企业遵守消防安全管理规定，提高消防安全服务水平", .require⟩
theorem cases_f236c8fc8fb0_6 : Cases norm_f236c8fc8fb0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　居民应当学习必要的消防知识，掌握安全用火、用电、用气和防火、灭火常识及逃生技能，增强自防自救能力。 -/
def norm_f236c8fc8fb0_7 : Norm := ⟨"居民", "学习必要的消防知识，掌握安全用火、用电、用气和防火、灭火常识及逃生技能，增强自防自救能力", .require⟩
theorem cases_f236c8fc8fb0_7 : Cases norm_f236c8fc8fb0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　消防救援机构应当会同应急管理、公安、住房和城乡建设、城市管理、行政审批服务管理、市场监督管理、乡镇人民政府、街道办事处等单位建立健全居民住宅区消防安全信息通报和执法协作机制。 -/
def norm_f236c8fc8fb0_17 : Norm := ⟨"消防救援机构", "会同应急管理、公安、住房和城乡建设、城市管理、行政审批服务管理、市场监督管理、乡镇人民政府、街道办事处等单位建立健全居民住宅区消防安全信息通报和执法协作机制", .require⟩
theorem cases_f236c8fc8fb0_17 : Cases norm_f236c8fc8fb0_17 .aligned .opposed := obligation _ _

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
-/
/- 原文节选　第十条　公民应当遵守法律法规、公序良俗和文明行为规范，弘扬中华民族传统美德，积极参与社会公德、职业道德、家庭美德、个人品德建设。 -/
def norm_731e89f3927c_10 : Norm := ⟨"公民", "遵守法律法规、公序良俗和文明行为规范，弘扬中华民族传统美德，积极参与社会公德、职业道德、家庭美德、个人品德建设", .require⟩
theorem cases_731e89f3927c_10 : Cases norm_731e89f3927c_10 .aligned .opposed := obligation _ _

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
-/
/- 原文节选　第十二条　公安机关交通管理部门应当建设机动车停车管理信息平台，统筹停车资源，实行信息共享，并向社会公众开放。 -/
def norm_91f42dcfaf89_12 : Norm := ⟨"公安机关交通管理部门", "建设机动车停车管理信息平台，统筹停车资源，实行信息共享，并向社会公众开放", .require⟩
theorem cases_91f42dcfaf89_12 : Cases norm_91f42dcfaf89_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公安机关交通管理部门应当在临时停车泊位现场公示停车时段、停放范围和违停后果等信息。 -/
def norm_91f42dcfaf89_18 : Norm := ⟨"公安机关交通管理部门", "在临时停车泊位现场公示停车时段、停放范围和违停后果等信息", .require⟩
theorem cases_91f42dcfaf89_18 : Cases norm_91f42dcfaf89_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自在道路上和其他公共区域内设置固定或者可移动障碍物阻碍机动车停放和通行。 -/
def norm_91f42dcfaf89_21 : Norm := ⟨"任何单位和个人", "擅自在道路上和其他公共区域内设置固定或者可移动障碍物阻碍机动车停放和通行", .forbid⟩
theorem cases_91f42dcfaf89_21 : Cases norm_91f42dcfaf89_21 .opposed .aligned := prohibition _ _

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
-/
/- 原文节选　第十八条　市人民政府应当依法划定涑水河、姚暹渠河道管理和保护范围。 -/
def norm_9e1b5bf1216a_18 : Norm := ⟨"市人民政府", "依法划定涑水河、姚暹渠河道管理和保护范围", .require⟩
theorem cases_9e1b5bf1216a_18 : Cases norm_9e1b5bf1216a_18 .aligned .opposed := obligation _ _

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
-/
/- 原文节选　第十六条　公安机关交通管理部门应当采取增设登记办理点、简化办理程序、推行带牌销售等方式，为电动自行车所有人办理登记提供便利。 -/
def norm_d2a646298fb4_16 : Norm := ⟨"公安机关交通管理部门", "采取增设登记办理点、简化办理程序、推行带牌销售等方式，为电动自行车所有人办理登记提供便利", .require⟩
theorem cases_d2a646298fb4_16 : Cases norm_d2a646298fb4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理等部门应当在人行道、公共场所合理设置电动自行车停放区域，加强停放管理。 -/
def norm_d2a646298fb4_26 : Norm := ⟨"城市管理等部门", "在人行道、公共场所合理设置电动自行车停放区域，加强停放管理", .require⟩
theorem cases_d2a646298fb4_26 : Cases norm_d2a646298fb4_26 .aligned .opposed := obligation _ _

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
-/
/- 原文节选　第六条　特种设备安全监督管理部门应当加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识，提高自我保护能力。 -/
def norm_06d3b005f081_6 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识，提高自我保护能力", .require⟩
theorem cases_06d3b005f081_6 : Cases norm_06d3b005f081_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府特种设备安全监督管理部门应当建立全市统一的电梯安全管理综合信息平台，实现电梯使用、维护保养、检验、检测、应急处置和安全监督管理的智能化、信息化，提升电梯安全管理水平。 -/
def norm_06d3b005f081_7 : Norm := ⟨"市人民政府特种设备安全监督管理部门", "建立全市统一的电梯安全管理综合信息平台，实现电梯使用、维护保养、检验、检测、应急处置和安全监督管理的智能化、信息化，提升电梯安全管理水平", .require⟩
theorem cases_06d3b005f081_7 : Cases norm_06d3b005f081_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　电梯行业协会应当加强行业自律管理，制定行业服务规范，推进行业诚信体系建设，提供电梯安全培训、宣传教育和咨询等服务，促进行业有序竞争和规范运行。 -/
def norm_06d3b005f081_8 : Norm := ⟨"电梯行业协会", "加强行业自律管理，制定行业服务规范，推进行业诚信体系建设，提供电梯安全培训、宣传教育和咨询等服务，促进行业有序竞争和规范运行", .require⟩
theorem cases_06d3b005f081_8 : Cases norm_06d3b005f081_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府特种设备安全监督管理部门应当建立电梯应急救援体系，制定电梯事故应急预案，运用电梯安全管理综合信息平台，组织、指挥、协调本市电梯应急救援工作。 -/
def norm_06d3b005f081_35 : Norm := ⟨"市人民政府特种设备安全监督管理部门", "建立电梯应急救援体系，制定电梯事故应急预案，运用电梯安全管理综合信息平台，组织、指挥、协调本市电梯应急救援工作", .require⟩
theorem cases_06d3b005f081_35 : Cases norm_06d3b005f081_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　电梯使用单位和维护保养单位应当根据市人民政府特种设备安全监督管理部门制定的电梯事故应急预案，制定本单位的电梯事故应急专项预案，并按照安全技术规范要求进行应急演练。 -/
def norm_06d3b005f081_36 : Norm := ⟨"电梯使用单位和维护保养单位", "根据市人民政府特种设备安全监督管理部门制定的电梯事故应急预案，制定本单位的电梯事故应急专项预案，并按照安全技术规范要求进行应急演练", .require⟩
theorem cases_06d3b005f081_36 : Cases norm_06d3b005f081_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　电梯使用单位和维护保养单位应当建立二十四小时值班制度，设立值班电话并确保随时有效应答。 -/
def norm_06d3b005f081_37 : Norm := ⟨"电梯使用单位和维护保养单位", "建立二十四小时值班制度，设立值班电话并确保随时有效应答", .require⟩
theorem cases_06d3b005f081_37 : Cases norm_06d3b005f081_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府特种设备安全监督管理部门应当结合年度监督检查情况，向社会发布本市电梯安全状况报告，反映电梯使用、维护保养等方面的情况。 -/
def norm_06d3b005f081_41 : Norm := ⟨"市人民政府特种设备安全监督管理部门", "结合年度监督检查情况，向社会发布本市电梯安全状况报告，反映电梯使用、维护保养等方面的情况", .require⟩
theorem cases_06d3b005f081_41 : Cases norm_06d3b005f081_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府特种设备安全监督管理部门应当每年对电梯维护保养单位进行考核，并向社会公开考核结果。 -/
def norm_06d3b005f081_42 : Norm := ⟨"市人民政府特种设备安全监督管理部门", "每年对电梯维护保养单位进行考核，并向社会公开考核结果", .require⟩
theorem cases_06d3b005f081_42 : Cases norm_06d3b005f081_42 .aligned .opposed := obligation _ _

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
-/
/- 原文节选　第四条　市人民政府应当建立综合管理协调机制，统筹解决盐湖的保护管理和开发利用中的重大问题。 -/
def norm_4e761cd0c6ec_4 : Norm := ⟨"市人民政府", "建立综合管理协调机制，统筹解决盐湖的保护管理和开发利用中的重大问题", .require⟩
theorem cases_4e761cd0c6ec_4 : Cases norm_4e761cd0c6ec_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府规划和自然资源主管部门应当在符合本级国土空间规划的前提下组织编制盐湖保护专项规划，报市人民政府批准后实施。 -/
def norm_4e761cd0c6ec_13 : Norm := ⟨"市人民政府规划和自然资源主管部门", "在符合本级国土空间规划的前提下组织编制盐湖保护专项规划，报市人民政府批准后实施", .require⟩
theorem cases_4e761cd0c6ec_13 : Cases norm_4e761cd0c6ec_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当根据规划调整盐湖保护范围内的产业结构和布局。 -/
def norm_4e761cd0c6ec_14 : Norm := ⟨"市人民政府", "根据规划调整盐湖保护范围内的产业结构和布局", .require⟩
theorem cases_4e761cd0c6ec_14 : Cases norm_4e761cd0c6ec_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当加强对盐湖保护范围内矿产资源的保护管理。 -/
def norm_4e761cd0c6ec_15 : Norm := ⟨"市人民政府", "加强对盐湖保护范围内矿产资源的保护管理", .require⟩
theorem cases_4e761cd0c6ec_15 : Cases norm_4e761cd0c6ec_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当加强对盐池禁墙、盐池神庙、虞坂古盐道、常平关帝庙等文物保护单位的保护管理。 -/
def norm_4e761cd0c6ec_17 : Norm := ⟨"市人民政府", "加强对盐池禁墙、盐池神庙、虞坂古盐道、常平关帝庙等文物保护单位的保护管理", .require⟩
theorem cases_4e761cd0c6ec_17 : Cases norm_4e761cd0c6ec_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当加强对盐湖保护范围内工业遗产的保护管理。 -/
def norm_4e761cd0c6ec_18 : Norm := ⟨"市人民政府", "加强对盐湖保护范围内工业遗产的保护管理", .require⟩
theorem cases_4e761cd0c6ec_18 : Cases norm_4e761cd0c6ec_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得非法占有和使用盐湖保护范围内的土地。 -/
def norm_4e761cd0c6ec_19 : Norm := ⟨"任何单位和个人", "非法占有和使用盐湖保护范围内的土地", .forbid⟩
theorem cases_4e761cd0c6ec_19 : Cases norm_4e761cd0c6ec_19 .opposed .aligned := prohibition _ _

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
-/
/- 原文节选　第六条　市人民政府应当加强对遗址保护工作的领导，统筹协调遗址保护管理的重大事项。 -/
def norm_66cb47dcb11d_6 : Norm := ⟨"市人民政府", "加强对遗址保护工作的领导，统筹协调遗址保护管理的重大事项", .require⟩
theorem cases_66cb47dcb11d_6 : Cases norm_66cb47dcb11d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　永济市人民政府应当将遗址保护所需经费纳入本级财政预算。 -/
def norm_66cb47dcb11d_9 : Norm := ⟨"永济市人民政府", "将遗址保护所需经费纳入本级财政预算", .require⟩
theorem cases_66cb47dcb11d_9 : Cases norm_66cb47dcb11d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　永济市人民政府应当依法在遗址保护范围和建设控制地带设置保护标志、界桩等。 -/
def norm_66cb47dcb11d_14 : Norm := ⟨"永济市人民政府", "依法在遗址保护范围和建设控制地带设置保护标志、界桩等", .require⟩
theorem cases_66cb47dcb11d_14 : Cases norm_66cb47dcb11d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　永济市文物行政部门应当会同农业农村、自然资源等相关部门建立信息共享、执法联动等协同机制，对遗址保护范围和建设控制地带内的农业生产、建设工程、产业发展等生产生活依法进行管理。 -/
def norm_66cb47dcb11d_15 : Norm := ⟨"永济市文物行政部门", "会同农业农村、自然资源等相关部门建立信息共享、执法联动等协同机制，对遗址保护范围和建设控制地带内的农业生产、建设工程、产业发展等生产生活依法进行管理", .require⟩
theorem cases_66cb47dcb11d_15 : Cases norm_66cb47dcb11d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　永济市人民政府应当依法将遗址保护范围内的土地逐步调整为文物古迹用地。 -/
def norm_66cb47dcb11d_18 : Norm := ⟨"永济市人民政府", "依法将遗址保护范围内的土地逐步调整为文物古迹用地", .require⟩
theorem cases_66cb47dcb11d_18 : Cases norm_66cb47dcb11d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　永济市人民政府应当对遗址保护范围内的现有鱼塘进行分类处置，逐步回填。 -/
def norm_66cb47dcb11d_20 : Norm := ⟨"永济市人民政府", "对遗址保护范围内的现有鱼塘进行分类处置，逐步回填", .require⟩
theorem cases_66cb47dcb11d_20 : Cases norm_66cb47dcb11d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　永济市人民政府应当推动国家考古遗址公园建设，持续推进考古工作，展示考古发掘和研究成果，打造具有保护、收藏、科研、参观、教育、游憩等功能的公共文化空间。 -/
def norm_66cb47dcb11d_25 : Norm := ⟨"永济市人民政府", "推动国家考古遗址公园建设，持续推进考古工作，展示考古发掘和研究成果，打造具有保护、收藏、科研、参观、教育、游憩等功能的公共文化空间", .require⟩
theorem cases_66cb47dcb11d_25 : Cases norm_66cb47dcb11d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　遗址保护管理机构应当加强与遗址相关的名称、标识、出土文物形象等文化品牌的建设和传播，做好相关知识产权的申请、使用、授权、保护、管理等工作。 -/
def norm_66cb47dcb11d_30 : Norm := ⟨"遗址保护管理机构", "加强与遗址相关的名称、标识、出土文物形象等文化品牌的建设和传播，做好相关知识产权的申请、使用、授权、保护、管理等工作", .require⟩
theorem cases_66cb47dcb11d_30 : Cases norm_66cb47dcb11d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　遗址保护管理机构应当公布永济市文物行政部门核定的最大承载量，制定游客流量控制方案，加强疏导和管理，确保游客和文物安全。 -/
def norm_66cb47dcb11d_31 : Norm := ⟨"遗址保护管理机构", "公布永济市文物行政部门核定的最大承载量，制定游客流量控制方案，加强疏导和管理，确保游客和文物安全", .require⟩
theorem cases_66cb47dcb11d_31 : Cases norm_66cb47dcb11d_31 .aligned .opposed := obligation _ _

end LocalLaw.Duty
