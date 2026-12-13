import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第十条（节选）　砀山酥梨生产经营者可以依法通过租赁、转包等土地经营权流转方式，适度规模化种植砀山酥梨。
可选行为记录
-/
def check_e0b3d5aa808d_10 : Rule :=
  ⟨"砀山酥梨生产经营者", "依法通过租赁、转包等土地经营权流转方式，适度规模化种植砀山酥梨", .ordinary⟩
theorem rule_e0b3d5aa808d_10 (e : Evidence) :
    (review check_e0b3d5aa808d_10 e = success check_e0b3d5aa808d_10.mode ↔
      e.scope check_e0b3d5aa808d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0b3d5aa808d_10 e = .yes ∧ e.actionRecord check_e0b3d5aa808d_10.action = .yes) ∧
    (review check_e0b3d5aa808d_10 e = .unused ↔
      e.scope check_e0b3d5aa808d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0b3d5aa808d_10 e, unused_iff check_e0b3d5aa808d_10 e⟩
example : tests check_e0b3d5aa808d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十四条（节选）　乡镇人民政府可以采取在乡镇设监管员、以行政村为管理网格设管理员的方式，对高标准农田建设工程进行管护。
可选行为记录
-/
def check_0245da39adc3_14 : Rule :=
  ⟨"乡镇人民政府", "采取在乡镇设监管员、以行政村为管理网格设管理员的方式，对高标准农田建设工程进行管护", .ordinary⟩
theorem rule_0245da39adc3_14 (e : Evidence) :
    (review check_0245da39adc3_14 e = success check_0245da39adc3_14.mode ↔
      e.scope check_0245da39adc3_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0245da39adc3_14 e = .yes ∧ e.actionRecord check_0245da39adc3_14.action = .yes) ∧
    (review check_0245da39adc3_14 e = .unused ↔
      e.scope check_0245da39adc3_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0245da39adc3_14 e, unused_iff check_0245da39adc3_14 e⟩
example : tests check_0245da39adc3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
