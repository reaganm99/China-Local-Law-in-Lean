import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第七条（节选）　居民委员会、村民委员会协助街道办事处、乡（镇）人民政府开展建筑风貌管理宣传、动员、监督等工作。
分句明示机构与承办事项
-/
def check_bad13381ab3a_7 : Rule :=
  ⟨"居民委员会、村民委员会", "协助街道办事处、乡（镇）人民政府开展建筑风貌管理宣传、动员、监督等工作", .responsible⟩
theorem rule_bad13381ab3a_7 (e : Evidence) :
    review check_bad13381ab3a_7 e = finding check_bad13381ab3a_7.role true ↔ e.sameCase = true ∧
    e.identity check_bad13381ab3a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bad13381ab3a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bad13381ab3a_7.office check_bad13381ab3a_7.remit = .yes :=
  seen_iff check_bad13381ab3a_7 e
example : tests check_bad13381ab3a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
