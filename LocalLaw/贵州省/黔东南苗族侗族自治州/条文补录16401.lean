import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十三条（节选）　情节严重的，并处二十万元以上二百万元以下的罚款，吊销捕捞许可证，可以没收船舶。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5a1b3fc336a1_53 : Rule :=
  ⟨"情节严重的，并处二十万元以上二百万元以下的罚款，吊销捕捞许可证，", "本分句依上下文确定的适用主体", "", "没收船舶", .choice⟩
theorem rule_5a1b3fc336a1_53 (e : Evidence) :
    review check_5a1b3fc336a1_53 e = outcome check_5a1b3fc336a1_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_53.context = .yes ∧ e.party check_5a1b3fc336a1_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_53.action = .yes ∧ qualification check_5a1b3fc336a1_53 e = .yes :=
  review_iff check_5a1b3fc336a1_53 e
example : tests check_5a1b3fc336a1_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十六条（节选）　列入保护名录的文物古迹、历史建筑，其所有权人、使用权人应当合法、安全使用，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f70057ee054_16 : Rule :=
  ⟨"列入保护名录的文物古迹、历史建筑", "其所有权人、使用权人", "", "合法、安全使用", .duty⟩
theorem rule_7f70057ee054_16 (e : Evidence) :
    review check_7f70057ee054_16 e = outcome check_7f70057ee054_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f70057ee054_16.context = .yes ∧ e.party check_7f70057ee054_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f70057ee054_16.action = .yes ∧ qualification check_7f70057ee054_16 e = .yes :=
  review_iff check_7f70057ee054_16 e
example : tests check_7f70057ee054_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
