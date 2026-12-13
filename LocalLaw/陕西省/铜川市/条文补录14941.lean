import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第七条（节选）　城市供水主管部门依据城市供水专项规划，统筹城市公共供水管网建设，依法确定二次供水设施的设置。
明示公共机构与工作事项核对
-/
def check_08fe3243240e_7 : Rule :=
  ⟨"城市供水主管部门", "依据城市供水专项规划，统筹城市公共供水管网建设，依法确定二次供水设施的设置", .responsible⟩
theorem rule_08fe3243240e_7 (e : Evidence) :
    review check_08fe3243240e_7 e = finding check_08fe3243240e_7.role true ↔ e.sameCase = true ∧
    e.identity check_08fe3243240e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_08fe3243240e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_08fe3243240e_7.office check_08fe3243240e_7.remit = .yes :=
  seen_iff check_08fe3243240e_7 e
example : tests check_08fe3243240e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第五条（节选）　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
明示公共机构与工作事项核对
-/
def check_b3e9e3a88205_5 : Rule :=
  ⟨"生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则", .responsible⟩
theorem rule_b3e9e3a88205_5 (e : Evidence) :
    review check_b3e9e3a88205_5 e = finding check_b3e9e3a88205_5.role true ↔ e.sameCase = true ∧
    e.identity check_b3e9e3a88205_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3e9e3a88205_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3e9e3a88205_5.office check_b3e9e3a88205_5.remit = .yes :=
  seen_iff check_b3e9e3a88205_5 e
example : tests check_b3e9e3a88205_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
