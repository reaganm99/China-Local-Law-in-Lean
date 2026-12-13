import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第十七条（节选）　孔目江流域饮用水水源保护区分为一级保护区和二级保护区，可以在饮用水水源保护区外围划定一定的区域作为准保护区。
可选行为记录
-/
def check_44f06a5d86ea_17 : Rule :=
  ⟨"孔目江流域饮用水水源保护区分为一级保护区和二级保护区，", "在饮用水水源保护区外围划定一定的区域作为准保护区", .ordinary⟩
theorem rule_44f06a5d86ea_17 (e : Evidence) :
    (review check_44f06a5d86ea_17 e = success check_44f06a5d86ea_17.mode ↔
      e.scope check_44f06a5d86ea_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_44f06a5d86ea_17 e = .yes ∧ e.actionRecord check_44f06a5d86ea_17.action = .yes) ∧
    (review check_44f06a5d86ea_17 e = .unused ↔
      e.scope check_44f06a5d86ea_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_44f06a5d86ea_17 e, unused_iff check_44f06a5d86ea_17 e⟩
example : tests check_44f06a5d86ea_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十二条（节选）　综合性、全局性、基础性的重要地方性法规草案，可以由有关的专门委员会或者常务委员会工作机构组织起草。
可选行为记录
-/
def check_f74f5f7998ea_12 : Rule :=
  ⟨"综合性、全局性、基础性的重要地方性法规草案，", "由有关的专门委员会或者常务委员会工作机构组织起草", .ordinary⟩
theorem rule_f74f5f7998ea_12 (e : Evidence) :
    (review check_f74f5f7998ea_12 e = success check_f74f5f7998ea_12.mode ↔
      e.scope check_f74f5f7998ea_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f74f5f7998ea_12 e = .yes ∧ e.actionRecord check_f74f5f7998ea_12.action = .yes) ∧
    (review check_f74f5f7998ea_12 e = .unused ↔
      e.scope check_f74f5f7998ea_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f74f5f7998ea_12 e, unused_iff check_f74f5f7998ea_12 e⟩
example : tests check_f74f5f7998ea_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
