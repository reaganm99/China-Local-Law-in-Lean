import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十九条（节选）　市、县人民政府市容环境卫生行政主管部门根据需要,可以将城市道路划分为一类城市道路、二类城市道路、三类城市道路，对环境卫生实行分类管理。
可选行为记录
-/
def check_e4c724de63d9_29 : Rule :=
  ⟨"市、县人民政府市容环境卫生行政主管部门根据需要,", "将城市道路划分为一类城市道路、二类城市道路、三类城市道路，对环境卫生实行分类管理", .ordinary⟩
theorem rule_e4c724de63d9_29 (e : Evidence) :
    (review check_e4c724de63d9_29 e = success check_e4c724de63d9_29.mode ↔
      e.scope check_e4c724de63d9_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e4c724de63d9_29 e = .yes ∧ e.actionRecord check_e4c724de63d9_29.action = .yes) ∧
    (review check_e4c724de63d9_29 e = .unused ↔
      e.scope check_e4c724de63d9_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e4c724de63d9_29 e, unused_iff check_e4c724de63d9_29 e⟩
example : tests check_e4c724de63d9_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
