import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第四十六条（节选）　邮政管理部门可以采取风险提示、约谈告诫、信息披露、出具合规情况说明等方式，指导和督促经营快递业务的企业改正不符合法律、法规规定的行为。
机构身份与可选事项记录
-/
def check_21a3c99fbc5d_46 : Rule :=
  ⟨"邮政管理部门", "采取风险提示、约谈告诫、信息披露、出具合规情况说明等方式，指导和督促经营快递业务的企业改正不符合法律、法规规定的行为", .permission⟩
theorem rule_21a3c99fbc5d_46 (e : Evidence) :
    review check_21a3c99fbc5d_46 e = finding check_21a3c99fbc5d_46.role true ↔ e.sameCase = true ∧
    e.identity check_21a3c99fbc5d_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_21a3c99fbc5d_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_21a3c99fbc5d_46.office check_21a3c99fbc5d_46.remit = .yes :=
  seen_iff check_21a3c99fbc5d_46 e
example : tests check_21a3c99fbc5d_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十条（节选）　市人民政府负责领导自然保护区和森林公园的保护工作，相关县级人民政府负责保护工作的落实。
机构身份与职责记录
-/
def check_78435a9a53f3_30 : Rule :=
  ⟨"市人民政府", "领导自然保护区和森林公园的保护工作，相关县级人民政府负责保护工作的落实", .responsible⟩
theorem rule_78435a9a53f3_30 (e : Evidence) :
    review check_78435a9a53f3_30 e = finding check_78435a9a53f3_30.role true ↔ e.sameCase = true ∧
    e.identity check_78435a9a53f3_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78435a9a53f3_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78435a9a53f3_30.office check_78435a9a53f3_30.remit = .yes :=
  seen_iff check_78435a9a53f3_30 e
example : tests check_78435a9a53f3_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
