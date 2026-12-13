import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十条（节选）　犬只收容场所应当收容走失犬、无主犬、没收犬、养犬人送交的犬只。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_d62ee5de5ed7_30 : Rule :=
  ⟨"犬只收容场所", "犬只收容场所", "", "收容走失犬、无主犬、没收犬、养犬人送交的犬只", .duty⟩
theorem rule_d62ee5de5ed7_30 (e : Evidence) :
    review check_d62ee5de5ed7_30 e = outcome check_d62ee5de5ed7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62ee5de5ed7_30.context = .yes ∧ e.party check_d62ee5de5ed7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62ee5de5ed7_30.action = .yes ∧ qualification check_d62ee5de5ed7_30 e = .yes :=
  review_iff check_d62ee5de5ed7_30 e
example : tests check_d62ee5de5ed7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十八条（节选）　地方性法规案涉及改革发展稳定大局、关系人民群众切身利益且拟减损其权利或者增加其义务的，起草单位应当在提请审议前，开展社会稳定风险评估，并将评估报告作为地方性法规案的附件一并报送。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_44fe35306cd6_18 : Rule :=
  ⟨"地方性法规案涉及改革发展稳定大局、关系人民群众切身利益且拟减损其权利或者增加其义务的", "起草单位", "", "在提请审议前，开展社会稳定风险评估，并将评估报告作为地方性法规案的附件一并报送", .duty⟩
theorem rule_44fe35306cd6_18 (e : Evidence) :
    review check_44fe35306cd6_18 e = outcome check_44fe35306cd6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_44fe35306cd6_18.context = .yes ∧ e.party check_44fe35306cd6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44fe35306cd6_18.action = .yes ∧ qualification check_44fe35306cd6_18 e = .yes :=
  review_iff check_44fe35306cd6_18 e
example : tests check_44fe35306cd6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
