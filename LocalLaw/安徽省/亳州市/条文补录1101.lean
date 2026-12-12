import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十二条（节选）　市、县（区）城市管理行政主管部门应当建立责任区公示制度，接受社会监督。
并列两项任务
-/
def check_ba2e2f132241_12 : Rule := ⟨"市、县（区）城市管理行政主管部门", "建立责任区公示制度", "接受社会监督", []⟩
theorem rule_ba2e2f132241_12 (x : Record) :
    review check_ba2e2f132241_12 x = .missing ↔ gap check_ba2e2f132241_12 x :=
  missing_iff check_ba2e2f132241_12 x
example : tests check_ba2e2f132241_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第七条（节选）　市、县（区）人民政府应当组织开展群众性城市绿化活动，鼓励、引导单位和个人以投资、捐赠、志愿服务等方式参与城市绿化建设。
并列两项任务
-/
def check_cf94f0279985_7 : Rule := ⟨"市、县（区）人民政府", "组织开展群众性城市绿化活动", "鼓励、引导单位和个人以投资、捐赠、志愿服务等方式参与城市绿化建设", []⟩
theorem rule_cf94f0279985_7 (x : Record) :
    review check_cf94f0279985_7 x = .missing ↔ gap check_cf94f0279985_7 x :=
  missing_iff check_cf94f0279985_7 x
example : tests check_cf94f0279985_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第九条（节选）　民政部门应当培育、发展居家养老志愿服务组织，建立居家养老志愿服务时间记录、储蓄、回馈等激励机制，保障志愿者优先获得志愿服务权益。
并列三项任务
-/
def check_6008dd937911_9 : Rule := ⟨"民政部门", "培育、发展居家养老志愿服务组织", "建立居家养老志愿服务时间记录、储蓄、回馈等激励机制", ["保障志愿者优先获得志愿服务权益"]⟩
theorem rule_6008dd937911_9 (x : Record) :
    review check_6008dd937911_9 x = .missing ↔ gap check_6008dd937911_9 x :=
  missing_iff check_6008dd937911_9 x
example : tests check_6008dd937911_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十三条（节选）　市、县（区）人民政府应当推动老年宜居社区建设，引导、支持开发老年宜居住宅。
并列两项任务
-/
def check_6008dd937911_13 : Rule := ⟨"市、县（区）人民政府", "推动老年宜居社区建设", "引导、支持开发老年宜居住宅", []⟩
theorem rule_6008dd937911_13 (x : Record) :
    review check_6008dd937911_13 x = .missing ↔ gap check_6008dd937911_13 x :=
  missing_iff check_6008dd937911_13 x
example : tests check_6008dd937911_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第二十二条（节选）　市、县（区）人民政府应当健全居家养老服务跨部门综合监管及信息共享机制，加强对居家养老服务活动的指导、监督、管理。
并列两项任务
-/
def check_6008dd937911_22 : Rule := ⟨"市、县（区）人民政府", "健全居家养老服务跨部门综合监管及信息共享机制", "加强对居家养老服务活动的指导、监督、管理", []⟩
theorem rule_6008dd937911_22 (x : Record) :
    review check_6008dd937911_22 x = .missing ↔ gap check_6008dd937911_22 x :=
  missing_iff check_6008dd937911_22 x
example : tests check_6008dd937911_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门、精神文明建设指导委员会办事机构应当健全文明行为促进的相关工作制度，组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动，推动文明行为促进工作。
并列三项任务
-/
def check_6f4199595f01_15 : Rule := ⟨"市、县（区）人民政府及其有关部门、精神文明建设指导委员会办事机构", "健全文明行为促进的相关工作制度", "组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动", ["推动文明行为促进工作"]⟩
theorem rule_6f4199595f01_15 (x : Record) :
    review check_6f4199595f01_15 x = .missing ↔ gap check_6f4199595f01_15 x :=
  missing_iff check_6f4199595f01_15 x
example : tests check_6f4199595f01_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强公共信用信息系统建设，建立各部门共同参与、协同配合的信息共享和执法合作工作机制。
并列两项任务
-/
def check_6f4199595f01_21 : Rule := ⟨"市、县（区）人民政府", "加强公共信用信息系统建设", "建立各部门共同参与、协同配合的信息共享和执法合作工作机制", []⟩
theorem rule_6f4199595f01_21 (x : Record) :
    review check_6f4199595f01_21 x = .missing ↔ gap check_6f4199595f01_21 x :=
  missing_iff check_6f4199595f01_21 x
