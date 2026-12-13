import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第十六条（节选）　县级以上人民政府及有关部门鼓励植物新品种培育，支持植物新品种育种的单位和个人积极申请植物新品种权，促进植物新品种转化与推广，提升植物新品种创新和保护水平。
明示公共机构与工作事项核对
-/
def check_564b468649c5_16 : Rule :=
  ⟨"县级以上人民政府及有关部门", "鼓励植物新品种培育，支持植物新品种育种的单位和个人积极申请植物新品种权，促进植物新品种转化与推广，提升植物新品种创新和保护水平", .responsible⟩
theorem rule_564b468649c5_16 (e : Evidence) :
    review check_564b468649c5_16 e = finding check_564b468649c5_16.role true ↔ e.sameCase = true ∧
    e.identity check_564b468649c5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_564b468649c5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_564b468649c5_16.office check_564b468649c5_16.remit = .yes :=
  seen_iff check_564b468649c5_16 e
example : tests check_564b468649c5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十一条（节选）　市（州）、县（市、区）人民政府及其有关部门应当根据营运成本等因素确定公共汽（电）车票价，并举行价格听证。
机构身份与应办事项记录
-/
def check_1e792596ecdc_31 : Rule :=
  ⟨"市（州）、县（市、区）人民政府及其有关部门", "根据营运成本等因素确定公共汽（电）车票价，并举行价格听证", .duty⟩
theorem rule_1e792596ecdc_31 (e : Evidence) :
    review check_1e792596ecdc_31 e = finding check_1e792596ecdc_31.role true ↔ e.sameCase = true ∧
    e.identity check_1e792596ecdc_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e792596ecdc_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e792596ecdc_31.office check_1e792596ecdc_31.remit = .yes :=
  seen_iff check_1e792596ecdc_31 e
example : tests check_1e792596ecdc_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
