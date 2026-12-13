import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第十八条（节选）　村民委员会可以依法召集村民会议制定或者修改村民自治章程、村规民约，并报乡镇人民政府备案。
可选行为记录
-/
def check_a6cc13ee45bf_18 : Rule :=
  ⟨"村民委员会", "依法召集村民会议制定或者修改村民自治章程、村规民约，并报乡镇人民政府备案", .ordinary⟩
theorem rule_a6cc13ee45bf_18 (e : Evidence) :
    (review check_a6cc13ee45bf_18 e = success check_a6cc13ee45bf_18.mode ↔
      e.scope check_a6cc13ee45bf_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a6cc13ee45bf_18 e = .yes ∧ e.actionRecord check_a6cc13ee45bf_18.action = .yes) ∧
    (review check_a6cc13ee45bf_18 e = .unused ↔
      e.scope check_a6cc13ee45bf_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a6cc13ee45bf_18 e, unused_iff check_a6cc13ee45bf_18 e⟩
example : tests check_a6cc13ee45bf_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十三条（节选）　轨道交通建设用地使用权依法可以在土地的地表、地上或者地下分别设立。
可选行为记录
-/
def check_2472ad7ec116_13 : Rule :=
  ⟨"轨道交通建设用地使用权依法", "在土地的地表、地上或者地下分别设立", .ordinary⟩
theorem rule_2472ad7ec116_13 (e : Evidence) :
    (review check_2472ad7ec116_13 e = success check_2472ad7ec116_13.mode ↔
      e.scope check_2472ad7ec116_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2472ad7ec116_13 e = .yes ∧ e.actionRecord check_2472ad7ec116_13.action = .yes) ∧
    (review check_2472ad7ec116_13 e = .unused ↔
      e.scope check_2472ad7ec116_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2472ad7ec116_13 e, unused_iff check_2472ad7ec116_13 e⟩
example : tests check_2472ad7ec116_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
