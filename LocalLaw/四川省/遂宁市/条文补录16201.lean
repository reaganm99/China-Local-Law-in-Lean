import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第七条（节选）　居民委员会、村民委员会协助街道办事处、乡镇人民政府，做好农贸市场管理有关工作。
分句明示机构与承办事项
-/
def check_e89975e9bbcb_7 : Rule :=
  ⟨"居民委员会、村民委员会", "协助街道办事处、乡镇人民政府，做好农贸市场管理有关工作", .responsible⟩
theorem rule_e89975e9bbcb_7 (e : Evidence) :
    review check_e89975e9bbcb_7 e = finding check_e89975e9bbcb_7.role true ↔ e.sameCase = true ∧
    e.identity check_e89975e9bbcb_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e89975e9bbcb_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e89975e9bbcb_7.office check_e89975e9bbcb_7.remit = .yes :=
  seen_iff check_e89975e9bbcb_7 e
example : tests check_e89975e9bbcb_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
