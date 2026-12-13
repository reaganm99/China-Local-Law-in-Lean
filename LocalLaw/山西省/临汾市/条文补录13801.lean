import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十条（节选）　市区建成区、县城和城乡结合部应当推广清洁取暖，优先利用太阳能、余热、余压、地热等清洁能源供暖，逐步替代污染低效的能源消费方式。
适用语境与履行义务
-/
def check_d442be7e0010_20 : Rule :=
  ⟨"市区建成区、县城和城乡结合部", "市区建成区、县城和城乡结合部", "", "推广清洁取暖，优先利用太阳能、余热、余压、地热等清洁能源供暖，逐步替代污染低效的能源消费方式", .duty⟩
theorem rule_d442be7e0010_20 (e : Evidence) :
    review check_d442be7e0010_20 e = outcome check_d442be7e0010_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d442be7e0010_20.context = .yes ∧ e.party check_d442be7e0010_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d442be7e0010_20.action = .yes ∧ qualification check_d442be7e0010_20 e = .yes :=
  review_iff check_d442be7e0010_20 e
example : tests check_d442be7e0010_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二十九条（节选）　市、区域内县级人民政府农业农村主管部门应当鼓励农业生产经营者采取有利于防止土壤污染的耕作措施和技术。
适用语境与履行义务
-/
def check_0653bb47e2a6_29 : Rule :=
  ⟨"市、区域内县级人民政府农业农村主管部门", "市、区域内县级人民政府农业农村主管部门", "", "鼓励农业生产经营者采取有利于防止土壤污染的耕作措施和技术", .duty⟩
theorem rule_0653bb47e2a6_29 (e : Evidence) :
    review check_0653bb47e2a6_29 e = outcome check_0653bb47e2a6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0653bb47e2a6_29.context = .yes ∧ e.party check_0653bb47e2a6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0653bb47e2a6_29.action = .yes ∧ qualification check_0653bb47e2a6_29 e = .yes :=
  review_iff check_0653bb47e2a6_29 e
example : tests check_0653bb47e2a6_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
