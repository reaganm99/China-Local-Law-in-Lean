import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第四条（节选）　市人民政府林业和草原主管部门负责樟子松及其生存环境的保护和管理工作。
分句明示机构与承办事项
-/
def check_4df1c9f4b6f0_4 : Rule :=
  ⟨"市人民政府林业和草原主管部门", "负责樟子松及其生存环境的保护和管理工作", .responsible⟩
theorem rule_4df1c9f4b6f0_4 (e : Evidence) :
    review check_4df1c9f4b6f0_4 e = finding check_4df1c9f4b6f0_4.role true ↔ e.sameCase = true ∧
    e.identity check_4df1c9f4b6f0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4df1c9f4b6f0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4df1c9f4b6f0_4.office check_4df1c9f4b6f0_4.remit = .yes :=
  seen_iff check_4df1c9f4b6f0_4 e
example : tests check_4df1c9f4b6f0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
