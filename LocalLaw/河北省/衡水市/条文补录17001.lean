import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第十七条（节选）　电梯安装、改造、修理单位不得以订立虚假合同、虚构合同标的等方式，不缴或者少缴电梯监督检验费用。
同一主体整组行为的禁止行为
-/
def check_3c3275fb22f5_17 : Rule :=
  ⟨"本条适用范围与共同条件", "电梯安装、改造、修理单位", "", "以订立虚假合同、虚构合同标的等方式，不缴或者少缴电梯监督检验费用", .ban⟩
theorem rule_3c3275fb22f5_17 (e : Evidence) :
    review check_3c3275fb22f5_17 e = outcome check_3c3275fb22f5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c3275fb22f5_17.context = .yes ∧ e.party check_3c3275fb22f5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c3275fb22f5_17.action = .yes ∧ qualification check_3c3275fb22f5_17 e = .yes :=
  review_iff check_3c3275fb22f5_17 e
example : tests check_3c3275fb22f5_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
