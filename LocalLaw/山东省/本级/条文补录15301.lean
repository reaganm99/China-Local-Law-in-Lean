import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十七条（节选）　专利行政部门行使本条第一款、第二款规定的职权，公安机关等有关部门应当予以协助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0c05f06098e_17 : Rule :=
  ⟨"专利行政部门行使本条第一款、第二款规定的职权", "公安机关等有关部门", "", "予以协助", .duty⟩
theorem rule_e0c05f06098e_17 (e : Evidence) :
    review check_e0c05f06098e_17 e = outcome check_e0c05f06098e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0c05f06098e_17.context = .yes ∧ e.party check_e0c05f06098e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0c05f06098e_17.action = .yes ∧ qualification check_e0c05f06098e_17 e = .yes :=
  review_iff check_e0c05f06098e_17 e
example : tests check_e0c05f06098e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第十七条（节选）　教育、公安、民政、司法行政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、卫生健康、应急管理、市场监督管理、城市管理等部门应当按照推进数字政府建设的要求，依法将基础管理信息和相关业务数据与乡镇人民政府对接，推进信息有序共享、互联互通，并采取措施确保信息安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b1bbe0b176b_17 : Rule :=
  ⟨"教育、公安、民政、司法行政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、卫生健康、应急管理、市场监督管理、城市管理等部门", "教育、公安、民政、司法行政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、卫生健康、应急管理、市场监督管理、城市管理等部门", "", "按照推进数字政府建设的要求，依法将基础管理信息和相关业务数据与乡镇人民政府对接，推进信息有序共享、互联互通，并采取措施确保信息安全", .duty⟩
theorem rule_4b1bbe0b176b_17 (e : Evidence) :
    review check_4b1bbe0b176b_17 e = outcome check_4b1bbe0b176b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b1bbe0b176b_17.context = .yes ∧ e.party check_4b1bbe0b176b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b1bbe0b176b_17.action = .yes ∧ qualification check_4b1bbe0b176b_17 e = .yes :=
  review_iff check_4b1bbe0b176b_17 e
example : tests check_4b1bbe0b176b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第二十一条（节选）　人力资源服务机构从事高级人才寻访服务，应当保护其所知悉的委托单位的商业秘密，并为高级人才的求职意愿保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5bceec54f28_21 : Rule :=
  ⟨"人力资源服务机构从事高级人才寻访服务，", "本分句依上下文确定的适用主体", "", "保护其所知悉的委托单位的商业秘密，并为高级人才的求职意愿保密", .duty⟩
theorem rule_f5bceec54f28_21 (e : Evidence) :
    review check_f5bceec54f28_21 e = outcome check_f5bceec54f28_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bceec54f28_21.context = .yes ∧ e.party check_f5bceec54f28_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bceec54f28_21.action = .yes ∧ qualification check_f5bceec54f28_21 e = .yes :=
  review_iff check_f5bceec54f28_21 e
example : tests check_f5bceec54f28_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十五条（节选）　实施人工影响天气作业，作业地的气象主管机构应当根据具体情况提前公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_15bfaf706842_15 : Rule :=
  ⟨"实施人工影响天气作业", "作业地的气象主管机构", "", "根据具体情况提前公告", .duty⟩
theorem rule_15bfaf706842_15 (e : Evidence) :
    review check_15bfaf706842_15 e = outcome check_15bfaf706842_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_15bfaf706842_15.context = .yes ∧ e.party check_15bfaf706842_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15bfaf706842_15.action = .yes ∧ qualification check_15bfaf706842_15 e = .yes :=
  review_iff check_15bfaf706842_15 e
example : tests check_15bfaf706842_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十六条（节选）　人工影响天气作业单位在作业过程中，收到停止作业的指令时，应当立即停止作业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_15bfaf706842_16 : Rule :=
  ⟨"人工影响天气作业单位在作业过程中，收到停止作业的指令时，", "本分句依上下文确定的适用主体", "立即", "停止作业", .duty⟩
theorem rule_15bfaf706842_16 (e : Evidence) :
    review check_15bfaf706842_16 e = outcome check_15bfaf706842_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_15bfaf706842_16.context = .yes ∧ e.party check_15bfaf706842_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15bfaf706842_16.action = .yes ∧ qualification check_15bfaf706842_16 e = .yes :=
  review_iff check_15bfaf706842_16 e
example : tests check_15bfaf706842_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十条（节选）　人工影响天气作业单位应当建立健全人工影响天气作业档案制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_15bfaf706842_20 : Rule :=
  ⟨"人工影响天气作业单位", "人工影响天气作业单位", "", "建立健全人工影响天气作业档案制度", .duty⟩
theorem rule_15bfaf706842_20 (e : Evidence) :
    review check_15bfaf706842_20 e = outcome check_15bfaf706842_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_15bfaf706842_20.context = .yes ∧ e.party check_15bfaf706842_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15bfaf706842_20.action = .yes ∧ qualification check_15bfaf706842_20 e = .yes :=
  review_iff check_15bfaf706842_20 e
example : tests check_15bfaf706842_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第十五条（节选）　县级以上人民政府应当鼓励、支持高等学校、科研机构以及其他企业事业单位和社会组织建设科研平台，促进科技人才培养；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1322f8e03c76_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "鼓励、支持高等学校、科研机构以及其他企业事业单位和社会组织建设科研平台，促进科技人才培养", .duty⟩
theorem rule_1322f8e03c76_15 (e : Evidence) :
    review check_1322f8e03c76_15 e = outcome check_1322f8e03c76_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1322f8e03c76_15.context = .yes ∧ e.party check_1322f8e03c76_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1322f8e03c76_15.action = .yes ∧ qualification check_1322f8e03c76_15 e = .yes :=
  review_iff check_1322f8e03c76_15 e
example : tests check_1322f8e03c76_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十三条（节选）　负责承办的省人民代表大会专门委员会、常务委员会工作机构对提请审议的重大事项，应当采取多种形式听取省人民代表大会代表、常务委员会组成人员的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_015d39ae1895_13 : Rule :=
  ⟨"负责承办的省人民代表大会专门委员会、常务委员会工作机构对提请审议的重大事项，", "本分句依上下文确定的适用主体", "", "采取多种形式听取省人民代表大会代表、常务委员会组成人员的意见", .duty⟩
theorem rule_015d39ae1895_13 (e : Evidence) :
    review check_015d39ae1895_13 e = outcome check_015d39ae1895_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_015d39ae1895_13.context = .yes ∧ e.party check_015d39ae1895_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_015d39ae1895_13.action = .yes ∧ qualification check_015d39ae1895_13 e = .yes :=
  review_iff check_015d39ae1895_13 e
example : tests check_015d39ae1895_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十五条（节选）　国有独资企业、国有独资公司和国有资本控股公司的主要负责人，应当接受依法进行的任期经济责任审计。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4ffc7ba2a70_15 : Rule :=
  ⟨"国有独资企业、国有独资公司和国有资本控股公司的主要负责人，", "本分句依上下文确定的适用主体", "", "接受依法进行的任期经济责任审计", .duty⟩
theorem rule_d4ffc7ba2a70_15 (e : Evidence) :
    review check_d4ffc7ba2a70_15 e = outcome check_d4ffc7ba2a70_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4ffc7ba2a70_15.context = .yes ∧ e.party check_d4ffc7ba2a70_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4ffc7ba2a70_15.action = .yes ∧ qualification check_d4ffc7ba2a70_15 e = .yes :=
  review_iff check_d4ffc7ba2a70_15 e
example : tests check_d4ffc7ba2a70_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第十条（节选）　企业技术改造项目应当执行国家建设项目环境影响评价分类管理名录制度，并治理与该项目有关的原有环境污染和生态破坏；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5d6378a7c8d_10 : Rule :=
  ⟨"企业技术改造项目", "企业技术改造项目", "", "执行国家建设项目环境影响评价分类管理名录制度，并治理与该项目有关的原有环境污染和生态破坏", .duty⟩
theorem rule_c5d6378a7c8d_10 (e : Evidence) :
    review check_c5d6378a7c8d_10 e = outcome check_c5d6378a7c8d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5d6378a7c8d_10.context = .yes ∧ e.party check_c5d6378a7c8d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5d6378a7c8d_10.action = .yes ∧ qualification check_c5d6378a7c8d_10 e = .yes :=
  review_iff check_c5d6378a7c8d_10 e
example : tests check_c5d6378a7c8d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第七条（节选）　市场主体在生产经营活动中应当遵守法律、法规，遵守社会公德、商业道德，诚实守信，公平竞争，承担安全生产、生态环境保护、耕地保护、消费者权益保护等社会责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c39065599ce_7 : Rule :=
  ⟨"市场主体在生产经营活动中", "本分句依上下文确定的适用主体", "", "遵守法律、法规，遵守社会公德、商业道德，诚实守信，公平竞争，承担安全生产、生态环境保护、耕地保护、消费者权益保护等社会责任", .duty⟩
theorem rule_6c39065599ce_7 (e : Evidence) :
    review check_6c39065599ce_7 e = outcome check_6c39065599ce_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c39065599ce_7.context = .yes ∧ e.party check_6c39065599ce_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c39065599ce_7.action = .yes ∧ qualification check_6c39065599ce_7 e = .yes :=
  review_iff check_6c39065599ce_7 e
example : tests check_6c39065599ce_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第六十七条（节选）　公用企业、中介服务机构和行业协会商会损害营商环境的，除依照有关法律、法规规定承担相应责任外，有关部门应当将其违法情况纳入信用信息公示系统和信用信息共享平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c39065599ce_67 : Rule :=
  ⟨"公用企业、中介服务机构和行业协会商会损害营商环境的，除依照有关法律、法规规定承担相应责任外", "有关部门", "", "将其违法情况纳入信用信息公示系统和信用信息共享平台", .duty⟩
theorem rule_6c39065599ce_67 (e : Evidence) :
    review check_6c39065599ce_67 e = outcome check_6c39065599ce_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c39065599ce_67.context = .yes ∧ e.party check_6c39065599ce_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c39065599ce_67.action = .yes ∧ qualification check_6c39065599ce_67 e = .yes :=
  review_iff check_6c39065599ce_67 e
