import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十九条（节选）　综合性、基础性、全局性的地方性法规草案，可以由市人民代表大会有关专门委员会或者常务委员会工作机构组织起草。
可选行为记录
-/
def check_463c8cd5aa99_29 : Rule :=
  ⟨"综合性、基础性、全局性的地方性法规草案，", "由市人民代表大会有关专门委员会或者常务委员会工作机构组织起草", .ordinary⟩
theorem rule_463c8cd5aa99_29 (e : Evidence) :
    (review check_463c8cd5aa99_29 e = success check_463c8cd5aa99_29.mode ↔
      e.scope check_463c8cd5aa99_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_463c8cd5aa99_29 e = .yes ∧ e.actionRecord check_463c8cd5aa99_29.action = .yes) ∧
    (review check_463c8cd5aa99_29 e = .unused ↔
      e.scope check_463c8cd5aa99_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_463c8cd5aa99_29 e, unused_iff check_463c8cd5aa99_29 e⟩
example : tests check_463c8cd5aa99_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十八条（节选）　分中心可以在政务服务中心设立综合受理窗口或者委托政务服务中心集中受理。
可选行为记录
-/
def check_e2b28ad575cd_28 : Rule :=
  ⟨"分中心", "在政务服务中心设立综合受理窗口或者委托政务服务中心集中受理", .ordinary⟩
theorem rule_e2b28ad575cd_28 (e : Evidence) :
    (review check_e2b28ad575cd_28 e = success check_e2b28ad575cd_28.mode ↔
      e.scope check_e2b28ad575cd_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2b28ad575cd_28 e = .yes ∧ e.actionRecord check_e2b28ad575cd_28.action = .yes) ∧
    (review check_e2b28ad575cd_28 e = .unused ↔
      e.scope check_e2b28ad575cd_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2b28ad575cd_28 e, unused_iff check_e2b28ad575cd_28 e⟩
example : tests check_e2b28ad575cd_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
