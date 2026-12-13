import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十四条（节选）　出租汽车客运驾驶员在城区繁华路段、主要道路营运时应当在出租汽车落客点上下乘客，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f130a964b2d_34 : Rule :=
  ⟨"出租汽车客运驾驶员在城区繁华路段、主要道路营运时", "本分句依上下文确定的适用主体", "", "在出租汽车落客点上下乘客", .duty⟩
theorem rule_4f130a964b2d_34 (e : Evidence) :
    review check_4f130a964b2d_34 e = outcome check_4f130a964b2d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f130a964b2d_34.context = .yes ∧ e.party check_4f130a964b2d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f130a964b2d_34.action = .yes ∧ qualification check_4f130a964b2d_34 e = .yes :=
  review_iff check_4f130a964b2d_34 e
example : tests check_4f130a964b2d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第六条（节选）　县（市、区）人民政府城市管理综合行政执法部门负责本辖区内的城市管理综合执法工作，并可以根据辖区工作需要，在乡（镇）、街道派驻综合执法机构，履行综合执法的具体职责。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a37abb5fb9a_6 : Rule :=
  ⟨"县（市、区）人民政府城市管理综合行政执法部门负责本辖区内的城市管理综合执法工作，并", "本分句依上下文确定的适用主体", "", "根据辖区工作需要，在乡（镇）、街道派驻综合执法机构，履行综合执法的具体职责", .choice⟩
theorem rule_9a37abb5fb9a_6 (e : Evidence) :
    review check_9a37abb5fb9a_6 e = outcome check_9a37abb5fb9a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a37abb5fb9a_6.context = .yes ∧ e.party check_9a37abb5fb9a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a37abb5fb9a_6.action = .yes ∧ qualification check_9a37abb5fb9a_6 e = .yes :=
  review_iff check_9a37abb5fb9a_6 e
example : tests check_9a37abb5fb9a_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
