import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第五条（节选）　市、县（市）区人才工作综合主管部门负责本行政区域人才工作和人才队伍建设的总体指导、统筹协调和督促检查，组织实施重大人才政策和人才工程。
机构身份与职责记录
-/
def check_cb17a89e187d_5 : Rule :=
  ⟨"市、县（市）区人才工作综合主管部门", "本行政区域人才工作和人才队伍建设的总体指导、统筹协调和督促检查，组织实施重大人才政策和人才工程", .responsible⟩
theorem rule_cb17a89e187d_5 (e : Evidence) :
    review check_cb17a89e187d_5 e = finding check_cb17a89e187d_5.role true ↔ e.sameCase = true ∧
    e.identity check_cb17a89e187d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb17a89e187d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb17a89e187d_5.office check_cb17a89e187d_5.remit = .yes :=
  seen_iff check_cb17a89e187d_5 e
example : tests check_cb17a89e187d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
