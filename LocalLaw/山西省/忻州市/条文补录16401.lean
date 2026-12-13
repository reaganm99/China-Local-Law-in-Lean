import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第十三条（节选）　禁止在建（构）筑物外墙，桥梁、路面、线杆等市政公共设施以及树木、楼道等处涂写、刻画广告。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_67704c2485db_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在建（构）筑物外墙，桥梁、路面、线杆等市政公共设施以及树木、楼道等处涂写、刻画广告", .ban⟩
theorem rule_67704c2485db_13 (e : Evidence) :
    review check_67704c2485db_13 e = outcome check_67704c2485db_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_67704c2485db_13.context = .yes ∧ e.party check_67704c2485db_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67704c2485db_13.action = .yes ∧ qualification check_67704c2485db_13 e = .yes :=
  review_iff check_67704c2485db_13 e
example : tests check_67704c2485db_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第十五条（节选）　禁止使用过期、失效及违禁的药品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_84180c84804b_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用过期、失效及违禁的药品", .ban⟩
theorem rule_84180c84804b_15 (e : Evidence) :
    review check_84180c84804b_15 e = outcome check_84180c84804b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_84180c84804b_15.context = .yes ∧ e.party check_84180c84804b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84180c84804b_15.action = .yes ∧ qualification check_84180c84804b_15 e = .yes :=
  review_iff check_84180c84804b_15 e
example : tests check_84180c84804b_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
