import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第三条（节选）　城市管理部门负责查处影响市容、环境卫生等养犬违法行为，指导和监督公共场所犬只禁入标识的设置工作。
分句明示机构与承办事项
-/
def check_76c4aca612f7_3 : Rule :=
  ⟨"城市管理部门", "负责查处影响市容、环境卫生等养犬违法行为，指导和监督公共场所犬只禁入标识的设置工作", .responsible⟩
theorem rule_76c4aca612f7_3 (e : Evidence) :
    review check_76c4aca612f7_3 e = finding check_76c4aca612f7_3.role true ↔ e.sameCase = true ∧
    e.identity check_76c4aca612f7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76c4aca612f7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76c4aca612f7_3.office check_76c4aca612f7_3.remit = .yes :=
  seen_iff check_76c4aca612f7_3 e
example : tests check_76c4aca612f7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
