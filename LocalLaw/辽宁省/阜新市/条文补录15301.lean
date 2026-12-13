import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第四条（节选）　工业遗产的保护和利用，应当发挥工业遗产所有权人和使用权人的主体作用，坚持政府引导、社会参与、保护优先、合理利用、动态传承、可持续发展的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ce0517cf3b1_4 : Rule :=
  ⟨"工业遗产的保护和利用，", "本分句依上下文确定的适用主体", "", "发挥工业遗产所有权人和使用权人的主体作用，坚持政府引导、社会参与、保护优先、合理利用、动态传承、可持续发展的原则", .duty⟩
theorem rule_4ce0517cf3b1_4 (e : Evidence) :
    review check_4ce0517cf3b1_4 e = outcome check_4ce0517cf3b1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ce0517cf3b1_4.context = .yes ∧ e.party check_4ce0517cf3b1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ce0517cf3b1_4.action = .yes ∧ qualification check_4ce0517cf3b1_4 e = .yes :=
  review_iff check_4ce0517cf3b1_4 e
example : tests check_4ce0517cf3b1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第八条（节选）　公民应当维护市容和公共环境卫生，杜绝随地吐痰、随处便溺行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a14bdb803209_8 : Rule :=
  ⟨"公民", "公民", "", "维护市容和公共环境卫生，杜绝随地吐痰、随处便溺行为", .duty⟩
theorem rule_a14bdb803209_8 (e : Evidence) :
    review check_a14bdb803209_8 e = outcome check_a14bdb803209_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a14bdb803209_8.context = .yes ∧ e.party check_a14bdb803209_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a14bdb803209_8.action = .yes ∧ qualification check_a14bdb803209_8 e = .yes :=
  review_iff check_a14bdb803209_8 e
example : tests check_a14bdb803209_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