example : tests check_6c39065599ce_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二十七条（节选）　对优秀运动员应当在升学、退役安置、医疗保健等方面给予优待，具体办法按照省有关规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c17d88d1e05_27 : Rule :=
  ⟨"对优秀运动员", "本分句依上下文确定的适用主体", "", "在升学、退役安置、医疗保健等方面给予优待，具体办法按照省有关规定执行", .duty⟩
theorem rule_3c17d88d1e05_27 (e : Evidence) :
    review check_3c17d88d1e05_27 e = outcome check_3c17d88d1e05_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c17d88d1e05_27.context = .yes ∧ e.party check_3c17d88d1e05_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c17d88d1e05_27.action = .yes ∧ qualification check_3c17d88d1e05_27 e = .yes :=
  review_iff check_3c17d88d1e05_27 e
example : tests check_3c17d88d1e05_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第七条（节选）　县级以上人民政府发展改革、教育、民族宗教、公安、民政、财政、人力资源社会保障、国土资源、住房城乡建设、城乡规划、农业、文化、卫生和计划生育、旅游、地方税务、工商行政管理、园林、城市管理等部门和机构应当根据各自职责，共同做好全民健身工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e295a5e49ce0_7 : Rule :=
  ⟨"县级以上人民政府发展改革、教育、民族宗教、公安、民政、财政、人力资源社会保障、国土资源、住房城乡建设、城乡规划、农业、文化、卫生和计划生育、旅游、地方税务、工商行政管理、园林、城市管理等部门和机构", "县级以上人民政府发展改革、教育、民族宗教、公安、民政、财政、人力资源社会保障、国土资源、住房城乡建设、城乡规划、农业、文化、卫生和计划生育、旅游、地方税务、工商行政管理、园林、城市管理等部门和机构", "", "根据各自职责，共同做好全民健身工作", .duty⟩
theorem rule_e295a5e49ce0_7 (e : Evidence) :
    review check_e295a5e49ce0_7 e = outcome check_e295a5e49ce0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e295a5e49ce0_7.context = .yes ∧ e.party check_e295a5e49ce0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e295a5e49ce0_7.action = .yes ∧ qualification check_e295a5e49ce0_7 e = .yes :=
  review_iff check_e295a5e49ce0_7 e
example : tests check_e295a5e49ce0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十一条（节选）　无偿公共法律服务应当优先向享受最低生活保障待遇、支出型贫困和低收入家庭、特困供养人员、残疾人、农民工、老年人、未成年人等特殊群体以及军人军属、退役军人等优抚对象提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff516fa19743_21 : Rule :=
  ⟨"无偿公共法律服务", "无偿公共法律服务", "优先", "向享受最低生活保障待遇、支出型贫困和低收入家庭、特困供养人员、残疾人、农民工、老年人、未成年人等特殊群体以及军人军属、退役军人等优抚对象提供", .duty⟩
theorem rule_ff516fa19743_21 (e : Evidence) :
    review check_ff516fa19743_21 e = outcome check_ff516fa19743_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff516fa19743_21.context = .yes ∧ e.party check_ff516fa19743_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff516fa19743_21.action = .yes ∧ qualification check_ff516fa19743_21 e = .yes :=
  review_iff check_ff516fa19743_21 e
example : tests check_ff516fa19743_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第三条（节选）　警务辅助人员管理工作应当坚持中国共产党的领导，遵循统一领导、科学配置、分级管理、严格监督的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_3 : Rule :=
  ⟨"警务辅助人员管理工作", "警务辅助人员管理工作", "", "坚持中国共产党的领导，遵循统一领导、科学配置、分级管理、严格监督的原则", .duty⟩
theorem rule_0ee12b4ac75d_3 (e : Evidence) :
    review check_0ee12b4ac75d_3 e = outcome check_0ee12b4ac75d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_3.context = .yes ∧ e.party check_0ee12b4ac75d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_3.action = .yes ∧ qualification check_0ee12b4ac75d_3 e = .yes :=
  review_iff check_0ee12b4ac75d_3 e
example : tests check_0ee12b4ac75d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第六条（节选）　警务辅助人员协助公安机关人民警察开展工作的行为依法受保护，公民、法人和其他组织应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_6 : Rule :=
  ⟨"警务辅助人员协助公安机关人民警察开展工作的行为依法受保护", "公民、法人和其他组织", "", "予以配合", .duty⟩
theorem rule_0ee12b4ac75d_6 (e : Evidence) :
    review check_0ee12b4ac75d_6 e = outcome check_0ee12b4ac75d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_6.context = .yes ∧ e.party check_0ee12b4ac75d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_6.action = .yes ∧ qualification check_0ee12b4ac75d_6 e = .yes :=
  review_iff check_0ee12b4ac75d_6 e
example : tests check_0ee12b4ac75d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十七条（节选）　文职警务辅助人员可以协助开展业务咨询、证件办理等服务工作，为现场勘查、检验鉴定等提供技术支持，从事警务保障等工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_17 : Rule :=
  ⟨"文职警务辅助人员", "文职警务辅助人员", "", "协助开展业务咨询、证件办理等服务工作，为现场勘查、检验鉴定等提供技术支持，从事警务保障等工作", .choice⟩
theorem rule_0ee12b4ac75d_17 (e : Evidence) :
    review check_0ee12b4ac75d_17 e = outcome check_0ee12b4ac75d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_17.context = .yes ∧ e.party check_0ee12b4ac75d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_17.action = .yes ∧ qualification check_0ee12b4ac75d_17 e = .yes :=
  review_iff check_0ee12b4ac75d_17 e
example : tests check_0ee12b4ac75d_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十八条（节选）　警务辅助人员在工作期间，具备相应资格的，经所在公安机关批准，可以驾驶或者操作警用交通工具和装备。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_18 : Rule :=
  ⟨"警务辅助人员在工作期间，具备相应资格的，经所在公安机关批准，", "本分句依上下文确定的适用主体", "", "驾驶或者操作警用交通工具和装备", .choice⟩
theorem rule_0ee12b4ac75d_18 (e : Evidence) :
    review check_0ee12b4ac75d_18 e = outcome check_0ee12b4ac75d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_18.context = .yes ∧ e.party check_0ee12b4ac75d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_18.action = .yes ∧ qualification check_0ee12b4ac75d_18 e = .yes :=
  review_iff check_0ee12b4ac75d_18 e
example : tests check_0ee12b4ac75d_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第二十一条（节选）　警务辅助人员的薪酬标准应当与所从事工作的专业性、危险性、劳动强度等相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_21 : Rule :=
  ⟨"警务辅助人员的薪酬标准", "警务辅助人员的薪酬标准", "", "与所从事工作的专业性、危险性、劳动强度等相适应", .duty⟩
theorem rule_0ee12b4ac75d_21 (e : Evidence) :
    review check_0ee12b4ac75d_21 e = outcome check_0ee12b4ac75d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_21.context = .yes ∧ e.party check_0ee12b4ac75d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_21.action = .yes ∧ qualification check_0ee12b4ac75d_21 e = .yes :=
  review_iff check_0ee12b4ac75d_21 e
example : tests check_0ee12b4ac75d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第二十四条（节选）　招录机关可以按照国家有关规定，面向特别优秀的警务辅助人员招录人民警察。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_24 : Rule :=
  ⟨"招录机关", "招录机关", "", "按照国家有关规定，面向特别优秀的警务辅助人员招录人民警察", .choice⟩
theorem rule_0ee12b4ac75d_24 (e : Evidence) :
    review check_0ee12b4ac75d_24 e = outcome check_0ee12b4ac75d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_24.context = .yes ∧ e.party check_0ee12b4ac75d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_24.action = .yes ∧ qualification check_0ee12b4ac75d_24 e = .yes :=
  review_iff check_0ee12b4ac75d_24 e
example : tests check_0ee12b4ac75d_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第二十七条（节选）　县级以上人民政府机关事务管理部门应当根据工作需要，按照规定为警务辅助人员配备必要的交通工具。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee12b4ac75d_27 : Rule :=
  ⟨"县级以上人民政府机关事务管理部门", "县级以上人民政府机关事务管理部门", "", "根据工作需要，按照规定为警务辅助人员配备必要的交通工具", .duty⟩
theorem rule_0ee12b4ac75d_27 (e : Evidence) :
    review check_0ee12b4ac75d_27 e = outcome check_0ee12b4ac75d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee12b4ac75d_27.context = .yes ∧ e.party check_0ee12b4ac75d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee12b4ac75d_27.action = .yes ∧ qualification check_0ee12b4ac75d_27 e = .yes :=
  review_iff check_0ee12b4ac75d_27 e
example : tests check_0ee12b4ac75d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十二条（节选）　兽药经营者不得向兽药生产经营企业以外的单位和个人销售兽用原料药。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1aa2e44d4e4_22 : Rule :=
  ⟨"兽药经营者", "兽药经营者", "", "向兽药生产经营企业以外的单位和个人销售兽用原料药", .ban⟩
theorem rule_f1aa2e44d4e4_22 (e : Evidence) :
    review check_f1aa2e44d4e4_22 e = outcome check_f1aa2e44d4e4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_22.context = .yes ∧ e.party check_f1aa2e44d4e4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_22.action = .yes ∧ qualification check_f1aa2e44d4e4_22 e = .yes :=
  review_iff check_f1aa2e44d4e4_22 e
example : tests check_f1aa2e44d4e4_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十三条（节选）　农药、兽药、饲料和饲料添加剂的生产经营者应当建立进货检查验收、索证索票制度和采购台账、销售台账。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1aa2e44d4e4_23 : Rule :=
  ⟨"农药、兽药、饲料和饲料添加剂的生产经营者", "农药、兽药、饲料和饲料添加剂的生产经营者", "", "建立进货检查验收、索证索票制度和采购台账、销售台账", .duty⟩
