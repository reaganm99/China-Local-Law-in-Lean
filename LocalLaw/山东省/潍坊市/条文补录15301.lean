import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十条（节选）　举办重大会展活动期间，公安机关交通管理部门应当加强交通指挥疏导，并根据道路和交通流量的具体情况，依法采取限制交通的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2fc287c1390_30 : Rule :=
  ⟨"举办重大会展活动期间", "公安机关交通管理部门", "", "加强交通指挥疏导，并根据道路和交通流量的具体情况，依法采取限制交通的措施", .duty⟩
theorem rule_f2fc287c1390_30 (e : Evidence) :
    review check_f2fc287c1390_30 e = outcome check_f2fc287c1390_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2fc287c1390_30.context = .yes ∧ e.party check_f2fc287c1390_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2fc287c1390_30.action = .yes ∧ qualification check_f2fc287c1390_30 e = .yes :=
  review_iff check_f2fc287c1390_30 e
example : tests check_f2fc287c1390_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十一条（节选）　会展活动期间，公安、城市管理、市场监管、卫生健康等部门应当加强对会展活动的巡查，监督、指导举办单位加强现场及周边的管理和秩序维护，及时处置突发事件或者灾害事故，保护会展各方合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2fc287c1390_31 : Rule :=
  ⟨"会展活动期间", "公安、城市管理、市场监管、卫生健康等部门", "", "加强对会展活动的巡查，监督、指导举办单位加强现场及周边的管理和秩序维护，及时处置突发事件或者灾害事故，保护会展各方合法权益", .duty⟩
theorem rule_f2fc287c1390_31 (e : Evidence) :
    review check_f2fc287c1390_31 e = outcome check_f2fc287c1390_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2fc287c1390_31.context = .yes ∧ e.party check_f2fc287c1390_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2fc287c1390_31.action = .yes ∧ qualification check_f2fc287c1390_31 e = .yes :=
  review_iff check_f2fc287c1390_31 e
example : tests check_f2fc287c1390_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_644c50a64345_54 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_644c50a64345_54 (e : Evidence) :
    review check_644c50a64345_54 e = outcome check_644c50a64345_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_644c50a64345_54.context = .yes ∧ e.party check_644c50a64345_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_644c50a64345_54.action = .yes ∧ qualification check_644c50a64345_54 e = .yes :=
  review_iff check_644c50a64345_54 e
example : tests check_644c50a64345_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十五条（节选）　确需新建、扩建基础设施、公共服务设施的，建设单位应当提交符合保护规划要求的建设方案，并依法办理有关审批手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25ca18dd5896_25 : Rule :=
  ⟨"确需新建、扩建基础设施、公共服务设施的", "建设单位", "", "提交符合保护规划要求的建设方案，并依法办理有关审批手续", .duty⟩
theorem rule_25ca18dd5896_25 (e : Evidence) :
    review check_25ca18dd5896_25 e = outcome check_25ca18dd5896_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_25ca18dd5896_25.context = .yes ∧ e.party check_25ca18dd5896_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25ca18dd5896_25.action = .yes ∧ qualification check_25ca18dd5896_25 e = .yes :=
  review_iff check_25ca18dd5896_25 e
example : tests check_25ca18dd5896_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第七条（节选）　市、县（市、区）人民政府古树后备资源保护主管部门应当为古树后备资源日常养护责任人提供技术指导，并建立古树后备资源保护调查、巡查、检查制度，建立古树后备资源档案，定期开展巡查、检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a93356ec1a65_7 : Rule :=
  ⟨"市、县（市、区）人民政府古树后备资源保护主管部门", "市、县（市、区）人民政府古树后备资源保护主管部门", "", "为古树后备资源日常养护责任人提供技术指导，并建立古树后备资源保护调查、巡查、检查制度，建立古树后备资源档案，定期开展巡查、检查", .duty⟩
theorem rule_a93356ec1a65_7 (e : Evidence) :
    review check_a93356ec1a65_7 e = outcome check_a93356ec1a65_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a93356ec1a65_7.context = .yes ∧ e.party check_a93356ec1a65_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a93356ec1a65_7.action = .yes ∧ qualification check_a93356ec1a65_7 e = .yes :=
  review_iff check_a93356ec1a65_7 e
example : tests check_a93356ec1a65_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十七条（节选）　城市绿化应当体现生态要求，注重植物群落的多样性、合理性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4dd4e4997210_17 : Rule :=
  ⟨"城市绿化", "本分句依上下文确定的适用主体", "", "体现生态要求，注重植物群落的多样性、合理性", .duty⟩
theorem rule_4dd4e4997210_17 (e : Evidence) :
    review check_4dd4e4997210_17 e = outcome check_4dd4e4997210_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dd4e4997210_17.context = .yes ∧ e.party check_4dd4e4997210_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dd4e4997210_17.action = .yes ∧ qualification check_4dd4e4997210_17 e = .yes :=
  review_iff check_4dd4e4997210_17 e
