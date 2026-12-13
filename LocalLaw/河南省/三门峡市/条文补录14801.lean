import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第四十三条（节选）　相关部门应当根据职能和重污染天气应对预案的要求，采取必要的措施，共同应对重污染天气。
机构身份与应办事项记录
-/
def check_6706978b09b5_43 : Rule :=
  ⟨"相关部门", "根据职能和重污染天气应对预案的要求，采取必要的措施，共同应对重污染天气", .duty⟩
theorem rule_6706978b09b5_43 (e : Evidence) :
    review check_6706978b09b5_43 e = finding check_6706978b09b5_43.role true ↔ e.sameCase = true ∧
    e.identity check_6706978b09b5_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6706978b09b5_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6706978b09b5_43.office check_6706978b09b5_43.remit = .yes :=
  seen_iff check_6706978b09b5_43 e
example : tests check_6706978b09b5_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
