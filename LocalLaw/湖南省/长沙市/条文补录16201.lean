import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第四十条（节选）　市场监督管理行政主管部门依法查处居家养老服务组织不执行政府定价、政府指导价和不按规定明码标价等价格违法行为，对居家养老服务组织的特种设备安全、食品安全等进行监督检查。
分句明示机构与承办事项
-/
def check_74641ee329ee_40 : Rule :=
  ⟨"市场监督管理行政主管部门", "依法查处居家养老服务组织不执行政府定价、政府指导价和不按规定明码标价等价格违法行为，对居家养老服务组织的特种设备安全、食品安全等进行监督检查", .responsible⟩
theorem rule_74641ee329ee_40 (e : Evidence) :
    review check_74641ee329ee_40 e = finding check_74641ee329ee_40.role true ↔ e.sameCase = true ∧
    e.identity check_74641ee329ee_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_74641ee329ee_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_74641ee329ee_40.office check_74641ee329ee_40.remit = .yes :=
  seen_iff check_74641ee329ee_40 e
example : tests check_74641ee329ee_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