example : tests check_4dd4e4997210_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第九条（节选）　市、县（市、区）人民政府应当制定整治计划，淘汰、拆除整治计划规定的燃煤、重油、渣油锅炉，燃料类煤气发生炉和直接燃用生物质的锅炉以及燃煤机组，并对现有的燃煤锅炉进行超低排放改造。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_141d49870ee7_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "制定整治计划，淘汰、拆除整治计划规定的燃煤、重油、渣油锅炉，燃料类煤气发生炉和直接燃用生物质的锅炉以及燃煤机组，并对现有的燃煤锅炉进行超低排放改造", .duty⟩
theorem rule_141d49870ee7_9 (e : Evidence) :
    review check_141d49870ee7_9 e = outcome check_141d49870ee7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_141d49870ee7_9.context = .yes ∧ e.party check_141d49870ee7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_141d49870ee7_9.action = .yes ∧ qualification check_141d49870ee7_9 e = .yes :=
  review_iff check_141d49870ee7_9 e
example : tests check_141d49870ee7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十二条（节选）　在城乡居民居住区等人口密集区域和医院、学校、幼儿园、养老机构等其他依法需要特殊保护的区域，不得新上化工、涂装、印刷、家具制造等生产经营项目。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_141d49870ee7_12 : Rule :=
  ⟨"在城乡居民居住区等人口密集区域和医院、学校、幼儿园、养老机构等其他依法需要特殊保护的区域，", "本分句依上下文确定的适用主体", "", "新上化工、涂装、印刷、家具制造等生产经营项目", .ban⟩
theorem rule_141d49870ee7_12 (e : Evidence) :
    review check_141d49870ee7_12 e = outcome check_141d49870ee7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_141d49870ee7_12.context = .yes ∧ e.party check_141d49870ee7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_141d49870ee7_12.action = .yes ∧ qualification check_141d49870ee7_12 e = .yes :=
  review_iff check_141d49870ee7_12 e
example : tests check_141d49870ee7_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第九条（节选）　发展改革、教育、公安、财政、人力资源社会保障、自然资源和规划、住房城乡建设、城市管理、文化和旅游、卫生健康、应急管理、市场监督管理、体育、医疗保障、消防救援等部门，应当按照各自职责做好居家和社区养老服务相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00a3dc253861_9 : Rule :=
  ⟨"发展改革、教育、公安、财政、人力资源社会保障、自然资源和规划、住房城乡建设、城市管理、文化和旅游、卫生健康、应急管理、市场监督管理、体育、医疗保障、消防救援等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好居家和社区养老服务相关工作", .duty⟩
theorem rule_00a3dc253861_9 (e : Evidence) :
    review check_00a3dc253861_9 e = outcome check_00a3dc253861_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_00a3dc253861_9.context = .yes ∧ e.party check_00a3dc253861_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00a3dc253861_9.action = .yes ∧ qualification check_00a3dc253861_9 e = .yes :=
  review_iff check_00a3dc253861_9 e
example : tests check_00a3dc253861_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第十八条（节选）　经营快递业务的企业应当建立健全突发事件应急工作机制，制定突发事件应急预案，每年开展应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b5399f23622_18 : Rule :=
  ⟨"经营快递业务的企业", "经营快递业务的企业", "", "建立健全突发事件应急工作机制，制定突发事件应急预案，每年开展应急演练", .duty⟩
theorem rule_3b5399f23622_18 (e : Evidence) :
    review check_3b5399f23622_18 e = outcome check_3b5399f23622_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b5399f23622_18.context = .yes ∧ e.party check_3b5399f23622_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b5399f23622_18.action = .yes ∧ qualification check_3b5399f23622_18 e = .yes :=
  review_iff check_3b5399f23622_18 e
example : tests check_3b5399f23622_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第九条（节选）　公民应当树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13f2540452ed_9 : Rule :=
  ⟨"公民", "公民", "", "树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_13f2540452ed_9 (e : Evidence) :
    review check_13f2540452ed_9 e = outcome check_13f2540452ed_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_13f2540452ed_9.context = .yes ∧ e.party check_13f2540452ed_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13f2540452ed_9.action = .yes ∧ qualification check_13f2540452ed_9 e = .yes :=
  review_iff check_13f2540452ed_9 e
example : tests check_13f2540452ed_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第三十一条（节选）　在文物执法过程中，公安机关接到协助通知后，应当立即前往现场予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ff8c5397f83_31 : Rule :=
  ⟨"在文物执法过程中，公安机关接到协助通知后，", "本分句依上下文确定的适用主体", "立即", "前往现场予以协助", .duty⟩
theorem rule_5ff8c5397f83_31 (e : Evidence) :
    review check_5ff8c5397f83_31 e = outcome check_5ff8c5397f83_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ff8c5397f83_31.context = .yes ∧ e.party check_5ff8c5397f83_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ff8c5397f83_31.action = .yes ∧ qualification check_5ff8c5397f83_31 e = .yes :=
  review_iff check_5ff8c5397f83_31 e
