import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第十三条（节选）　相关自然保护地管理机构应当将生物多样性保护工作纳入职能职责，加强生物多样性保护管理与基础设施建设，接受本级人民政府有关行政主管部门的指导和监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79a220f59bf1_13 : Rule :=
  ⟨"相关自然保护地管理机构", "相关自然保护地管理机构", "", "将生物多样性保护工作纳入职能职责，加强生物多样性保护管理与基础设施建设，接受本级人民政府有关行政主管部门的指导和监督", .duty⟩
theorem rule_79a220f59bf1_13 (e : Evidence) :
    review check_79a220f59bf1_13 e = outcome check_79a220f59bf1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a220f59bf1_13.context = .yes ∧ e.party check_79a220f59bf1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a220f59bf1_13.action = .yes ∧ qualification check_79a220f59bf1_13 e = .yes :=
  review_iff check_79a220f59bf1_13 e
example : tests check_79a220f59bf1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第十九条（节选）　县级以上人民政府应当加强野生生物物种资源及其原生境、栽培植物野生近缘种、家畜家禽近缘种的就地保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79a220f59bf1_19 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强野生生物物种资源及其原生境、栽培植物野生近缘种、家畜家禽近缘种的就地保护", .duty⟩
theorem rule_79a220f59bf1_19 (e : Evidence) :
    review check_79a220f59bf1_19 e = outcome check_79a220f59bf1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a220f59bf1_19.context = .yes ∧ e.party check_79a220f59bf1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a220f59bf1_19.action = .yes ∧ qualification check_79a220f59bf1_19 e = .yes :=
  review_iff check_79a220f59bf1_19 e
example : tests check_79a220f59bf1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三十一条（节选）　县级以上人民政府环境保护主管部门和其他负有生物多样性保护管理职责的部门，应当按照权限依法公开生物多样性保护有关信息，完善公众参与程序，为公民、法人和其他组织参与和监督生物多样性保护提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79a220f59bf1_31 : Rule :=
  ⟨"县级以上人民政府环境保护主管部门和其他负有生物多样性保护管理职责的部门，", "本分句依上下文确定的适用主体", "", "按照权限依法公开生物多样性保护有关信息，完善公众参与程序，为公民、法人和其他组织参与和监督生物多样性保护提供便利", .duty⟩
theorem rule_79a220f59bf1_31 (e : Evidence) :
    review check_79a220f59bf1_31 e = outcome check_79a220f59bf1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a220f59bf1_31.context = .yes ∧ e.party check_79a220f59bf1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a220f59bf1_31.action = .yes ∧ qualification check_79a220f59bf1_31 e = .yes :=
  review_iff check_79a220f59bf1_31 e
example : tests check_79a220f59bf1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第六条（节选）　各级人民代表大会常务委员会对社会治安综合治理工作应当经常进行监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_6 : Rule :=
  ⟨"各级人民代表大会常务委员会对社会治安综合治理工作", "各级人民代表大会常务委员会对社会治安综合治理工作", "", "经常进行监督检查", .duty⟩
theorem rule_7782c8f83ee5_6 (e : Evidence) :
    review check_7782c8f83ee5_6 e = outcome check_7782c8f83ee5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_6.context = .yes ∧ e.party check_7782c8f83ee5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_6.action = .yes ∧ qualification check_7782c8f83ee5_6 e = .yes :=
  review_iff check_7782c8f83ee5_6 e
example : tests check_7782c8f83ee5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十条（节选）　各级人民政府应当把社会治安综合治理纳入物质文明和精神文明建设的总体规划，加强对社会治安综合治理工作的领导，采取组织措施，协调、指导有关部门、有关方面做好社会治安综合治理工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_10 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "把社会治安综合治理纳入物质文明和精神文明建设的总体规划，加强对社会治安综合治理工作的领导，采取组织措施，协调、指导有关部门、有关方面做好社会治安综合治理工作", .duty⟩
theorem rule_7782c8f83ee5_10 (e : Evidence) :
    review check_7782c8f83ee5_10 e = outcome check_7782c8f83ee5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_10.context = .yes ∧ e.party check_7782c8f83ee5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_10.action = .yes ∧ qualification check_7782c8f83ee5_10 e = .yes :=
  review_iff check_7782c8f83ee5_10 e
example : tests check_7782c8f83ee5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十三条（节选）　各级人民政府的文化、新闻、出版、广播、电影电视等部门应当做好法制宣传和社会治安综合治理的宣传教育工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_13 : Rule :=
  ⟨"各级人民政府的文化、新闻、出版、广播、电影电视等部门", "各级人民政府的文化、新闻、出版、广播、电影电视等部门", "", "做好法制宣传和社会治安综合治理的宣传教育工作", .duty⟩
theorem rule_7782c8f83ee5_13 (e : Evidence) :
    review check_7782c8f83ee5_13 e = outcome check_7782c8f83ee5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_13.context = .yes ∧ e.party check_7782c8f83ee5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_13.action = .yes ∧ qualification check_7782c8f83ee5_13 e = .yes :=
  review_iff check_7782c8f83ee5_13 e
example : tests check_7782c8f83ee5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十五条（节选）　各级人民政府的民政部门应当协同有关部门建设好基层群众性自治组织；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_15 : Rule :=
  ⟨"各级人民政府的民政部门", "各级人民政府的民政部门", "", "协同有关部门建设好基层群众性自治组织", .duty⟩
theorem rule_7782c8f83ee5_15 (e : Evidence) :
    review check_7782c8f83ee5_15 e = outcome check_7782c8f83ee5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_15.context = .yes ∧ e.party check_7782c8f83ee5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_15.action = .yes ∧ qualification check_7782c8f83ee5_15 e = .yes :=
  review_iff check_7782c8f83ee5_15 e
example : tests check_7782c8f83ee5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十九条（节选）　交通部门应当协同有关部门加强对交通运输的治安管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_19 : Rule :=
  ⟨"交通部门", "交通部门", "", "协同有关部门加强对交通运输的治安管理", .duty⟩
theorem rule_7782c8f83ee5_19 (e : Evidence) :
    review check_7782c8f83ee5_19 e = outcome check_7782c8f83ee5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_19.context = .yes ∧ e.party check_7782c8f83ee5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_19.action = .yes ∧ qualification check_7782c8f83ee5_19 e = .yes :=
  review_iff check_7782c8f83ee5_19 e
example : tests check_7782c8f83ee5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十四条（节选）　村民委员会和居民委员会应当建立健全治安保卫组织和人民调解组织；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_24 : Rule :=
  ⟨"村民委员会和居民委员会", "村民委员会和居民委员会", "", "建立健全治安保卫组织和人民调解组织", .duty⟩
theorem rule_7782c8f83ee5_24 (e : Evidence) :
    review check_7782c8f83ee5_24 e = outcome check_7782c8f83ee5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_24.context = .yes ∧ e.party check_7782c8f83ee5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_24.action = .yes ∧ qualification check_7782c8f83ee5_24 e = .yes :=
  review_iff check_7782c8f83ee5_24 e
example : tests check_7782c8f83ee5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十五条（节选）　落实社会治安综合治理责任，应当层层签订责任书，实行检查制度、定量考核制度和评比奖惩制度，并把社会治安责任制的落实情况作为机关、团体、企业事业单位、城乡基层群众性自治组织负责人工作实绩考核的重要内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7782c8f83ee5_25 : Rule :=
  ⟨"落实社会治安综合治理责任，", "本分句依上下文确定的适用主体", "", "层层签订责任书，实行检查制度、定量考核制度和评比奖惩制度，并把社会治安责任制的落实情况作为机关、团体、企业事业单位、城乡基层群众性自治组织负责人工作实绩考核的重要内容", .duty⟩
