import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十三条（节选）　当事人之间发生符合《中华人民共和国仲裁法》的合同纠纷或者其他财产权益纠纷，可以向依法登记设立的仲裁机构申请仲裁。
可选行为记录
-/
def check_4a84919ae7a7_23 : Rule :=
  ⟨"当事人之间发生符合《中华人民共和国仲裁法》的合同纠纷或者其他财产权益纠纷，", "向依法登记设立的仲裁机构申请仲裁", .ordinary⟩
theorem rule_4a84919ae7a7_23 (e : Evidence) :
    (review check_4a84919ae7a7_23 e = success check_4a84919ae7a7_23.mode ↔
      e.scope check_4a84919ae7a7_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4a84919ae7a7_23 e = .yes ∧ e.actionRecord check_4a84919ae7a7_23.action = .yes) ∧
    (review check_4a84919ae7a7_23 e = .unused ↔
      e.scope check_4a84919ae7a7_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4a84919ae7a7_23 e, unused_iff check_4a84919ae7a7_23 e⟩
example : tests check_4a84919ae7a7_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
