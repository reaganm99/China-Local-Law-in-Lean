import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十一条（节选）　市人民政府提出的地方性法规案，应当经其全体会议或者常务会议讨论通过，并在市人民代表大会常务委员会会议举行的三十日前提交常务委员会。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_11d725c005da_51 : Rule :=
  ⟨"市人民政府提出的地方性法规案，", "本分句依上下文确定的适用主体", "", "经其全体会议或者常务会议讨论通过，并在市人民代表大会常务委员会会议举行的三十日前提交常务委员会", .duty⟩
theorem rule_11d725c005da_51 (e : Evidence) :
    review check_11d725c005da_51 e = outcome check_11d725c005da_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_11d725c005da_51.context = .yes ∧ e.party check_11d725c005da_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11d725c005da_51.action = .yes ∧ qualification check_11d725c005da_51 e = .yes :=
  review_iff check_11d725c005da_51 e
example : tests check_11d725c005da_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
