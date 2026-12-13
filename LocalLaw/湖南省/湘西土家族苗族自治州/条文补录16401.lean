import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第十六条（节选）　境内外组织或者个人对野生生物物种进行采集、收购、野外考察或者携带、邮寄出境，应当遵守有关法律法规规定;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a95818d1caca_16 : Rule :=
  ⟨"境内外组织或者个人对野生生物物种进行采集、收购、野外考察或者携带、邮寄出境，", "本分句依上下文确定的适用主体", "", "遵守有关法律法规规定", .duty⟩
theorem rule_a95818d1caca_16 (e : Evidence) :
    review check_a95818d1caca_16 e = outcome check_a95818d1caca_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_16.context = .yes ∧ e.party check_a95818d1caca_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_16.action = .yes ∧ qualification check_a95818d1caca_16 e = .yes :=
  review_iff check_a95818d1caca_16 e
example : tests check_a95818d1caca_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第二十二条（节选）　州、县（市）人民政府应当建立自然保护地与周边社区的伙伴关系以及共管机制，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a95818d1caca_22 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府", "", "建立自然保护地与周边社区的伙伴关系以及共管机制", .duty⟩
theorem rule_a95818d1caca_22 (e : Evidence) :
    review check_a95818d1caca_22 e = outcome check_a95818d1caca_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_22.context = .yes ∧ e.party check_a95818d1caca_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_22.action = .yes ∧ qualification check_a95818d1caca_22 e = .yes :=
  review_iff check_a95818d1caca_22 e
example : tests check_a95818d1caca_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
