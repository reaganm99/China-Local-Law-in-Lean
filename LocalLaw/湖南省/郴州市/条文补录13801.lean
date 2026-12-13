import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十条（节选）　加固设计方案确定的房屋结构承载能力应当不低于原有设计的结构安全标准。
适用语境与履行义务
-/
def check_f75dcba1fc6f_30 : Rule :=
  ⟨"加固设计方案确定的房屋结构承载能力", "加固设计方案确定的房屋结构承载能力", "", "不低于原有设计的结构安全标准", .duty⟩
theorem rule_f75dcba1fc6f_30 (e : Evidence) :
    review check_f75dcba1fc6f_30 e = outcome check_f75dcba1fc6f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f75dcba1fc6f_30.context = .yes ∧ e.party check_f75dcba1fc6f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f75dcba1fc6f_30.action = .yes ∧ qualification check_f75dcba1fc6f_30 e = .yes :=
  review_iff check_f75dcba1fc6f_30 e
example : tests check_f75dcba1fc6f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文节选
第九条（节选）　核心保护区内的现有企业应当减少资源消耗和污染物排放。
适用语境与履行义务
-/
def check_9e0419f1ab68_9 : Rule :=
  ⟨"核心保护区内的现有企业", "核心保护区内的现有企业", "", "减少资源消耗和污染物排放", .duty⟩
theorem rule_9e0419f1ab68_9 (e : Evidence) :
    review check_9e0419f1ab68_9 e = outcome check_9e0419f1ab68_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e0419f1ab68_9.context = .yes ∧ e.party check_9e0419f1ab68_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e0419f1ab68_9.action = .yes ∧ qualification check_9e0419f1ab68_9 e = .yes :=
  review_iff check_9e0419f1ab68_9 e
example : tests check_9e0419f1ab68_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
