import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦稳定、发展、生态、强边，聚力创建全国民族团结进步模范区、高原经济高质量发展先行区、国家生态文明高地和国家固边兴边富民行动示范区，保障在法治轨道上全面推进中国式现代化的昌都新实践。
适用语境与履行义务
-/
def check_b1817d99a17d_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦稳定、发展、生态、强边，聚力创建全国民族团结进步模范区、高原经济高质量发展先行区、国家生态文明高地和国家固边兴边富民行动示范区，保障在法治轨道上全面推进中国式现代化的昌都新实践", .duty⟩
theorem rule_b1817d99a17d_3 (e : Evidence) :
    review check_b1817d99a17d_3 e = outcome check_b1817d99a17d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1817d99a17d_3.context = .yes ∧ e.party check_b1817d99a17d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1817d99a17d_3.action = .yes ∧ qualification check_b1817d99a17d_3 e = .yes :=
  review_iff check_b1817d99a17d_3 e
example : tests check_b1817d99a17d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十八条（节选）　市、县（区）精神文明建设指导委员会工作机构应当会同民政部门和工会、共青团、妇联、红十字会等群团组织依托全国志愿服务系统，建立完善志愿服务组织和志愿者的注册、记录、评价以及保障激励机制。
适用语境与履行义务
-/
def check_e4ea37d0610d_28 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会工作机构", "市、县（区）精神文明建设指导委员会工作机构", "", "会同民政部门和工会、共青团、妇联、红十字会等群团组织依托全国志愿服务系统，建立完善志愿服务组织和志愿者的注册、记录、评价以及保障激励机制", .duty⟩
theorem rule_e4ea37d0610d_28 (e : Evidence) :
    review check_e4ea37d0610d_28 e = outcome check_e4ea37d0610d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4ea37d0610d_28.context = .yes ∧ e.party check_e4ea37d0610d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4ea37d0610d_28.action = .yes ∧ qualification check_e4ea37d0610d_28 e = .yes :=
  review_iff check_e4ea37d0610d_28 e
example : tests check_e4ea37d0610d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第十七条（节选）　不具备无害化处理条件的，应当交由环境保护专业单位采取有偿服务方式，统一密闭运送，集中处理。
适用语境与履行义务
-/
def check_3f81fb051c07_17 : Rule :=
  ⟨"不具备无害化处理条件的", "不具备无害化处理条件的", "", "交由环境保护专业单位采取有偿服务方式，统一密闭运送，集中处理", .duty⟩
theorem rule_3f81fb051c07_17 (e : Evidence) :
    review check_3f81fb051c07_17 e = outcome check_3f81fb051c07_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f81fb051c07_17.context = .yes ∧ e.party check_3f81fb051c07_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f81fb051c07_17.action = .yes ∧ qualification check_3f81fb051c07_17 e = .yes :=
  review_iff check_3f81fb051c07_17 e
example : tests check_3f81fb051c07_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十七条（节选）　对违反本条例及其他有关法律、法规的行为，有关部门应当依法处理。
限定方式与履行义务
-/
def check_3f81fb051c07_27 : Rule :=
  ⟨"对违反本条例及其他有关法律、法规的行为", "有关部门", "依法", "处理", .duty⟩
theorem rule_3f81fb051c07_27 (e : Evidence) :
    review check_3f81fb051c07_27 e = outcome check_3f81fb051c07_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f81fb051c07_27.context = .yes ∧ e.party check_3f81fb051c07_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f81fb051c07_27.action = .yes ∧ qualification check_3f81fb051c07_27 e = .yes :=
  review_iff check_3f81fb051c07_27 e
example : tests check_3f81fb051c07_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第二十四条（节选）　（五）林业草原部门应当加强饮用水水源保护区和分散式饮用水水源保护范围内水源涵养林、护岸林以及与水源保护相关的植被的保护和管理。
适用语境与履行义务
-/
def check_a12d7e6b2700_24 : Rule :=
  ⟨"（五）林业草原部门", "（五）林业草原部门", "", "加强饮用水水源保护区和分散式饮用水水源保护范围内水源涵养林、护岸林以及与水源保护相关的植被的保护和管理", .duty⟩
theorem rule_a12d7e6b2700_24 (e : Evidence) :
    review check_a12d7e6b2700_24 e = outcome check_a12d7e6b2700_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a12d7e6b2700_24.context = .yes ∧ e.party check_a12d7e6b2700_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a12d7e6b2700_24.action = .yes ∧ qualification check_a12d7e6b2700_24 e = .yes :=
  review_iff check_a12d7e6b2700_24 e
example : tests check_a12d7e6b2700_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
