import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十二条（节选）　新建建筑区划红线内供热管网以及配套设施的建设安装费用，统一纳入房屋开发建设成本，不得另行向买受人收取。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e48627bf47d_12 : Rule :=
  ⟨"新建建筑区划红线内供热管网以及配套设施的建设安装费用，统一纳入房屋开发建设成本，", "本分句依上下文确定的适用主体", "", "另行向买受人收取", .ban⟩
theorem rule_4e48627bf47d_12 (e : Evidence) :
    review check_4e48627bf47d_12 e = outcome check_4e48627bf47d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e48627bf47d_12.context = .yes ∧ e.party check_4e48627bf47d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e48627bf47d_12.action = .yes ∧ qualification check_4e48627bf47d_12 e = .yes :=
  review_iff check_4e48627bf47d_12 e
example : tests check_4e48627bf47d_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十七条（节选）　对患有狂犬病的犬只，农业农村部门应当及时告知公安机关，并配合捕杀，送交有资质的场所进行无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ff6b7dfdd39_27 : Rule :=
  ⟨"对患有狂犬病的犬只", "农业农村部门", "及时", "告知公安机关，并配合捕杀，送交有资质的场所进行无害化处理", .duty⟩
theorem rule_9ff6b7dfdd39_27 (e : Evidence) :
    review check_9ff6b7dfdd39_27 e = outcome check_9ff6b7dfdd39_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ff6b7dfdd39_27.context = .yes ∧ e.party check_9ff6b7dfdd39_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ff6b7dfdd39_27.action = .yes ∧ qualification check_9ff6b7dfdd39_27 e = .yes :=
  review_iff check_9ff6b7dfdd39_27 e
example : tests check_9ff6b7dfdd39_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十五条（节选）　县（市、区）人民政府古树名木主管部门应当与养护责任人签订养护协议，明确双方的权利义务和日常养护要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2933b2590f2b_15 : Rule :=
  ⟨"县（市、区）人民政府古树名木主管部门", "县（市、区）人民政府古树名木主管部门", "", "与养护责任人签订养护协议，明确双方的权利义务和日常养护要求", .duty⟩
theorem rule_2933b2590f2b_15 (e : Evidence) :
    review check_2933b2590f2b_15 e = outcome check_2933b2590f2b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2933b2590f2b_15.context = .yes ∧ e.party check_2933b2590f2b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2933b2590f2b_15.action = .yes ∧ qualification check_2933b2590f2b_15 e = .yes :=
  review_iff check_2933b2590f2b_15 e
example : tests check_2933b2590f2b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四条（节选）　大气污染防治工作应当统筹兼顾、系统谋划，调整产业结构、能源结构、交通运输结构、农业投入结构，减少过剩和落后产业、增加新的增长动能，减少煤炭消费、增加清洁低碳能源使用，减少公路运输量、增加铁路运输量，减少化肥农药使用量、增加有机肥使用量，从源头上减少大气污染物和温室气体的产生和排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f51297b3b9c9_4 : Rule :=
  ⟨"大气污染防治工作", "大气污染防治工作", "", "统筹兼顾、系统谋划，调整产业结构、能源结构、交通运输结构、农业投入结构，减少过剩和落后产业、增加新的增长动能，减少煤炭消费、增加清洁低碳能源使用，减少公路运输量、增加铁路运输量，减少化肥农药使用量、增加有机肥使用量，从源头上减少大气污染物和温室气体的产生和排放", .duty⟩
theorem rule_f51297b3b9c9_4 (e : Evidence) :
    review check_f51297b3b9c9_4 e = outcome check_f51297b3b9c9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f51297b3b9c9_4.context = .yes ∧ e.party check_f51297b3b9c9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f51297b3b9c9_4.action = .yes ∧ qualification check_f51297b3b9c9_4 e = .yes :=
  review_iff check_f51297b3b9c9_4 e
