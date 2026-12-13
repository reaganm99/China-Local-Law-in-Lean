import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第六条（节选）　城市管理部门负责对重点管理区无主犬只、流浪犬只的控制和收缴，依法查处违规携犬进入公园、广场以及携犬出户未束犬链牵引、不即时清除犬只粪便等影响城市管理和市容环境卫生的违法行为。
分句明示机构与承办事项
-/
def check_9b3fd1a20095_6 : Rule :=
  ⟨"城市管理部门", "负责对重点管理区无主犬只、流浪犬只的控制和收缴，依法查处违规携犬进入公园、广场以及携犬出户未束犬链牵引、不即时清除犬只粪便等影响城市管理和市容环境卫生的违法行为", .responsible⟩
theorem rule_9b3fd1a20095_6 (e : Evidence) :
    review check_9b3fd1a20095_6 e = finding check_9b3fd1a20095_6.role true ↔ e.sameCase = true ∧
    e.identity check_9b3fd1a20095_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b3fd1a20095_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b3fd1a20095_6.office check_9b3fd1a20095_6.remit = .yes :=
  seen_iff check_9b3fd1a20095_6 e
example : tests check_9b3fd1a20095_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