theorem rule_7782c8f83ee5_25 (e : Evidence) :
    review check_7782c8f83ee5_25 e = outcome check_7782c8f83ee5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_25.context = .yes ∧ e.party check_7782c8f83ee5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_25.action = .yes ∧ qualification check_7782c8f83ee5_25 e = .yes :=
  review_iff check_7782c8f83ee5_25 e
example : tests check_7782c8f83ee5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第二十四条（节选）　车站、机场、码头、地铁、公园、游览中心、医院、影剧院等公共场所经营管理单位，应当利用宣传栏、科普橱窗、电子视频等载体开展社会科学普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60ebaf5d7016_24 : Rule :=
  ⟨"车站、机场、码头、地铁、公园、游览中心、医院、影剧院等公共场所经营管理单位，", "本分句依上下文确定的适用主体", "", "利用宣传栏、科普橱窗、电子视频等载体开展社会科学普及活动", .duty⟩
theorem rule_60ebaf5d7016_24 (e : Evidence) :
    review check_60ebaf5d7016_24 e = outcome check_60ebaf5d7016_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ebaf5d7016_24.context = .yes ∧ e.party check_60ebaf5d7016_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ebaf5d7016_24.action = .yes ∧ qualification check_60ebaf5d7016_24 e = .yes :=
  review_iff check_60ebaf5d7016_24 e
example : tests check_60ebaf5d7016_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十五条（节选）　寄递、物流、运输、仓储企业应当加强其分支机构、挂靠经营单位的管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b7bf317dc4a_25 : Rule :=
  ⟨"寄递、物流、运输、仓储企业", "寄递、物流、运输、仓储企业", "", "加强其分支机构、挂靠经营单位的管理", .duty⟩
theorem rule_0b7bf317dc4a_25 (e : Evidence) :
    review check_0b7bf317dc4a_25 e = outcome check_0b7bf317dc4a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_25.context = .yes ∧ e.party check_0b7bf317dc4a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_25.action = .yes ∧ qualification check_0b7bf317dc4a_25 e = .yes :=
  review_iff check_0b7bf317dc4a_25 e
example : tests check_0b7bf317dc4a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十七条（节选）　在查缉地点应当设置警示牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b7bf317dc4a_27 : Rule :=
  ⟨"在查缉地点", "本分句依上下文确定的适用主体", "", "设置警示牌", .duty⟩
theorem rule_0b7bf317dc4a_27 (e : Evidence) :
    review check_0b7bf317dc4a_27 e = outcome check_0b7bf317dc4a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_27.context = .yes ∧ e.party check_0b7bf317dc4a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_27.action = .yes ∧ qualification check_0b7bf317dc4a_27 e = .yes :=
  review_iff check_0b7bf317dc4a_27 e
example : tests check_0b7bf317dc4a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十二条（节选）　货物所有人、发货人、收货人和运输人应当配合调查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b7bf317dc4a_32 : Rule :=
  ⟨"货物所有人、发货人、收货人和运输人", "本分句依上下文确定的适用主体", "", "配合调查", .duty⟩
theorem rule_0b7bf317dc4a_32 (e : Evidence) :
    review check_0b7bf317dc4a_32 e = outcome check_0b7bf317dc4a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_32.context = .yes ∧ e.party check_0b7bf317dc4a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_32.action = .yes ∧ qualification check_0b7bf317dc4a_32 e = .yes :=
  review_iff check_0b7bf317dc4a_32 e
example : tests check_0b7bf317dc4a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十二条（节选）　科研单位、高等学校应当把科普工作纳入科技计划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38bcbcf0f3e8_12 : Rule :=
  ⟨"科研单位、高等学校", "科研单位、高等学校", "", "把科普工作纳入科技计划", .duty⟩
theorem rule_38bcbcf0f3e8_12 (e : Evidence) :
    review check_38bcbcf0f3e8_12 e = outcome check_38bcbcf0f3e8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_38bcbcf0f3e8_12.context = .yes ∧ e.party check_38bcbcf0f3e8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38bcbcf0f3e8_12.action = .yes ∧ qualification check_38bcbcf0f3e8_12 e = .yes :=
  review_iff check_38bcbcf0f3e8_12 e
example : tests check_38bcbcf0f3e8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十八条（节选）　选派到少数民族地区、边境地区、贫困地区或者恶劣、危险环境中工作的科学技术人员，所在单位应当按照规定给予补贴，并提供相应的职业健康卫生保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44be6c3b5df0_28 : Rule :=
  ⟨"选派到少数民族地区、边境地区、贫困地区或者恶劣、危险环境中工作的科学技术人员", "所在单位", "", "按照规定给予补贴，并提供相应的职业健康卫生保护", .duty⟩
theorem rule_44be6c3b5df0_28 (e : Evidence) :
    review check_44be6c3b5df0_28 e = outcome check_44be6c3b5df0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_44be6c3b5df0_28.context = .yes ∧ e.party check_44be6c3b5df0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44be6c3b5df0_28.action = .yes ∧ qualification check_44be6c3b5df0_28 e = .yes :=
  review_iff check_44be6c3b5df0_28 e
example : tests check_44be6c3b5df0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第三十八条（节选）　程海流域应当调整农作物种植结构，推广生态环保种植技术，加强农药化肥经营使用台账管理，推进控肥增效、控药减害、控膜减量，开展面源污染治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa0082819e1f_38 : Rule :=
  ⟨"程海流域", "本分句依上下文确定的适用主体", "", "调整农作物种植结构，推广生态环保种植技术，加强农药化肥经营使用台账管理，推进控肥增效、控药减害、控膜减量，开展面源污染治理", .duty⟩
theorem rule_aa0082819e1f_38 (e : Evidence) :
    review check_aa0082819e1f_38 e = outcome check_aa0082819e1f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa0082819e1f_38.context = .yes ∧ e.party check_aa0082819e1f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa0082819e1f_38.action = .yes ∧ qualification check_aa0082819e1f_38 e = .yes :=
  review_iff check_aa0082819e1f_38 e
example : tests check_aa0082819e1f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十一条（节选）　发生危害国家安全和公共利益、扰乱社会秩序、侵害公民人身安全和财产安全等社会安全事件，事发地公安机关应当根据现场情况依法采取相应措施，进行先期处置，同时按规定报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52075afc5d6d_31 : Rule :=
  ⟨"发生危害国家安全和公共利益、扰乱社会秩序、侵害公民人身安全和财产安全等社会安全事件", "事发地公安机关", "", "根据现场情况依法采取相应措施，进行先期处置，同时按规定报告", .duty⟩
theorem rule_52075afc5d6d_31 (e : Evidence) :
    review check_52075afc5d6d_31 e = outcome check_52075afc5d6d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_52075afc5d6d_31.context = .yes ∧ e.party check_52075afc5d6d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52075afc5d6d_31.action = .yes ∧ qualification check_52075afc5d6d_31 e = .yes :=
  review_iff check_52075afc5d6d_31 e
