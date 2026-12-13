import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第十条（节选）　会议举行前可以组织代表研读讨论法规草案，征求代表的意见。
可选行为记录
-/
def check_6c7a4130b23d_10 : Rule :=
  ⟨"会议举行前", "组织代表研读讨论法规草案，征求代表的意见", .ordinary⟩
theorem rule_6c7a4130b23d_10 (e : Evidence) :
    (review check_6c7a4130b23d_10 e = success check_6c7a4130b23d_10.mode ↔
      e.scope check_6c7a4130b23d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6c7a4130b23d_10 e = .yes ∧ e.actionRecord check_6c7a4130b23d_10.action = .yes) ∧
    (review check_6c7a4130b23d_10 e = .unused ↔
      e.scope check_6c7a4130b23d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6c7a4130b23d_10 e, unused_iff check_6c7a4130b23d_10 e⟩
example : tests check_6c7a4130b23d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
