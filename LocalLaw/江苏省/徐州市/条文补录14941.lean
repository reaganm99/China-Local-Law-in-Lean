import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四十三条（节选）　工业和信息化部门依法查处非法中继台（站）、出租汽车非法安装和使用无线电通讯设施等违法行为。
明示公共机构与工作事项核对
-/
def check_c6581baf50d3_43 : Rule :=
  ⟨"工业和信息化部门", "依法查处非法中继台（站）、出租汽车非法安装和使用无线电通讯设施等违法行为", .responsible⟩
theorem rule_c6581baf50d3_43 (e : Evidence) :
    review check_c6581baf50d3_43 e = finding check_c6581baf50d3_43.role true ↔ e.sameCase = true ∧
    e.identity check_c6581baf50d3_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c6581baf50d3_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c6581baf50d3_43.office check_c6581baf50d3_43.remit = .yes :=
  seen_iff check_c6581baf50d3_43 e
example : tests check_c6581baf50d3_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十条（节选）　行政复议机关依法审查具体行政行为的合法性、适当性，依法纠正违法或者不当行政行为，推动行政争议实质性化解。
明示公共机构与工作事项核对
-/
def check_a94ebaa7eec6_30 : Rule :=
  ⟨"行政复议机关", "依法审查具体行政行为的合法性、适当性，依法纠正违法或者不当行政行为，推动行政争议实质性化解", .responsible⟩
theorem rule_a94ebaa7eec6_30 (e : Evidence) :
    review check_a94ebaa7eec6_30 e = finding check_a94ebaa7eec6_30.role true ↔ e.sameCase = true ∧
    e.identity check_a94ebaa7eec6_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a94ebaa7eec6_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a94ebaa7eec6_30.office check_a94ebaa7eec6_30.remit = .yes :=
  seen_iff check_a94ebaa7eec6_30 e
example : tests check_a94ebaa7eec6_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
