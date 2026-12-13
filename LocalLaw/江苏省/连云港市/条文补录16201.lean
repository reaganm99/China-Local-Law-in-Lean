import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第六条（节选）　城市管理部门负责查处违法占道经营犬只和因养犬影响市容环境卫生行为的监督管理。
分句明示机构与承办事项
-/
def check_16c8fa65eeb1_6 : Rule :=
  ⟨"城市管理部门", "负责查处违法占道经营犬只和因养犬影响市容环境卫生行为的监督管理", .responsible⟩
theorem rule_16c8fa65eeb1_6 (e : Evidence) :
    review check_16c8fa65eeb1_6 e = finding check_16c8fa65eeb1_6.role true ↔ e.sameCase = true ∧
    e.identity check_16c8fa65eeb1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16c8fa65eeb1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16c8fa65eeb1_6.office check_16c8fa65eeb1_6.remit = .yes :=
  seen_iff check_16c8fa65eeb1_6 e
example : tests check_16c8fa65eeb1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第五条（节选）　城市管理部门负责农贸市场市容环境卫生监督管理工作。
分句明示机构与承办事项
-/
def check_066b49700ce5_5 : Rule :=
  ⟨"城市管理部门", "负责农贸市场市容环境卫生监督管理工作", .responsible⟩
theorem rule_066b49700ce5_5 (e : Evidence) :
    review check_066b49700ce5_5 e = finding check_066b49700ce5_5.role true ↔ e.sameCase = true ∧
    e.identity check_066b49700ce5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_066b49700ce5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_066b49700ce5_5.office check_066b49700ce5_5.remit = .yes :=
  seen_iff check_066b49700ce5_5 e
example : tests check_066b49700ce5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