theorem rule_f1aa2e44d4e4_23 (e : Evidence) :
    review check_f1aa2e44d4e4_23 e = outcome check_f1aa2e44d4e4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_23.context = .yes ∧ e.party check_f1aa2e44d4e4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_23.action = .yes ∧ qualification check_f1aa2e44d4e4_23 e = .yes :=
  review_iff check_f1aa2e44d4e4_23 e
example : tests check_f1aa2e44d4e4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十九条（节选）　农业技术推广机构应当加强对农产品生产经营者质量安全知识和技能的培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1aa2e44d4e4_29 : Rule :=
  ⟨"农业技术推广机构", "农业技术推广机构", "", "加强对农产品生产经营者质量安全知识和技能的培训", .duty⟩
theorem rule_f1aa2e44d4e4_29 (e : Evidence) :
    review check_f1aa2e44d4e4_29 e = outcome check_f1aa2e44d4e4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_29.context = .yes ∧ e.party check_f1aa2e44d4e4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_29.action = .yes ∧ qualification check_f1aa2e44d4e4_29 e = .yes :=
  review_iff check_f1aa2e44d4e4_29 e
example : tests check_f1aa2e44d4e4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十四条（节选）　县级以上人民政府农业农村、林业部门应当大力推广高效低风险农药和高效精准施药机械，推行专业化防治、绿色防控等措施，推进化学农药减量增效。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1aa2e44d4e4_34 : Rule :=
  ⟨"县级以上人民政府农业农村、林业部门", "县级以上人民政府农业农村、林业部门", "", "大力推广高效低风险农药和高效精准施药机械，推行专业化防治、绿色防控等措施，推进化学农药减量增效", .duty⟩
theorem rule_f1aa2e44d4e4_34 (e : Evidence) :
    review check_f1aa2e44d4e4_34 e = outcome check_f1aa2e44d4e4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_34.context = .yes ∧ e.party check_f1aa2e44d4e4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_34.action = .yes ∧ qualification check_f1aa2e44d4e4_34 e = .yes :=
  review_iff check_f1aa2e44d4e4_34 e
example : tests check_f1aa2e44d4e4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十二条（节选）　学校、托幼机构、医疗机构、养老机构、建筑工地等集中用餐单位的食堂应当制定并实施原料控制要求，索取、留存食用农产品承诺达标合格证等合格证明和进货凭证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1aa2e44d4e4_52 : Rule :=
  ⟨"学校、托幼机构、医疗机构、养老机构、建筑工地等集中用餐单位的食堂", "本分句依上下文确定的适用主体", "", "制定并实施原料控制要求，索取、留存食用农产品承诺达标合格证等合格证明和进货凭证", .duty⟩
theorem rule_f1aa2e44d4e4_52 (e : Evidence) :
    review check_f1aa2e44d4e4_52 e = outcome check_f1aa2e44d4e4_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_52.context = .yes ∧ e.party check_f1aa2e44d4e4_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_52.action = .yes ∧ qualification check_f1aa2e44d4e4_52 e = .yes :=
  review_iff check_f1aa2e44d4e4_52 e
example : tests check_f1aa2e44d4e4_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十三条（节选）　县级以上人民政府农业农村、林业、畜牧兽医、市场监督管理、公安、交通运输等部门应当建立健全农产品质量安全全程监督管理协作机制，加强信息共享和执法协作，对案情复杂或者社会影响较大的案件开展联合调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1aa2e44d4e4_53 : Rule :=
  ⟨"县级以上人民政府农业农村、林业、畜牧兽医、市场监督管理、公安、交通运输等部门", "县级以上人民政府农业农村、林业、畜牧兽医、市场监督管理、公安、交通运输等部门", "", "建立健全农产品质量安全全程监督管理协作机制，加强信息共享和执法协作，对案情复杂或者社会影响较大的案件开展联合调查处理", .duty⟩
theorem rule_f1aa2e44d4e4_53 (e : Evidence) :
    review check_f1aa2e44d4e4_53 e = outcome check_f1aa2e44d4e4_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1aa2e44d4e4_53.context = .yes ∧ e.party check_f1aa2e44d4e4_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1aa2e44d4e4_53.action = .yes ∧ qualification check_f1aa2e44d4e4_53 e = .yes :=
  review_iff check_f1aa2e44d4e4_53 e
example : tests check_f1aa2e44d4e4_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十六条（节选）　县（市、区）农业农村主管部门应当按照国家和省制定的农村户用沼气工程技术标准和规范，为农村居民应用沼气提供技术指导和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32692cda7987_16 : Rule :=
  ⟨"县（市、区）农业农村主管部门", "县（市、区）农业农村主管部门", "", "按照国家和省制定的农村户用沼气工程技术标准和规范，为农村居民应用沼气提供技术指导和服务", .duty⟩
theorem rule_32692cda7987_16 (e : Evidence) :
    review check_32692cda7987_16 e = outcome check_32692cda7987_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_32692cda7987_16.context = .yes ∧ e.party check_32692cda7987_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32692cda7987_16.action = .yes ∧ qualification check_32692cda7987_16 e = .yes :=
  review_iff check_32692cda7987_16 e
example : tests check_32692cda7987_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第九条（节选）　县级经营管理部门可以将其审计范围内的审计事项授权乡（镇）经营管理部门审计；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7333a7e5c99c_9 : Rule :=
  ⟨"县级经营管理部门", "县级经营管理部门", "", "将其审计范围内的审计事项授权乡（镇）经营管理部门审计", .choice⟩
theorem rule_7333a7e5c99c_9 (e : Evidence) :
    review check_7333a7e5c99c_9 e = outcome check_7333a7e5c99c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7333a7e5c99c_9.context = .yes ∧ e.party check_7333a7e5c99c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7333a7e5c99c_9.action = .yes ∧ qualification check_7333a7e5c99c_9 e = .yes :=
  review_iff check_7333a7e5c99c_9 e
example : tests check_7333a7e5c99c_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二十条（节选）　从事动物诊疗活动的机构，应当依法取得动物诊疗许可证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25adf47f94ad_20 : Rule :=
  ⟨"从事动物诊疗活动的机构，", "本分句依上下文确定的适用主体", "依法", "取得动物诊疗许可证", .duty⟩
theorem rule_25adf47f94ad_20 (e : Evidence) :
    review check_25adf47f94ad_20 e = outcome check_25adf47f94ad_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_25adf47f94ad_20.context = .yes ∧ e.party check_25adf47f94ad_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25adf47f94ad_20.action = .yes ∧ qualification check_25adf47f94ad_20 e = .yes :=
  review_iff check_25adf47f94ad_20 e
example : tests check_25adf47f94ad_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十九条（节选）　其他单位和个人应当按照规定对其产生的病死动物和病害动物产品自行进行无害化处理，或者委托无害化处理运营单位集中处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25adf47f94ad_39 : Rule :=
  ⟨"其他单位和个人", "其他单位和个人", "", "按照规定对其产生的病死动物和病害动物产品自行进行无害化处理，或者委托无害化处理运营单位集中处理", .duty⟩
theorem rule_25adf47f94ad_39 (e : Evidence) :
    review check_25adf47f94ad_39 e = outcome check_25adf47f94ad_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_25adf47f94ad_39.context = .yes ∧ e.party check_25adf47f94ad_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25adf47f94ad_39.action = .yes ∧ qualification check_25adf47f94ad_39 e = .yes :=
  review_iff check_25adf47f94ad_39 e
example : tests check_25adf47f94ad_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第二十九条（节选）　劳动者患病或者非因工负伤，在规定的医疗期满后，用人单位应当根据劳动者的身体状况安排适当的工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7912c8cb29ce_29 : Rule :=
  ⟨"劳动者患病或者非因工负伤，在规定的医疗期满后", "用人单位", "", "根据劳动者的身体状况安排适当的工作", .duty⟩
theorem rule_7912c8cb29ce_29 (e : Evidence) :
    review check_7912c8cb29ce_29 e = outcome check_7912c8cb29ce_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7912c8cb29ce_29.context = .yes ∧ e.party check_7912c8cb29ce_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7912c8cb29ce_29.action = .yes ∧ qualification check_7912c8cb29ce_29 e = .yes :=
  review_iff check_7912c8cb29ce_29 e
example : tests check_7912c8cb29ce_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第四条（节选）　各级公安、市场监督管理、财政等有关行政部门，应当在各自的职权范围内协同人力资源社会保障行政部门做好劳动和社会保障监察工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87fc29f19990_4 : Rule :=
  ⟨"各级公安、市场监督管理、财政等有关行政部门，", "本分句依上下文确定的适用主体", "", "在各自的职权范围内协同人力资源社会保障行政部门做好劳动和社会保障监察工作", .duty⟩
theorem rule_87fc29f19990_4 (e : Evidence) :
    review check_87fc29f19990_4 e = outcome check_87fc29f19990_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_87fc29f19990_4.context = .yes ∧ e.party check_87fc29f19990_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87fc29f19990_4.action = .yes ∧ qualification check_87fc29f19990_4 e = .yes :=
  review_iff check_87fc29f19990_4 e
example : tests check_87fc29f19990_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十三条（节选）　人力资源社会保障行政部门没有法律、法规依据或者超越管辖权限对用人单位进行检查的，用人单位有权拒绝检查。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87fc29f19990_13 : Rule :=
  ⟨"人力资源社会保障行政部门没有法律、法规依据或者超越管辖权限对用人单位进行检查的", "用人单位", "", "拒绝检查", .right⟩
theorem rule_87fc29f19990_13 (e : Evidence) :
    review check_87fc29f19990_13 e = outcome check_87fc29f19990_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_87fc29f19990_13.context = .yes ∧ e.party check_87fc29f19990_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87fc29f19990_13.action = .yes ∧ qualification check_87fc29f19990_13 e = .yes :=
  review_iff check_87fc29f19990_13 e
example : tests check_87fc29f19990_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第二十七条（节选）　公安机关应当对报案人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_056e36bc6b07_27 : Rule :=
  ⟨"公安机关", "公安机关", "", "对报案人的信息予以保密", .duty⟩
