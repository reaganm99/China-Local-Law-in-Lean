import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第三十条（节选）　公民、企业事业单位应当积极予以配合。
机构身份与应办事项记录
-/
def check_6937638dab03_30 : Rule :=
  ⟨"公民、企业事业单位", "积极予以配合", .duty⟩
theorem rule_6937638dab03_30 (e : Evidence) :
    review check_6937638dab03_30 e = finding check_6937638dab03_30.role true ↔ e.sameCase = true ∧
    e.identity check_6937638dab03_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6937638dab03_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6937638dab03_30.office check_6937638dab03_30.remit = .yes :=
  seen_iff check_6937638dab03_30 e
example : tests check_6937638dab03_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第六条（节选）　市人民政府市容环境卫生主管部门负责全市生活垃圾分类管理工作的综合协调、指导督促和检查考核，对生活垃圾的源头减量与分类投放、收集、运输、处理实施监督管理。
机构身份与职责记录
-/
def check_08e395906c66_6 : Rule :=
  ⟨"市人民政府市容环境卫生主管部门", "全市生活垃圾分类管理工作的综合协调、指导督促和检查考核，对生活垃圾的源头减量与分类投放、收集、运输、处理实施监督管理", .responsible⟩
theorem rule_08e395906c66_6 (e : Evidence) :
    review check_08e395906c66_6 e = finding check_08e395906c66_6.role true ↔ e.sameCase = true ∧
    e.identity check_08e395906c66_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_08e395906c66_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_08e395906c66_6.office check_08e395906c66_6.remit = .yes :=
  seen_iff check_08e395906c66_6 e
example : tests check_08e395906c66_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