example : tests check_52075afc5d6d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第五条（节选）　边境州（市）、县（市、区）红十字会应当根据国际合作协议和国家有关工作机制，开展国际人道主义救援、志愿服务、红十字青少年等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73c3d006b287_5 : Rule :=
  ⟨"边境州（市）、县（市、区）红十字会", "本分句依上下文确定的适用主体", "", "根据国际合作协议和国家有关工作机制，开展国际人道主义救援、志愿服务、红十字青少年等工作", .duty⟩
theorem rule_73c3d006b287_5 (e : Evidence) :
    review check_73c3d006b287_5 e = outcome check_73c3d006b287_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_73c3d006b287_5.context = .yes ∧ e.party check_73c3d006b287_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73c3d006b287_5.action = .yes ∧ qualification check_73c3d006b287_5 e = .yes :=
  review_iff check_73c3d006b287_5 e
example : tests check_73c3d006b287_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十五条（节选）　各级林业行政主管部门或者林木种子苗木管理机构应当根据绿化造林规划，合理布点，建立优良种苗生产基地，提供优质种苗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b28f62dd237_15 : Rule :=
  ⟨"各级林业行政主管部门或者林木种子苗木管理机构", "各级林业行政主管部门或者林木种子苗木管理机构", "", "根据绿化造林规划，合理布点，建立优良种苗生产基地，提供优质种苗", .duty⟩
theorem rule_7b28f62dd237_15 (e : Evidence) :
    review check_7b28f62dd237_15 e = outcome check_7b28f62dd237_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b28f62dd237_15.context = .yes ∧ e.party check_7b28f62dd237_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b28f62dd237_15.action = .yes ∧ qualification check_7b28f62dd237_15 e = .yes :=
  review_iff check_7b28f62dd237_15 e
example : tests check_7b28f62dd237_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十四条（节选）　老年人患病住院治疗期间，其子女的用人单位应当支持护理照料，给予独生子女每年累计20天、非独生子女每年累计10天的护理时间，护理期间享受与正常工作期间相同的工资待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f478852bd49_24 : Rule :=
  ⟨"老年人患病住院治疗期间", "其子女的用人单位", "", "支持护理照料，给予独生子女每年累计20天、非独生子女每年累计10天的护理时间，护理期间享受与正常工作期间相同的工资待遇", .duty⟩
theorem rule_7f478852bd49_24 (e : Evidence) :
    review check_7f478852bd49_24 e = outcome check_7f478852bd49_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f478852bd49_24.context = .yes ∧ e.party check_7f478852bd49_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f478852bd49_24.action = .yes ∧ qualification check_7f478852bd49_24 e = .yes :=
  review_iff check_7f478852bd49_24 e
example : tests check_7f478852bd49_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十六条（节选）　享受减免或者优惠政策的，有关部门可以终止执行优惠政策；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f478852bd49_56 : Rule :=
  ⟨"享受减免或者优惠政策的", "有关部门", "", "终止执行优惠政策", .choice⟩
theorem rule_7f478852bd49_56 (e : Evidence) :
    review check_7f478852bd49_56 e = outcome check_7f478852bd49_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f478852bd49_56.context = .yes ∧ e.party check_7f478852bd49_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f478852bd49_56.action = .yes ∧ qualification check_7f478852bd49_56 e = .yes :=
  review_iff check_7f478852bd49_56 e
example : tests check_7f478852bd49_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十一条（节选）　闭会期间，经本单位法定代表人、工会或者三分之一以上职工代表提议，可以临时召开会议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70e25de10976_21 : Rule :=
  ⟨"闭会期间，经本单位法定代表人、工会或者三分之一以上职工代表提议，", "本分句依上下文确定的适用主体", "", "临时召开会议", .choice⟩
theorem rule_70e25de10976_21 (e : Evidence) :
    review check_70e25de10976_21 e = outcome check_70e25de10976_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_70e25de10976_21.context = .yes ∧ e.party check_70e25de10976_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70e25de10976_21.action = .yes ∧ qualification check_70e25de10976_21 e = .yes :=
  review_iff check_70e25de10976_21 e
example : tests check_70e25de10976_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第六条（节选）　自然保护区的保护、建设和管理应当坚持“全面规划、积极保护、科学管理、永续利用”的方针；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c9a3280ebba_6 : Rule :=
  ⟨"自然保护区的保护、建设和管理", "自然保护区的保护、建设和管理", "", "坚持“全面规划、积极保护、科学管理、永续利用”的方针", .duty⟩
theorem rule_8c9a3280ebba_6 (e : Evidence) :
    review check_8c9a3280ebba_6 e = outcome check_8c9a3280ebba_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9a3280ebba_6.context = .yes ∧ e.party check_8c9a3280ebba_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9a3280ebba_6.action = .yes ∧ qualification check_8c9a3280ebba_6 e = .yes :=
  review_iff check_8c9a3280ebba_6 e
example : tests check_8c9a3280ebba_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十六条（节选）　自然保护区实验区内的建设项目，建设前应当进行环境影响评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c9a3280ebba_16 : Rule :=
  ⟨"自然保护区实验区内的建设项目，建设前", "本分句依上下文确定的适用主体", "", "进行环境影响评价", .duty⟩
theorem rule_8c9a3280ebba_16 (e : Evidence) :
    review check_8c9a3280ebba_16 e = outcome check_8c9a3280ebba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9a3280ebba_16.context = .yes ∧ e.party check_8c9a3280ebba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9a3280ebba_16.action = .yes ∧ qualification check_8c9a3280ebba_16 e = .yes :=
  review_iff check_8c9a3280ebba_16 e
example : tests check_8c9a3280ebba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十五条（节选）　有关部门和乡（镇）人民政府、街道办事处应当对返乡的进城务工人员，提供艾滋病检测咨询服务和综合干预。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_15 : Rule :=
  ⟨"有关部门和乡（镇）人民政府、街道办事处", "有关部门和乡（镇）人民政府、街道办事处", "", "对返乡的进城务工人员，提供艾滋病检测咨询服务和综合干预", .duty⟩
theorem rule_e18947a3f914_15 (e : Evidence) :
    review check_e18947a3f914_15 e = outcome check_e18947a3f914_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_15.context = .yes ∧ e.party check_e18947a3f914_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_15.action = .yes ∧ qualification check_e18947a3f914_15 e = .yes :=
  review_iff check_e18947a3f914_15 e
example : tests check_e18947a3f914_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十六条（节选）　公安机关应当加强重点社区的管理，向卫生健康行政主管部门提供相关数据信息，配合开展艾滋病检测等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_16 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强重点社区的管理，向卫生健康行政主管部门提供相关数据信息，配合开展艾滋病检测等工作", .duty⟩
theorem rule_e18947a3f914_16 (e : Evidence) :
    review check_e18947a3f914_16 e = outcome check_e18947a3f914_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_16.context = .yes ∧ e.party check_e18947a3f914_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_16.action = .yes ∧ qualification check_e18947a3f914_16 e = .yes :=
  review_iff check_e18947a3f914_16 e
example : tests check_e18947a3f914_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十七条（节选）　卫生健康、交通运输等有关部门、单位应当在机场、码头、车站、工地、矿山等人口集中场所，设置安全套发售点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_17 : Rule :=
  ⟨"卫生健康、交通运输等有关部门、单位", "卫生健康、交通运输等有关部门、单位", "", "在机场、码头、车站、工地、矿山等人口集中场所，设置安全套发售点", .duty⟩
theorem rule_e18947a3f914_17 (e : Evidence) :
    review check_e18947a3f914_17 e = outcome check_e18947a3f914_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_17.context = .yes ∧ e.party check_e18947a3f914_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_17.action = .yes ∧ qualification check_e18947a3f914_17 e = .yes :=
  review_iff check_e18947a3f914_17 e
