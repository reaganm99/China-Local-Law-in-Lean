import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十七条（节选）　国家机关、政党、人民团体、企业事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、黑龙江省地方性法规相抵触，或者与本市相关地方性法规不协调，与改革发展要求不相符，与实际情况不适应的，可以向市人民代表大会及其常务委员会提出修改或者废止的意见和建议。
可选行为记录
-/
def check_e95efa563557_57 : Rule :=
  ⟨"国家机关、政党、人民团体、企业事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、黑龙江省地方性法规相抵触，或者与本市相关地方性法规不协调，与改革发展要求不相符，与实际情况不适应的，", "向市人民代表大会及其常务委员会提出修改或者废止的意见和建议", .ordinary⟩
theorem rule_e95efa563557_57 (e : Evidence) :
    (review check_e95efa563557_57 e = success check_e95efa563557_57.mode ↔
      e.scope check_e95efa563557_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e95efa563557_57 e = .yes ∧ e.actionRecord check_e95efa563557_57.action = .yes) ∧
    (review check_e95efa563557_57 e = .unused ↔
      e.scope check_e95efa563557_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e95efa563557_57 e, unused_iff check_e95efa563557_57 e⟩
example : tests check_e95efa563557_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
