import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十九条（节选）　由市人民政府提请审议的法规案，根据需要，有关专门委员会和常务委员会有关工作机构可以通过提前参与起草或者听取有关草案起草情况的汇报，督促起草工作按期完成。
可选行为记录
-/
def check_88a1a68cbcbc_19 : Rule :=
  ⟨"由市人民政府提请审议的法规案，根据需要，有关专门委员会和常务委员会有关工作机构", "通过提前参与起草或者听取有关草案起草情况的汇报，督促起草工作按期完成", .ordinary⟩
theorem rule_88a1a68cbcbc_19 (e : Evidence) :
    (review check_88a1a68cbcbc_19 e = success check_88a1a68cbcbc_19.mode ↔
      e.scope check_88a1a68cbcbc_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_88a1a68cbcbc_19 e = .yes ∧ e.actionRecord check_88a1a68cbcbc_19.action = .yes) ∧
    (review check_88a1a68cbcbc_19 e = .unused ↔
      e.scope check_88a1a68cbcbc_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_88a1a68cbcbc_19 e, unused_iff check_88a1a68cbcbc_19 e⟩
example : tests check_88a1a68cbcbc_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