example : tests check_e18947a3f914_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十三条（节选）　艾滋病流行严重地区的居民，婚前应当进行免费艾滋病筛查检测，接受医学咨询服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_23 : Rule :=
  ⟨"艾滋病流行严重地区的居民，婚前", "本分句依上下文确定的适用主体", "", "进行免费艾滋病筛查检测，接受医学咨询服务", .duty⟩
theorem rule_e18947a3f914_23 (e : Evidence) :
    review check_e18947a3f914_23 e = outcome check_e18947a3f914_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_23.context = .yes ∧ e.party check_e18947a3f914_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_23.action = .yes ∧ qualification check_e18947a3f914_23 e = .yes :=
  review_iff check_e18947a3f914_23 e
example : tests check_e18947a3f914_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十八条（节选）　卫生健康、公安、司法行政等部门、单位，以及参与艾滋病防治工作的社会组织，应当制定艾滋病职业暴露应急预案，组织职业暴露防护培训，提供防护用品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_28 : Rule :=
  ⟨"卫生健康、公安、司法行政等部门、单位，以及参与艾滋病防治工作的社会组织，", "本分句依上下文确定的适用主体", "", "制定艾滋病职业暴露应急预案，组织职业暴露防护培训，提供防护用品", .duty⟩
theorem rule_e18947a3f914_28 (e : Evidence) :
    review check_e18947a3f914_28 e = outcome check_e18947a3f914_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_28.context = .yes ∧ e.party check_e18947a3f914_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_28.action = .yes ∧ qualification check_e18947a3f914_28 e = .yes :=
  review_iff check_e18947a3f914_28 e
example : tests check_e18947a3f914_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三十七条（节选）　卫生健康行政主管部门应当对感染者和病人进行动态管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_37 : Rule :=
  ⟨"卫生健康行政主管部门", "卫生健康行政主管部门", "", "对感染者和病人进行动态管理", .duty⟩
theorem rule_e18947a3f914_37 (e : Evidence) :
    review check_e18947a3f914_37 e = outcome check_e18947a3f914_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_37.context = .yes ∧ e.party check_e18947a3f914_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_37.action = .yes ∧ qualification check_e18947a3f914_37 e = .yes :=
  review_iff check_e18947a3f914_37 e
example : tests check_e18947a3f914_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十四条（节选）　教育主管部门和有关学校应当加强外国留学生预防艾滋病宣传教育工作，会同相关部门提供预防艾滋病综合干预等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18947a3f914_44 : Rule :=
  ⟨"教育主管部门和有关学校", "教育主管部门和有关学校", "", "加强外国留学生预防艾滋病宣传教育工作，会同相关部门提供预防艾滋病综合干预等服务", .duty⟩
theorem rule_e18947a3f914_44 (e : Evidence) :
    review check_e18947a3f914_44 e = outcome check_e18947a3f914_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_44.context = .yes ∧ e.party check_e18947a3f914_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_44.action = .yes ∧ qualification check_e18947a3f914_44 e = .yes :=
  review_iff check_e18947a3f914_44 e
example : tests check_e18947a3f914_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十五条（节选）　农业灌溉用水价格实行政府定价或者政府指导价，且水价标准应当低于其他用水的水价标准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61bb90e5f8bb_15 : Rule :=
  ⟨"农业灌溉用水价格实行政府定价或者政府指导价", "且水价标准", "", "低于其他用水的水价标准", .duty⟩
theorem rule_61bb90e5f8bb_15 (e : Evidence) :
    review check_61bb90e5f8bb_15 e = outcome check_61bb90e5f8bb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_61bb90e5f8bb_15.context = .yes ∧ e.party check_61bb90e5f8bb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61bb90e5f8bb_15.action = .yes ∧ qualification check_61bb90e5f8bb_15 e = .yes :=
  review_iff check_61bb90e5f8bb_15 e
example : tests check_61bb90e5f8bb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十条（节选）　省、有关州市县花卉产业管理机构以及农业、林业、科技等有关行政主管部门应当为花卉从业者提供创业培训、项目策划、市场营销、生产技术、产品标准、生产保险、知识产权代理、商务代理等方面的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9c82b6ba4c4_30 : Rule :=
  ⟨"省、有关州市县花卉产业管理机构以及农业、林业、科技等有关行政主管部门", "省、有关州市县花卉产业管理机构以及农业、林业、科技等有关行政主管部门", "", "为花卉从业者提供创业培训、项目策划、市场营销、生产技术、产品标准、生产保险、知识产权代理、商务代理等方面的服务", .duty⟩
theorem rule_a9c82b6ba4c4_30 (e : Evidence) :
    review check_a9c82b6ba4c4_30 e = outcome check_a9c82b6ba4c4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9c82b6ba4c4_30.context = .yes ∧ e.party check_a9c82b6ba4c4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9c82b6ba4c4_30.action = .yes ∧ qualification check_a9c82b6ba4c4_30 e = .yes :=
  review_iff check_a9c82b6ba4c4_30 e
example : tests check_a9c82b6ba4c4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十六条（节选）　花卉种子的生产、加工、包装、检验、贮藏等应当符合国家质量管理规定和行业标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9c82b6ba4c4_36 : Rule :=
  ⟨"花卉种子的生产、加工、包装、检验、贮藏等", "本分句依上下文确定的适用主体", "", "符合国家质量管理规定和行业标准", .duty⟩
theorem rule_a9c82b6ba4c4_36 (e : Evidence) :
    review check_a9c82b6ba4c4_36 e = outcome check_a9c82b6ba4c4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9c82b6ba4c4_36.context = .yes ∧ e.party check_a9c82b6ba4c4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9c82b6ba4c4_36.action = .yes ∧ qualification check_a9c82b6ba4c4_36 e = .yes :=
  review_iff check_a9c82b6ba4c4_36 e
example : tests check_a9c82b6ba4c4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第七条（节选）　县级以上人民政府及有关部门应当依照有关法律、法规的规定，加强对野生动物、野生植物药材资源的保护和管理，合理利用野生药材资源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_7 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "依照有关法律、法规的规定，加强对野生动物、野生植物药材资源的保护和管理，合理利用野生药材资源", .duty⟩
theorem rule_517a249f2352_7 (e : Evidence) :
    review check_517a249f2352_7 e = outcome check_517a249f2352_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_7.context = .yes ∧ e.party check_517a249f2352_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_7.action = .yes ∧ qualification check_517a249f2352_7 e = .yes :=
  review_iff check_517a249f2352_7 e
example : tests check_517a249f2352_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十条（节选）　经省药品监督管理部门批准，药品生产企业可以委托或者接受委托生产药品。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_10 : Rule :=
  ⟨"经省药品监督管理部门批准", "药品生产企业", "", "委托或者接受委托生产药品", .choice⟩
theorem rule_517a249f2352_10 (e : Evidence) :
    review check_517a249f2352_10 e = outcome check_517a249f2352_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_10.context = .yes ∧ e.party check_517a249f2352_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_10.action = .yes ∧ qualification check_517a249f2352_10 e = .yes :=
  review_iff check_517a249f2352_10 e
example : tests check_517a249f2352_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十一条（节选）　经省药品监督管理部门批准，中药生产企业可以委托其他具备相应条件的药品生产企业进行中药前处理和提取。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_11 : Rule :=
  ⟨"经省药品监督管理部门批准", "中药生产企业", "", "委托其他具备相应条件的药品生产企业进行中药前处理和提取", .choice⟩