example : tests check_f51297b3b9c9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十二条（节选）　市、县（市、区）人民政府农业农村等主管部门应当积极推广测土配方施肥、水肥一体化等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f51297b3b9c9_52 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村等主管部门", "市、县（市、区）人民政府农业农村等主管部门", "", "积极推广测土配方施肥、水肥一体化等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染", .duty⟩
theorem rule_f51297b3b9c9_52 (e : Evidence) :
    review check_f51297b3b9c9_52 e = outcome check_f51297b3b9c9_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_f51297b3b9c9_52.context = .yes ∧ e.party check_f51297b3b9c9_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f51297b3b9c9_52.action = .yes ∧ qualification check_f51297b3b9c9_52 e = .yes :=
  review_iff check_f51297b3b9c9_52 e
example : tests check_f51297b3b9c9_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十九条（节选）　在文物执法过程中，需要公安机关提供协助的，公安机关应当积极协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_306def16cd77_39 : Rule :=
  ⟨"在文物执法过程中，需要公安机关提供协助的", "公安机关", "", "积极协助", .duty⟩
theorem rule_306def16cd77_39 (e : Evidence) :
    review check_306def16cd77_39 e = outcome check_306def16cd77_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_306def16cd77_39.context = .yes ∧ e.party check_306def16cd77_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_306def16cd77_39.action = .yes ∧ qualification check_306def16cd77_39 e = .yes :=
  review_iff check_306def16cd77_39 e
example : tests check_306def16cd77_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三条（节选）　消防工作应当坚持党的领导，坚持人民至上、生命至上，统筹发展和安全，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_3 : Rule :=
  ⟨"消防工作", "消防工作", "", "坚持党的领导，坚持人民至上、生命至上，统筹发展和安全，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络", .duty⟩
theorem rule_3c46f8904565_3 (e : Evidence) :
    review check_3c46f8904565_3 e = outcome check_3c46f8904565_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_3.context = .yes ∧ e.party check_3c46f8904565_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_3.action = .yes ∧ qualification check_3c46f8904565_3 e = .yes :=
  review_iff check_3c46f8904565_3 e
example : tests check_3c46f8904565_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十四条（节选）　消防安全责任人应当按照有关规定接受消防安全管理培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_14 : Rule :=
  ⟨"消防安全责任人", "消防安全责任人", "", "按照有关规定接受消防安全管理培训", .duty⟩
theorem rule_3c46f8904565_14 (e : Evidence) :
    review check_3c46f8904565_14 e = outcome check_3c46f8904565_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_14.context = .yes ∧ e.party check_3c46f8904565_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_14.action = .yes ∧ qualification check_3c46f8904565_14 e = .yes :=
  review_iff check_3c46f8904565_14 e
example : tests check_3c46f8904565_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十七条（节选）　物业服务人应当及时制止其物业服务区域内的消防安全违法行为，并及时向乡镇人民政府、街道办事处、公安派出所或者消防救援部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_17 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "及时", "制止其物业服务区域内的消防安全违法行为，并及时向乡镇人民政府、街道办事处、公安派出所或者消防救援部门报告", .duty⟩
theorem rule_3c46f8904565_17 (e : Evidence) :
    review check_3c46f8904565_17 e = outcome check_3c46f8904565_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_17.context = .yes ∧ e.party check_3c46f8904565_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_17.action = .yes ∧ qualification check_3c46f8904565_17 e = .yes :=
  review_iff check_3c46f8904565_17 e
example : tests check_3c46f8904565_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十二条（节选）　因施工等特殊情况确需明火作业的，应当按照规定事先办理审批手续，并采取相应的消防安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_22 : Rule :=
  ⟨"因施工等特殊情况确需明火作业的，", "本分句依上下文确定的适用主体", "", "按照规定事先办理审批手续，并采取相应的消防安全措施", .duty⟩
theorem rule_3c46f8904565_22 (e : Evidence) :
    review check_3c46f8904565_22 e = outcome check_3c46f8904565_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_22.context = .yes ∧ e.party check_3c46f8904565_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_22.action = .yes ∧ qualification check_3c46f8904565_22 e = .yes :=
  review_iff check_3c46f8904565_22 e
