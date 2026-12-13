import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十条（节选）　金属冶炼、建筑施工、船舶修造、船舶拆解、运输单位和危险物品的生产、经营、储存、装卸单位应当建立应急救援组织，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转。
同一主体整组行为的履行义务
-/
def check_e7605cb52c4c_50 : Rule :=
  ⟨"本条适用范围与共同条件", "金属冶炼、建筑施工、船舶修造、船舶拆解、运输单位和危险物品的生产、经营、储存、装卸单位", "", "建立应急救援组织，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转", .duty⟩
theorem rule_e7605cb52c4c_50 (e : Evidence) :
    review check_e7605cb52c4c_50 e = outcome check_e7605cb52c4c_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_50.context = .yes ∧ e.party check_e7605cb52c4c_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_50.action = .yes ∧ qualification check_e7605cb52c4c_50 e = .yes :=
  review_iff check_e7605cb52c4c_50 e
example : tests check_e7605cb52c4c_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