theorem rule_056e36bc6b07_27 (e : Evidence) :
    review check_056e36bc6b07_27 e = outcome check_056e36bc6b07_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_27.context = .yes ∧ e.party check_056e36bc6b07_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_27.action = .yes ∧ qualification check_056e36bc6b07_27 e = .yes :=
  review_iff check_056e36bc6b07_27 e
example : tests check_056e36bc6b07_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十七条（节选）　受害人是无民事行为能力人、限制民事行为能力人，或者因年老、残疾、重病、受到强制、受到威吓等原因无法自行申请的，其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_056e36bc6b07_37 : Rule :=
  ⟨"受害人是无民事行为能力人、限制民事行为能力人，或者因年老、残疾、重病、受到强制、受到威吓等原因无法自行申请的", "其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构", "", "代为申请", .choice⟩
theorem rule_056e36bc6b07_37 (e : Evidence) :
    review check_056e36bc6b07_37 e = outcome check_056e36bc6b07_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_37.context = .yes ∧ e.party check_056e36bc6b07_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_37.action = .yes ∧ qualification check_056e36bc6b07_37 e = .yes :=
  review_iff check_056e36bc6b07_37 e
example : tests check_056e36bc6b07_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十三条（节选）　人身安全保护令应当向申请人、被申请人或者其同住成年家属，以及公安派出所和居民委员会、村民委员会等有关组织送达。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_056e36bc6b07_43 : Rule :=
  ⟨"人身安全保护令", "本分句依上下文确定的适用主体", "", "向申请人、被申请人或者其同住成年家属，以及公安派出所和居民委员会、村民委员会等有关组织送达", .duty⟩
theorem rule_056e36bc6b07_43 (e : Evidence) :
    review check_056e36bc6b07_43 e = outcome check_056e36bc6b07_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_43.context = .yes ∧ e.party check_056e36bc6b07_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_43.action = .yes ∧ qualification check_056e36bc6b07_43 e = .yes :=
  review_iff check_056e36bc6b07_43 e
example : tests check_056e36bc6b07_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十六条（节选）　公安机关以及居民委员会、村民委员会等应当协助人民法院执行人身安全保护令。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_056e36bc6b07_46 : Rule :=
  ⟨"公安机关以及居民委员会、村民委员会等", "本分句依上下文确定的适用主体", "", "协助人民法院执行人身安全保护令", .duty⟩
theorem rule_056e36bc6b07_46 (e : Evidence) :
    review check_056e36bc6b07_46 e = outcome check_056e36bc6b07_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_056e36bc6b07_46.context = .yes ∧ e.party check_056e36bc6b07_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_056e36bc6b07_46.action = .yes ∧ qualification check_056e36bc6b07_46 e = .yes :=
  review_iff check_056e36bc6b07_46 e
example : tests check_056e36bc6b07_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十四条（节选）　家庭及其成员在家庭生活中，应当培养形成科学健康、物尽其用、防止浪费的良好习惯，并按照日常生活实际需要采购、储存和制作食品，或者购买预制食品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eb69f845e54_14 : Rule :=
  ⟨"家庭及其成员在家庭生活中，", "本分句依上下文确定的适用主体", "", "培养形成科学健康、物尽其用、防止浪费的良好习惯，并按照日常生活实际需要采购、储存和制作食品，或者购买预制食品", .duty⟩
theorem rule_8eb69f845e54_14 (e : Evidence) :
    review check_8eb69f845e54_14 e = outcome check_8eb69f845e54_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eb69f845e54_14.context = .yes ∧ e.party check_8eb69f845e54_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eb69f845e54_14.action = .yes ∧ qualification check_8eb69f845e54_14 e = .yes :=
  review_iff check_8eb69f845e54_14 e
example : tests check_8eb69f845e54_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十五条（节选）　口岸综合管理机构可以组织检查检验机关，对出入境交通运输工具及进出口货物集中办理检查、检验手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9bad2dc8c42_15 : Rule :=
  ⟨"口岸综合管理机构", "口岸综合管理机构", "", "组织检查检验机关，对出入境交通运输工具及进出口货物集中办理检查、检验手续", .choice⟩
theorem rule_f9bad2dc8c42_15 (e : Evidence) :
    review check_f9bad2dc8c42_15 e = outcome check_f9bad2dc8c42_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9bad2dc8c42_15.context = .yes ∧ e.party check_f9bad2dc8c42_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9bad2dc8c42_15.action = .yes ∧ qualification check_f9bad2dc8c42_15 e = .yes :=
  review_iff check_f9bad2dc8c42_15 e
example : tests check_f9bad2dc8c42_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第十条（节选）　司法鉴定机构负责人必须是专职司法鉴定人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_980f8451f170_10 : Rule :=
  ⟨"司法鉴定机构负责人", "司法鉴定机构负责人", "", "是专职司法鉴定人", .duty⟩
theorem rule_980f8451f170_10 (e : Evidence) :
    review check_980f8451f170_10 e = outcome check_980f8451f170_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_980f8451f170_10.context = .yes ∧ e.party check_980f8451f170_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980f8451f170_10.action = .yes ∧ qualification check_980f8451f170_10 e = .yes :=
  review_iff check_980f8451f170_10 e
example : tests check_980f8451f170_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第四十二条（节选）　司法鉴定人经人民法院通知出庭作证的，应当出庭作证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_980f8451f170_42 : Rule :=
  ⟨"司法鉴定人经人民法院通知出庭作证的，", "本分句依上下文确定的适用主体", "", "出庭作证", .duty⟩
theorem rule_980f8451f170_42 (e : Evidence) :
    review check_980f8451f170_42 e = outcome check_980f8451f170_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_980f8451f170_42.context = .yes ∧ e.party check_980f8451f170_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980f8451f170_42.action = .yes ∧ qualification check_980f8451f170_42 e = .yes :=
  review_iff check_980f8451f170_42 e
example : tests check_980f8451f170_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第五十条（节选）　司法鉴定协会根据需要，可以设立专门委员会和专业委员会，按照协会章程履行职责。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_980f8451f170_50 : Rule :=
  ⟨"司法鉴定协会根据需要，", "本分句依上下文确定的适用主体", "", "设立专门委员会和专业委员会，按照协会章程履行职责", .choice⟩
theorem rule_980f8451f170_50 (e : Evidence) :
    review check_980f8451f170_50 e = outcome check_980f8451f170_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_980f8451f170_50.context = .yes ∧ e.party check_980f8451f170_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980f8451f170_50.action = .yes ∧ qualification check_980f8451f170_50 e = .yes :=
  review_iff check_980f8451f170_50 e
example : tests check_980f8451f170_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第六条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和个人，应当采取有效措施，防止或者减少固体废物污染，对所造成的污染依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0655d78b77ae_6 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和个人，", "本分句依上下文确定的适用主体", "", "采取有效措施，防止或者减少固体废物污染，对所造成的污染依法承担责任", .duty⟩
theorem rule_0655d78b77ae_6 (e : Evidence) :
    review check_0655d78b77ae_6 e = outcome check_0655d78b77ae_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0655d78b77ae_6.context = .yes ∧ e.party check_0655d78b77ae_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0655d78b77ae_6.action = .yes ∧ qualification check_0655d78b77ae_6 e = .yes :=
  review_iff check_0655d78b77ae_6 e
example : tests check_0655d78b77ae_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第九条（节选）　建设工业固体废物、危险废物集中贮存、利用、处置设施、场所以及尾矿库，应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等分区管控要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0655d78b77ae_9 : Rule :=
  ⟨"建设工业固体废物、危险废物集中贮存、利用、处置设施、场所以及尾矿库，", "本分句依上下文确定的适用主体", "", "符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等分区管控要求", .duty⟩
theorem rule_0655d78b77ae_9 (e : Evidence) :
    review check_0655d78b77ae_9 e = outcome check_0655d78b77ae_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0655d78b77ae_9.context = .yes ∧ e.party check_0655d78b77ae_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0655d78b77ae_9.action = .yes ∧ qualification check_0655d78b77ae_9 e = .yes :=
  review_iff check_0655d78b77ae_9 e
example : tests check_0655d78b77ae_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十八条（节选）　关闭、闲置、拆除危险废物集中处置场所、设施的，危险废物集中处置单位应当妥善处置残余危险废物，并对场地、设施、设备、容器等进行无害化处理，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0655d78b77ae_38 : Rule :=
  ⟨"关闭、闲置、拆除危险废物集中处置场所、设施的", "危险废物集中处置单位", "", "妥善处置残余危险废物，并对场地、设施、设备、容器等进行无害化处理，防止污染环境", .duty⟩
theorem rule_0655d78b77ae_38 (e : Evidence) :
    review check_0655d78b77ae_38 e = outcome check_0655d78b77ae_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0655d78b77ae_38.context = .yes ∧ e.party check_0655d78b77ae_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0655d78b77ae_38.action = .yes ∧ qualification check_0655d78b77ae_38 e = .yes :=
  review_iff check_0655d78b77ae_38 e
example : tests check_0655d78b77ae_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十七条（节选）　发生突发事件造成或者可能造成土壤污染的，县级以上人民政府及其有关部门和相关生产经营者应当迅速控制危险源、封锁危险场所，立即疏散、撤离并妥善安置有关人员，防止污染扩大或者发生次生、衍生事件，并做好土壤污染状况监测、调查和土壤污染风险评估、风险管控、修复等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3bab600ae07f_37 : Rule :=
  ⟨"发生突发事件造成或者可能造成土壤污染的", "县级以上人民政府及其有关部门和相关生产经营者", "", "迅速控制危险源、封锁危险场所，立即疏散、撤离并妥善安置有关人员，防止污染扩大或者发生次生、衍生事件，并做好土壤污染状况监测、调查和土壤污染风险评估、风险管控、修复等工作", .duty⟩
theorem rule_3bab600ae07f_37 (e : Evidence) :
    review check_3bab600ae07f_37 e = outcome check_3bab600ae07f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bab600ae07f_37.context = .yes ∧ e.party check_3bab600ae07f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bab600ae07f_37.action = .yes ∧ qualification check_3bab600ae07f_37 e = .yes :=
  review_iff check_3bab600ae07f_37 e
