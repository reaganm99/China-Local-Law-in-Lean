import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第五条（节选）　城市管理主管部门负责本行政区域内的城市管理工作，依法履行城市市政公用设施、市容市貌、环境卫生、城市绿化管理等职责，行使城市管理综合行政执法权。
机构身份与职责记录
-/
def check_1dd3474418d0_5 : Rule :=
  ⟨"城市管理主管部门", "本行政区域内的城市管理工作，依法履行城市市政公用设施、市容市貌、环境卫生、城市绿化管理等职责，行使城市管理综合行政执法权", .responsible⟩
theorem rule_1dd3474418d0_5 (e : Evidence) :
    review check_1dd3474418d0_5 e = finding check_1dd3474418d0_5.role true ↔ e.sameCase = true ∧
    e.identity check_1dd3474418d0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1dd3474418d0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1dd3474418d0_5.office check_1dd3474418d0_5.remit = .yes :=
  seen_iff check_1dd3474418d0_5 e
example : tests check_1dd3474418d0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
