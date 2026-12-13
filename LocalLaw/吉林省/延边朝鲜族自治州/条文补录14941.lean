import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第七条（节选）　州、县（市）人民政府应急管理部门依法对本行政区域内安全生产工作实施综合监督管理，指导协调、监督检查、巡查考核本级人民政府有关部门和下级人民政府的安全生产工作。
明示公共机构与工作事项核对
-/
def check_485532ed9ccc_7 : Rule :=
  ⟨"州、县（市）人民政府应急管理部门", "依法对本行政区域内安全生产工作实施综合监督管理，指导协调、监督检查、巡查考核本级人民政府有关部门和下级人民政府的安全生产工作", .responsible⟩
theorem rule_485532ed9ccc_7 (e : Evidence) :
    review check_485532ed9ccc_7 e = finding check_485532ed9ccc_7.role true ↔ e.sameCase = true ∧
    e.identity check_485532ed9ccc_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_485532ed9ccc_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_485532ed9ccc_7.office check_485532ed9ccc_7.remit = .yes :=
  seen_iff check_485532ed9ccc_7 e
example : tests check_485532ed9ccc_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第九条（节选）　州、县（市）人民政府鼓励和支持安全生产科学技术研究和安全生产先进技术的推广应用，提高安全生产水平。
明示公共机构与工作事项核对
-/
def check_485532ed9ccc_9 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励和支持安全生产科学技术研究和安全生产先进技术的推广应用，提高安全生产水平", .responsible⟩
theorem rule_485532ed9ccc_9 (e : Evidence) :
    review check_485532ed9ccc_9 e = finding check_485532ed9ccc_9.role true ↔ e.sameCase = true ∧
    e.identity check_485532ed9ccc_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_485532ed9ccc_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_485532ed9ccc_9.office check_485532ed9ccc_9.remit = .yes :=
  seen_iff check_485532ed9ccc_9 e
example : tests check_485532ed9ccc_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
