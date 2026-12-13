import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第四十一条（节选）　公安机关负责养犬监督管理，实施养犬登记，巡查处理违法养犬行为，处理犬只扰民伤人等案（事）件，捕捉、收留流浪犬只等工作。
明示公共机构与工作事项核对
-/
def check_8d9d6755b5dc_41 : Rule :=
  ⟨"公安机关", "负责养犬监督管理，实施养犬登记，巡查处理违法养犬行为，处理犬只扰民伤人等案（事）件，捕捉、收留流浪犬只等工作", .responsible⟩
theorem rule_8d9d6755b5dc_41 (e : Evidence) :
    review check_8d9d6755b5dc_41 e = finding check_8d9d6755b5dc_41.role true ↔ e.sameCase = true ∧
    e.identity check_8d9d6755b5dc_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8d9d6755b5dc_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8d9d6755b5dc_41.office check_8d9d6755b5dc_41.remit = .yes :=
  seen_iff check_8d9d6755b5dc_41 e
example : tests check_8d9d6755b5dc_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