example : tests check_6f4199595f01_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第七条（节选）　市、县(区)人民政府应当发展旅游职业教育和培训，加强旅游人才队伍建设。
并列两项任务
-/
def check_a488190405c7_7 : Rule := ⟨"市、县(区)人民政府", "发展旅游职业教育和培训", "加强旅游人才队伍建设", []⟩
theorem rule_a488190405c7_7 (x : Record) :
    review check_a488190405c7_7 x = .missing ↔ gap check_a488190405c7_7 x :=
  missing_iff check_a488190405c7_7 x
example : tests check_a488190405c7_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十二条（节选）　市、县（区）人民政府应当引导金融机构开发适应全域旅游发展的信贷产品，加强信贷支持。
并列两项任务
-/
def check_a488190405c7_12 : Rule := ⟨"市、县（区）人民政府", "引导金融机构开发适应全域旅游发展的信贷产品", "加强信贷支持", []⟩
theorem rule_a488190405c7_12 (x : Record) :
    review check_a488190405c7_12 x = .missing ↔ gap check_a488190405c7_12 x :=
  missing_iff check_a488190405c7_12 x
example : tests check_a488190405c7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十三条（节选）　市、县（区）人民政府应当发展全域旅游，制定有利于全域旅游发展的产业政策，促进旅游业与相关产业融合发展。
并列三项任务
-/
def check_a488190405c7_13 : Rule := ⟨"市、县（区）人民政府", "发展全域旅游", "制定有利于全域旅游发展的产业政策", ["促进旅游业与相关产业融合发展"]⟩
theorem rule_a488190405c7_13 (x : Record) :
    review check_a488190405c7_13 x = .missing ↔ gap check_a488190405c7_13 x :=
  missing_iff check_a488190405c7_13 x
example : tests check_a488190405c7_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十六条（节选）　市、县（区）人民政府应当支持利用优质中医药资源和生态资源，发展中医药健康旅游示范区、示范基地和示范项目。
并列两项任务
-/
def check_a488190405c7_16 : Rule := ⟨"市、县（区）人民政府", "支持利用优质中医药资源和生态资源", "发展中医药健康旅游示范区、示范基地和示范项目", []⟩
theorem rule_a488190405c7_16 (x : Record) :
    review check_a488190405c7_16 x = .missing ↔ gap check_a488190405c7_16 x :=
  missing_iff check_a488190405c7_16 x
example : tests check_a488190405c7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十条（节选）　市、县（区）人民政府应当制定相关政策措施，鼓励和支持学校组织学生开展研学旅行活动。
并列两项任务
-/
def check_a488190405c7_20 : Rule := ⟨"市、县（区）人民政府", "制定相关政策措施", "鼓励和支持学校组织学生开展研学旅行活动", []⟩
theorem rule_a488190405c7_20 (x : Record) :
    review check_a488190405c7_20 x = .missing ↔ gap check_a488190405c7_20 x :=
  missing_iff check_a488190405c7_20 x
example : tests check_a488190405c7_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立夜间旅游发展促进机制，加强夜间交通服务和城市夜景照明设施建设，鼓励和支持合理利用城市夜间景观、商业设施、剧院书场、特色餐饮等优势要素，发展夜间旅游。
并列四项任务
-/
def check_a488190405c7_22 : Rule := ⟨"市、县（区）人民政府", "建立夜间旅游发展促进机制", "加强夜间交通服务和城市夜景照明设施建设", ["鼓励和支持合理利用城市夜间景观、商业设施、剧院书场、特色餐饮等优势要素", "发展夜间旅游"]⟩
theorem rule_a488190405c7_22 (x : Record) :
    review check_a488190405c7_22 x = .missing ↔ gap check_a488190405c7_22 x :=
  missing_iff check_a488190405c7_22 x
example : tests check_a488190405c7_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十四条（节选）　市、县（区）人民政府应当制定扶持政策，促进宾馆、饭店、旅行社等旅游服务业的发展。
并列两项任务
-/
def check_a488190405c7_24 : Rule := ⟨"市、县（区）人民政府", "制定扶持政策", "促进宾馆、饭店、旅行社等旅游服务业的发展", []⟩
theorem rule_a488190405c7_24 (x : Record) :
    review check_a488190405c7_24 x = .missing ↔ gap check_a488190405c7_24 x :=
  missing_iff check_a488190405c7_24 x
