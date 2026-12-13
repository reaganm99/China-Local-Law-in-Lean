import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第八条（节选）　住房城乡建设部门负责督促物业服务人做好管理区域内违法养犬行为的劝阻、记录和报告等工作。
分句明示机构与承办事项
-/
def check_839a5fcdf7d8_8 : Rule :=
  ⟨"住房城乡建设部门", "负责督促物业服务人做好管理区域内违法养犬行为的劝阻、记录和报告等工作", .responsible⟩
theorem rule_839a5fcdf7d8_8 (e : Evidence) :
    review check_839a5fcdf7d8_8 e = finding check_839a5fcdf7d8_8.role true ↔ e.sameCase = true ∧
    e.identity check_839a5fcdf7d8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_839a5fcdf7d8_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_839a5fcdf7d8_8.office check_839a5fcdf7d8_8.remit = .yes :=
  seen_iff check_839a5fcdf7d8_8 e
example : tests check_839a5fcdf7d8_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
