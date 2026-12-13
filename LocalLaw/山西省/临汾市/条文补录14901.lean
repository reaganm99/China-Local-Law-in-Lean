import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十一条（节选）　畜禽散养密集区所在地县、乡级人民政府应当组织对畜禽粪便、污水进行分户收集、集中处理利用。
明示主体的整句履行义务
-/
def check_95c4083e6d74_31 : Rule :=
  ⟨"畜禽散养密集区所在地县、乡级人民政府", "畜禽散养密集区所在地县、乡级人民政府", "", "组织对畜禽粪便、污水进行分户收集、集中处理利用", .duty⟩
theorem rule_95c4083e6d74_31 (e : Evidence) :
    review check_95c4083e6d74_31 e = outcome check_95c4083e6d74_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c4083e6d74_31.context = .yes ∧ e.party check_95c4083e6d74_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c4083e6d74_31.action = .yes ∧ qualification check_95c4083e6d74_31 e = .yes :=
  review_iff check_95c4083e6d74_31 e
example : tests check_95c4083e6d74_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十六条（节选）　有关人民政府应当根据情况及时启动应急预案，采取有效措施，保障供水安全。
明示主体的整句履行义务
-/
def check_95c4083e6d74_36 : Rule :=
  ⟨"有关人民政府", "有关人民政府", "", "根据情况及时启动应急预案，采取有效措施，保障供水安全", .duty⟩
theorem rule_95c4083e6d74_36 (e : Evidence) :
    review check_95c4083e6d74_36 e = outcome check_95c4083e6d74_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c4083e6d74_36.context = .yes ∧ e.party check_95c4083e6d74_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c4083e6d74_36.action = .yes ∧ qualification check_95c4083e6d74_36 e = .yes :=
  review_iff check_95c4083e6d74_36 e
example : tests check_95c4083e6d74_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
