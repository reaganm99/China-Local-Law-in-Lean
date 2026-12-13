import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十三条（节选）　社会信用主体可以通过声明、自愿注册、自主申报等形式，向市公共信用信息平台提供自身的市场信用信息，并保证信用信息的合法、真实、准确。
可选行为记录
-/
def check_c3f7e276aea0_13 : Rule :=
  ⟨"社会信用主体", "通过声明、自愿注册、自主申报等形式，向市公共信用信息平台提供自身的市场信用信息，并保证信用信息的合法、真实、准确", .ordinary⟩
theorem rule_c3f7e276aea0_13 (e : Evidence) :
    (review check_c3f7e276aea0_13 e = success check_c3f7e276aea0_13.mode ↔
      e.scope check_c3f7e276aea0_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c3f7e276aea0_13 e = .yes ∧ e.actionRecord check_c3f7e276aea0_13.action = .yes) ∧
    (review check_c3f7e276aea0_13 e = .unused ↔
      e.scope check_c3f7e276aea0_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c3f7e276aea0_13 e, unused_iff check_c3f7e276aea0_13 e⟩
example : tests check_c3f7e276aea0_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
