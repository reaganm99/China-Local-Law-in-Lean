import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第五十三条（节选）　公安机关依法查处客运出租汽车行业违反治安管理及道路交通安全管理等违法行为。
明示公共机构与工作事项核对
-/
def check_113683b3c590_53 : Rule :=
  ⟨"公安机关", "依法查处客运出租汽车行业违反治安管理及道路交通安全管理等违法行为", .responsible⟩
theorem rule_113683b3c590_53 (e : Evidence) :
    review check_113683b3c590_53 e = finding check_113683b3c590_53.role true ↔ e.sameCase = true ∧
    e.identity check_113683b3c590_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_113683b3c590_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_113683b3c590_53.office check_113683b3c590_53.remit = .yes :=
  seen_iff check_113683b3c590_53 e
example : tests check_113683b3c590_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
