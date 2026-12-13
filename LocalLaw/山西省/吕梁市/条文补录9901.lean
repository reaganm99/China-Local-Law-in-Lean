import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第二十九条（节选）　市人民政府根据工作需要，可以依照本条例制定碛口古镇保护实施办法。
可选行为记录
-/
def check_f835dac31e6c_29 : Rule :=
  ⟨"市人民政府根据工作需要，", "依照本条例制定碛口古镇保护实施办法", .ordinary⟩
theorem rule_f835dac31e6c_29 (e : Evidence) :
    (review check_f835dac31e6c_29 e = success check_f835dac31e6c_29.mode ↔
      e.scope check_f835dac31e6c_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f835dac31e6c_29 e = .yes ∧ e.actionRecord check_f835dac31e6c_29.action = .yes) ∧
    (review check_f835dac31e6c_29 e = .unused ↔
      e.scope check_f835dac31e6c_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f835dac31e6c_29 e, unused_iff check_f835dac31e6c_29 e⟩
example : tests check_f835dac31e6c_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
