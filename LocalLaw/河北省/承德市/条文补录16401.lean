import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十一条（节选）　供热期内除不可抗力和热用户原因外，供热单位应当提供足够热量，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8bd86154a2e1_21 : Rule :=
  ⟨"供热期内除不可抗力和热用户原因外", "供热单位", "", "提供足够热量", .duty⟩
theorem rule_8bd86154a2e1_21 (e : Evidence) :
    review check_8bd86154a2e1_21 e = outcome check_8bd86154a2e1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bd86154a2e1_21.context = .yes ∧ e.party check_8bd86154a2e1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bd86154a2e1_21.action = .yes ∧ qualification check_8bd86154a2e1_21 e = .yes :=
  review_iff check_8bd86154a2e1_21 e
example : tests check_8bd86154a2e1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十四条（节选）　不得在规定时间外携带犬只出户。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_08bf0beaa2b4_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在规定时间外携带犬只出户", .ban⟩
theorem rule_08bf0beaa2b4_24 (e : Evidence) :
    review check_08bf0beaa2b4_24 e = outcome check_08bf0beaa2b4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_08bf0beaa2b4_24.context = .yes ∧ e.party check_08bf0beaa2b4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08bf0beaa2b4_24.action = .yes ∧ qualification check_08bf0beaa2b4_24 e = .yes :=
  review_iff check_08bf0beaa2b4_24 e
example : tests check_08bf0beaa2b4_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
