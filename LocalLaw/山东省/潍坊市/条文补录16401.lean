import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十九条（节选）　社区养老服务设施应当优先设置在建筑物低层，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_00a3dc253861_19 : Rule :=
  ⟨"本条适用范围与共同条件", "社区养老服务设施", "", "优先设置在建筑物低层", .duty⟩
theorem rule_00a3dc253861_19 (e : Evidence) :
    review check_00a3dc253861_19 e = outcome check_00a3dc253861_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_00a3dc253861_19.context = .yes ∧ e.party check_00a3dc253861_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00a3dc253861_19.action = .yes ∧ qualification check_00a3dc253861_19 e = .yes :=
  review_iff check_00a3dc253861_19 e
example : tests check_00a3dc253861_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十三条（节选）　在道路上行驶时，不得牵引车辆。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3b38080ff161_43 : Rule :=
  ⟨"在道路上行驶时，", "本分句依上下文确定的适用主体", "", "牵引车辆", .ban⟩
theorem rule_3b38080ff161_43 (e : Evidence) :
    review check_3b38080ff161_43 e = outcome check_3b38080ff161_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b38080ff161_43.context = .yes ∧ e.party check_3b38080ff161_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b38080ff161_43.action = .yes ∧ qualification check_3b38080ff161_43 e = .yes :=
  review_iff check_3b38080ff161_43 e
example : tests check_3b38080ff161_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十二条（节选）　行人通过路口或者横过道路，应当走人行横道或者过街设施;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3b38080ff161_52 : Rule :=
  ⟨"行人通过路口或者横过道路，", "本分句依上下文确定的适用主体", "", "走人行横道或者过街设施", .duty⟩
theorem rule_3b38080ff161_52 (e : Evidence) :
    review check_3b38080ff161_52 e = outcome check_3b38080ff161_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b38080ff161_52.context = .yes ∧ e.party check_3b38080ff161_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b38080ff161_52.action = .yes ∧ qualification check_3b38080ff161_52 e = .yes :=
  review_iff check_3b38080ff161_52 e
example : tests check_3b38080ff161_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
