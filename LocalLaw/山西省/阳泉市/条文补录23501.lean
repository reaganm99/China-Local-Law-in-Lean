import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十一条（节选）　电梯、消防设施等特种设备存在严重事故隐患，需要改造、重大修理或者更新时，住宅专项维修资金使用申请人应当提供特种设备专业机构出具的鉴定意见和检验合格证明。
同一事项的主体范围与履行义务
-/
def check_28d1f0f418bf_31 : Rule :=
  ⟨"电梯、消防设施等特种设备存在严重事故隐患，需要改造、重大修理或者更新时", "住宅专项维修资金使用申请人", "", "提供特种设备专业机构出具的鉴定意见和检验合格证明", .duty⟩
theorem rule_28d1f0f418bf_31 (e : Evidence) :
    review check_28d1f0f418bf_31 e = outcome check_28d1f0f418bf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_28d1f0f418bf_31.context = .yes ∧ e.party check_28d1f0f418bf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28d1f0f418bf_31.action = .yes ∧ qualification check_28d1f0f418bf_31 e = .yes :=
  review_iff check_28d1f0f418bf_31 e
example : tests check_28d1f0f418bf_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
