import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第六条（节选）　文化广播电视和旅游部门负责统筹协调民宿管理与促进日常工作，推动制定民宿相关服务标准，指导民宿等级评定和开展经营管理业务培训，加强宣传推广。
分句明示机构与承办事项
-/
def check_524ed0691548_6 : Rule :=
  ⟨"文化广播电视和旅游部门", "负责统筹协调民宿管理与促进日常工作，推动制定民宿相关服务标准，指导民宿等级评定和开展经营管理业务培训，加强宣传推广", .responsible⟩
theorem rule_524ed0691548_6 (e : Evidence) :
    review check_524ed0691548_6 e = finding check_524ed0691548_6.role true ↔ e.sameCase = true ∧
    e.identity check_524ed0691548_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_524ed0691548_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_524ed0691548_6.office check_524ed0691548_6.remit = .yes :=
  seen_iff check_524ed0691548_6 e
example : tests check_524ed0691548_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