example : tests check_5ff8c5397f83_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十条（节选）　沿海防护林建设应当注重保护原生植被，优先选用乡土树种，以营造防风固沙林和保护性景观林为主，形成多树种、多层次的综合防护林带。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52b38420a9d9_30 : Rule :=
  ⟨"沿海防护林建设", "沿海防护林建设", "", "注重保护原生植被，优先选用乡土树种，以营造防风固沙林和保护性景观林为主，形成多树种、多层次的综合防护林带", .duty⟩
theorem rule_52b38420a9d9_30 (e : Evidence) :
    review check_52b38420a9d9_30 e = outcome check_52b38420a9d9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b38420a9d9_30.context = .yes ∧ e.party check_52b38420a9d9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b38420a9d9_30.action = .yes ∧ qualification check_52b38420a9d9_30 e = .yes :=
  review_iff check_52b38420a9d9_30 e
example : tests check_52b38420a9d9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十二条（节选）　化工园区、工业园区（集聚区）应当配套建设相应的污水集中处理设施，按照规定安装自动监测设备，建立完善的环境管理档案，保证园区内企业废水得到全部收集、全部处理、全部稳定达标排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52b38420a9d9_32 : Rule :=
  ⟨"化工园区、工业园区（集聚区）", "本分句依上下文确定的适用主体", "", "配套建设相应的污水集中处理设施，按照规定安装自动监测设备，建立完善的环境管理档案，保证园区内企业废水得到全部收集、全部处理、全部稳定达标排放", .duty⟩
theorem rule_52b38420a9d9_32 (e : Evidence) :
    review check_52b38420a9d9_32 e = outcome check_52b38420a9d9_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_52b38420a9d9_32.context = .yes ∧ e.party check_52b38420a9d9_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52b38420a9d9_32.action = .yes ∧ qualification check_52b38420a9d9_32 e = .yes :=
  review_iff check_52b38420a9d9_32 e
example : tests check_52b38420a9d9_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第十四条（节选）　市、县（市、区）人民政府公安机关应当根据本领域特点，在职责范围内做好消防工作，消除火灾隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e65bc0b89c6_14 : Rule :=
  ⟨"市、县（市、区）人民政府公安机关", "市、县（市、区）人民政府公安机关", "", "根据本领域特点，在职责范围内做好消防工作，消除火灾隐患", .duty⟩
theorem rule_7e65bc0b89c6_14 (e : Evidence) :
    review check_7e65bc0b89c6_14 e = outcome check_7e65bc0b89c6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e65bc0b89c6_14.context = .yes ∧ e.party check_7e65bc0b89c6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e65bc0b89c6_14.action = .yes ∧ qualification check_7e65bc0b89c6_14 e = .yes :=
  review_iff check_7e65bc0b89c6_14 e
example : tests check_7e65bc0b89c6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五十九条（节选）　业主、物业使用人、物业服务人、建设单位应当遵守法律法规和规章的规定以及临时管理规约、管理规约的约定,按照规划用途合理、安全使用物业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_979647aa11db_59 : Rule :=
  ⟨"业主、物业使用人、物业服务人、建设单位", "业主、物业使用人、物业服务人、建设单位", "", "遵守法律法规和规章的规定以及临时管理规约、管理规约的约定,按照规划用途合理、安全使用物业", .duty⟩
theorem rule_979647aa11db_59 (e : Evidence) :
    review check_979647aa11db_59 e = outcome check_979647aa11db_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_979647aa11db_59.context = .yes ∧ e.party check_979647aa11db_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979647aa11db_59.action = .yes ∧ qualification check_979647aa11db_59 e = .yes :=
  review_iff check_979647aa11db_59 e
example : tests check_979647aa11db_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十七条（节选）　在设置公交专用车道的路段，公交车应当在专用车道内行驶；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b38080ff161_37 : Rule :=
  ⟨"在设置公交专用车道的路段，公交车", "本分句依上下文确定的适用主体", "", "在专用车道内行驶", .duty⟩
theorem rule_3b38080ff161_37 (e : Evidence) :
    review check_3b38080ff161_37 e = outcome check_3b38080ff161_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b38080ff161_37.context = .yes ∧ e.party check_3b38080ff161_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b38080ff161_37.action = .yes ∧ qualification check_3b38080ff161_37 e = .yes :=
  review_iff check_3b38080ff161_37 e
example : tests check_3b38080ff161_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十七条（节选）　重点保护区域内开展大型公益活动、群众文化活动、社区活动及户外商业活动等，应当报经有关部门和青州古城保护管理机构同意，在指定时间和地点进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4d17d614b45_27 : Rule :=
  ⟨"重点保护区域内开展大型公益活动、群众文化活动、社区活动及户外商业活动等，", "本分句依上下文确定的适用主体", "", "报经有关部门和青州古城保护管理机构同意，在指定时间和地点进行", .duty⟩
theorem rule_b4d17d614b45_27 (e : Evidence) :
    review check_b4d17d614b45_27 e = outcome check_b4d17d614b45_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d17d614b45_27.context = .yes ∧ e.party check_b4d17d614b45_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d17d614b45_27.action = .yes ∧ qualification check_b4d17d614b45_27 e = .yes :=
  review_iff check_b4d17d614b45_27 e
example : tests check_b4d17d614b45_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
