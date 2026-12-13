import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十八条（节选）　宾馆、旅社、招待所等服务场所不得以生活习俗和语言不同为由，拒绝接待少数民族公民。
事项及完整规范内容核对·禁止行为
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_99f506cd5744_28 : Rule :=
  ⟨"宾馆、旅社、招待所等服务场所", "宾馆、旅社、招待所等服务场所", "", "以生活习俗和语言不同为由，拒绝接待少数民族公民", .ban⟩
theorem rule_99f506cd5744_28 (e : Evidence) :
    review check_99f506cd5744_28 e = outcome check_99f506cd5744_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_99f506cd5744_28.context = .yes ∧ e.party check_99f506cd5744_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99f506cd5744_28.action = .yes ∧ qualification check_99f506cd5744_28 e = .yes :=
  review_iff check_99f506cd5744_28 e
example : tests check_99f506cd5744_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
