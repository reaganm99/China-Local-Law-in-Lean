import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十八条（节选）　生活垃圾的具体分类标准，可以根据经济社会发展水平、生活垃圾特性和处置利用需要予以细化。
可选行为记录
-/
def check_31ab88d00845_18 : Rule :=
  ⟨"生活垃圾的具体分类标准，", "根据经济社会发展水平、生活垃圾特性和处置利用需要予以细化", .ordinary⟩
theorem rule_31ab88d00845_18 (e : Evidence) :
    (review check_31ab88d00845_18 e = success check_31ab88d00845_18.mode ↔
      e.scope check_31ab88d00845_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_31ab88d00845_18 e = .yes ∧ e.actionRecord check_31ab88d00845_18.action = .yes) ∧
    (review check_31ab88d00845_18 e = .unused ↔
      e.scope check_31ab88d00845_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_31ab88d00845_18 e, unused_iff check_31ab88d00845_18 e⟩
example : tests check_31ab88d00845_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
