import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三条（节选）　公共文化应当坚持社会主义先进文化前进方向，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d34c929c5ad_3 : Rule :=
  ⟨"公共文化", "本分句依上下文确定的适用主体", "", "坚持社会主义先进文化前进方向", .duty⟩
theorem rule_0d34c929c5ad_3 (e : Evidence) :
    review check_0d34c929c5ad_3 e = outcome check_0d34c929c5ad_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_3.context = .yes ∧ e.party check_0d34c929c5ad_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_3.action = .yes ∧ qualification check_0d34c929c5ad_3 e = .yes :=
  review_iff check_0d34c929c5ad_3 e
example : tests check_0d34c929c5ad_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十二条（节选）　禁止毁林开垦和采石、采砂、采土以及其他毁坏林木和林地的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_276f5d20afaa_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "毁林开垦和采石、采砂、采土以及其他毁坏林木和林地的行为", .ban⟩
theorem rule_276f5d20afaa_22 (e : Evidence) :
    review check_276f5d20afaa_22 e = outcome check_276f5d20afaa_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_22.context = .yes ∧ e.party check_276f5d20afaa_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_22.action = .yes ∧ qualification check_276f5d20afaa_22 e = .yes :=
  review_iff check_276f5d20afaa_22 e
example : tests check_276f5d20afaa_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
