import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十七条（节选）　革命旧址保护利用总体规划可以根据革命旧址保护利用需要，按照程序予以修订。
可选行为记录
-/
def check_424ec1f04578_17 : Rule :=
  ⟨"革命旧址保护利用总体规划", "根据革命旧址保护利用需要，按照程序予以修订", .ordinary⟩
theorem rule_424ec1f04578_17 (e : Evidence) :
    (review check_424ec1f04578_17 e = success check_424ec1f04578_17.mode ↔
      e.scope check_424ec1f04578_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_424ec1f04578_17 e = .yes ∧ e.actionRecord check_424ec1f04578_17.action = .yes) ∧
    (review check_424ec1f04578_17 e = .unused ↔
      e.scope check_424ec1f04578_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_424ec1f04578_17 e, unused_iff check_424ec1f04578_17 e⟩
example : tests check_424ec1f04578_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
