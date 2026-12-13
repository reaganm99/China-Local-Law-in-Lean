import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第五条（节选）　县级以上人民政府领导本行政区域内的机动车停车管理工作，将停车管理纳入城市综合交通体系，建立综合协调机制，推行行政执法权集中统一行使。
分句明示机构与承办事项
-/
def check_daadd49ada24_5 : Rule :=
  ⟨"县级以上人民政府", "领导本行政区域内的机动车停车管理工作，将停车管理纳入城市综合交通体系，建立综合协调机制，推行行政执法权集中统一行使", .responsible⟩
theorem rule_daadd49ada24_5 (e : Evidence) :
    review check_daadd49ada24_5 e = finding check_daadd49ada24_5.role true ↔ e.sameCase = true ∧
    e.identity check_daadd49ada24_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_daadd49ada24_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_daadd49ada24_5.office check_daadd49ada24_5.remit = .yes :=
  seen_iff check_daadd49ada24_5 e
example : tests check_daadd49ada24_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