theorem rule_517a249f2352_11 (e : Evidence) :
    review check_517a249f2352_11 e = outcome check_517a249f2352_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_11.context = .yes ∧ e.party check_517a249f2352_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_11.action = .yes ∧ qualification check_517a249f2352_11 e = .yes :=
  review_iff check_517a249f2352_11 e
example : tests check_517a249f2352_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十三条（节选）　药品批发和零售企业，应当具备《药品管理法》、《药品经营质量管理规范》规定的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_13 : Rule :=
  ⟨"药品批发和零售企业，", "本分句依上下文确定的适用主体", "", "具备《药品管理法》、《药品经营质量管理规范》规定的条件", .duty⟩
theorem rule_517a249f2352_13 (e : Evidence) :
    review check_517a249f2352_13 e = outcome check_517a249f2352_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_13.context = .yes ∧ e.party check_517a249f2352_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_13.action = .yes ∧ qualification check_517a249f2352_13 e = .yes :=
  review_iff check_517a249f2352_13 e
example : tests check_517a249f2352_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十四条（节选）　经省药品监督管理部门批准，药品生产企业可以在本省行政区域内设立销售自己产品的机构或者设置药品中转库。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_14 : Rule :=
  ⟨"经省药品监督管理部门批准", "药品生产企业", "", "在本省行政区域内设立销售自己产品的机构或者设置药品中转库", .choice⟩
theorem rule_517a249f2352_14 (e : Evidence) :
    review check_517a249f2352_14 e = outcome check_517a249f2352_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_14.context = .yes ∧ e.party check_517a249f2352_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_14.action = .yes ∧ qualification check_517a249f2352_14 e = .yes :=
  review_iff check_517a249f2352_14 e
example : tests check_517a249f2352_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十九条（节选）　医疗机构购进药品应当建立和执行进货检查验收制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_19 : Rule :=
  ⟨"医疗机构购进药品", "本分句依上下文确定的适用主体", "", "建立和执行进货检查验收制度", .duty⟩
theorem rule_517a249f2352_19 (e : Evidence) :
    review check_517a249f2352_19 e = outcome check_517a249f2352_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_19.context = .yes ∧ e.party check_517a249f2352_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_19.action = .yes ∧ qualification check_517a249f2352_19 e = .yes :=
  review_iff check_517a249f2352_19 e
example : tests check_517a249f2352_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十六条（节选）　依法取得资质的药品生产、经营企业可以从事药品边境贸易。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_26 : Rule :=
  ⟨"依法取得资质的药品生产、经营企业", "依法取得资质的药品生产、经营企业", "", "从事药品边境贸易", .choice⟩
theorem rule_517a249f2352_26 (e : Evidence) :
    review check_517a249f2352_26 e = outcome check_517a249f2352_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_26.context = .yes ∧ e.party check_517a249f2352_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_26.action = .yes ∧ qualification check_517a249f2352_26 e = .yes :=
  review_iff check_517a249f2352_26 e
example : tests check_517a249f2352_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十七条（节选）　进口药材、出口药品应当在国家规定的口岸进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_27 : Rule :=
  ⟨"进口药材、出口药品", "本分句依上下文确定的适用主体", "", "在国家规定的口岸进行", .duty⟩
theorem rule_517a249f2352_27 (e : Evidence) :
    review check_517a249f2352_27 e = outcome check_517a249f2352_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_27.context = .yes ∧ e.party check_517a249f2352_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_27.action = .yes ∧ qualification check_517a249f2352_27 e = .yes :=
  review_iff check_517a249f2352_27 e
example : tests check_517a249f2352_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十九条（节选）　药品生产、经营企业进口药材，按照规定取得《进口药材批件》后，应当向允许药材进口的边境口岸所在地药品监督管理部门登记备案，填写《进口药材报验单》，并报送有关资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_29 : Rule :=
  ⟨"药品生产、经营企业进口药材，按照规定取得《进口药材批件》后，", "本分句依上下文确定的适用主体", "", "向允许药材进口的边境口岸所在地药品监督管理部门登记备案，填写《进口药材报验单》，并报送有关资料", .duty⟩
theorem rule_517a249f2352_29 (e : Evidence) :
    review check_517a249f2352_29 e = outcome check_517a249f2352_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_29.context = .yes ∧ e.party check_517a249f2352_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_29.action = .yes ∧ qualification check_517a249f2352_29 e = .yes :=
  review_iff check_517a249f2352_29 e
example : tests check_517a249f2352_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第三十九条（节选）　药品生产、经营企业和医疗机构对直接接触药品的工作人员，应当定期组织健康检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_39 : Rule :=
  ⟨"药品生产、经营企业和医疗机构对直接接触药品的工作人员，", "本分句依上下文确定的适用主体", "定期", "组织健康检查", .duty⟩
theorem rule_517a249f2352_39 (e : Evidence) :
    review check_517a249f2352_39 e = outcome check_517a249f2352_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_39.context = .yes ∧ e.party check_517a249f2352_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_39.action = .yes ∧ qualification check_517a249f2352_39 e = .yes :=
  review_iff check_517a249f2352_39 e
example : tests check_517a249f2352_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第四十四条（节选）　县级药品监督管理部门可以聘任乡（镇）、村药品协管员和信息员，协助进行药品质量监督。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517a249f2352_44 : Rule :=
  ⟨"县级药品监督管理部门", "县级药品监督管理部门", "", "聘任乡（镇）、村药品协管员和信息员，协助进行药品质量监督", .choice⟩
theorem rule_517a249f2352_44 (e : Evidence) :
    review check_517a249f2352_44 e = outcome check_517a249f2352_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_44.context = .yes ∧ e.party check_517a249f2352_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_44.action = .yes ∧ qualification check_517a249f2352_44 e = .yes :=
  review_iff check_517a249f2352_44 e
example : tests check_517a249f2352_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三十六条（节选）　单位和个人设置的废弃物储存、处理设施或者场所，应当采取必要的措施，防止堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境造成污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8ffb56a6d1d_36 : Rule :=
  ⟨"单位和个人设置的废弃物储存、处理设施或者场所，", "本分句依上下文确定的适用主体", "", "采取必要的措施，防止堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境造成污染", .duty⟩
theorem rule_b8ffb56a6d1d_36 (e : Evidence) :
    review check_b8ffb56a6d1d_36 e = outcome check_b8ffb56a6d1d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8ffb56a6d1d_36.context = .yes ∧ e.party check_b8ffb56a6d1d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8ffb56a6d1d_36.action = .yes ∧ qualification check_b8ffb56a6d1d_36 e = .yes :=
  review_iff check_b8ffb56a6d1d_36 e
example : tests check_b8ffb56a6d1d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三十七条（节选）　可能发生水污染事故的企业事业单位，应当制定有关水污染事故应急预案，定期组织演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8ffb56a6d1d_37 : Rule :=
  ⟨"可能发生水污染事故的企业事业单位，", "本分句依上下文确定的适用主体", "", "制定有关水污染事故应急预案，定期组织演练", .duty⟩
theorem rule_b8ffb56a6d1d_37 (e : Evidence) :
    review check_b8ffb56a6d1d_37 e = outcome check_b8ffb56a6d1d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8ffb56a6d1d_37.context = .yes ∧ e.party check_b8ffb56a6d1d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8ffb56a6d1d_37.action = .yes ∧ qualification check_b8ffb56a6d1d_37 e = .yes :=
  review_iff check_b8ffb56a6d1d_37 e