example : tests check_a488190405c7_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十七条（节选）　市、县（区）人民政府应当推进智慧旅游建设，建立旅游信息共享与服务机制，提供旅游景区、线路、交通、气象、食宿、安全、医疗急救等信息服务。
并列三项任务
-/
def check_a488190405c7_27 : Rule := ⟨"市、县（区）人民政府", "推进智慧旅游建设", "建立旅游信息共享与服务机制", ["提供旅游景区、线路、交通、气象、食宿、安全、医疗急救等信息服务"]⟩
theorem rule_a488190405c7_27 (x : Record) :
    review check_a488190405c7_27 x = .missing ↔ gap check_a488190405c7_27 x :=
  missing_iff check_a488190405c7_27 x
example : tests check_a488190405c7_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第三十条（节选）　市、县（区）人民政府应当建立健全旅游综合协调、市场联合执法、投诉统一受理等监管机制，加强对旅游市场和旅游服务质量的监督管理，规范旅游市场秩序。
并列三项任务
-/
def check_a488190405c7_30 : Rule := ⟨"市、县（区）人民政府", "建立健全旅游综合协调、市场联合执法、投诉统一受理等监管机制", "加强对旅游市场和旅游服务质量的监督管理", ["规范旅游市场秩序"]⟩
theorem rule_a488190405c7_30 (x : Record) :
    review check_a488190405c7_30 x = .missing ↔ gap check_a488190405c7_30 x :=
  missing_iff check_a488190405c7_30 x
example : tests check_a488190405c7_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十二条（节选）　市、县（区）人民政府应当构建社会参与机制，鼓励和引导社会力量依法通过宣传、捐赠、资助、志愿服务等方式参与湿地保护、修复和管理活动。
并列两项任务
-/
def check_3268dfc660fc_12 : Rule := ⟨"市、县（区）人民政府", "构建社会参与机制", "鼓励和引导社会力量依法通过宣传、捐赠、资助、志愿服务等方式参与湿地保护、修复和管理活动", []⟩
theorem rule_3268dfc660fc_12 (x : Record) :
    review check_3268dfc660fc_12 x = .missing ↔ gap check_3268dfc660fc_12 x :=
  missing_iff check_3268dfc660fc_12 x
example : tests check_3268dfc660fc_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第九条（节选）　市、县（区）人民政府城市管理、卫生健康、生态环境等行政部门应当加强城乡生活饮用水水源保护和饮用水卫生设施的建设、维护和管理，开展饮用水水质卫生监测，加强对集中式供水和二次供水的卫生监督，保障城乡生活饮用水安全。
并列四项任务
-/
def check_10f7a59474f3_9 : Rule := ⟨"市、县（区）人民政府城市管理、卫生健康、生态环境等行政部门", "加强城乡生活饮用水水源保护和饮用水卫生设施的建设、维护和管理", "开展饮用水水质卫生监测", ["加强对集中式供水和二次供水的卫生监督", "保障城乡生活饮用水安全"]⟩
theorem rule_10f7a59474f3_9 (x : Record) :
    review check_10f7a59474f3_9 x = .missing ↔ gap check_10f7a59474f3_9 x :=
  missing_iff check_10f7a59474f3_9 x
example : tests check_10f7a59474f3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十四条（节选）　市、县（区）人民政府应当推进爱国卫生网格化管理，加强爱国卫生工作信息化建设，建立信息通报、数据共享、执法协作机制，提高科学决策和精细管理能力。
并列四项任务
-/
def check_10f7a59474f3_14 : Rule := ⟨"市、县（区）人民政府", "推进爱国卫生网格化管理", "加强爱国卫生工作信息化建设", ["建立信息通报、数据共享、执法协作机制", "提高科学决策和精细管理能力"]⟩
theorem rule_10f7a59474f3_14 (x : Record) :
    review check_10f7a59474f3_14 x = .missing ↔ gap check_10f7a59474f3_14 x :=
  missing_iff check_10f7a59474f3_14 x
example : tests check_10f7a59474f3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第九条（节选）　市、县（区）人民政府应当组织生态环境、城市管理、市场监管、自然资源和规划、住房城乡建设等部门，建立信息互通共享、执法协作联动机制。
并列两项任务
-/
def check_4f72969ad21d_9 : Rule := ⟨"市、县（区）人民政府", "组织生态环境、城市管理、市场监管、自然资源和规划、住房城乡建设等部门", "建立信息互通共享、执法协作联动机制", []⟩
theorem rule_4f72969ad21d_9 (x : Record) :
    review check_4f72969ad21d_9 x = .missing ↔ gap check_4f72969ad21d_9 x :=
  missing_iff check_4f72969ad21d_9 x
example : tests check_4f72969ad21d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
