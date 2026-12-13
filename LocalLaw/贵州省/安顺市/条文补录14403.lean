import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第二十一条（节选）　旅游经营者及相关从业人员不得以拦截车辆、纠缠、围堵、追逐、强行拉拽等滋扰、强迫方式，向旅游者推销商品或者提供旅游、交通、餐饮、住宿、娱乐、拍摄、停车等服务。
适用语境与禁止行为
-/
def check_8aa33b648334_21 : Rule :=
  ⟨"旅游经营者及相关从业人员", "旅游经营者及相关从业人员", "", "以拦截车辆、纠缠、围堵、追逐、强行拉拽等滋扰、强迫方式，向旅游者推销商品或者提供旅游、交通、餐饮、住宿、娱乐、拍摄、停车等服务", .ban⟩
theorem rule_8aa33b648334_21 (e : Evidence) :
    review check_8aa33b648334_21 e = outcome check_8aa33b648334_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aa33b648334_21.context = .yes ∧ e.party check_8aa33b648334_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aa33b648334_21.action = .yes ∧ qualification check_8aa33b648334_21 e = .yes :=
  review_iff check_8aa33b648334_21 e
example : tests check_8aa33b648334_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
