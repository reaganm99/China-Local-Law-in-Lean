import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十六条（节选）　市、县（区）教育行政主管部门应当建立事故新闻发布制度。
明示主体的整句履行义务
-/
def check_96a78d067c72_26 : Rule :=
  ⟨"市、县（区）教育行政主管部门", "市、县（区）教育行政主管部门", "", "建立事故新闻发布制度", .duty⟩
theorem rule_96a78d067c72_26 (e : Evidence) :
    review check_96a78d067c72_26 e = outcome check_96a78d067c72_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_96a78d067c72_26.context = .yes ∧ e.party check_96a78d067c72_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96a78d067c72_26.action = .yes ∧ qualification check_96a78d067c72_26 e = .yes :=
  review_iff check_96a78d067c72_26 e
example : tests check_96a78d067c72_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十一条（节选）　市、县（区）教育、人社部门应当将养老服务专业人才培养纳入教育培训规划，鼓励支持高等院校、职业院校和培训机构开设老年医学、健康养老、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗卫生机构建立教学实训基地，培养养老服务专业人才。
明示主体的整句履行义务
-/
def check_e0f019f0edb5_41 : Rule :=
  ⟨"市、县（区）教育、人社部门", "市、县（区）教育、人社部门", "", "将养老服务专业人才培养纳入教育培训规划，鼓励支持高等院校、职业院校和培训机构开设老年医学、健康养老、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗卫生机构建立教学实训基地，培养养老服务专业人才", .duty⟩
theorem rule_e0f019f0edb5_41 (e : Evidence) :
    review check_e0f019f0edb5_41 e = outcome check_e0f019f0edb5_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0f019f0edb5_41.context = .yes ∧ e.party check_e0f019f0edb5_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0f019f0edb5_41.action = .yes ∧ qualification check_e0f019f0edb5_41 e = .yes :=
  review_iff check_e0f019f0edb5_41 e
example : tests check_e0f019f0edb5_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第九条（节选）　市、县（区）人民政府交通运输行政主管部门应当会同规划、建设、国土、公安、生态等部门，根据城乡总体规划组织编制公共汽车客运发展专项规划，并按照程序报本级人民政府批准后组织实施。
明示主体的整句履行义务
-/
def check_22902c37acd9_9 : Rule :=
  ⟨"市、县（区）人民政府交通运输行政主管部门", "市、县（区）人民政府交通运输行政主管部门", "", "会同规划、建设、国土、公安、生态等部门，根据城乡总体规划组织编制公共汽车客运发展专项规划，并按照程序报本级人民政府批准后组织实施", .duty⟩
theorem rule_22902c37acd9_9 (e : Evidence) :
    review check_22902c37acd9_9 e = outcome check_22902c37acd9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_22902c37acd9_9.context = .yes ∧ e.party check_22902c37acd9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22902c37acd9_9.action = .yes ∧ qualification check_22902c37acd9_9 e = .yes :=
  review_iff check_22902c37acd9_9 e
example : tests check_22902c37acd9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六十条（节选）　企业事业单位和其他生产经营者、公民应当配合政府及其有关部门采取的重污染天气应急措施。
明示主体的整句履行义务
-/
def check_50618bb65177_60 : Rule :=
  ⟨"企业事业单位和其他生产经营者、公民", "企业事业单位和其他生产经营者、公民", "", "配合政府及其有关部门采取的重污染天气应急措施", .duty⟩
theorem rule_50618bb65177_60 (e : Evidence) :
    review check_50618bb65177_60 e = outcome check_50618bb65177_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_50618bb65177_60.context = .yes ∧ e.party check_50618bb65177_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50618bb65177_60.action = .yes ∧ qualification check_50618bb65177_60 e = .yes :=
  review_iff check_50618bb65177_60 e
example : tests check_50618bb65177_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十九条（节选）　市、县（区）人民政府及其应急等有关部门应当完善和落实安全生产责任制，加强安全生产综合监督管理和行业安全生产监督管理工作，对本行政区域内可能发生的突发事件进行综合评估，依法制定突发事件应急预案，指导并组织开展突发事件应对工作。
明示主体的整句履行义务
-/
def check_24ab4220355f_19 : Rule :=
  ⟨"市、县（区）人民政府及其应急等有关部门", "市、县（区）人民政府及其应急等有关部门", "", "完善和落实安全生产责任制，加强安全生产综合监督管理和行业安全生产监督管理工作，对本行政区域内可能发生的突发事件进行综合评估，依法制定突发事件应急预案，指导并组织开展突发事件应对工作", .duty⟩
theorem rule_24ab4220355f_19 (e : Evidence) :
    review check_24ab4220355f_19 e = outcome check_24ab4220355f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_24ab4220355f_19.context = .yes ∧ e.party check_24ab4220355f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24ab4220355f_19.action = .yes ∧ qualification check_24ab4220355f_19 e = .yes :=
  review_iff check_24ab4220355f_19 e
example : tests check_24ab4220355f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十八条（节选）　市、县（区）水务、卫生健康行政主管部门应当建设和维护农村生活饮用水工程，建立农村集中式生活饮用水水质卫生监管体系，保证农村集中式供水水质符合国家生活饮用水卫生标准。
明示主体的整句履行义务
-/
def check_8633607682b5_18 : Rule :=
  ⟨"市、县（区）水务、卫生健康行政主管部门", "市、县（区）水务、卫生健康行政主管部门", "", "建设和维护农村生活饮用水工程，建立农村集中式生活饮用水水质卫生监管体系，保证农村集中式供水水质符合国家生活饮用水卫生标准", .duty⟩
theorem rule_8633607682b5_18 (e : Evidence) :
    review check_8633607682b5_18 e = outcome check_8633607682b5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8633607682b5_18.context = .yes ∧ e.party check_8633607682b5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8633607682b5_18.action = .yes ∧ qualification check_8633607682b5_18 e = .yes :=
  review_iff check_8633607682b5_18 e
example : tests check_8633607682b5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
