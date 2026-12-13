import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十一条（节选）　市、县人民政府公安机关交通管理部门可以会同城市管理、住房城乡建设等主管部门划定时段性道路停车泊位，设置警示标志，规定停放时间。
明示主体的整句选择办理
-/
def check_73ed7a73f7ae_11 : Rule :=
  ⟨"市、县人民政府公安机关交通管理部门", "市、县人民政府公安机关交通管理部门", "", "会同城市管理、住房城乡建设等主管部门划定时段性道路停车泊位，设置警示标志，规定停放时间", .choice⟩
theorem rule_73ed7a73f7ae_11 (e : Evidence) :
    review check_73ed7a73f7ae_11 e = outcome check_73ed7a73f7ae_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_73ed7a73f7ae_11.context = .yes ∧ e.party check_73ed7a73f7ae_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73ed7a73f7ae_11.action = .yes ∧ qualification check_73ed7a73f7ae_11 e = .yes :=
  review_iff check_73ed7a73f7ae_11 e
example : tests check_73ed7a73f7ae_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
