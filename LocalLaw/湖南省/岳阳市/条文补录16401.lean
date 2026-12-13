import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第十七条（节选）　市、县（市、区）城市管理主管部门会同公安机关交通管理部门每年组织对道路临时停车泊位的设置进行评估，评估时应当充分听取相关单位和居民的意见，并根据评估结果及时调整道路临时停车泊位。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_32942594e3c1_17 : Rule :=
  ⟨"市、县（市、区）城市管理主管部门会同公安机关交通管理部门每年组织对道路临时停车泊位的设置进行评估，评估时", "本分句依上下文确定的适用主体", "", "充分听取相关单位和居民的意见，并根据评估结果及时调整道路临时停车泊位", .duty⟩
theorem rule_32942594e3c1_17 (e : Evidence) :
    review check_32942594e3c1_17 e = outcome check_32942594e3c1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_32942594e3c1_17.context = .yes ∧ e.party check_32942594e3c1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32942594e3c1_17.action = .yes ∧ qualification check_32942594e3c1_17 e = .yes :=
  review_iff check_32942594e3c1_17 e
example : tests check_32942594e3c1_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
