import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十八条（节选）　热源单位、供热单位负责对其投资运营管理的供热设施，按照相关规定及技术标准定期检查、维修及维护保养，确保采暖供热期内设备完好。
机构身份与职责记录
-/
def check_16409ff17925_18 : Rule :=
  ⟨"热源单位、供热单位", "对其投资运营管理的供热设施，按照相关规定及技术标准定期检查、维修及维护保养，确保采暖供热期内设备完好", .responsible⟩
theorem rule_16409ff17925_18 (e : Evidence) :
    review check_16409ff17925_18 e = finding check_16409ff17925_18.role true ↔ e.sameCase = true ∧
    e.identity check_16409ff17925_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16409ff17925_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16409ff17925_18.office check_16409ff17925_18.remit = .yes :=
  seen_iff check_16409ff17925_18 e
example : tests check_16409ff17925_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
