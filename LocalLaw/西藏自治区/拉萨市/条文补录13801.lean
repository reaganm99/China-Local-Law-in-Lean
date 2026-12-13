import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦“四件大事”、聚力“四个创建”，围绕当好“七个排头兵”这一奋斗目标，为拉萨长治久安和高质量发展提供法治保障。
适用语境与履行义务
-/
def check_44fe35306cd6_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦“四件大事”、聚力“四个创建”，围绕当好“七个排头兵”这一奋斗目标，为拉萨长治久安和高质量发展提供法治保障", .duty⟩
theorem rule_44fe35306cd6_3 (e : Evidence) :
    review check_44fe35306cd6_3 e = outcome check_44fe35306cd6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_44fe35306cd6_3.context = .yes ∧ e.party check_44fe35306cd6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44fe35306cd6_3.action = .yes ∧ qualification check_44fe35306cd6_3 e = .yes :=
  review_iff check_44fe35306cd6_3 e
example : tests check_44fe35306cd6_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十七条（节选）　建设单位承担海绵城市设施工程质量首要责任，应当在勘察、设计、施工、监理等招标文件和合同中载明海绵城市设施建设要求。
适用语境与履行义务
-/
def check_f4b7430b8971_17 : Rule :=
  ⟨"建设单位承担海绵城市设施工程质量首要责任", "建设单位承担海绵城市设施工程质量首要责任", "", "在勘察、设计、施工、监理等招标文件和合同中载明海绵城市设施建设要求", .duty⟩
theorem rule_f4b7430b8971_17 (e : Evidence) :
    review check_f4b7430b8971_17 e = outcome check_f4b7430b8971_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b7430b8971_17.context = .yes ∧ e.party check_f4b7430b8971_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b7430b8971_17.action = .yes ∧ qualification check_f4b7430b8971_17 e = .yes :=
  review_iff check_f4b7430b8971_17 e
example : tests check_f4b7430b8971_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第五条（节选）　市、县（区）应当确定网格化服务管理工作主管部门，负责对网格化服务管理工作进行监督管理。
适用语境与履行义务
-/
def check_03d3aea62d63_5 : Rule :=
  ⟨"市、县（区）", "市、县（区）", "", "确定网格化服务管理工作主管部门，负责对网格化服务管理工作进行监督管理", .duty⟩
theorem rule_03d3aea62d63_5 (e : Evidence) :
    review check_03d3aea62d63_5 e = outcome check_03d3aea62d63_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_03d3aea62d63_5.context = .yes ∧ e.party check_03d3aea62d63_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03d3aea62d63_5.action = .yes ∧ qualification check_03d3aea62d63_5 e = .yes :=
  review_iff check_03d3aea62d63_5 e
example : tests check_03d3aea62d63_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
