import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十三条（节选）　在紧急防汛期，防汛指挥机构在其管辖范围内可以按照《中华人民共和国防洪法》的有关规定，依法行使紧急处置权、调用权和决定交通管制。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_765f52c60101_33 : Rule :=
  ⟨"在紧急防汛期，防汛指挥机构在其管辖范围内", "本分句依上下文确定的适用主体", "", "按照《中华人民共和国防洪法》的有关规定，依法行使紧急处置权、调用权和决定交通管制", .choice⟩
theorem rule_765f52c60101_33 (e : Evidence) :
    review check_765f52c60101_33 e = outcome check_765f52c60101_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_765f52c60101_33.context = .yes ∧ e.party check_765f52c60101_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_765f52c60101_33.action = .yes ∧ qualification check_765f52c60101_33 e = .yes :=
  review_iff check_765f52c60101_33 e
example : tests check_765f52c60101_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
