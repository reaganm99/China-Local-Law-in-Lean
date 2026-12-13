import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三十七条（节选）　电梯检验、检测机构从事电梯现场监督检验、定期检验、检测服务等活动时，发现电梯井道、底坑、机房等土建结构发生改变，或者出现渗水、坍塌、建筑材料剥落、应急救援通道堵塞、使用危害健康材料等情况影响电梯安全运行的，应当在完成检验、检测后立即通知电梯使用单位停止使用，并书面报告特种设备安全监督管理部门，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_47ce0af61449_37 : Rule :=
  ⟨"电梯检验、检测机构从事电梯现场监督检验、定期检验、检测服务等活动时，发现电梯井道、底坑、机房等土建结构发生改变，或者出现渗水、坍塌、建筑材料剥落、应急救援通道堵塞、使用危害健康材料等情况影响电梯安全运行的，", "本分句依上下文确定的适用主体", "", "在完成检验、检测后立即通知电梯使用单位停止使用，并书面报告特种设备安全监督管理部门", .duty⟩
theorem rule_47ce0af61449_37 (e : Evidence) :
    review check_47ce0af61449_37 e = outcome check_47ce0af61449_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_47ce0af61449_37.context = .yes ∧ e.party check_47ce0af61449_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47ce0af61449_37.action = .yes ∧ qualification check_47ce0af61449_37 e = .yes :=
  review_iff check_47ce0af61449_37 e
example : tests check_47ce0af61449_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
