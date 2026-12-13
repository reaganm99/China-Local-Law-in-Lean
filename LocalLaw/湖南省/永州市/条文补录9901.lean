import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第二十六条（节选）　树龄在八十年以上不满一百年的树木，作为古树后备资源，可以参照本条例保护。
可选行为记录
-/
def check_73df2149e8f0_26 : Rule :=
  ⟨"树龄在八十年以上不满一百年的树木，作为古树后备资源，", "参照本条例保护", .ordinary⟩
theorem rule_73df2149e8f0_26 (e : Evidence) :
    (review check_73df2149e8f0_26 e = success check_73df2149e8f0_26.mode ↔
      e.scope check_73df2149e8f0_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_73df2149e8f0_26 e = .yes ∧ e.actionRecord check_73df2149e8f0_26.action = .yes) ∧
    (review check_73df2149e8f0_26 e = .unused ↔
      e.scope check_73df2149e8f0_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_73df2149e8f0_26 e, unused_iff check_73df2149e8f0_26 e⟩
example : tests check_73df2149e8f0_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
