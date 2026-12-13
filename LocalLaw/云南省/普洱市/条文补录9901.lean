import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第三条（节选）　栽培型古茶树由市林业行政部门组织专家鉴定后予以确认并向社会公布，也可以由所有者向市林业行政部门提出申请后进行认定。
可选行为记录
-/
def check_c20b556d0919_3 : Rule :=
  ⟨"栽培型古茶树由市林业行政部门组织专家鉴定后予以确认并向社会公布，也", "由所有者向市林业行政部门提出申请后进行认定", .ordinary⟩
theorem rule_c20b556d0919_3 (e : Evidence) :
    (review check_c20b556d0919_3 e = success check_c20b556d0919_3.mode ↔
      e.scope check_c20b556d0919_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c20b556d0919_3 e = .yes ∧ e.actionRecord check_c20b556d0919_3.action = .yes) ∧
    (review check_c20b556d0919_3 e = .unused ↔
      e.scope check_c20b556d0919_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c20b556d0919_3 e, unused_iff check_c20b556d0919_3 e⟩
example : tests check_c20b556d0919_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