example : tests check_3bab600ae07f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十三条（节选）　规定本省行政区域特别重大事项的地方性法规，应当由省人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a3ad8d73c99_13 : Rule :=
  ⟨"规定本省行政区域特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由省人民代表大会通过", .duty⟩
theorem rule_0a3ad8d73c99_13 (e : Evidence) :
    review check_0a3ad8d73c99_13 e = outcome check_0a3ad8d73c99_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3ad8d73c99_13.context = .yes ∧ e.party check_0a3ad8d73c99_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3ad8d73c99_13.action = .yes ∧ qualification check_0a3ad8d73c99_13 e = .yes :=
  review_iff check_0a3ad8d73c99_13 e
example : tests check_0a3ad8d73c99_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十七条（节选）　省人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a3ad8d73c99_77 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_0a3ad8d73c99_77 (e : Evidence) :
    review check_0a3ad8d73c99_77 e = outcome check_0a3ad8d73c99_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3ad8d73c99_77.context = .yes ∧ e.party check_0a3ad8d73c99_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3ad8d73c99_77.action = .yes ∧ qualification check_0a3ad8d73c99_77 e = .yes :=
  review_iff check_0a3ad8d73c99_77 e
example : tests check_0a3ad8d73c99_77 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十三条（节选）　新建、扩建地震监测设施，应当按照国家地震台(站)观测技术规范要求选择建设场地，科学规划，合理设置，并征得国土资源、建设、规划等部门同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea48909bb21a_13 : Rule :=
  ⟨"新建、扩建地震监测设施，", "本分句依上下文确定的适用主体", "", "按照国家地震台(站)观测技术规范要求选择建设场地，科学规划，合理设置，并征得国土资源、建设、规划等部门同意", .duty⟩
theorem rule_ea48909bb21a_13 (e : Evidence) :
    review check_ea48909bb21a_13 e = outcome check_ea48909bb21a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea48909bb21a_13.context = .yes ∧ e.party check_ea48909bb21a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea48909bb21a_13.action = .yes ∧ qualification check_ea48909bb21a_13 e = .yes :=
  review_iff check_ea48909bb21a_13 e
example : tests check_ea48909bb21a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十七条（节选）　乡、镇人民政府、街道办事处对城乡规划主管部门或者其他有关部门依法查处本辖区内违法建设的行为，应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7633544400d9_67 : Rule :=
  ⟨"乡、镇人民政府、街道办事处对城乡规划主管部门或者其他有关部门依法查处本辖区内违法建设的行为，", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_7633544400d9_67 (e : Evidence) :
    review check_7633544400d9_67 e = outcome check_7633544400d9_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_67.context = .yes ∧ e.party check_7633544400d9_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_67.action = .yes ∧ qualification check_7633544400d9_67 e = .yes :=
  review_iff check_7633544400d9_67 e
example : tests check_7633544400d9_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十五条（节选）　城市供水、供气、供热等生产经营单位应当按照国家规定的标准按时向用户提供其产品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64e2ab4459f9_25 : Rule :=
  ⟨"城市供水、供气、供热等生产经营单位", "城市供水、供气、供热等生产经营单位", "", "按照国家规定的标准按时向用户提供其产品", .duty⟩
theorem rule_64e2ab4459f9_25 (e : Evidence) :
    review check_64e2ab4459f9_25 e = outcome check_64e2ab4459f9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_64e2ab4459f9_25.context = .yes ∧ e.party check_64e2ab4459f9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64e2ab4459f9_25.action = .yes ∧ qualification check_64e2ab4459f9_25 e = .yes :=
  review_iff check_64e2ab4459f9_25 e
example : tests check_64e2ab4459f9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第十五条（节选）　基本农田保护区经依法划定后，任何单位和个人不得擅自改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b9c7bb76098_15 : Rule :=
  ⟨"基本农田保护区经依法划定后", "任何单位和个人", "擅自", "改变或者占用", .ban⟩
theorem rule_8b9c7bb76098_15 (e : Evidence) :
    review check_8b9c7bb76098_15 e = outcome check_8b9c7bb76098_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b9c7bb76098_15.context = .yes ∧ e.party check_8b9c7bb76098_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b9c7bb76098_15.action = .yes ∧ qualification check_8b9c7bb76098_15 e = .yes :=
  review_iff check_8b9c7bb76098_15 e
example : tests check_8b9c7bb76098_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十六条（节选）　行政机关在作出行政裁决前可以先行调解；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9c7edd3960be_36 : Rule :=
  ⟨"行政机关在作出行政裁决前", "本分句依上下文确定的适用主体", "", "先行调解", .choice⟩
theorem rule_9c7edd3960be_36 (e : Evidence) :
    review check_9c7edd3960be_36 e = outcome check_9c7edd3960be_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_36.context = .yes ∧ e.party check_9c7edd3960be_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_36.action = .yes ∧ qualification check_9c7edd3960be_36 e = .yes :=
  review_iff check_9c7edd3960be_36 e
example : tests check_9c7edd3960be_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十八条（节选）　残疾人联合会应当依托乡镇、街道、社区社会治安综合治理平台，设立残疾人法律救助组织，完善保障残疾人合法权益的工作机制，参与调解处理涉及残疾人合法权益的纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9c7edd3960be_48 : Rule :=
  ⟨"残疾人联合会", "本分句依上下文确定的适用主体", "", "依托乡镇、街道、社区社会治安综合治理平台，设立残疾人法律救助组织，完善保障残疾人合法权益的工作机制，参与调解处理涉及残疾人合法权益的纠纷", .duty⟩
theorem rule_9c7edd3960be_48 (e : Evidence) :
    review check_9c7edd3960be_48 e = outcome check_9c7edd3960be_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_48.context = .yes ∧ e.party check_9c7edd3960be_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_48.action = .yes ∧ qualification check_9c7edd3960be_48 e = .yes :=
  review_iff check_9c7edd3960be_48 e
example : tests check_9c7edd3960be_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十六条（节选）　农村土地承包期内，妇女结婚，在新居住地未取得承包地的，原居住地的发包方不得收回其原承包地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a21d4f72ac0_46 : Rule :=
  ⟨"农村土地承包期内，妇女结婚，在新居住地未取得承包地的，原居住地的发包方", "本分句依上下文确定的适用主体", "", "收回其原承包地", .ban⟩
theorem rule_4a21d4f72ac0_46 (e : Evidence) :
    review check_4a21d4f72ac0_46 e = outcome check_4a21d4f72ac0_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a21d4f72ac0_46.context = .yes ∧ e.party check_4a21d4f72ac0_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a21d4f72ac0_46.action = .yes ∧ qualification check_4a21d4f72ac0_46 e = .yes :=
  review_iff check_4a21d4f72ac0_46 e
example : tests check_4a21d4f72ac0_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第十八条（节选）　县级以上人民政府市场监督管理部门应当对学校的特种设备实施重点安全监督检查，配合教育行政部门加强对学校采购产品的质量监督；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9a199b748f7_18 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "", "对学校的特种设备实施重点安全监督检查，配合教育行政部门加强对学校采购产品的质量监督", .duty⟩
theorem rule_a9a199b748f7_18 (e : Evidence) :
    review check_a9a199b748f7_18 e = outcome check_a9a199b748f7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9a199b748f7_18.context = .yes ∧ e.party check_a9a199b748f7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9a199b748f7_18.action = .yes ∧ qualification check_a9a199b748f7_18 e = .yes :=
  review_iff check_a9a199b748f7_18 e
example : tests check_a9a199b748f7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十四条（节选）　学校应当开设安全课程；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9a199b748f7_24 : Rule :=
  ⟨"学校", "学校", "", "开设安全课程", .duty⟩
theorem rule_a9a199b748f7_24 (e : Evidence) :
    review check_a9a199b748f7_24 e = outcome check_a9a199b748f7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9a199b748f7_24.context = .yes ∧ e.party check_a9a199b748f7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9a199b748f7_24.action = .yes ∧ qualification check_a9a199b748f7_24 e = .yes :=
  review_iff check_a9a199b748f7_24 e
example : tests check_a9a199b748f7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十八条（节选）　学校应当依照国家学校卫生工作规定设置医院或者卫生室，配备卫生专业技术人员或者保健教师；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9a199b748f7_38 : Rule :=
  ⟨"学校", "学校", "", "依照国家学校卫生工作规定设置医院或者卫生室，配备卫生专业技术人员或者保健教师", .duty⟩
theorem rule_a9a199b748f7_38 (e : Evidence) :
    review check_a9a199b748f7_38 e = outcome check_a9a199b748f7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9a199b748f7_38.context = .yes ∧ e.party check_a9a199b748f7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9a199b748f7_38.action = .yes ∧ qualification check_a9a199b748f7_38 e = .yes :=
  review_iff check_a9a199b748f7_38 e
example : tests check_a9a199b748f7_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十九条（节选）　学校应当制定学生日常行为规范，对学生日常行为进行管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9a199b748f7_39 : Rule :=
  ⟨"学校", "学校", "", "制定学生日常行为规范，对学生日常行为进行管理", .duty⟩
theorem rule_a9a199b748f7_39 (e : Evidence) :
    review check_a9a199b748f7_39 e = outcome check_a9a199b748f7_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9a199b748f7_39.context = .yes ∧ e.party check_a9a199b748f7_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9a199b748f7_39.action = .yes ∧ qualification check_a9a199b748f7_39 e = .yes :=
  review_iff check_a9a199b748f7_39 e
example : tests check_a9a199b748f7_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十八条（节选）　学校发现校园性侵犯事件，应当采取措施保护、帮助受伤害者，并立即向公安机关报案，同时向学校的主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9a199b748f7_48 : Rule :=
  ⟨"学校发现校园性侵犯事件，", "本分句依上下文确定的适用主体", "", "采取措施保护、帮助受伤害者，并立即向公安机关报案，同时向学校的主管部门报告", .duty⟩
theorem rule_a9a199b748f7_48 (e : Evidence) :
    review check_a9a199b748f7_48 e = outcome check_a9a199b748f7_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9a199b748f7_48.context = .yes ∧ e.party check_a9a199b748f7_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9a199b748f7_48.action = .yes ∧ qualification check_a9a199b748f7_48 e = .yes :=
  review_iff check_a9a199b748f7_48 e
