import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十条（节选）　综合性的、经济社会发展急需的或者人民群众特别关注的地方性法规草案，可以由主任会议决定交由有关的专门委员会或者常务委员会工作机构组织起草。
可选行为记录
-/
def check_bf0f55f0c6b3_20 : Rule :=
  ⟨"综合性的、经济社会发展急需的或者人民群众特别关注的地方性法规草案，", "由主任会议决定交由有关的专门委员会或者常务委员会工作机构组织起草", .ordinary⟩
theorem rule_bf0f55f0c6b3_20 (e : Evidence) :
    (review check_bf0f55f0c6b3_20 e = success check_bf0f55f0c6b3_20.mode ↔
      e.scope check_bf0f55f0c6b3_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bf0f55f0c6b3_20 e = .yes ∧ e.actionRecord check_bf0f55f0c6b3_20.action = .yes) ∧
    (review check_bf0f55f0c6b3_20 e = .unused ↔
      e.scope check_bf0f55f0c6b3_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bf0f55f0c6b3_20 e, unused_iff check_bf0f55f0c6b3_20 e⟩
example : tests check_bf0f55f0c6b3_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
