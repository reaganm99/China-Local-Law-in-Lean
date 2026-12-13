import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四条（节选）　发展改革、教育、科技、工业和信息化、民政、财政、人力资源和社会保障、农业农村、商务、文化和旅游、卫生健康、市场监督管理、医疗保障、林业和草原、药品监督管理、知识产权等部门在各自职责范围内，负责与中医药管理有关的工作。
同一办理主体的机构身份与职责记录
-/
def check_83c1cf6cfbdb_4 : Rule :=
  ⟨"发展改革、教育、科技、工业和信息化、民政、财政、人力资源和社会保障、农业农村、商务、文化和旅游、卫生健康、市场监督管理、医疗保障、林业和草原、药品监督管理、知识产权等部门", "与中医药管理有关的工作", .responsible⟩
theorem rule_83c1cf6cfbdb_4 (e : Evidence) :
    review check_83c1cf6cfbdb_4 e = finding check_83c1cf6cfbdb_4.role true ↔ e.sameCase = true ∧
    e.identity check_83c1cf6cfbdb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83c1cf6cfbdb_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83c1cf6cfbdb_4.office check_83c1cf6cfbdb_4.remit = .yes :=
  seen_iff check_83c1cf6cfbdb_4 e
example : tests check_83c1cf6cfbdb_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第五条（节选）　其他有关部门在各自的职责范围内负责禁毒相关工作。
同一办理主体的机构身份与职责记录
-/
def check_cb6b65fc9be5_5 : Rule :=
  ⟨"其他有关部门", "禁毒相关工作", .responsible⟩
theorem rule_cb6b65fc9be5_5 (e : Evidence) :
    review check_cb6b65fc9be5_5 e = finding check_cb6b65fc9be5_5.role true ↔ e.sameCase = true ∧
    e.identity check_cb6b65fc9be5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb6b65fc9be5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb6b65fc9be5_5.office check_cb6b65fc9be5_5.remit = .yes :=
  seen_iff check_cb6b65fc9be5_5 e
example : tests check_cb6b65fc9be5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