example : tests check_b8ffb56a6d1d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十七条（节选）　毗邻国家边境地区居民因特殊原因无法提供所在国签发的入出境证件，符合与我国签订的双边协定规定的入出境事由，确需入境的，应当向入境口岸或者边境通道的公安边防部门申请办理边境地区境外边民入出境证，接受边防检查后入境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c834a18e29e_17 : Rule :=
  ⟨"毗邻国家边境地区居民因特殊原因无法提供所在国签发的入出境证件，符合与我国签订的双边协定规定的入出境事由，确需入境的，", "本分句依上下文确定的适用主体", "", "向入境口岸或者边境通道的公安边防部门申请办理边境地区境外边民入出境证，接受边防检查后入境", .duty⟩
theorem rule_7c834a18e29e_17 (e : Evidence) :
    review check_7c834a18e29e_17 e = outcome check_7c834a18e29e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c834a18e29e_17.context = .yes ∧ e.party check_7c834a18e29e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c834a18e29e_17.action = .yes ∧ qualification check_7c834a18e29e_17 e = .yes :=
  review_iff check_7c834a18e29e_17 e
example : tests check_7c834a18e29e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十九条（节选）　公安边防部门在进出边境地区的交通要道设立边境检查站，实施边防检查，应当经省人民政府批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c834a18e29e_19 : Rule :=
  ⟨"公安边防部门在进出边境地区的交通要道设立边境检查站，实施边防检查，", "本分句依上下文确定的适用主体", "", "经省人民政府批准", .duty⟩
theorem rule_7c834a18e29e_19 (e : Evidence) :
    review check_7c834a18e29e_19 e = outcome check_7c834a18e29e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c834a18e29e_19.context = .yes ∧ e.party check_7c834a18e29e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c834a18e29e_19.action = .yes ∧ qualification check_7c834a18e29e_19 e = .yes :=
  review_iff check_7c834a18e29e_19 e
example : tests check_7c834a18e29e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二十三条（节选）　省人民政府及边境州（市）人民政府应当制定扶持边境地区产业发展和有利于开展边境贸易的优惠政策；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c834a18e29e_23 : Rule :=
  ⟨"省人民政府及边境州（市）人民政府", "省人民政府及边境州（市）人民政府", "", "制定扶持边境地区产业发展和有利于开展边境贸易的优惠政策", .duty⟩
theorem rule_7c834a18e29e_23 (e : Evidence) :
    review check_7c834a18e29e_23 e = outcome check_7c834a18e29e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c834a18e29e_23.context = .yes ∧ e.party check_7c834a18e29e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c834a18e29e_23.action = .yes ∧ qualification check_7c834a18e29e_23 e = .yes :=
  review_iff check_7c834a18e29e_23 e
example : tests check_7c834a18e29e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十五条（节选）　对正在建设的违法建筑，违法建筑处置部门或者乡（镇）人民政府应当责令当事人立即停止建设，限期拆除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ed51133e6c5_15 : Rule :=
  ⟨"对正在建设的违法建筑", "违法建筑处置部门或者乡（镇）人民政府", "", "责令当事人立即停止建设，限期拆除", .duty⟩
theorem rule_4ed51133e6c5_15 (e : Evidence) :
    review check_4ed51133e6c5_15 e = outcome check_4ed51133e6c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ed51133e6c5_15.context = .yes ∧ e.party check_4ed51133e6c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ed51133e6c5_15.action = .yes ∧ qualification check_4ed51133e6c5_15 e = .yes :=
  review_iff check_4ed51133e6c5_15 e
example : tests check_4ed51133e6c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十五条（节选）　机动车驾驶人应当遵守道路交通安全法律、法规的规定，按照操作规范安全驾驶、文明驾驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_15 : Rule :=
  ⟨"机动车驾驶人", "本分句依上下文确定的适用主体", "", "遵守道路交通安全法律、法规的规定，按照操作规范安全驾驶、文明驾驶", .duty⟩
theorem rule_3448b42a8954_15 (e : Evidence) :
    review check_3448b42a8954_15 e = outcome check_3448b42a8954_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_15.context = .yes ∧ e.party check_3448b42a8954_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_15.action = .yes ∧ qualification check_3448b42a8954_15 e = .yes :=
  review_iff check_3448b42a8954_15 e
example : tests check_3448b42a8954_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十四条（节选）　进入我省境内的外国籍机动车，需要由中国的机动车驾驶人驾驶的，应当到入境地的公安机关交通管理部门办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_24 : Rule :=
  ⟨"进入我省境内的外国籍机动车，需要由中国的机动车驾驶人驾驶的，", "本分句依上下文确定的适用主体", "", "到入境地的公安机关交通管理部门办理相关手续", .duty⟩
theorem rule_3448b42a8954_24 (e : Evidence) :
    review check_3448b42a8954_24 e = outcome check_3448b42a8954_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_24.context = .yes ∧ e.party check_3448b42a8954_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_24.action = .yes ∧ qualification check_3448b42a8954_24 e = .yes :=
  review_iff check_3448b42a8954_24 e
example : tests check_3448b42a8954_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三十条（节选）　因工程建设需要中断高速公路、国道、省道交通，需要半幅封闭或者在城市道路施工、维修、养护作业，影响道路交通安全的，应当征得公安机关交通管理部门同意并提前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_30 : Rule :=
  ⟨"因工程建设需要中断高速公路、国道、省道交通，需要半幅封闭或者在城市道路施工、维修、养护作业，影响道路交通安全的，", "本分句依上下文确定的适用主体", "", "征得公安机关交通管理部门同意并提前向社会公告", .duty⟩
theorem rule_3448b42a8954_30 (e : Evidence) :
    review check_3448b42a8954_30 e = outcome check_3448b42a8954_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_30.context = .yes ∧ e.party check_3448b42a8954_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_30.action = .yes ∧ qualification check_3448b42a8954_30 e = .yes :=
  review_iff check_3448b42a8954_30 e
example : tests check_3448b42a8954_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三十三条（节选）　在城市道路两侧增设或者封闭交叉口、机动车通道、机动车出入口，应当征得县级以上公安机关交通管理部门审查同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_33 : Rule :=
  ⟨"在城市道路两侧增设或者封闭交叉口、机动车通道、机动车出入口，", "本分句依上下文确定的适用主体", "", "征得县级以上公安机关交通管理部门审查同意", .duty⟩
theorem rule_3448b42a8954_33 (e : Evidence) :
    review check_3448b42a8954_33 e = outcome check_3448b42a8954_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_33.context = .yes ∧ e.party check_3448b42a8954_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_33.action = .yes ∧ qualification check_3448b42a8954_33 e = .yes :=
  review_iff check_3448b42a8954_33 e
example : tests check_3448b42a8954_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四十四条（节选）　在尚未开通公共汽车的乡村道路上行驶的低速载货汽车、三轮汽车和拖拉机，在驾驶人证照齐全、车辆在安全检验有效期内的前提下，可以搭载4人以下货物押运人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_44 : Rule :=
  ⟨"在尚未开通公共汽车的乡村道路上行驶的低速载货汽车、三轮汽车和拖拉机，在驾驶人证照齐全、车辆在安全检验有效期内的前提下，", "本分句依上下文确定的适用主体", "", "搭载4人以下货物押运人员", .choice⟩
