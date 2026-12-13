import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第三十二条（节选）　县（市、区）人民政府应当在远离城市和村庄的区域，按照合理布局的原则选址建设犬只救助站。
机构身份与应办事项记录
-/
def check_764cad82d8c7_32 : Rule :=
  ⟨"县（市、区）人民政府", "在远离城市和村庄的区域，按照合理布局的原则选址建设犬只救助站", .duty⟩
theorem rule_764cad82d8c7_32 (e : Evidence) :
    review check_764cad82d8c7_32 e = finding check_764cad82d8c7_32.role true ↔ e.sameCase = true ∧
    e.identity check_764cad82d8c7_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_764cad82d8c7_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_764cad82d8c7_32.office check_764cad82d8c7_32.remit = .yes :=
  seen_iff check_764cad82d8c7_32 e
example : tests check_764cad82d8c7_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
