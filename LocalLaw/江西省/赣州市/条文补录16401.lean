import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第十六条（节选）　拼装、擅自改装的车辆不予办理登记挂牌，不得上道路行驶。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea365291c51e_16 : Rule :=
  ⟨"拼装、擅自改装的车辆不予办理登记挂牌，", "本分句依上下文确定的适用主体", "", "上道路行驶", .ban⟩
theorem rule_ea365291c51e_16 (e : Evidence) :
    review check_ea365291c51e_16 e = outcome check_ea365291c51e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea365291c51e_16.context = .yes ∧ e.party check_ea365291c51e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea365291c51e_16.action = .yes ∧ qualification check_ea365291c51e_16 e = .yes :=
  review_iff check_ea365291c51e_16 e
example : tests check_ea365291c51e_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
