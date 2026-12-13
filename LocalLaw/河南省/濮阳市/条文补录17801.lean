import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二十条（节选）　前款规定设备设施的管理单位应当加强日常检查，保证设备设施完好、使用正常、整洁有序。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c24497c05ff_20 : Rule :=
  ⟨"本条适用范围与共同条件", "前款规定设备设施的管理单位", "", "加强日常检查，保证设备设施完好、使用正常、整洁有序", .duty⟩
theorem rule_1c24497c05ff_20 (e : Evidence) :
    review check_1c24497c05ff_20 e = outcome check_1c24497c05ff_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c24497c05ff_20.context = .yes ∧ e.party check_1c24497c05ff_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c24497c05ff_20.action = .yes ∧ qualification check_1c24497c05ff_20 e = .yes :=
  review_iff check_1c24497c05ff_20 e
example : tests check_1c24497c05ff_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十四条（节选）　马颊河保护重点区域内的水域，禁止炸鱼、毒鱼、电鱼等行为，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64efa20cae60_34 : Rule :=
  ⟨"马颊河保护重点区域内的水域，", "本分句依上下文确定的适用主体", "", "炸鱼、毒鱼、电鱼等行为", .ban⟩
theorem rule_64efa20cae60_34 (e : Evidence) :
    review check_64efa20cae60_34 e = outcome check_64efa20cae60_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_64efa20cae60_34.context = .yes ∧ e.party check_64efa20cae60_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64efa20cae60_34.action = .yes ∧ qualification check_64efa20cae60_34 e = .yes :=
  review_iff check_64efa20cae60_34 e
example : tests check_64efa20cae60_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
