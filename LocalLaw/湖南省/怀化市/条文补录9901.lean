import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第十七条（节选）　非柑橘主产区人民政府可以根据产业发展需要，参照本规定关于柑橘主产区的相关规定，做好柑橘产业发展工作。
可选行为记录
-/
def check_a863abc8dabb_17 : Rule :=
  ⟨"非柑橘主产区人民政府", "根据产业发展需要，参照本规定关于柑橘主产区的相关规定，做好柑橘产业发展工作", .ordinary⟩
theorem rule_a863abc8dabb_17 (e : Evidence) :
    (review check_a863abc8dabb_17 e = success check_a863abc8dabb_17.mode ↔
      e.scope check_a863abc8dabb_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a863abc8dabb_17 e = .yes ∧ e.actionRecord check_a863abc8dabb_17.action = .yes) ∧
    (review check_a863abc8dabb_17 e = .unused ↔
      e.scope check_a863abc8dabb_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a863abc8dabb_17 e, unused_iff check_a863abc8dabb_17 e⟩
example : tests check_a863abc8dabb_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
