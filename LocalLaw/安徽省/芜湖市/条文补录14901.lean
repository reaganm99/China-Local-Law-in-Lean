import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第二十五条（节选）　市、县（市）区人民政府城市管理部门可以与同级公安、生态环境、住房和城乡建设、交通运输、自然资源和规划等部门建立联动机制，开展与建筑垃圾有关的协同管理和联合执法。
明示主体的整句选择办理
-/
def check_307eb7b3cb39_25 : Rule :=
  ⟨"市、县（市）区人民政府城市管理部门", "市、县（市）区人民政府城市管理部门", "", "与同级公安、生态环境、住房和城乡建设、交通运输、自然资源和规划等部门建立联动机制，开展与建筑垃圾有关的协同管理和联合执法", .choice⟩
theorem rule_307eb7b3cb39_25 (e : Evidence) :
    review check_307eb7b3cb39_25 e = outcome check_307eb7b3cb39_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_307eb7b3cb39_25.context = .yes ∧ e.party check_307eb7b3cb39_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_307eb7b3cb39_25.action = .yes ∧ qualification check_307eb7b3cb39_25 e = .yes :=
  review_iff check_307eb7b3cb39_25 e
example : tests check_307eb7b3cb39_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
