import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第二十九条（节选）　在划定的车位内按照标示停放车辆，不得在消防车通道、人行道、停车场出入口停放车辆；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_abb0fd635a27_29 : Rule :=
  ⟨"在划定的车位内按照标示停放车辆，", "本分句依上下文确定的适用主体", "", "在消防车通道、人行道、停车场出入口停放车辆", .ban⟩
theorem rule_abb0fd635a27_29 (e : Evidence) :
    review check_abb0fd635a27_29 e = outcome check_abb0fd635a27_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_abb0fd635a27_29.context = .yes ∧ e.party check_abb0fd635a27_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abb0fd635a27_29.action = .yes ∧ qualification check_abb0fd635a27_29 e = .yes :=
  review_iff check_abb0fd635a27_29 e
example : tests check_abb0fd635a27_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第九条（节选）　前款规定的政府规章实施满二年需要继续实施规章所规定的行政措施的，市人民政府应当在期限届满的三个月前提请市人民代表大会或者常务委员会制定地方性法规。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_979ba8366144_9 : Rule :=
  ⟨"前款规定的政府规章实施满二年需要继续实施规章所规定的行政措施的", "市人民政府", "", "在期限届满的三个月前提请市人民代表大会或者常务委员会制定地方性法规", .duty⟩
theorem rule_979ba8366144_9 (e : Evidence) :
    review check_979ba8366144_9 e = outcome check_979ba8366144_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_979ba8366144_9.context = .yes ∧ e.party check_979ba8366144_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979ba8366144_9.action = .yes ∧ qualification check_979ba8366144_9 e = .yes :=
  review_iff check_979ba8366144_9 e
example : tests check_979ba8366144_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
