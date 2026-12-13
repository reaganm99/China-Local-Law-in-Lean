import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第二十条（节选）　城市管理和综合执法、水行政、交通运输、住房和城乡建设等行业主管部门分别对所辖行业建设项目的海绵城市设施运行维护情况实施监督管理。
分句明示机构与承办事项
-/
def check_946b43d36635_20 : Rule :=
  ⟨"城市管理和综合执法、水行政、交通运输、住房和城乡建设等行业主管部门", "分别对所辖行业建设项目的海绵城市设施运行维护情况实施监督管理", .responsible⟩
theorem rule_946b43d36635_20 (e : Evidence) :
    review check_946b43d36635_20 e = finding check_946b43d36635_20.role true ↔ e.sameCase = true ∧
    e.identity check_946b43d36635_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_946b43d36635_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_946b43d36635_20.office check_946b43d36635_20.remit = .yes :=
  seen_iff check_946b43d36635_20 e
example : tests check_946b43d36635_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
