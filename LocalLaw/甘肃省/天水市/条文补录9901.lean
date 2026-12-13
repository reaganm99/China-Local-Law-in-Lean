import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十九条（节选）　综合性、全局性、基础性的重要地方性法规草案，可以由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草。
可选行为记录
-/
def check_ff11cf0aafc1_19 : Rule :=
  ⟨"综合性、全局性、基础性的重要地方性法规草案，", "由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草", .ordinary⟩
theorem rule_ff11cf0aafc1_19 (e : Evidence) :
    (review check_ff11cf0aafc1_19 e = success check_ff11cf0aafc1_19.mode ↔
      e.scope check_ff11cf0aafc1_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ff11cf0aafc1_19 e = .yes ∧ e.actionRecord check_ff11cf0aafc1_19.action = .yes) ∧
    (review check_ff11cf0aafc1_19 e = .unused ↔
      e.scope check_ff11cf0aafc1_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ff11cf0aafc1_19 e, unused_iff check_ff11cf0aafc1_19 e⟩
example : tests check_ff11cf0aafc1_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
