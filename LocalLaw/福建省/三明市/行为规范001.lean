import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
-/
/- 原文节选　第五条　市人民政府应当加强对万寿岩遗址保护工作的领导，把遗址保护纳入国民经济和社会发展规划，将遗址保护所需经费列入财政预算。 -/
def norm_c289e5bf08d1_5 : Norm := ⟨"市人民政府", "加强对万寿岩遗址保护工作的领导，把遗址保护纳入国民经济和社会发展规划，将遗址保护所需经费列入财政预算", .require⟩
theorem cases_c289e5bf08d1_5 : Cases norm_c289e5bf08d1_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　万寿岩遗址保护管理机构应当根据遗址保护需要，以不破坏遗址本体、保护地形地貌为前提，组织实施遗址生态环境修复，恢复植被，清理弃石弃渣，维护遗址自然风貌。 -/
def norm_c289e5bf08d1_13 : Norm := ⟨"万寿岩遗址保护管理机构", "根据遗址保护需要，以不破坏遗址本体、保护地形地貌为前提，组织实施遗址生态环境修复，恢复植被，清理弃石弃渣，维护遗址自然风貌", .require⟩
theorem cases_c289e5bf08d1_13 : Cases norm_c289e5bf08d1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市文物行政主管部门应当定期组织有关部门、机构对万寿岩遗址本体及其周边进行地质环境调查和分析，按照万寿岩遗址保护规划开展地质灾害防治，治理崩塌、滑坡、沉陷等隐患，确保遗址安全。 -/
def norm_c289e5bf08d1_14 : Norm := ⟨"市文物行政主管部门", "定期组织有关部门、机构对万寿岩遗址本体及其周边进行地质环境调查和分析，按照万寿岩遗址保护规划开展地质灾害防治，治理崩塌、滑坡、沉陷等隐患，确保遗址安全", .require⟩
theorem cases_c289e5bf08d1_14 : Cases norm_c289e5bf08d1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市文物行政主管部门应当制定万寿岩遗址保护应急预案，并在发生危及遗址安全的突发事件、自然灾害，或者发现遗址存在安全隐患时，及时启动应急预案，采取相应的处置措施。 -/
def norm_c289e5bf08d1_15 : Norm := ⟨"市文物行政主管部门", "制定万寿岩遗址保护应急预案，并在发生危及遗址安全的突发事件、自然灾害，或者发现遗址存在安全隐患时，及时启动应急预案，采取相应的处置措施", .require⟩
theorem cases_c289e5bf08d1_15 : Cases norm_c289e5bf08d1_15 .aligned .opposed := obligation _ _

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
-/
/- 原文节选　第十条　市自然资源主管部门应当组织编制山体保护规划，经市人民政府批准后公布实施，并报市人民代表大会常务委员会备案。 -/
def norm_ff7e433215ed_10 : Norm := ⟨"市自然资源主管部门", "组织编制山体保护规划，经市人民政府批准后公布实施，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_ff7e433215ed_10 : Cases norm_ff7e433215ed_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　三元区人民政府应当根据山体保护规划，设立界桩和其他保护标识，标明山体保护范围、责任单位、投诉举报电话等。 -/
def norm_ff7e433215ed_12 : Norm := ⟨"三元区人民政府", "根据山体保护规划，设立界桩和其他保护标识，标明山体保护范围、责任单位、投诉举报电话等", .require⟩
theorem cases_ff7e433215ed_12 : Cases norm_ff7e433215ed_12 .aligned .opposed := obligation _ _

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
-/
/- 原文节选　第六条　市人民政府应当加强对水库水源保护工作的领导。 -/
def norm_c728bf1fa98c_6 : Norm := ⟨"市人民政府", "加强对水库水源保护工作的领导", .require⟩
theorem cases_c728bf1fa98c_6 : Cases norm_c728bf1fa98c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当编制水库水源保护规划，并组织实施。 -/
def norm_c728bf1fa98c_10 : Norm := ⟨"市人民政府", "编制水库水源保护规划，并组织实施", .require⟩
theorem cases_c728bf1fa98c_10 : Cases norm_c728bf1fa98c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当在水库水源保护区域设立明确的地理界标和明显的警示标志，以及隔离防护、视频监控、监测预警等设施。 -/
def norm_c728bf1fa98c_13 : Norm := ⟨"市人民政府", "在水库水源保护区域设立明确的地理界标和明显的警示标志，以及隔离防护、视频监控、监测预警等设施", .require⟩
theorem cases_c728bf1fa98c_13 : Cases norm_c728bf1fa98c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　水库水源保护区域所在的县级人民政府应当改善水库水源保护区域内日常生产生活能源消耗结构，鼓励实施禁柴改燃，利用可再生能源、天然气、电力等清洁能源。 -/
def norm_c728bf1fa98c_23 : Norm := ⟨"水库水源保护区域所在的县级人民政府", "改善水库水源保护区域内日常生产生活能源消耗结构，鼓励实施禁柴改燃，利用可再生能源、天然气、电力等清洁能源", .require⟩
theorem cases_c728bf1fa98c_23 : Cases norm_c728bf1fa98c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建立健全水库水源生态保护补偿机制，设立生态保护补偿专项资金，制定具体的生态保护补偿办法，确定补偿范围、补偿标准等。 -/
def norm_c728bf1fa98c_26 : Norm := ⟨"市人民政府", "建立健全水库水源生态保护补偿机制，设立生态保护补偿专项资金，制定具体的生态保护补偿办法，确定补偿范围、补偿标准等", .require⟩
theorem cases_c728bf1fa98c_26 : Cases norm_c728bf1fa98c_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当组织对水库水源保护区域内已建的水电站开展综合论证，建立安全隐患重、生态影响大的水电站逐步退出机制。 -/
def norm_c728bf1fa98c_27 : Norm := ⟨"市人民政府", "组织对水库水源保护区域内已建的水电站开展综合论证，建立安全隐患重、生态影响大的水电站逐步退出机制", .require⟩
theorem cases_c728bf1fa98c_27 : Cases norm_c728bf1fa98c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当组织生态环境、水行政等主管部门建立水库水源统一监测、预警系统和信息共享机制。 -/
def norm_c728bf1fa98c_32 : Norm := ⟨"市人民政府", "组织生态环境、水行政等主管部门建立水库水源统一监测、预警系统和信息共享机制", .require⟩
theorem cases_c728bf1fa98c_32 : Cases norm_c728bf1fa98c_32 .aligned .opposed := obligation _ _

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当完善立法机制，加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_098a6b3f1848_6 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法机制，加强对立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_098a6b3f1848_6 : Cases norm_098a6b3f1848_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　常务委员会工作机构应当根据年度立法计划向提案人或者起草单位发送立项通知书，明确报送法规草案的时间和拟提请常务委员会第一次审议的时间，并督促年度立法计划的落实。 -/
def norm_098a6b3f1848_12 : Norm := ⟨"常务委员会工作机构", "根据年度立法计划向提案人或者起草单位发送立项通知书，明确报送法规草案的时间和拟提请常务委员会第一次审议的时间，并督促年度立法计划的落实", .require⟩
theorem cases_098a6b3f1848_12 : Cases norm_098a6b3f1848_12 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　常务委员会应当完善备案审查工作机制，细化审查内容，规范审查程序，综合运用依申请审查、主动审查、专项审查、移送审查和联合审查等方式，依法开展审查工作。 -/
def norm_098a6b3f1848_55 : Norm := ⟨"常务委员会", "完善备案审查工作机制，细化审查内容，规范审查程序，综合运用依申请审查、主动审查、专项审查、移送审查和联合审查等方式，依法开展审查工作", .require⟩
theorem cases_098a6b3f1848_55 : Cases norm_098a6b3f1848_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_098a6b3f1848_66 : Norm := ⟨"常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_098a6b3f1848_66 : Cases norm_098a6b3f1848_66 .aligned .opposed := obligation _ _

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
-/
/- 原文节选　第六条　单位和个人应当积极参与公共文明行为促进工作。 -/
def norm_1ad5a704dfeb_6 : Norm := ⟨"单位和个人", "积极参与公共文明行为促进工作", .require⟩
theorem cases_1ad5a704dfeb_6 : Cases norm_1ad5a704dfeb_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当爱国、敬业、诚信、友善，遵守法律法规、公序良俗和公共文明行为规范，参与群众性精神文明创建活动，自觉抵制不文明行为。 -/
def norm_1ad5a704dfeb_8 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，遵守法律法规、公序良俗和公共文明行为规范，参与群众性精神文明创建活动，自觉抵制不文明行为", .require⟩
theorem cases_1ad5a704dfeb_8 : Cases norm_1ad5a704dfeb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当文明使用网络，不使用粗俗语言，不通过发帖、评论等方式攻击、谩骂他人，不编造、散布虚假信息。 -/
def norm_1ad5a704dfeb_15 : Norm := ⟨"公民", "文明使用网络，不使用粗俗语言，不通过发帖、评论等方式攻击、谩骂他人，不编造、散布虚假信息", .require⟩
theorem cases_1ad5a704dfeb_15 : Cases norm_1ad5a704dfeb_15 .aligned .opposed := obligation _ _

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
-/
/- 原文节选　第六条　村（居）民委员会应当制定防火安全公约。 -/
def norm_5ce5789478fa_6 : Norm := ⟨"村（居）民委员会", "制定防火安全公约", .require⟩
theorem cases_5ce5789478fa_6 : Cases norm_5ce5789478fa_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　消防救援机构应当建立健全农村灭火救援联勤联动机制，将消防所、微型消防站纳入联勤联动范围。 -/
def norm_5ce5789478fa_14 : Norm := ⟨"消防救援机构", "建立健全农村灭火救援联勤联动机制，将消防所、微型消防站纳入联勤联动范围", .require⟩
theorem cases_5ce5789478fa_14 : Cases norm_5ce5789478fa_14 .aligned .opposed := obligation _ _

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
-/
/- 原文节选　第六条　城市管理部门应当建立养犬管理信息系统，接入网上公共服务平台，实行联网共用。 -/
def norm_09e3fa417a65_6 : Norm := ⟨"城市管理部门", "建立养犬管理信息系统，接入网上公共服务平台，实行联网共用", .require⟩
theorem cases_09e3fa417a65_6 : Cases norm_09e3fa417a65_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理部门应当建立犬只收容留检场所，对走失犬、遗弃犬、无主犬、没收犬实施收容、留检、救助、处置。 -/
def norm_09e3fa417a65_23 : Norm := ⟨"城市管理部门", "建立犬只收容留检场所，对走失犬、遗弃犬、无主犬、没收犬实施收容、留检、救助、处置", .require⟩
theorem cases_09e3fa417a65_23 : Cases norm_09e3fa417a65_23 .aligned .opposed := obligation _ _

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
-/
/- 原文节选　第十三条　城市园林绿化主管部门应当加强城市园林绿化工程质量安全监督管理并制定具体实施办法。 -/
def norm_44748d93c05a_13 : Norm := ⟨"城市园林绿化主管部门", "加强城市园林绿化工程质量安全监督管理并制定具体实施办法", .require⟩
theorem cases_44748d93c05a_13 : Cases norm_44748d93c05a_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自砍伐、移植城市树木。 -/
def norm_44748d93c05a_25 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植城市树木", .forbid⟩
theorem cases_44748d93c05a_25 : Cases norm_44748d93c05a_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　城市园林绿化主管部门应当会同或者配合有关部门建立城市园林绿化有害生物疫情以及外来物种入侵监测、预警、防控机制，编制应急预案，并组织实施。 -/
def norm_44748d93c05a_29 : Norm := ⟨"城市园林绿化主管部门", "会同或者配合有关部门建立城市园林绿化有害生物疫情以及外来物种入侵监测、预警、防控机制，编制应急预案，并组织实施", .require⟩
theorem cases_44748d93c05a_29 : Cases norm_44748d93c05a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市园林绿化主管部门应当会同有关部门加强对园林绿化企业及其从业人员的监督管理，建立城市园林绿化市场主体信用评价体系，并公布有关信息。 -/
def norm_44748d93c05a_31 : Norm := ⟨"城市园林绿化主管部门", "会同有关部门加强对园林绿化企业及其从业人员的监督管理，建立城市园林绿化市场主体信用评价体系，并公布有关信息", .require⟩
theorem cases_44748d93c05a_31 : Cases norm_44748d93c05a_31 .aligned .opposed := obligation _ _

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
-/
/- 原文节选　第二十二条　单位和个人不得擅自占用道路、桥梁、人行天桥、地下通道、广场以及其他公共场所设摊经营、加工生产、兜售物品、维修清洗车辆或者堆放、晾晒物品。 -/
def norm_54cd20e80166_22 : Norm := ⟨"单位和个人", "擅自占用道路、桥梁、人行天桥、地下通道、广场以及其他公共场所设摊经营、加工生产、兜售物品、维修清洗车辆或者堆放、晾晒物品", .forbid⟩
theorem cases_54cd20e80166_22 : Cases norm_54cd20e80166_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　城市园林绿化养护管理单位应当保持街道、街巷的行道树、绿篱、花坛、草坪以及公共绿地的整洁、美观，定期对树木、花草进行修剪，及时清除绿地内的垃圾杂物。 -/
def norm_54cd20e80166_24 : Norm := ⟨"城市园林绿化养护管理单位", "保持街道、街巷的行道树、绿篱、花坛、草坪以及公共绿地的整洁、美观，定期对树木、花草进行修剪，及时清除绿地内的垃圾杂物", .require⟩
theorem cases_54cd20e80166_24 : Cases norm_54cd20e80166_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　环境卫生设施的管理者应当负责设施的日常维护保养，保持其整洁、完好。 -/
def norm_54cd20e80166_39 : Norm := ⟨"环境卫生设施的管理者", "负责设施的日常维护保养，保持其整洁、完好", .require⟩
theorem cases_54cd20e80166_39 : Cases norm_54cd20e80166_39 .aligned .opposed := obligation _ _

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
-/
/- 原文节选　第七条　企业事业单位和其他生产经营者应当自觉履行扬尘污染防治义务，执行扬尘污染防治有关技术规范和标准，采取有效措施防止和减少扬尘污染，对所造成的损害依法承担责任。 -/
def norm_51ba0741494a_7 : Norm := ⟨"企业事业单位和其他生产经营者", "自觉履行扬尘污染防治义务，执行扬尘污染防治有关技术规范和标准，采取有效措施防止和减少扬尘污染，对所造成的损害依法承担责任", .require⟩
theorem cases_51ba0741494a_7 : Cases norm_51ba0741494a_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有扬尘污染防治监督管理职责的部门应当加强扬尘污染防治的监督管理，依法开展日常巡查、现场检查，督促落实防治措施，及时发现、查处违法行为。 -/
def norm_51ba0741494a_23 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "加强扬尘污染防治的监督管理，依法开展日常巡查、现场检查，督促落实防治措施，及时发现、查处违法行为", .require⟩
theorem cases_51ba0741494a_23 : Cases norm_51ba0741494a_23 .aligned .opposed := obligation _ _

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
-/
/- 原文节选　第六条　种子生产经营者应当建立和保存生产经营档案，提供质量和亲本育性符合国家标准的亲本种子，如实申报产地检疫，对制种户和受托人生产种子的行为进行监督，并提供生产技术指导和培训。 -/
def norm_a9d9939181bd_6 : Norm := ⟨"种子生产经营者", "建立和保存生产经营档案，提供质量和亲本育性符合国家标准的亲本种子，如实申报产地检疫，对制种户和受托人生产种子的行为进行监督，并提供生产技术指导和培训", .require⟩
theorem cases_a9d9939181bd_6 : Cases norm_a9d9939181bd_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　农业农村部门应当加强对签订委托生产合同、种子生产协议的指导，提示履约重点事项，提供维权流程操作指引。 -/
def norm_a9d9939181bd_8 : Norm := ⟨"农业农村部门", "加强对签订委托生产合同、种子生产协议的指导，提示履约重点事项，提供维权流程操作指引", .require⟩
theorem cases_a9d9939181bd_8 : Cases norm_a9d9939181bd_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农业农村部门应当统筹做好种子产地检疫、调运检疫、受委托生产种子备案等政务服务，将备案信息与种子生产承保保险机构以及所在地乡（镇）人民政府、街道办事处共享。 -/
def norm_a9d9939181bd_9 : Norm := ⟨"农业农村部门", "统筹做好种子产地检疫、调运检疫、受委托生产种子备案等政务服务，将备案信息与种子生产承保保险机构以及所在地乡（镇）人民政府、街道办事处共享", .require⟩
theorem cases_a9d9939181bd_9 : Cases norm_a9d9939181bd_9 .aligned .opposed := obligation _ _

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
-/
/- 原文节选　第十一条　县人民政府应当统筹协调历史城区与外围区域的规划建设，延续传统格局和整体风貌。 -/
def norm_f75aaeb10db0_11 : Norm := ⟨"县人民政府", "统筹协调历史城区与外围区域的规划建设，延续传统格局和整体风貌", .require⟩
theorem cases_f75aaeb10db0_11 : Cases norm_f75aaeb10db0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县住房和城乡建设主管部门应当按照名城保护规划和历史文化街区保护规划，组织相关主管部门采取微改造方式增加历史文化街区、历史地段公共开放空间，补足配套公共基础设施和公共服务设施。 -/
def norm_f75aaeb10db0_14 : Norm := ⟨"县住房和城乡建设主管部门", "按照名城保护规划和历史文化街区保护规划，组织相关主管部门采取微改造方式增加历史文化街区、历史地段公共开放空间，补足配套公共基础设施和公共服务设施", .require⟩
theorem cases_f75aaeb10db0_14 : Cases norm_f75aaeb10db0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县名城保护管理机构应当在历史地段的主要出入口，设置统一样式的保护标志，标明保护范围。 -/
def norm_f75aaeb10db0_15 : Norm := ⟨"县名城保护管理机构", "在历史地段的主要出入口，设置统一样式的保护标志，标明保护范围", .require⟩
theorem cases_f75aaeb10db0_15 : Cases norm_f75aaeb10db0_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县住房和城乡建设主管部门应当组织文化旅游、水利、城市管理等相关主管部门加强古井的保护、治理和利用，结合街巷或者庭院空间，组织修缮重要的残破古井，逐步恢复古井的景观或者使用功能。 -/
def norm_f75aaeb10db0_20 : Norm := ⟨"县住房和城乡建设主管部门", "组织文化旅游、水利、城市管理等相关主管部门加强古井的保护、治理和利用，结合街巷或者庭院空间，组织修缮重要的残破古井，逐步恢复古井的景观或者使用功能", .require⟩
theorem cases_f75aaeb10db0_20 : Cases norm_f75aaeb10db0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县住房和城乡建设主管部门应当会同相关主管部门加强历史城区内应急力量建设，制定应急处置预案，综合运用人防、物防、技防等手段，提高防灾减灾救灾能力。 -/
def norm_f75aaeb10db0_23 : Norm := ⟨"县住房和城乡建设主管部门", "会同相关主管部门加强历史城区内应急力量建设，制定应急处置预案，综合运用人防、物防、技防等手段，提高防灾减灾救灾能力", .require⟩
theorem cases_f75aaeb10db0_23 : Cases norm_f75aaeb10db0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县名城保护管理机构应当组织开展历史城区城市管理、消防安全、社会治安、房屋安全、交通秩序、业态管控等的日常巡查工作，并将巡查工作纳入社区网格化管理范围。 -/
def norm_f75aaeb10db0_24 : Norm := ⟨"县名城保护管理机构", "组织开展历史城区城市管理、消防安全、社会治安、房屋安全、交通秩序、业态管控等的日常巡查工作，并将巡查工作纳入社区网格化管理范围", .require⟩
theorem cases_f75aaeb10db0_24 : Cases norm_f75aaeb10db0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县住房和城乡建设主管部门应当组织自然资源、文化旅游等部门开展名城保护范围内的历史建筑和传统风貌建筑等历史文化资源调查评估，提出历史建筑和传统风貌建筑保护名录初步名单，明确保护责任人，经专家论证、征求利害关系人和公众意见以及向社会公示等程序后，报县人民政府确定后公布。 -/
def norm_f75aaeb10db0_26 : Norm := ⟨"县住房和城乡建设主管部门", "组织自然资源、文化旅游等部门开展名城保护范围内的历史建筑和传统风貌建筑等历史文化资源调查评估，提出历史建筑和传统风貌建筑保护名录初步名单，明确保护责任人，经专家论证、征求利害关系人和公众意见以及向社会公示等程序后，报县人民政府确定后公布", .require⟩
theorem cases_f75aaeb10db0_26 : Cases norm_f75aaeb10db0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县名城保护管理机构应当对列入保护名录的历史建筑、传统风貌建筑设置统一样式的保护标志。 -/
def norm_f75aaeb10db0_27 : Norm := ⟨"县名城保护管理机构", "对列入保护名录的历史建筑、传统风貌建筑设置统一样式的保护标志", .require⟩
theorem cases_f75aaeb10db0_27 : Cases norm_f75aaeb10db0_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县住房和城乡建设主管部门应当依法组织编制并公布历史建筑保护图则和传统风貌建筑认定和管控导则，并对保护责任人的维护、修缮行为予以督促和指导。 -/
def norm_f75aaeb10db0_30 : Norm := ⟨"县住房和城乡建设主管部门", "依法组织编制并公布历史建筑保护图则和传统风貌建筑认定和管控导则，并对保护责任人的维护、修缮行为予以督促和指导", .require⟩
theorem cases_f75aaeb10db0_30 : Cases norm_f75aaeb10db0_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县人民政府应当利用名城中重要历史事件发生地、革命文物集中区，创建爱国主义教育基地，将爱国主义教育与名城保护相结合，传承红色文化，弘扬爱国主义精神。 -/
def norm_f75aaeb10db0_36 : Norm := ⟨"县人民政府", "利用名城中重要历史事件发生地、革命文物集中区，创建爱国主义教育基地，将爱国主义教育与名城保护相结合，传承红色文化，弘扬爱国主义精神", .require⟩
theorem cases_f75aaeb10db0_36 : Cases norm_f75aaeb10db0_36 .aligned .opposed := obligation _ _

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
-/
/- 原文节选　第六条　海绵城市规划建设管理相关部门应当加强信息化和智能化建设，对海绵城市规划、审批、建设和日常监测等进行综合管理，实现信息互通共享，提升海绵城市规划建设管理水平。 -/
def norm_53a1c2d03c6e_6 : Norm := ⟨"海绵城市规划建设管理相关部门", "加强信息化和智能化建设，对海绵城市规划、审批、建设和日常监测等进行综合管理，实现信息互通共享，提升海绵城市规划建设管理水平", .require⟩
theorem cases_53a1c2d03c6e_6 : Cases norm_53a1c2d03c6e_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然资源部门应当依据国土空间详细规划将海绵城市建设主要指标纳入城市建设用地规划条件。 -/
def norm_53a1c2d03c6e_13 : Norm := ⟨"自然资源部门", "依据国土空间详细规划将海绵城市建设主要指标纳入城市建设用地规划条件", .require⟩
theorem cases_53a1c2d03c6e_13 : Cases norm_53a1c2d03c6e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　施工单位应当按照施工图设计文件和施工技术标准进行施工，对使用的建筑材料、建筑构配件和设备进行检验，确保工程质量符合海绵城市建设要求。 -/
def norm_53a1c2d03c6e_15 : Norm := ⟨"施工单位", "按照施工图设计文件和施工技术标准进行施工，对使用的建筑材料、建筑构配件和设备进行检验，确保工程质量符合海绵城市建设要求", .require⟩
theorem cases_53a1c2d03c6e_15 : Cases norm_53a1c2d03c6e_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市管理主管部门应当组织编制本行政区域海绵城市防内涝应急预案，并督促指导海绵城市设施运行维护责任人编制本单位应急处置预案。 -/
def norm_53a1c2d03c6e_21 : Norm := ⟨"城市管理主管部门", "组织编制本行政区域海绵城市防内涝应急预案，并督促指导海绵城市设施运行维护责任人编制本单位应急处置预案", .require⟩
theorem cases_53a1c2d03c6e_21 : Cases norm_53a1c2d03c6e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施。 -/
def norm_53a1c2d03c6e_22 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施", .forbid⟩
theorem cases_53a1c2d03c6e_22 : Cases norm_53a1c2d03c6e_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　城市管理主管部门应当建立海绵城市设施运行维护监督考核制度，定期向社会公布考核结果。 -/
def norm_53a1c2d03c6e_23 : Norm := ⟨"城市管理主管部门", "建立海绵城市设施运行维护监督考核制度，定期向社会公布考核结果", .require⟩
theorem cases_53a1c2d03c6e_23 : Cases norm_53a1c2d03c6e_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