theorem rule_3448b42a8954_44 (e : Evidence) :
    review check_3448b42a8954_44 e = outcome check_3448b42a8954_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_44.context = .yes ∧ e.party check_3448b42a8954_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_44.action = .yes ∧ qualification check_3448b42a8954_44 e = .yes :=
  review_iff check_3448b42a8954_44 e
example : tests check_3448b42a8954_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第八十三条（节选）　有前两款行为的，公安机关交通管理部门依法扣留机动车后，驾驶人应当将超载的乘车人转运、将超载的货物卸载，费用由超载机动车的驾驶人或者所有人承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_83 : Rule :=
  ⟨"有前两款行为的，公安机关交通管理部门依法扣留机动车后，驾驶人", "本分句依上下文确定的适用主体", "", "将超载的乘车人转运、将超载的货物卸载，费用由超载机动车的驾驶人或者所有人承担", .duty⟩
theorem rule_3448b42a8954_83 (e : Evidence) :
    review check_3448b42a8954_83 e = outcome check_3448b42a8954_83.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_83.context = .yes ∧ e.party check_3448b42a8954_83.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_83.action = .yes ∧ qualification check_3448b42a8954_83 e = .yes :=
  review_iff check_3448b42a8954_83 e
example : tests check_3448b42a8954_83 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第九十五条（节选）　公安机关交通管理部门及其交通警察应当遵守国家法律、法规的规定，依据法定的职权和程序实施交通安全管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_95 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "", "遵守国家法律、法规的规定，依据法定的职权和程序实施交通安全管理", .duty⟩
theorem rule_3448b42a8954_95 (e : Evidence) :
    review check_3448b42a8954_95 e = outcome check_3448b42a8954_95.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_95.context = .yes ∧ e.party check_3448b42a8954_95.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_95.action = .yes ∧ qualification check_3448b42a8954_95 e = .yes :=
  review_iff check_3448b42a8954_95 e
example : tests check_3448b42a8954_95 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第一百条（节选）　各级公安机关交通管理部门收取的行政性收费和罚没收入，应当上缴国库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3448b42a8954_100 : Rule :=
  ⟨"各级公安机关交通管理部门收取的行政性收费和罚没收入，", "本分句依上下文确定的适用主体", "", "上缴国库", .duty⟩
theorem rule_3448b42a8954_100 (e : Evidence) :
    review check_3448b42a8954_100 e = outcome check_3448b42a8954_100.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_100.context = .yes ∧ e.party check_3448b42a8954_100.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_100.action = .yes ∧ qualification check_3448b42a8954_100 e = .yes :=
  review_iff check_3448b42a8954_100 e
example : tests check_3448b42a8954_100 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第七条（节选）　从事危险货物运输的驾驶员、装卸管理人员、押运人员应当经所在地的州（市）人民政府交通运输行政主管部门考试合格，取得从业资格证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6110da471c08_7 : Rule :=
  ⟨"从事危险货物运输的驾驶员、装卸管理人员、押运人员", "从事危险货物运输的驾驶员、装卸管理人员、押运人员", "", "经所在地的州（市）人民政府交通运输行政主管部门考试合格，取得从业资格证", .duty⟩
theorem rule_6110da471c08_7 (e : Evidence) :
    review check_6110da471c08_7 e = outcome check_6110da471c08_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6110da471c08_7.context = .yes ∧ e.party check_6110da471c08_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6110da471c08_7.action = .yes ∧ qualification check_6110da471c08_7 e = .yes :=
  review_iff check_6110da471c08_7 e
example : tests check_6110da471c08_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第三十二条（节选）　患有妨碍安全驾驶机动车疾病的教练员，不得从事驾驶操作教练活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6110da471c08_32 : Rule :=
  ⟨"患有妨碍安全驾驶机动车疾病的教练员，", "本分句依上下文确定的适用主体", "", "从事驾驶操作教练活动", .ban⟩
theorem rule_6110da471c08_32 (e : Evidence) :
    review check_6110da471c08_32 e = outcome check_6110da471c08_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_6110da471c08_32.context = .yes ∧ e.party check_6110da471c08_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6110da471c08_32.action = .yes ∧ qualification check_6110da471c08_32 e = .yes :=
  review_iff check_6110da471c08_32 e
example : tests check_6110da471c08_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二十八条（节选）　入湖河道所在地州（市）、县（市、区）人民政府应当采取措施保护水生生物多样性，维持水生态平衡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4579c6346962_28 : Rule :=
  ⟨"入湖河道所在地州（市）、县（市、区）人民政府", "入湖河道所在地州（市）、县（市、区）人民政府", "", "采取措施保护水生生物多样性，维持水生态平衡", .duty⟩
theorem rule_4579c6346962_28 (e : Evidence) :
    review check_4579c6346962_28 e = outcome check_4579c6346962_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4579c6346962_28.context = .yes ∧ e.party check_4579c6346962_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4579c6346962_28.action = .yes ∧ qualification check_4579c6346962_28 e = .yes :=
  review_iff check_4579c6346962_28 e
example : tests check_4579c6346962_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十二条（节选）　县级以上人民政府野生植物保护主管部门和其他有关单位发现国家重点保护野生植物和省重点保护野生植物生长环境受到破坏的，应当采取以自然恢复为主、自然恢复和人工修复相结合的措施，保护、恢复或者重建其生长环境；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e51433ff7a1e_12 : Rule :=
  ⟨"县级以上人民政府野生植物保护主管部门和其他有关单位发现国家重点保护野生植物和省重点保护野生植物生长环境受到破坏的，", "本分句依上下文确定的适用主体", "", "采取以自然恢复为主、自然恢复和人工修复相结合的措施，保护、恢复或者重建其生长环境", .duty⟩
theorem rule_e51433ff7a1e_12 (e : Evidence) :
    review check_e51433ff7a1e_12 e = outcome check_e51433ff7a1e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e51433ff7a1e_12.context = .yes ∧ e.party check_e51433ff7a1e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e51433ff7a1e_12.action = .yes ∧ qualification check_e51433ff7a1e_12 e = .yes :=
  review_iff check_e51433ff7a1e_12 e
example : tests check_e51433ff7a1e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十条（节选）　危险物品场所和设施设备的所有人或者管理人应当加强安全管理，消除安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89d26a5e34bd_20 : Rule :=
  ⟨"危险物品场所和设施设备的所有人或者管理人", "危险物品场所和设施设备的所有人或者管理人", "", "加强安全管理，消除安全隐患", .duty⟩
theorem rule_89d26a5e34bd_20 (e : Evidence) :
    review check_89d26a5e34bd_20 e = outcome check_89d26a5e34bd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d26a5e34bd_20.context = .yes ∧ e.party check_89d26a5e34bd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d26a5e34bd_20.action = .yes ∧ qualification check_89d26a5e34bd_20 e = .yes :=
  review_iff check_89d26a5e34bd_20 e
example : tests check_89d26a5e34bd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三十一条（节选）　运输货物、包裹、行李应当遵守法律、法规规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89d26a5e34bd_31 : Rule :=
  ⟨"运输货物、包裹、行李", "本分句依上下文确定的适用主体", "", "遵守法律、法规规定", .duty⟩
theorem rule_89d26a5e34bd_31 (e : Evidence) :
    review check_89d26a5e34bd_31 e = outcome check_89d26a5e34bd_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d26a5e34bd_31.context = .yes ∧ e.party check_89d26a5e34bd_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d26a5e34bd_31.action = .yes ∧ qualification check_89d26a5e34bd_31 e = .yes :=
  review_iff check_89d26a5e34bd_31 e
