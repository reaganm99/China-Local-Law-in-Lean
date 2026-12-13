import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十九条（节选）　公安机关负责养犬监督管理，巡查处理违法养犬行为，处理犬只扰民伤人等案（事）件，捕捉、收留流浪犬只等工作。
明示公共机构与工作事项核对
-/
def check_57b87593fd10_29 : Rule :=
  ⟨"公安机关", "负责养犬监督管理，巡查处理违法养犬行为，处理犬只扰民伤人等案（事）件，捕捉、收留流浪犬只等工作", .responsible⟩
theorem rule_57b87593fd10_29 (e : Evidence) :
    review check_57b87593fd10_29 e = finding check_57b87593fd10_29.role true ↔ e.sameCase = true ∧
    e.identity check_57b87593fd10_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57b87593fd10_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57b87593fd10_29.office check_57b87593fd10_29.remit = .yes :=
  seen_iff check_57b87593fd10_29 e
example : tests check_57b87593fd10_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