example : tests check_a9a199b748f7_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十四条（节选）　生产经营单位应当依法参加工伤保险，为从业人员缴纳工伤保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_24 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳工伤保险费", .duty⟩
theorem rule_f2944509df6c_24 (e : Evidence) :
    review check_f2944509df6c_24 e = outcome check_f2944509df6c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_24.context = .yes ∧ e.party check_f2944509df6c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_24.action = .yes ∧ qualification check_f2944509df6c_24 e = .yes :=
  review_iff check_f2944509df6c_24 e
example : tests check_f2944509df6c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十九条（节选）　生产经营单位接收实习学生的，应当对实习学生进行相应的安全生产教育和培训，提供必要的劳动防护用品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_29 : Rule :=
  ⟨"生产经营单位接收实习学生的，", "本分句依上下文确定的适用主体", "", "对实习学生进行相应的安全生产教育和培训，提供必要的劳动防护用品", .duty⟩
theorem rule_f2944509df6c_29 (e : Evidence) :
    review check_f2944509df6c_29 e = outcome check_f2944509df6c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_29.context = .yes ∧ e.party check_f2944509df6c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_29.action = .yes ∧ qualification check_f2944509df6c_29 e = .yes :=
  review_iff check_f2944509df6c_29 e
example : tests check_f2944509df6c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第三十五条（节选）　生产经营单位委托其他生产经营单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，并对受托方安全生产工作统一协调管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_35 : Rule :=
  ⟨"生产经营单位委托其他生产经营单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，并对受托方安全生产工作统一协调管理", .duty⟩
theorem rule_f2944509df6c_35 (e : Evidence) :
    review check_f2944509df6c_35 e = outcome check_f2944509df6c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_35.context = .yes ∧ e.party check_f2944509df6c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_35.action = .yes ∧ qualification check_f2944509df6c_35 e = .yes :=
  review_iff check_f2944509df6c_35 e
example : tests check_f2944509df6c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十四条（节选）　负有安全生产监督管理职责的部门对检查中发现的事故隐患，应当责令生产经营单位立即排除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_44 : Rule :=
  ⟨"负有安全生产监督管理职责的部门对检查中发现的事故隐患，", "本分句依上下文确定的适用主体", "", "责令生产经营单位立即排除", .duty⟩
theorem rule_f2944509df6c_44 (e : Evidence) :
    review check_f2944509df6c_44 e = outcome check_f2944509df6c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_44.context = .yes ∧ e.party check_f2944509df6c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_44.action = .yes ∧ qualification check_f2944509df6c_44 e = .yes :=
  review_iff check_f2944509df6c_44 e
example : tests check_f2944509df6c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十五条（节选）　负有安全生产监督管理职责的部门在履职过程中，依法对存在重大事故隐患的生产经营单位作出停产停业、停止施工、停止使用相关设施或者设备的决定，生产经营单位应当依法执行，并在生产经营场所的明显位置设置事故隐患提示标志，及时消除事故隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_45 : Rule :=
  ⟨"负有安全生产监督管理职责的部门在履职过程中，依法对存在重大事故隐患的生产经营单位作出停产停业、停止施工、停止使用相关设施或者设备的决定", "生产经营单位", "依法", "执行，并在生产经营场所的明显位置设置事故隐患提示标志，及时消除事故隐患", .duty⟩
theorem rule_f2944509df6c_45 (e : Evidence) :
    review check_f2944509df6c_45 e = outcome check_f2944509df6c_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_45.context = .yes ∧ e.party check_f2944509df6c_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_45.action = .yes ∧ qualification check_f2944509df6c_45 e = .yes :=
  review_iff check_f2944509df6c_45 e
example : tests check_f2944509df6c_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十六条（节选）　负有安全生产监督管理职责的部门依法扣押的危险物品，应当储存在符合安全条件的专用仓库、专用场地或者专用储存室内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_46 : Rule :=
  ⟨"负有安全生产监督管理职责的部门依法扣押的危险物品，", "本分句依上下文确定的适用主体", "", "储存在符合安全条件的专用仓库、专用场地或者专用储存室内", .duty⟩
theorem rule_f2944509df6c_46 (e : Evidence) :
    review check_f2944509df6c_46 e = outcome check_f2944509df6c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_46.context = .yes ∧ e.party check_f2944509df6c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_46.action = .yes ∧ qualification check_f2944509df6c_46 e = .yes :=
  review_iff check_f2944509df6c_46 e
example : tests check_f2944509df6c_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第五十一条（节选）　生产经营单位严格履行安全生产责任，在规定时间内未发生生产安全事故，或者在安全生产检查中未发现安全生产违法行为、重大事故隐患的，应当适当减少对其安全生产检查的频次。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2944509df6c_51 : Rule :=
  ⟨"生产经营单位严格履行安全生产责任，在规定时间内未发生生产安全事故，或者在安全生产检查中未发现安全生产违法行为、重大事故隐患的，", "本分句依上下文确定的适用主体", "", "适当减少对其安全生产检查的频次", .duty⟩
theorem rule_f2944509df6c_51 (e : Evidence) :
    review check_f2944509df6c_51 e = outcome check_f2944509df6c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_51.context = .yes ∧ e.party check_f2944509df6c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_51.action = .yes ∧ qualification check_f2944509df6c_51 e = .yes :=
  review_iff check_f2944509df6c_51 e
example : tests check_f2944509df6c_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c497a7af6eb_5 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所和信教公民", "宗教团体、宗教院校、宗教活动场所和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_7c497a7af6eb_5 (e : Evidence) :
    review check_7c497a7af6eb_5 e = outcome check_7c497a7af6eb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c497a7af6eb_5.context = .yes ∧ e.party check_7c497a7af6eb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c497a7af6eb_5.action = .yes ∧ qualification check_7c497a7af6eb_5 e = .yes :=
  review_iff check_7c497a7af6eb_5 e
example : tests check_7c497a7af6eb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十七条（节选）　宗教团体、宗教院校、宗教活动场所按照国家有关规定接受的境内外组织和个人的捐赠，应当用于与其宗旨相符的活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c497a7af6eb_47 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所按照国家有关规定接受的境内外组织和个人的捐赠，", "本分句依上下文确定的适用主体", "", "用于与其宗旨相符的活动", .duty⟩
theorem rule_7c497a7af6eb_47 (e : Evidence) :
    review check_7c497a7af6eb_47 e = outcome check_7c497a7af6eb_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c497a7af6eb_47.context = .yes ∧ e.party check_7c497a7af6eb_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c497a7af6eb_47.action = .yes ∧ qualification check_7c497a7af6eb_47 e = .yes :=
  review_iff check_7c497a7af6eb_47 e
example : tests check_7c497a7af6eb_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第十条（节选）　下级质量技术监督部门自上级质量技术监督部门实施监督检查抽样之日起半年内，不得再对经检验判为合格的同一企业的同一产品实施监督检查。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc2341f87d88_10 : Rule :=
  ⟨"下级质量技术监督部门自上级质量技术监督部门实施监督检查抽样之日起半年内，", "本分句依上下文确定的适用主体", "", "再对经检验判为合格的同一企业的同一产品实施监督检查", .ban⟩
theorem rule_cc2341f87d88_10 (e : Evidence) :
    review check_cc2341f87d88_10 e = outcome check_cc2341f87d88_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc2341f87d88_10.context = .yes ∧ e.party check_cc2341f87d88_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc2341f87d88_10.action = .yes ∧ qualification check_cc2341f87d88_10 e = .yes :=
  review_iff check_cc2341f87d88_10 e
example : tests check_cc2341f87d88_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十四条（节选）　在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围外单独选址的建设项目用地，应当报国务院或者省人民政府批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_feb9c044a4c4_24 : Rule :=
  ⟨"在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围外单独选址的建设项目用地，", "本分句依上下文确定的适用主体", "", "报国务院或者省人民政府批准", .duty⟩
theorem rule_feb9c044a4c4_24 (e : Evidence) :
    review check_feb9c044a4c4_24 e = outcome check_feb9c044a4c4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb9c044a4c4_24.context = .yes ∧ e.party check_feb9c044a4c4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb9c044a4c4_24.action = .yes ∧ qualification check_feb9c044a4c4_24 e = .yes :=
  review_iff check_feb9c044a4c4_24 e
example : tests check_feb9c044a4c4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第七条（节选）　按照国家和省规定需要履行审批、核准或者备案手续的招标项目，应当先行获得批准或者取得相关证明后才能进行招标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6abcebca8cd5_7 : Rule :=
  ⟨"按照国家和省规定需要履行审批、核准或者备案手续的招标项目，", "本分句依上下文确定的适用主体", "", "先行获得批准或者取得相关证明后才能进行招标", .duty⟩
theorem rule_6abcebca8cd5_7 (e : Evidence) :
    review check_6abcebca8cd5_7 e = outcome check_6abcebca8cd5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_7.context = .yes ∧ e.party check_6abcebca8cd5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_7.action = .yes ∧ qualification check_6abcebca8cd5_7 e = .yes :=
  review_iff check_6abcebca8cd5_7 e
example : tests check_6abcebca8cd5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十九条（节选）　招标人在确定中标人后，发出中标通知书五日内，应当将投标保证金全额退还未中标的投标人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6abcebca8cd5_39 : Rule :=
  ⟨"招标人在确定中标人后，发出中标通知书五日内，", "本分句依上下文确定的适用主体", "", "将投标保证金全额退还未中标的投标人", .duty⟩
theorem rule_6abcebca8cd5_39 (e : Evidence) :
    review check_6abcebca8cd5_39 e = outcome check_6abcebca8cd5_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_39.context = .yes ∧ e.party check_6abcebca8cd5_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_39.action = .yes ∧ qualification check_6abcebca8cd5_39 e = .yes :=
  review_iff check_6abcebca8cd5_39 e