example : tests check_3c46f8904565_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十三条（节选）　建筑物或者场所出租的，出租人应当保证出租的建筑物或者场所符合消防安全要求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_23 : Rule :=
  ⟨"建筑物或者场所出租的，出租人", "本分句依上下文确定的适用主体", "", "保证出租的建筑物或者场所符合消防安全要求", .duty⟩
theorem rule_3c46f8904565_23 (e : Evidence) :
    review check_3c46f8904565_23 e = outcome check_3c46f8904565_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_23.context = .yes ∧ e.party check_3c46f8904565_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_23.action = .yes ∧ qualification check_3c46f8904565_23 e = .yes :=
  review_iff check_3c46f8904565_23 e
example : tests check_3c46f8904565_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十五条（节选）　历史文化名城、名镇、名村和历史文化街区、传统风貌区、传统村落核心保护范围内以及不可移动文物、历史建筑，应当根据需要配备消防车、消防泵等消防装备和器材。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_25 : Rule :=
  ⟨"历史文化名城、名镇、名村和历史文化街区、传统风貌区、传统村落核心保护范围内以及不可移动文物、历史建筑，", "本分句依上下文确定的适用主体", "", "根据需要配备消防车、消防泵等消防装备和器材", .duty⟩
theorem rule_3c46f8904565_25 (e : Evidence) :
    review check_3c46f8904565_25 e = outcome check_3c46f8904565_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_25.context = .yes ∧ e.party check_3c46f8904565_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_25.action = .yes ∧ qualification check_3c46f8904565_25 e = .yes :=
  review_iff check_3c46f8904565_25 e
example : tests check_3c46f8904565_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十五条（节选）　供水、供电、供气、通信、医疗救护、交通运输、生态环境等有关单位应当协助开展灭火救援。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c46f8904565_35 : Rule :=
  ⟨"供水、供电、供气、通信、医疗救护、交通运输、生态环境等有关单位", "供水、供电、供气、通信、医疗救护、交通运输、生态环境等有关单位", "", "协助开展灭火救援", .duty⟩
theorem rule_3c46f8904565_35 (e : Evidence) :
    review check_3c46f8904565_35 e = outcome check_3c46f8904565_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c46f8904565_35.context = .yes ∧ e.party check_3c46f8904565_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c46f8904565_35.action = .yes ∧ qualification check_3c46f8904565_35 e = .yes :=
  review_iff check_3c46f8904565_35 e
example : tests check_3c46f8904565_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十四条（节选）　物业服务区域内规划的车位、车库，应当首先满足业主、物业使用人停车需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d5ed61d42c6_44 : Rule :=
  ⟨"物业服务区域内规划的车位、车库，", "本分句依上下文确定的适用主体", "", "首先满足业主、物业使用人停车需要", .duty⟩
theorem rule_1d5ed61d42c6_44 (e : Evidence) :
    review check_1d5ed61d42c6_44 e = outcome check_1d5ed61d42c6_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d5ed61d42c6_44.context = .yes ∧ e.party check_1d5ed61d42c6_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d5ed61d42c6_44.action = .yes ∧ qualification check_1d5ed61d42c6_44 e = .yes :=
  review_iff check_1d5ed61d42c6_44 e
example : tests check_1d5ed61d42c6_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十九条（节选）　遇有自然灾害、重大事故、突发事件等严重影响交通安全的情形，采取其他措施难以保证交通安全时，公安机关交通管理部门可以实行交通管制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c558358b5288_29 : Rule :=
  ⟨"遇有自然灾害、重大事故、突发事件等严重影响交通安全的情形，采取其他措施难以保证交通安全时", "公安机关交通管理部门", "", "实行交通管制", .choice⟩
theorem rule_c558358b5288_29 (e : Evidence) :
    review check_c558358b5288_29 e = outcome check_c558358b5288_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_29.context = .yes ∧ e.party check_c558358b5288_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_29.action = .yes ∧ qualification check_c558358b5288_29 e = .yes :=
  review_iff check_c558358b5288_29 e
example : tests check_c558358b5288_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
