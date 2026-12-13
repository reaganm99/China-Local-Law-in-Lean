import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十条（节选）　在历史文化名城的环境协调区内进行建设活动，应当保护与其依存的自然景观与人文环境，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_336cf44b95eb_30 : Rule :=
  ⟨"在历史文化名城的环境协调区内进行建设活动，", "本分句依上下文确定的适用主体", "", "保护与其依存的自然景观与人文环境", .duty⟩
theorem rule_336cf44b95eb_30 (e : Evidence) :
    review check_336cf44b95eb_30 e = outcome check_336cf44b95eb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_336cf44b95eb_30.context = .yes ∧ e.party check_336cf44b95eb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_336cf44b95eb_30.action = .yes ∧ qualification check_336cf44b95eb_30 e = .yes :=
  review_iff check_336cf44b95eb_30 e
example : tests check_336cf44b95eb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第十二条（节选）　市人民代表大会常务委员会法制工作机构编制立法规划草案和年度立法计划草案，应当践行全过程人民民主，认真研究市人民代表大会代表议案和建议，广泛征集意见，科学论证评估，根据本市经济社会发展和民主法治建设以及实施重大改革决策的需要，确定立法项目，提高立法的及时性、针对性。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae10cae5e257_12 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构编制立法规划草案和年度立法计划草案，", "本分句依上下文确定的适用主体", "", "践行全过程人民民主，认真研究市人民代表大会代表议案和建议，广泛征集意见，科学论证评估，根据本市经济社会发展和民主法治建设以及实施重大改革决策的需要，确定立法项目，提高立法的及时性、针对性", .duty⟩
theorem rule_ae10cae5e257_12 (e : Evidence) :
    review check_ae10cae5e257_12 e = outcome check_ae10cae5e257_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae10cae5e257_12.context = .yes ∧ e.party check_ae10cae5e257_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae10cae5e257_12.action = .yes ∧ qualification check_ae10cae5e257_12 e = .yes :=
  review_iff check_ae10cae5e257_12 e
example : tests check_ae10cae5e257_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