example : tests check_6abcebca8cd5_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第四条（节选）　新闻媒介应当开展献血的社会公益性宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a7041358959_4 : Rule :=
  ⟨"新闻媒介", "本分句依上下文确定的适用主体", "", "开展献血的社会公益性宣传", .duty⟩
theorem rule_0a7041358959_4 (e : Evidence) :
    review check_0a7041358959_4 e = outcome check_0a7041358959_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a7041358959_4.context = .yes ∧ e.party check_0a7041358959_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a7041358959_4.action = .yes ∧ qualification check_0a7041358959_4 e = .yes :=
  review_iff check_0a7041358959_4 e
example : tests check_0a7041358959_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十七条（节选）　血站和医疗机构应当提倡并指导择期手术的患者自身储血；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a7041358959_17 : Rule :=
  ⟨"血站和医疗机构", "血站和医疗机构", "", "提倡并指导择期手术的患者自身储血", .duty⟩
theorem rule_0a7041358959_17 (e : Evidence) :
    review check_0a7041358959_17 e = outcome check_0a7041358959_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a7041358959_17.context = .yes ∧ e.party check_0a7041358959_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a7041358959_17.action = .yes ∧ qualification check_0a7041358959_17 e = .yes :=
  review_iff check_0a7041358959_17 e
example : tests check_0a7041358959_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十二条（节选）　血站在采供血业务活动中的所有收入属于预算外资金，实行收支两条线管理，全额用于献血事业的发展，不得挪作他用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a7041358959_22 : Rule :=
  ⟨"血站在采供血业务活动中的所有收入属于预算外资金，实行收支两条线管理，全额用于献血事业的发展，", "本分句依上下文确定的适用主体", "", "挪作他用", .ban⟩
theorem rule_0a7041358959_22 (e : Evidence) :
    review check_0a7041358959_22 e = outcome check_0a7041358959_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a7041358959_22.context = .yes ∧ e.party check_0a7041358959_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a7041358959_22.action = .yes ∧ qualification check_0a7041358959_22 e = .yes :=
  review_iff check_0a7041358959_22 e
example : tests check_0a7041358959_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第八条（节选）　任何单位和个人都应当依法履行道路交通安全义务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8d99323e4e3_8 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "依法", "履行道路交通安全义务", .duty⟩
theorem rule_f8d99323e4e3_8 (e : Evidence) :
    review check_f8d99323e4e3_8 e = outcome check_f8d99323e4e3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_8.context = .yes ∧ e.party check_f8d99323e4e3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_8.action = .yes ∧ qualification check_f8d99323e4e3_8 e = .yes :=
  review_iff check_f8d99323e4e3_8 e
example : tests check_f8d99323e4e3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十条（节选）　公路营运载客汽车、旅游客车、危险物品运输车、重型载货汽车、半挂牵引车以及国家和省规定的其他车辆，应当安装使用行驶记录仪，并保持行驶记录仪正常运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8d99323e4e3_10 : Rule :=
  ⟨"公路营运载客汽车、旅游客车、危险物品运输车、重型载货汽车、半挂牵引车以及国家和省规定的其他车辆，", "本分句依上下文确定的适用主体", "", "安装使用行驶记录仪，并保持行驶记录仪正常运行", .duty⟩
theorem rule_f8d99323e4e3_10 (e : Evidence) :
    review check_f8d99323e4e3_10 e = outcome check_f8d99323e4e3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_10.context = .yes ∧ e.party check_f8d99323e4e3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_10.action = .yes ∧ qualification check_f8d99323e4e3_10 e = .yes :=
  review_iff check_f8d99323e4e3_10 e
example : tests check_f8d99323e4e3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十六条（节选）　公安、工业和信息化、生态环境、交通运输、商务、市场监督管理等部门应当严格执行国家机动车强制报废制度，加强对车辆报废相关活动的监督管理，在各自职责范围内及时查处销售、拼装、改装和非法回收报废车辆的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8d99323e4e3_16 : Rule :=
  ⟨"公安、工业和信息化、生态环境、交通运输、商务、市场监督管理等部门", "公安、工业和信息化、生态环境、交通运输、商务、市场监督管理等部门", "", "严格执行国家机动车强制报废制度，加强对车辆报废相关活动的监督管理，在各自职责范围内及时查处销售、拼装、改装和非法回收报废车辆的行为", .duty⟩
theorem rule_f8d99323e4e3_16 (e : Evidence) :
    review check_f8d99323e4e3_16 e = outcome check_f8d99323e4e3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_16.context = .yes ∧ e.party check_f8d99323e4e3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_16.action = .yes ∧ qualification check_f8d99323e4e3_16 e = .yes :=
  review_iff check_f8d99323e4e3_16 e
example : tests check_f8d99323e4e3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十一条（节选）　公安机关交通管理部门办理非机动车登记，应当简化手续，便民快捷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8d99323e4e3_21 : Rule :=
  ⟨"公安机关交通管理部门办理非机动车登记，", "本分句依上下文确定的适用主体", "", "简化手续，便民快捷", .duty⟩
theorem rule_f8d99323e4e3_21 (e : Evidence) :
    review check_f8d99323e4e3_21 e = outcome check_f8d99323e4e3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_21.context = .yes ∧ e.party check_f8d99323e4e3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_21.action = .yes ∧ qualification check_f8d99323e4e3_21 e = .yes :=
  review_iff check_f8d99323e4e3_21 e
example : tests check_f8d99323e4e3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五十四条（节选）　在同方向划有二条以上机动车道的道路上，遇有重大活动或者紧急任务时，公安机关交通管理部门可以指定其中一条机动车道为应急车道，并设置明显标志。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8d99323e4e3_54 : Rule :=
  ⟨"在同方向划有二条以上机动车道的道路上，遇有重大活动或者紧急任务时", "公安机关交通管理部门", "", "指定其中一条机动车道为应急车道，并设置明显标志", .choice⟩
theorem rule_f8d99323e4e3_54 (e : Evidence) :
    review check_f8d99323e4e3_54 e = outcome check_f8d99323e4e3_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_54.context = .yes ∧ e.party check_f8d99323e4e3_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_54.action = .yes ∧ qualification check_f8d99323e4e3_54 e = .yes :=
  review_iff check_f8d99323e4e3_54 e
example : tests check_f8d99323e4e3_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第十四条（节选）　为保障依法举行的游行队伍的行进，负责维护交通秩序的人民警察可以临时变通执行交通规则的有关规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97c81e100efc_14 : Rule :=
  ⟨"为保障依法举行的游行队伍的行进，负责维护交通秩序的人民警察", "本分句依上下文确定的适用主体", "", "临时变通执行交通规则的有关规定", .choice⟩
theorem rule_97c81e100efc_14 (e : Evidence) :
    review check_97c81e100efc_14 e = outcome check_97c81e100efc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c81e100efc_14.context = .yes ∧ e.party check_97c81e100efc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c81e100efc_14.action = .yes ∧ qualification check_97c81e100efc_14 e = .yes :=
  review_iff check_97c81e100efc_14 e
example : tests check_97c81e100efc_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二十二条（节选）　扰乱、冲击或者以其他方法破坏依法举行的集会、游行、示威的，公安机关可以处以警告或者十五日以下拘留；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97c81e100efc_22 : Rule :=
  ⟨"扰乱、冲击或者以其他方法破坏依法举行的集会、游行、示威的", "公安机关", "", "处以警告或者十五日以下拘留", .choice⟩
theorem rule_97c81e100efc_22 (e : Evidence) :
    review check_97c81e100efc_22 e = outcome check_97c81e100efc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c81e100efc_22.context = .yes ∧ e.party check_97c81e100efc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c81e100efc_22.action = .yes ∧ qualification check_97c81e100efc_22 e = .yes :=
  review_iff check_97c81e100efc_22 e
example : tests check_97c81e100efc_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十二条（节选）　公布的审计结果应当包括被审计单位的基本情况，审计机关作出的审计评价，被审计单位存在的问题，审计机关提出的处理意见和建议，被审计单位的整改情况等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a35c85e95ada_42 : Rule :=
  ⟨"公布的审计结果", "公布的审计结果", "", "包括被审计单位的基本情况，审计机关作出的审计评价，被审计单位存在的问题，审计机关提出的处理意见和建议，被审计单位的整改情况等内容", .duty⟩
theorem rule_a35c85e95ada_42 (e : Evidence) :
    review check_a35c85e95ada_42 e = outcome check_a35c85e95ada_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a35c85e95ada_42.context = .yes ∧ e.party check_a35c85e95ada_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a35c85e95ada_42.action = .yes ∧ qualification check_a35c85e95ada_42 e = .yes :=
  review_iff check_a35c85e95ada_42 e
example : tests check_a35c85e95ada_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十九条（节选）　学校、幼儿园应当根据未成年人的父母或者其他监护人的需求，依托自身教师资源或者邀请有关专业人员传授家庭教育理念、知识和方法，帮助未成年人的父母或者其他监护人树立正确的育儿观、成才观、成人观。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_472da91e071c_29 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "根据未成年人的父母或者其他监护人的需求，依托自身教师资源或者邀请有关专业人员传授家庭教育理念、知识和方法，帮助未成年人的父母或者其他监护人树立正确的育儿观、成才观、成人观", .duty⟩
theorem rule_472da91e071c_29 (e : Evidence) :
    review check_472da91e071c_29 e = outcome check_472da91e071c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_472da91e071c_29.context = .yes ∧ e.party check_472da91e071c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_472da91e071c_29.action = .yes ∧ qualification check_472da91e071c_29 e = .yes :=
  review_iff check_472da91e071c_29 e
example : tests check_472da91e071c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十六条（节选）　对存在监护缺失或者监护不当情形的家庭，民政部门、公安机关、人民检察院、人民法院等部门和单位应当根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展监护评估，评估结果作为家庭教育指导的参考依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_472da91e071c_46 : Rule :=
  ⟨"对存在监护缺失或者监护不当情形的家庭", "民政部门、公安机关、人民检察院、人民法院等部门和单位", "", "根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展监护评估，评估结果作为家庭教育指导的参考依据", .duty⟩
