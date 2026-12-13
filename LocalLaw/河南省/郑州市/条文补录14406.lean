import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十五条（节选）　超过公路、公路桥梁和隧道限载、限高、限宽、限长标准的运输车辆不得擅自通行。
限定方式与禁止行为
-/
def check_af0f8ff53a8a_15 : Rule :=
  ⟨"超过公路、公路桥梁和隧道限载、限高、限宽、限长标准的运输车辆", "超过公路、公路桥梁和隧道限载、限高、限宽、限长标准的运输车辆", "擅自", "通行", .ban⟩
theorem rule_af0f8ff53a8a_15 (e : Evidence) :
    review check_af0f8ff53a8a_15 e = outcome check_af0f8ff53a8a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0f8ff53a8a_15.context = .yes ∧ e.party check_af0f8ff53a8a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0f8ff53a8a_15.action = .yes ∧ qualification check_af0f8ff53a8a_15 e = .yes :=
  review_iff check_af0f8ff53a8a_15 e
example : tests check_af0f8ff53a8a_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
