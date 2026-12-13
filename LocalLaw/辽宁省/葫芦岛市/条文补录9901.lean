import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七十二条（节选）　对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
可选行为记录
-/
def check_5d22049e413e_72 : Rule :=
  ⟨"对现行有效的地方性法规进行清理，", "采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案", .ordinary⟩
theorem rule_5d22049e413e_72 (e : Evidence) :
    (review check_5d22049e413e_72 e = success check_5d22049e413e_72.mode ↔
      e.scope check_5d22049e413e_72.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5d22049e413e_72 e = .yes ∧ e.actionRecord check_5d22049e413e_72.action = .yes) ∧
    (review check_5d22049e413e_72 e = .unused ↔
      e.scope check_5d22049e413e_72.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5d22049e413e_72 e, unused_iff check_5d22049e413e_72 e⟩
example : tests check_5d22049e413e_72 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
