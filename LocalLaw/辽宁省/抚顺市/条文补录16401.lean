import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四十四条（节选）　造成共用供热设施损坏的，除责令赔偿损失外，可处赔偿费五倍的罚款，但最高不得超过二万元；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8169b94bbb00_44 : Rule :=
  ⟨"造成共用供热设施损坏的，除责令赔偿损失外，可处赔偿费五倍的罚款，但最高", "本分句依上下文确定的适用主体", "", "超过二万元", .ban⟩
theorem rule_8169b94bbb00_44 (e : Evidence) :
    review check_8169b94bbb00_44 e = outcome check_8169b94bbb00_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8169b94bbb00_44.context = .yes ∧ e.party check_8169b94bbb00_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8169b94bbb00_44.action = .yes ∧ qualification check_8169b94bbb00_44 e = .yes :=
  review_iff check_8169b94bbb00_44 e
example : tests check_8169b94bbb00_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第六条（节选）　未成年人的父母或者其他监护人应当创造良好、和睦的家庭环境，依法履行监护职责和抚养义务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_010531181eae_6 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "创造良好、和睦的家庭环境，依法履行监护职责和抚养义务", .duty⟩
theorem rule_010531181eae_6 (e : Evidence) :
    review check_010531181eae_6 e = outcome check_010531181eae_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_010531181eae_6.context = .yes ∧ e.party check_010531181eae_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_010531181eae_6.action = .yes ∧ qualification check_010531181eae_6 e = .yes :=
  review_iff check_010531181eae_6 e
example : tests check_010531181eae_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