example : tests check_89d26a5e34bd_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第八条（节选）　各级人民政府应当组织有关部门，动员社会力量，依靠科技进步，加强防洪工程设施建设和管护，提高防洪能力；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ad8874db37a_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织有关部门，动员社会力量，依靠科技进步，加强防洪工程设施建设和管护，提高防洪能力", .duty⟩
theorem rule_2ad8874db37a_8 (e : Evidence) :
    review check_2ad8874db37a_8 e = outcome check_2ad8874db37a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ad8874db37a_8.context = .yes ∧ e.party check_2ad8874db37a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ad8874db37a_8.action = .yes ∧ qualification check_2ad8874db37a_8 e = .yes :=
  review_iff check_2ad8874db37a_8 e
example : tests check_2ad8874db37a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十二条（节选）　确需采砂、淘金、钻探、存放物料、进行考古发掘活动，必须报经有管辖权的水行政主管部门批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ad8874db37a_12 : Rule :=
  ⟨"确需采砂、淘金、钻探、存放物料、进行考古发掘活动，", "本分句依上下文确定的适用主体", "", "报经有管辖权的水行政主管部门批准", .duty⟩
theorem rule_2ad8874db37a_12 (e : Evidence) :
    review check_2ad8874db37a_12 e = outcome check_2ad8874db37a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ad8874db37a_12.context = .yes ∧ e.party check_2ad8874db37a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ad8874db37a_12.action = .yes ∧ qualification check_2ad8874db37a_12 e = .yes :=
  review_iff check_2ad8874db37a_12 e
example : tests check_2ad8874db37a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第三十六条（节选）　临震应急期一般为10日，必要时经上级人民政府批准，可以延长10日。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4cbab675a47_36 : Rule :=
  ⟨"临震应急期一般为10日，必要时经上级人民政府批准，", "本分句依上下文确定的适用主体", "", "延长10日", .choice⟩
theorem rule_d4cbab675a47_36 (e : Evidence) :
    review check_d4cbab675a47_36 e = outcome check_d4cbab675a47_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cbab675a47_36.context = .yes ∧ e.party check_d4cbab675a47_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cbab675a47_36.action = .yes ∧ qualification check_d4cbab675a47_36 e = .yes :=
  review_iff check_d4cbab675a47_36 e
example : tests check_d4cbab675a47_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第四十七条（节选）　过渡性安置地点应当选在交通便利、方便受灾群众恢复生产和生活，并避开可能发生严重次生灾害的区域，配套建设必要的基础设施和公共服务设施，确保受灾群众的安全和基本生活需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4cbab675a47_47 : Rule :=
  ⟨"过渡性安置地点", "本分句依上下文确定的适用主体", "", "选在交通便利、方便受灾群众恢复生产和生活，并避开可能发生严重次生灾害的区域，配套建设必要的基础设施和公共服务设施，确保受灾群众的安全和基本生活需要", .duty⟩
theorem rule_d4cbab675a47_47 (e : Evidence) :
    review check_d4cbab675a47_47 e = outcome check_d4cbab675a47_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cbab675a47_47.context = .yes ∧ e.party check_d4cbab675a47_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cbab675a47_47.action = .yes ∧ qualification check_d4cbab675a47_47 e = .yes :=
  review_iff check_d4cbab675a47_47 e
example : tests check_d4cbab675a47_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十条（节选）　野外观察、拍摄、低空飞行等活动应当避免惊扰陆生野生动物生息繁衍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70c04c95a4c5_10 : Rule :=
  ⟨"野外观察、拍摄、低空飞行等活动", "野外观察、拍摄、低空飞行等活动", "", "避免惊扰陆生野生动物生息繁衍", .duty⟩
theorem rule_70c04c95a4c5_10 (e : Evidence) :
    review check_70c04c95a4c5_10 e = outcome check_70c04c95a4c5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c04c95a4c5_10.context = .yes ∧ e.party check_70c04c95a4c5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c04c95a4c5_10.action = .yes ∧ qualification check_70c04c95a4c5_10 e = .yes :=
  review_iff check_70c04c95a4c5_10 e
example : tests check_70c04c95a4c5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十七条（节选）　县级以上人民政府林业草原主管部门根据陆生野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过生态环境容量的物种，可以采取迁地保护、猎捕等种群调控措施，保障人身财产安全、生态安全和农业生产。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70c04c95a4c5_17 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门根据陆生野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过生态环境容量的物种，", "本分句依上下文确定的适用主体", "", "采取迁地保护、猎捕等种群调控措施，保障人身财产安全、生态安全和农业生产", .choice⟩
theorem rule_70c04c95a4c5_17 (e : Evidence) :
    review check_70c04c95a4c5_17 e = outcome check_70c04c95a4c5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c04c95a4c5_17.context = .yes ∧ e.party check_70c04c95a4c5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c04c95a4c5_17.action = .yes ∧ qualification check_70c04c95a4c5_17 e = .yes :=
  review_iff check_70c04c95a4c5_17 e
example : tests check_70c04c95a4c5_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十八条（节选）　猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护陆生野生动物的，应当依法取得县级人民政府林业草原主管部门核发的狩猎证，并服从猎捕量限额管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70c04c95a4c5_18 : Rule :=
  ⟨"猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护陆生野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得县级人民政府林业草原主管部门核发的狩猎证，并服从猎捕量限额管理", .duty⟩
theorem rule_70c04c95a4c5_18 (e : Evidence) :
    review check_70c04c95a4c5_18 e = outcome check_70c04c95a4c5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c04c95a4c5_18.context = .yes ∧ e.party check_70c04c95a4c5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c04c95a4c5_18.action = .yes ∧ qualification check_70c04c95a4c5_18 e = .yes :=
  review_iff check_70c04c95a4c5_18 e
example : tests check_70c04c95a4c5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十二条（节选）　对被拘留、逮捕和执行刑罚的未成年人应当与成年人分别关押、管理和教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad2cf94bfbcd_42 : Rule :=
  ⟨"对被拘留、逮捕和执行刑罚的未成年人", "本分句依上下文确定的适用主体", "", "与成年人分别关押、管理和教育", .duty⟩
theorem rule_ad2cf94bfbcd_42 (e : Evidence) :
    review check_ad2cf94bfbcd_42 e = outcome check_ad2cf94bfbcd_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_42.context = .yes ∧ e.party check_ad2cf94bfbcd_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_42.action = .yes ∧ qualification check_ad2cf94bfbcd_42 e = .yes :=
  review_iff check_ad2cf94bfbcd_42 e
example : tests check_ad2cf94bfbcd_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十三条（节选）　依法进行查询的单位和个人应当对相关记录信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad2cf94bfbcd_43 : Rule :=
  ⟨"依法进行查询的单位和个人", "依法进行查询的单位和个人", "", "对相关记录信息予以保密", .duty⟩
theorem rule_ad2cf94bfbcd_43 (e : Evidence) :
    review check_ad2cf94bfbcd_43 e = outcome check_ad2cf94bfbcd_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_43.context = .yes ∧ e.party check_ad2cf94bfbcd_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_43.action = .yes ∧ qualification check_ad2cf94bfbcd_43 e = .yes :=
  review_iff check_ad2cf94bfbcd_43 e
example : tests check_ad2cf94bfbcd_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
