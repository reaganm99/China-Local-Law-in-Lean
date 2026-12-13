import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当将乡村旅游纳入智慧城市建设，建立乡村旅游信息共享与服务机制，提供旅游景区、线路、交通、气象、食宿、安全、医疗急救等信息，以及纠纷处理、信用评价等旅游服务，提高乡村旅游科学化、精细化、智能化管理水平。
明示主体的整句履行义务
-/
def check_6aea984817b4_24 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "将乡村旅游纳入智慧城市建设，建立乡村旅游信息共享与服务机制，提供旅游景区、线路、交通、气象、食宿、安全、医疗急救等信息，以及纠纷处理、信用评价等旅游服务，提高乡村旅游科学化、精细化、智能化管理水平", .duty⟩
theorem rule_6aea984817b4_24 (e : Evidence) :
    review check_6aea984817b4_24 e = outcome check_6aea984817b4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6aea984817b4_24.context = .yes ∧ e.party check_6aea984817b4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6aea984817b4_24.action = .yes ∧ qualification check_6aea984817b4_24 e = .yes :=
  review_iff check_6aea984817b4_24 e
example : tests check_6aea984817b4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
