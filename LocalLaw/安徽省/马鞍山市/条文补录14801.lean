import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第七条（节选）　市、县（区）人民政府应当根据非物质文化遗产保护、传承与利用工作需要，组织非物质文化遗产调查。
机构身份与应办事项记录
-/
def check_db93bfc20414_7 : Rule :=
  ⟨"市、县（区）人民政府", "根据非物质文化遗产保护、传承与利用工作需要，组织非物质文化遗产调查", .duty⟩
theorem rule_db93bfc20414_7 (e : Evidence) :
    review check_db93bfc20414_7 e = finding check_db93bfc20414_7.role true ↔ e.sameCase = true ∧
    e.identity check_db93bfc20414_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db93bfc20414_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db93bfc20414_7.office check_db93bfc20414_7.remit = .yes :=
  seen_iff check_db93bfc20414_7 e
example : tests check_db93bfc20414_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
