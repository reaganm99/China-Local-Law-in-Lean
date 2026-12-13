import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第五条（节选）　市、县（市、区）人民政府园林绿化行政主管部门负责本行政区域公园管理工作的指导和监督，并组织实施本条例。
分句明示机构与承办事项
-/
def check_d9fef56c45ff_5 : Rule :=
  ⟨"市、县（市、区）人民政府园林绿化行政主管部门", "负责本行政区域公园管理工作的指导和监督，并组织实施本条例", .responsible⟩
theorem rule_d9fef56c45ff_5 (e : Evidence) :
    review check_d9fef56c45ff_5 e = finding check_d9fef56c45ff_5.role true ↔ e.sameCase = true ∧
    e.identity check_d9fef56c45ff_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9fef56c45ff_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9fef56c45ff_5.office check_d9fef56c45ff_5.remit = .yes :=
  seen_iff check_d9fef56c45ff_5 e
example : tests check_d9fef56c45ff_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
