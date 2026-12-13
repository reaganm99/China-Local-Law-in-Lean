import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十一条（节选）　利用财政资金设立的科研项目，承担项目人员的人力资源成本费用可以从项目经费中支出。
可选行为记录
-/
def check_cc1e4a14e134_41 : Rule :=
  ⟨"利用财政资金设立的科研项目，承担项目人员的人力资源成本费用", "从项目经费中支出", .ordinary⟩
theorem rule_cc1e4a14e134_41 (e : Evidence) :
    (review check_cc1e4a14e134_41 e = success check_cc1e4a14e134_41.mode ↔
      e.scope check_cc1e4a14e134_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cc1e4a14e134_41 e = .yes ∧ e.actionRecord check_cc1e4a14e134_41.action = .yes) ∧
    (review check_cc1e4a14e134_41 e = .unused ↔
      e.scope check_cc1e4a14e134_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cc1e4a14e134_41 e, unused_iff check_cc1e4a14e134_41 e⟩
example : tests check_cc1e4a14e134_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十六条（节选）　鼓励有条件的机关、企业、事业单位可以将专用停车场在非工作时间向社会开放，实行错时共享停车。
可选行为记录
-/
def check_f0c272dc9683_16 : Rule :=
  ⟨"鼓励有条件的机关、企业、事业单位", "将专用停车场在非工作时间向社会开放，实行错时共享停车", .ordinary⟩
theorem rule_f0c272dc9683_16 (e : Evidence) :
    (review check_f0c272dc9683_16 e = success check_f0c272dc9683_16.mode ↔
      e.scope check_f0c272dc9683_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f0c272dc9683_16 e = .yes ∧ e.actionRecord check_f0c272dc9683_16.action = .yes) ∧
    (review check_f0c272dc9683_16 e = .unused ↔
      e.scope check_f0c272dc9683_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f0c272dc9683_16 e, unused_iff check_f0c272dc9683_16 e⟩
example : tests check_f0c272dc9683_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
