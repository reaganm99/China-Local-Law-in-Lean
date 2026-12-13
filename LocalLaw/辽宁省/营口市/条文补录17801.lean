import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的一个月前将地方性法规草案及有关资料发给市人民代表大会代表，并可以适时组织代表研读讨论，征求代表的意见。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bcc604ae9f4_30 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的一个月前将地方性法规草案及有关资料发给市人民代表大会代表，并", "本分句依上下文确定的适用主体", "适时", "组织代表研读讨论，征求代表的意见", .choice⟩
theorem rule_0bcc604ae9f4_30 (e : Evidence) :
    review check_0bcc604ae9f4_30 e = outcome check_0bcc604ae9f4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bcc604ae9f4_30.context = .yes ∧ e.party check_0bcc604ae9f4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bcc604ae9f4_30.action = .yes ∧ qualification check_0bcc604ae9f4_30 e = .yes :=
  review_iff check_0bcc604ae9f4_30 e
example : tests check_0bcc604ae9f4_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
