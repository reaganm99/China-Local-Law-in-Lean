import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第六条（节选）　城市管理综合执法部门根据工作需要，经同级人民政府批准，可以在建制镇人民政府或者街道办事处派驻城管执法机构，负责本辖区城市管理综合执法工作。
可选行为记录
-/
def check_8915c30b0427_6 : Rule :=
  ⟨"城市管理综合执法部门根据工作需要，经同级人民政府批准，", "在建制镇人民政府或者街道办事处派驻城管执法机构，负责本辖区城市管理综合执法工作", .ordinary⟩
theorem rule_8915c30b0427_6 (e : Evidence) :
    (review check_8915c30b0427_6 e = success check_8915c30b0427_6.mode ↔
      e.scope check_8915c30b0427_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8915c30b0427_6 e = .yes ∧ e.actionRecord check_8915c30b0427_6.action = .yes) ∧
    (review check_8915c30b0427_6 e = .unused ↔
      e.scope check_8915c30b0427_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8915c30b0427_6 e, unused_iff check_8915c30b0427_6 e⟩
example : tests check_8915c30b0427_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
