import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第十五条（节选）　养犬人是犬只饲养的责任人，应当文明养犬，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9b3fd1a20095_15 : Rule :=
  ⟨"养犬人是犬只饲养的责任人，", "本分句依上下文确定的适用主体", "", "文明养犬", .duty⟩
theorem rule_9b3fd1a20095_15 (e : Evidence) :
    review check_9b3fd1a20095_15 e = outcome check_9b3fd1a20095_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3fd1a20095_15.context = .yes ∧ e.party check_9b3fd1a20095_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3fd1a20095_15.action = .yes ∧ qualification check_9b3fd1a20095_15 e = .yes :=
  review_iff check_9b3fd1a20095_15 e
example : tests check_9b3fd1a20095_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十七条（节选）　因紧急抢修排水、供水、供热、供气、通信、供电等地下管线设施需要挖掘道路不能事先办理审批手续的，可以先行破路施工，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ed1898c7425_27 : Rule :=
  ⟨"因紧急抢修排水、供水、供热、供气、通信、供电等地下管线设施需要挖掘道路不能事先办理审批手续的，", "本分句依上下文确定的适用主体", "", "先行破路施工", .choice⟩
theorem rule_9ed1898c7425_27 (e : Evidence) :
    review check_9ed1898c7425_27 e = outcome check_9ed1898c7425_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ed1898c7425_27.context = .yes ∧ e.party check_9ed1898c7425_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ed1898c7425_27.action = .yes ∧ qualification check_9ed1898c7425_27 e = .yes :=
  review_iff check_9ed1898c7425_27 e
example : tests check_9ed1898c7425_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
