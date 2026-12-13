import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十六条（节选）　列入常务委员会会议议程，调整事项较为单一或者部分修改的法规案，各方面意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_f014f29b09b3_36 : Rule :=
  ⟨"列入常务委员会会议议程，调整事项较为单一或者部分修改的法规案，各方面意见比较一致的，或者遇有紧急情形的，也", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_f014f29b09b3_36 (e : Evidence) :
    (review check_f014f29b09b3_36 e = success check_f014f29b09b3_36.mode ↔
      e.scope check_f014f29b09b3_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f014f29b09b3_36 e = .yes ∧ e.actionRecord check_f014f29b09b3_36.action = .yes) ∧
    (review check_f014f29b09b3_36 e = .unused ↔
      e.scope check_f014f29b09b3_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f014f29b09b3_36 e, unused_iff check_f014f29b09b3_36 e⟩
example : tests check_f014f29b09b3_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十一条（节选）　地方性法规的类别名称可以称条例、规定、办法、规则等。
可选行为记录
-/
def check_f014f29b09b3_51 : Rule :=
  ⟨"地方性法规的类别名称", "称条例、规定、办法、规则等", .ordinary⟩
theorem rule_f014f29b09b3_51 (e : Evidence) :
    (review check_f014f29b09b3_51 e = success check_f014f29b09b3_51.mode ↔
      e.scope check_f014f29b09b3_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f014f29b09b3_51 e = .yes ∧ e.actionRecord check_f014f29b09b3_51.action = .yes) ∧
    (review check_f014f29b09b3_51 e = .unused ↔
      e.scope check_f014f29b09b3_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f014f29b09b3_51 e, unused_iff check_f014f29b09b3_51 e⟩
example : tests check_f014f29b09b3_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
