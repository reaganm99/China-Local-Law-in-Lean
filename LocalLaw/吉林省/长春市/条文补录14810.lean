import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第十八条（节选）　知识产权管理部门根据办案需要，可以在全省知识产权行政保护技术调查官信息库中选择技术调查官，为调查专业技术性较强的知识产权案件或者进行电子数据取证提供技术支持。
可选行为记录
-/
def check_1aab154be14b_18 : Rule :=
  ⟨"知识产权管理部门根据办案需要，", "在全省知识产权行政保护技术调查官信息库中选择技术调查官，为调查专业技术性较强的知识产权案件或者进行电子数据取证提供技术支持", .ordinary⟩
theorem rule_1aab154be14b_18 (e : Evidence) :
    (review check_1aab154be14b_18 e = success check_1aab154be14b_18.mode ↔
      e.scope check_1aab154be14b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1aab154be14b_18 e = .yes ∧ e.actionRecord check_1aab154be14b_18.action = .yes) ∧
    (review check_1aab154be14b_18 e = .unused ↔
      e.scope check_1aab154be14b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1aab154be14b_18 e, unused_iff check_1aab154be14b_18 e⟩
example : tests check_1aab154be14b_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
