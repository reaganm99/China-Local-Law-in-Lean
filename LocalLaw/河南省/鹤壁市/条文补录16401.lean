import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第十条（节选）　辛村遗址保护范围内现有不符合保护规划要求，影响文物安全的建筑物、构筑物以及其他设施，应当依法予以拆迁。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1caf5587da9b_10 : Rule :=
  ⟨"辛村遗址保护范围内现有不符合保护规划要求，影响文物安全的建筑物、构筑物以及其他设施，", "本分句依上下文确定的适用主体", "", "依法予以拆迁", .duty⟩
theorem rule_1caf5587da9b_10 (e : Evidence) :
    review check_1caf5587da9b_10 e = outcome check_1caf5587da9b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1caf5587da9b_10.context = .yes ∧ e.party check_1caf5587da9b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1caf5587da9b_10.action = .yes ∧ qualification check_1caf5587da9b_10 e = .yes :=
  review_iff check_1caf5587da9b_10 e
example : tests check_1caf5587da9b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第十一条（节选）　在辛村遗址建设控制地带内进行建设工程，应当符合辛村遗址保护规划要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1caf5587da9b_11 : Rule :=
  ⟨"在辛村遗址建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "符合辛村遗址保护规划要求", .duty⟩
theorem rule_1caf5587da9b_11 (e : Evidence) :
    review check_1caf5587da9b_11 e = outcome check_1caf5587da9b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1caf5587da9b_11.context = .yes ∧ e.party check_1caf5587da9b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1caf5587da9b_11.action = .yes ∧ qualification check_1caf5587da9b_11 e = .yes :=
  review_iff check_1caf5587da9b_11 e
example : tests check_1caf5587da9b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
