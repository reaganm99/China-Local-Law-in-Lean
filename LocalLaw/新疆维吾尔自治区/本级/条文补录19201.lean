import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十七条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_5483536fd485_17 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_5483536fd485_17 (e : Evidence) :
    review check_5483536fd485_17 e = outcome check_5483536fd485_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_17.context = .yes ∧ e.party check_5483536fd485_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_17.action = .yes ∧ qualification check_5483536fd485_17 e = .yes :=
  review_iff check_5483536fd485_17 e
example : tests check_5483536fd485_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
