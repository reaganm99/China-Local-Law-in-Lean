import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第二十七条（节选）　公园所在地公安机关可以根据公园规模及容量设置警务室或者流动警务站（车），负责辖区内公园的日常治安管理，及时制止、查处公园内违反治安管理规定的违法行为。
同一事项的主体范围与选择办理
-/
def check_88088082a1b0_27 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公园所在地公安机关", "", "根据公园规模及容量设置警务室或者流动警务站（车），负责辖区内公园的日常治安管理，及时制止、查处公园内违反治安管理规定的违法行为", .choice⟩
theorem rule_88088082a1b0_27 (e : Evidence) :
    review check_88088082a1b0_27 e = outcome check_88088082a1b0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_88088082a1b0_27.context = .yes ∧ e.party check_88088082a1b0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88088082a1b0_27.action = .yes ∧ qualification check_88088082a1b0_27 e = .yes :=
  review_iff check_88088082a1b0_27 e
example : tests check_88088082a1b0_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
