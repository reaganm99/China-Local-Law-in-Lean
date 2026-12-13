import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第六条（节选）　城市管理行政执法部门负责犬只的收留，捕捉走失、遗弃的犬只，查处影响市容环境卫生等违法养犬行为。
分句明示机构与承办事项
-/
def check_97f30cab418c_6 : Rule :=
  ⟨"城市管理行政执法部门", "负责犬只的收留，捕捉走失、遗弃的犬只，查处影响市容环境卫生等违法养犬行为", .responsible⟩
theorem rule_97f30cab418c_6 (e : Evidence) :
    review check_97f30cab418c_6 e = finding check_97f30cab418c_6.role true ↔ e.sameCase = true ∧
    e.identity check_97f30cab418c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97f30cab418c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97f30cab418c_6.office check_97f30cab418c_6.remit = .yes :=
  seen_iff check_97f30cab418c_6 e
example : tests check_97f30cab418c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
