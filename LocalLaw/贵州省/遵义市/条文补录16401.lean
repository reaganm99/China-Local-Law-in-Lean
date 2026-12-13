import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十九条（节选）　列入市人民代表大会会议议程的法规案，除由主席团、常务委员会、专门委员会提出的法规案外，应当由有关专门委员会审议，向主席团提出审议意见，并印发会议。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_125278d274f5_19 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，除由主席团、常务委员会、专门委员会提出的法规案外，", "本分句依上下文确定的适用主体", "", "由有关专门委员会审议，向主席团提出审议意见，并印发会议", .duty⟩
theorem rule_125278d274f5_19 (e : Evidence) :
    review check_125278d274f5_19 e = outcome check_125278d274f5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_125278d274f5_19.context = .yes ∧ e.party check_125278d274f5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_125278d274f5_19.action = .yes ∧ qualification check_125278d274f5_19 e = .yes :=
  review_iff check_125278d274f5_19 e
example : tests check_125278d274f5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十四条（节选）　禁止在禁渔区、禁渔期从事捕捞或者收购、销售非法捕捞的渔获物；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c72648fcff6_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在禁渔区、禁渔期从事捕捞或者收购、销售非法捕捞的渔获物", .ban⟩
theorem rule_1c72648fcff6_24 (e : Evidence) :
    review check_1c72648fcff6_24 e = outcome check_1c72648fcff6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c72648fcff6_24.context = .yes ∧ e.party check_1c72648fcff6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c72648fcff6_24.action = .yes ∧ qualification check_1c72648fcff6_24 e = .yes :=
  review_iff check_1c72648fcff6_24 e
example : tests check_1c72648fcff6_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十九条（节选）　禁止在湘江河湖管理范围内弃置或者倾倒砂石、淤泥、渣土、煤灰、垃圾等废弃物；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c72648fcff6_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在湘江河湖管理范围内弃置或者倾倒砂石、淤泥、渣土、煤灰、垃圾等废弃物", .ban⟩
theorem rule_1c72648fcff6_29 (e : Evidence) :
    review check_1c72648fcff6_29 e = outcome check_1c72648fcff6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c72648fcff6_29.context = .yes ∧ e.party check_1c72648fcff6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c72648fcff6_29.action = .yes ∧ qualification check_1c72648fcff6_29 e = .yes :=
  review_iff check_1c72648fcff6_29 e
example : tests check_1c72648fcff6_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
