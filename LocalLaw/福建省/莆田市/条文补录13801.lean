import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十条（节选）　湄洲岛管委会应当建立健全风景名胜资源的调查、管理、保护等制度，加强海域岛礁、岸线沙滩、岩石山体、湖塘水库、森林植被、古树名木等自然资源和文物古迹、历史遗址、园林建筑等人文景观及其所处环境的保护。
适用语境与履行义务
-/
def check_684a47b083b5_10 : Rule :=
  ⟨"湄洲岛管委会", "湄洲岛管委会", "", "建立健全风景名胜资源的调查、管理、保护等制度，加强海域岛礁、岸线沙滩、岩石山体、湖塘水库、森林植被、古树名木等自然资源和文物古迹、历史遗址、园林建筑等人文景观及其所处环境的保护", .duty⟩
theorem rule_684a47b083b5_10 (e : Evidence) :
    review check_684a47b083b5_10 e = outcome check_684a47b083b5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_684a47b083b5_10.context = .yes ∧ e.party check_684a47b083b5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_684a47b083b5_10.action = .yes ∧ qualification check_684a47b083b5_10 e = .yes :=
  review_iff check_684a47b083b5_10 e
example : tests check_684a47b083b5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
