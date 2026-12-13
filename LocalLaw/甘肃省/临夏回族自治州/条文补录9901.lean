import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第十八条（节选）　对个别综合性、全局性、专业性较强的法规案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_33bf3bc0a0e0_18 : Rule :=
  ⟨"对个别综合性、全局性、专业性较强的法规案，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_33bf3bc0a0e0_18 (e : Evidence) :
    (review check_33bf3bc0a0e0_18 e = success check_33bf3bc0a0e0_18.mode ↔
      e.scope check_33bf3bc0a0e0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_33bf3bc0a0e0_18 e = .yes ∧ e.actionRecord check_33bf3bc0a0e0_18.action = .yes) ∧
    (review check_33bf3bc0a0e0_18 e = .unused ↔
      e.scope check_33bf3bc0a0e0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_33bf3bc0a0e0_18 e, unused_iff check_33bf3bc0a0e0_18 e⟩
example : tests check_33bf3bc0a0e0_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
