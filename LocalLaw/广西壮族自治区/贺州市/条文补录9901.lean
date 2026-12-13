import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第三十五条（节选）　在非繁忙路段可以根据停车需求适当施划免费道路停车泊位。
可选行为记录
-/
def check_ba7e7447f6be_35 : Rule :=
  ⟨"在非繁忙路段", "根据停车需求适当施划免费道路停车泊位", .ordinary⟩
theorem rule_ba7e7447f6be_35 (e : Evidence) :
    (review check_ba7e7447f6be_35 e = success check_ba7e7447f6be_35.mode ↔
      e.scope check_ba7e7447f6be_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ba7e7447f6be_35 e = .yes ∧ e.actionRecord check_ba7e7447f6be_35.action = .yes) ∧
    (review check_ba7e7447f6be_35 e = .unused ↔
      e.scope check_ba7e7447f6be_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ba7e7447f6be_35 e, unused_iff check_ba7e7447f6be_35 e⟩
example : tests check_ba7e7447f6be_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
