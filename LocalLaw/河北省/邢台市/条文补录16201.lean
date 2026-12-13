import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第七条（节选）　城市管理部门负责指导和监督公园、广场等公共场所设置犬只禁入标识，查处养犬妨害城市管理以及影响市容和公共场所环境卫生的行为。
分句明示机构与承办事项
-/
def check_b4d157941a6c_7 : Rule :=
  ⟨"城市管理部门", "负责指导和监督公园、广场等公共场所设置犬只禁入标识，查处养犬妨害城市管理以及影响市容和公共场所环境卫生的行为", .responsible⟩
theorem rule_b4d157941a6c_7 (e : Evidence) :
    review check_b4d157941a6c_7 e = finding check_b4d157941a6c_7.role true ↔ e.sameCase = true ∧
    e.identity check_b4d157941a6c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4d157941a6c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4d157941a6c_7.office check_b4d157941a6c_7.remit = .yes :=
  seen_iff check_b4d157941a6c_7 e
example : tests check_b4d157941a6c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
