import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第四条（节选）　市人民政府确定的公园行政主管部门负责全市城市公园监督管理工作，组织本条例的实施。
机构身份与职责记录
-/
def check_216f9cbd1eb5_4 : Rule :=
  ⟨"市人民政府确定的公园行政主管部门", "全市城市公园监督管理工作，组织本条例的实施", .responsible⟩
theorem rule_216f9cbd1eb5_4 (e : Evidence) :
    review check_216f9cbd1eb5_4 e = finding check_216f9cbd1eb5_4.role true ↔ e.sameCase = true ∧
    e.identity check_216f9cbd1eb5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_216f9cbd1eb5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_216f9cbd1eb5_4.office check_216f9cbd1eb5_4.remit = .yes :=
  seen_iff check_216f9cbd1eb5_4 e
example : tests check_216f9cbd1eb5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
