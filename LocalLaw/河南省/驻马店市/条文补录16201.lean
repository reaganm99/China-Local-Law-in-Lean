import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第五条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、园林绿化等部门按照各自职责做好市政设施管理的相关工作。
分句明示机构与承办事项
-/
def check_6bfc63f50cca_5 : Rule :=
  ⟨"发展改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、园林绿化等部门", "按照各自职责做好市政设施管理的相关工作", .responsible⟩
theorem rule_6bfc63f50cca_5 (e : Evidence) :
    review check_6bfc63f50cca_5 e = finding check_6bfc63f50cca_5.role true ↔ e.sameCase = true ∧
    e.identity check_6bfc63f50cca_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bfc63f50cca_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bfc63f50cca_5.office check_6bfc63f50cca_5.remit = .yes :=
  seen_iff check_6bfc63f50cca_5 e
example : tests check_6bfc63f50cca_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
