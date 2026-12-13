import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第十九条（节选）　县（区）公安机关应当设置明显的限行标志，
首项明确行为的履行义务
-/
def check_e06f906e2bcf_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县（区）公安机关", "", "设置明显的限行标志", .duty⟩
theorem rule_e06f906e2bcf_19 (e : Evidence) :
    review check_e06f906e2bcf_19 e = outcome check_e06f906e2bcf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e06f906e2bcf_19.context = .yes ∧ e.party check_e06f906e2bcf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e06f906e2bcf_19.action = .yes ∧ qualification check_e06f906e2bcf_19 e = .yes :=
  review_iff check_e06f906e2bcf_19 e
example : tests check_e06f906e2bcf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
