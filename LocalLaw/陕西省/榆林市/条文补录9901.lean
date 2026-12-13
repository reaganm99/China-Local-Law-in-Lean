import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十五条（节选）　调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致的，或者遇有紧急情况的，可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_ddab9aed31ca_25 : Rule :=
  ⟨"调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致的，或者遇有紧急情况的，", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_ddab9aed31ca_25 (e : Evidence) :
    (review check_ddab9aed31ca_25 e = success check_ddab9aed31ca_25.mode ↔
      e.scope check_ddab9aed31ca_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ddab9aed31ca_25 e = .yes ∧ e.actionRecord check_ddab9aed31ca_25.action = .yes) ∧
    (review check_ddab9aed31ca_25 e = .unused ↔
      e.scope check_ddab9aed31ca_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ddab9aed31ca_25 e, unused_iff check_ddab9aed31ca_25 e⟩
example : tests check_ddab9aed31ca_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
