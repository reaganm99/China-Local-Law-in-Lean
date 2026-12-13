import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十五条（节选）　养蜂的单位和个人应当饲养由农业农村主管部门认定的新疆黑蜂物种，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_08700f950505_15 : Rule :=
  ⟨"本条适用范围与共同条件", "养蜂的单位和个人", "", "饲养由农业农村主管部门认定的新疆黑蜂物种", .duty⟩
theorem rule_08700f950505_15 (e : Evidence) :
    review check_08700f950505_15 e = outcome check_08700f950505_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_15.context = .yes ∧ e.party check_08700f950505_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_15.action = .yes ∧ qualification check_08700f950505_15 e = .yes :=
  review_iff check_08700f950505_15 e
example : tests check_08700f950505_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十八条（节选）　违反本条例规定，应当予以处罚的其他行为，依照有关法律、法规的规定执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_08700f950505_28 : Rule :=
  ⟨"违反本条例规定，", "本分句依上下文确定的适用主体", "", "予以处罚的其他行为，依照有关法律、法规的规定执行", .duty⟩
theorem rule_08700f950505_28 (e : Evidence) :
    review check_08700f950505_28 e = outcome check_08700f950505_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_08700f950505_28.context = .yes ∧ e.party check_08700f950505_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08700f950505_28.action = .yes ∧ qualification check_08700f950505_28 e = .yes :=
  review_iff check_08700f950505_28 e
example : tests check_08700f950505_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
