import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十七条（节选）　不动产登记机构应当优化不动产登记办理流程，压缩办理时限；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a599f01b7f1_27 : Rule :=
  ⟨"本条适用范围与共同条件", "不动产登记机构", "", "优化不动产登记办理流程，压缩办理时限", .duty⟩
theorem rule_0a599f01b7f1_27 (e : Evidence) :
    review check_0a599f01b7f1_27 e = outcome check_0a599f01b7f1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a599f01b7f1_27.context = .yes ∧ e.party check_0a599f01b7f1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a599f01b7f1_27.action = .yes ∧ qualification check_0a599f01b7f1_27 e = .yes :=
  review_iff check_0a599f01b7f1_27 e
example : tests check_0a599f01b7f1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
