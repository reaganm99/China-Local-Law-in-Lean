import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第二十一条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国种子法》及相关法律、法规予以执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4bed2e30dbb4_21 : Rule :=
  ⟨"违反本条例规定，", "本分句依上下文确定的适用主体", "", "承担法律责任的其他行为，依照《中华人民共和国种子法》及相关法律、法规予以执行", .duty⟩
theorem rule_4bed2e30dbb4_21 (e : Evidence) :
    review check_4bed2e30dbb4_21 e = outcome check_4bed2e30dbb4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_21.context = .yes ∧ e.party check_4bed2e30dbb4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_21.action = .yes ∧ qualification check_4bed2e30dbb4_21 e = .yes :=
  review_iff check_4bed2e30dbb4_21 e
example : tests check_4bed2e30dbb4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国安全生产法》及相关法律、法规予以执行。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_72517a167d62_16 : Rule :=
  ⟨"违反本条例规定，", "本分句依上下文确定的适用主体", "", "承担法律责任的其他行为，依照《中华人民共和国安全生产法》及相关法律、法规予以执行", .duty⟩
theorem rule_72517a167d62_16 (e : Evidence) :
    review check_72517a167d62_16 e = outcome check_72517a167d62_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_72517a167d62_16.context = .yes ∧ e.party check_72517a167d62_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72517a167d62_16.action = .yes ∧ qualification check_72517a167d62_16 e = .yes :=
  review_iff check_72517a167d62_16 e
example : tests check_72517a167d62_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
