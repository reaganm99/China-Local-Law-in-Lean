import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第四十五条（节选）　本市行政区域内保护区以外海域的海钓活动，市人民政府可以根据本市实际，参照本条例的规定执行。
可选行为记录
-/
def check_8ea69aa23dd1_45 : Rule :=
  ⟨"本市行政区域内保护区以外海域的海钓活动，市人民政府", "根据本市实际，参照本条例的规定执行", .ordinary⟩
theorem rule_8ea69aa23dd1_45 (e : Evidence) :
    (review check_8ea69aa23dd1_45 e = success check_8ea69aa23dd1_45.mode ↔
      e.scope check_8ea69aa23dd1_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8ea69aa23dd1_45 e = .yes ∧ e.actionRecord check_8ea69aa23dd1_45.action = .yes) ∧
    (review check_8ea69aa23dd1_45 e = .unused ↔
      e.scope check_8ea69aa23dd1_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8ea69aa23dd1_45 e, unused_iff check_8ea69aa23dd1_45 e⟩
example : tests check_8ea69aa23dd1_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十八条（节选）　立体绿化面积可以按规定折抵建设项目附属绿化用地。
可选行为记录
-/
def check_c4dc3e24eb88_18 : Rule :=
  ⟨"立体绿化面积", "按规定折抵建设项目附属绿化用地", .ordinary⟩
theorem rule_c4dc3e24eb88_18 (e : Evidence) :
    (review check_c4dc3e24eb88_18 e = success check_c4dc3e24eb88_18.mode ↔
      e.scope check_c4dc3e24eb88_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c4dc3e24eb88_18 e = .yes ∧ e.actionRecord check_c4dc3e24eb88_18.action = .yes) ∧
    (review check_c4dc3e24eb88_18 e = .unused ↔
      e.scope check_c4dc3e24eb88_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c4dc3e24eb88_18 e, unused_iff check_c4dc3e24eb88_18 e⟩
example : tests check_c4dc3e24eb88_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
