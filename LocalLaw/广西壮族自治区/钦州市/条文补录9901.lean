import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第二十五条（节选）　鼓励、支持责任单位对本单位人员进行个人绩效考评，可以纳入个人年度考核内容，作为确定年度考核等次的重要参考。
可选行为记录
-/
def check_92d9d18e5196_25 : Rule :=
  ⟨"鼓励、支持责任单位对本单位人员进行个人绩效考评，", "纳入个人年度考核内容，作为确定年度考核等次的重要参考", .ordinary⟩
theorem rule_92d9d18e5196_25 (e : Evidence) :
    (review check_92d9d18e5196_25 e = success check_92d9d18e5196_25.mode ↔
      e.scope check_92d9d18e5196_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_92d9d18e5196_25 e = .yes ∧ e.actionRecord check_92d9d18e5196_25.action = .yes) ∧
    (review check_92d9d18e5196_25 e = .unused ↔
      e.scope check_92d9d18e5196_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_92d9d18e5196_25 e, unused_iff check_92d9d18e5196_25 e⟩
example : tests check_92d9d18e5196_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
