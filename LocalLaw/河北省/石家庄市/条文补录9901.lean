import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十五条（节选）　利用存量房产、土地资源发展国家支持产业、行业的，在符合国土空间规划并且不改变用地主体的条件下，可以享受五年内按原用途、原权利类型使用土地过渡期政策。
可选行为记录
-/
def check_f15c3b689913_35 : Rule :=
  ⟨"利用存量房产、土地资源发展国家支持产业、行业的，在符合国土空间规划并且不改变用地主体的条件下，", "享受五年内按原用途、原权利类型使用土地过渡期政策", .ordinary⟩
theorem rule_f15c3b689913_35 (e : Evidence) :
    (review check_f15c3b689913_35 e = success check_f15c3b689913_35.mode ↔
      e.scope check_f15c3b689913_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f15c3b689913_35 e = .yes ∧ e.actionRecord check_f15c3b689913_35.action = .yes) ∧
    (review check_f15c3b689913_35 e = .unused ↔
      e.scope check_f15c3b689913_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f15c3b689913_35 e, unused_iff check_f15c3b689913_35 e⟩
example : tests check_f15c3b689913_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
