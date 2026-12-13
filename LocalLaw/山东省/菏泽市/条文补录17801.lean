import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第五十二条（节选）　城乡规划主管部门、城乡规划执法部门等应当加强对规划编制、规划技术服务、施工图审查、测绘、验线和勘验等服务单位的监督，对其违法行为及时通报或者移交行业主管部门依法处理，并将其违法信息纳入社会信用系统。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9565b474d907_52 : Rule :=
  ⟨"城乡规划主管部门、城乡规划执法部门等", "本分句依上下文确定的适用主体", "", "加强对规划编制、规划技术服务、施工图审查、测绘、验线和勘验等服务单位的监督，对其违法行为及时通报或者移交行业主管部门依法处理，并将其违法信息纳入社会信用系统", .duty⟩
theorem rule_9565b474d907_52 (e : Evidence) :
    review check_9565b474d907_52 e = outcome check_9565b474d907_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_9565b474d907_52.context = .yes ∧ e.party check_9565b474d907_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9565b474d907_52.action = .yes ∧ qualification check_9565b474d907_52 e = .yes :=
  review_iff check_9565b474d907_52 e
example : tests check_9565b474d907_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