theorem rule_472da91e071c_46 (e : Evidence) :
    review check_472da91e071c_46 e = outcome check_472da91e071c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_472da91e071c_46.context = .yes ∧ e.party check_472da91e071c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_472da91e071c_46.action = .yes ∧ qualification check_472da91e071c_46 e = .yes :=
  review_iff check_472da91e071c_46 e
example : tests check_472da91e071c_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第五十一条（节选）　公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，可以会同教育行政部门、妇女联合会和其他有关单位，委托有关学校、家庭教育指导机构、社会组织等对未成年人的父母或者其他监护人进行家庭教育指导，督促其履行家庭教育责任并进行跟踪回访。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_472da91e071c_51 : Rule :=
  ⟨"公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，", "本分句依上下文确定的适用主体", "", "会同教育行政部门、妇女联合会和其他有关单位，委托有关学校、家庭教育指导机构、社会组织等对未成年人的父母或者其他监护人进行家庭教育指导，督促其履行家庭教育责任并进行跟踪回访", .choice⟩
theorem rule_472da91e071c_51 (e : Evidence) :
    review check_472da91e071c_51 e = outcome check_472da91e071c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_472da91e071c_51.context = .yes ∧ e.party check_472da91e071c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_472da91e071c_51.action = .yes ∧ qualification check_472da91e071c_51 e = .yes :=
  review_iff check_472da91e071c_51 e
example : tests check_472da91e071c_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十二条（节选）　工程规模较小，地质情况、工程结构简单的，可以适当合并。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1f0a083c243_32 : Rule :=
  ⟨"工程规模较小，地质情况、工程结构简单的，", "本分句依上下文确定的适用主体", "", "适当合并", .choice⟩
theorem rule_a1f0a083c243_32 (e : Evidence) :
    review check_a1f0a083c243_32 e = outcome check_a1f0a083c243_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1f0a083c243_32.context = .yes ∧ e.party check_a1f0a083c243_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1f0a083c243_32.action = .yes ∧ qualification check_a1f0a083c243_32 e = .yes :=
  review_iff check_a1f0a083c243_32 e
example : tests check_a1f0a083c243_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十三条（节选）　建设工程勘察文件应当符合勘察深度要求，划分抗震有利地段、一般地段、不利地段和危险地段，确定场地类别，对场地液化判别等地震破坏效应作出评价，提出不良地质地段工程处理建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8e39b17234_23 : Rule :=
  ⟨"建设工程勘察文件", "建设工程勘察文件", "", "符合勘察深度要求，划分抗震有利地段、一般地段、不利地段和危险地段，确定场地类别，对场地液化判别等地震破坏效应作出评价，提出不良地质地段工程处理建议", .duty⟩
theorem rule_6d8e39b17234_23 (e : Evidence) :
    review check_6d8e39b17234_23 e = outcome check_6d8e39b17234_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8e39b17234_23.context = .yes ∧ e.party check_6d8e39b17234_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8e39b17234_23.action = .yes ∧ qualification check_6d8e39b17234_23 e = .yes :=
  review_iff check_6d8e39b17234_23 e
example : tests check_6d8e39b17234_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第三条（节选）　各级人民政府应当加强对征兵工作的领导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75da99fbd1ba_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强对征兵工作的领导", .duty⟩
theorem rule_75da99fbd1ba_3 (e : Evidence) :
    review check_75da99fbd1ba_3 e = outcome check_75da99fbd1ba_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_75da99fbd1ba_3.context = .yes ∧ e.party check_75da99fbd1ba_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75da99fbd1ba_3.action = .yes ∧ qualification check_75da99fbd1ba_3 e = .yes :=
  review_iff check_75da99fbd1ba_3 e
example : tests check_75da99fbd1ba_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第九条（节选）　预征对象必须在规定的时间内，参加当地兵役机关组织的体格检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75da99fbd1ba_9 : Rule :=
  ⟨"预征对象", "本分句依上下文确定的适用主体", "", "在规定的时间内，参加当地兵役机关组织的体格检查", .duty⟩
theorem rule_75da99fbd1ba_9 (e : Evidence) :
    review check_75da99fbd1ba_9 e = outcome check_75da99fbd1ba_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_75da99fbd1ba_9.context = .yes ∧ e.party check_75da99fbd1ba_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75da99fbd1ba_9.action = .yes ∧ qualification check_75da99fbd1ba_9 e = .yes :=
  review_iff check_75da99fbd1ba_9 e
example : tests check_75da99fbd1ba_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十九条（节选）　兵役机关在征兵工作中应当坚持政务公开的原则，自觉接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75da99fbd1ba_19 : Rule :=
  ⟨"兵役机关在征兵工作中", "本分句依上下文确定的适用主体", "", "坚持政务公开的原则，自觉接受社会监督", .duty⟩
theorem rule_75da99fbd1ba_19 (e : Evidence) :
    review check_75da99fbd1ba_19 e = outcome check_75da99fbd1ba_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_75da99fbd1ba_19.context = .yes ∧ e.party check_75da99fbd1ba_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75da99fbd1ba_19.action = .yes ∧ qualification check_75da99fbd1ba_19 e = .yes :=
  review_iff check_75da99fbd1ba_19 e
example : tests check_75da99fbd1ba_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第四条（节选）　发展改革、科学技术、工业和信息化、公安、国家安全、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、农业农村、商务、应急管理、市场监督管理以及海关、烟草等部门，应当按照各自职责做好快递业促进和监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95a1acd2776b_4 : Rule :=
  ⟨"发展改革、科学技术、工业和信息化、公安、国家安全、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、农业农村、商务、应急管理、市场监督管理以及海关、烟草等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好快递业促进和监督管理工作", .duty⟩
theorem rule_95a1acd2776b_4 (e : Evidence) :
    review check_95a1acd2776b_4 e = outcome check_95a1acd2776b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_95a1acd2776b_4.context = .yes ∧ e.party check_95a1acd2776b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95a1acd2776b_4.action = .yes ∧ qualification check_95a1acd2776b_4 e = .yes :=
  review_iff check_95a1acd2776b_4 e
example : tests check_95a1acd2776b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第十九条（节选）　省人民政府及其有关部门应当统筹规划、科学布局，推动数字经济领域的科技创新平台、公共技术服务平台建设，构建梯次结构布局合理的数字经济创新平台体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81e5af9cff7a_19 : Rule :=
  ⟨"省人民政府及其有关部门", "省人民政府及其有关部门", "", "统筹规划、科学布局，推动数字经济领域的科技创新平台、公共技术服务平台建设，构建梯次结构布局合理的数字经济创新平台体系", .duty⟩
theorem rule_81e5af9cff7a_19 (e : Evidence) :
    review check_81e5af9cff7a_19 e = outcome check_81e5af9cff7a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_81e5af9cff7a_19.context = .yes ∧ e.party check_81e5af9cff7a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81e5af9cff7a_19.action = .yes ∧ qualification check_81e5af9cff7a_19 e = .yes :=
  review_iff check_81e5af9cff7a_19 e
example : tests check_81e5af9cff7a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十四条（节选）　利用财政性资金或者国有资本购置、建设的大型科学仪器设施的所有者或者管理者，在安全规范的前提下，应当依法履行共享使用义务，为企业、科研机构、高等学校等开展创新活动提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1de61ddd5cf9_14 : Rule :=
  ⟨"利用财政性资金或者国有资本购置、建设的大型科学仪器设施的所有者或者管理者，在安全规范的前提下，", "本分句依上下文确定的适用主体", "依法", "履行共享使用义务，为企业、科研机构、高等学校等开展创新活动提供共享服务", .duty⟩
theorem rule_1de61ddd5cf9_14 (e : Evidence) :
    review check_1de61ddd5cf9_14 e = outcome check_1de61ddd5cf9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1de61ddd5cf9_14.context = .yes ∧ e.party check_1de61ddd5cf9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1de61ddd5cf9_14.action = .yes ∧ qualification check_1de61ddd5cf9_14 e = .yes :=
  review_iff check_1de61ddd5cf9_14 e
example : tests check_1de61ddd5cf9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二条（节选）　在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关的监督管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_2 : Rule :=
  ⟨"在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关的监督管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_64bbfdf49564_2 (e : Evidence) :
    review check_64bbfdf49564_2 e = outcome check_64bbfdf49564_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_2.context = .yes ∧ e.party check_64bbfdf49564_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_2.action = .yes ∧ qualification check_64bbfdf49564_2 e = .yes :=
  review_iff check_64bbfdf49564_2 e
example : tests check_64bbfdf49564_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第八条（节选）　实施无线电管制期间，无线电管制区域内拥有、使用或者管理无线电台（站）、无线电发射设备和辐射无线电波的非无线电设备的单位或者个人，应当遵守无线电管制规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_8 : Rule :=
  ⟨"实施无线电管制期间，无线电管制区域内拥有、使用或者管理无线电台（站）、无线电发射设备和辐射无线电波的非无线电设备的单位或者个人，", "本分句依上下文确定的适用主体", "", "遵守无线电管制规定", .duty⟩
theorem rule_64bbfdf49564_8 (e : Evidence) :
    review check_64bbfdf49564_8 e = outcome check_64bbfdf49564_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_8.context = .yes ∧ e.party check_64bbfdf49564_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_8.action = .yes ∧ qualification check_64bbfdf49564_8 e = .yes :=
  review_iff check_64bbfdf49564_8 e
example : tests check_64bbfdf49564_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十一条（节选）　军地双方在同一地点设置无线电台（站），双方无线电管理机构应当事先进行协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bbfdf49564_21 : Rule :=
  ⟨"军地双方在同一地点设置无线电台（站）", "双方无线电管理机构", "事先", "进行协调", .duty⟩
theorem rule_64bbfdf49564_21 (e : Evidence) :
    review check_64bbfdf49564_21 e = outcome check_64bbfdf49564_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bbfdf49564_21.context = .yes ∧ e.party check_64bbfdf49564_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bbfdf49564_21.action = .yes ∧ qualification check_64bbfdf49564_21 e = .yes :=
  review_iff check_64bbfdf49564_21 e
example : tests check_64bbfdf49564_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
