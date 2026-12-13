import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十二条（节选）　养犬人应当采取有效措施防止犬只自行出户。
适用语境与履行义务
-/
def check_325438a1a8eb_22 : Rule :=
  ⟨"养犬人", "养犬人", "", "采取有效措施防止犬只自行出户", .duty⟩
theorem rule_325438a1a8eb_22 (e : Evidence) :
    review check_325438a1a8eb_22 e = outcome check_325438a1a8eb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_325438a1a8eb_22.context = .yes ∧ e.party check_325438a1a8eb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325438a1a8eb_22.action = .yes ∧ qualification check_325438a1a8eb_22 e = .yes :=
  review_iff check_325438a1a8eb_22 e
example : tests check_325438a1a8eb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十三条（节选）　对于允许携犬进入的，应当在入口处设置明显标识，并落实安全和卫生管理制度，做好宣传提示和巡查等工作。
适用语境与履行义务
-/
def check_325438a1a8eb_23 : Rule :=
  ⟨"对于允许携犬进入的", "对于允许携犬进入的", "", "在入口处设置明显标识，并落实安全和卫生管理制度，做好宣传提示和巡查等工作", .duty⟩
theorem rule_325438a1a8eb_23 (e : Evidence) :
    review check_325438a1a8eb_23 e = outcome check_325438a1a8eb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_325438a1a8eb_23.context = .yes ∧ e.party check_325438a1a8eb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325438a1a8eb_23.action = .yes ∧ qualification check_325438a1a8eb_23 e = .yes :=
  review_iff check_325438a1a8eb_23 e
example : tests check_325438a1a8eb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
