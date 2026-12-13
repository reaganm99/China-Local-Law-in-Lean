import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十六条（节选）　秦淮区人民政府可以根据风景名胜区相关规划，会同市相关行政主管部门在风景名胜区内确定实行步行管理的区域。
机构身份与可选事项记录
-/
def check_76c6519fcf02_46 : Rule :=
  ⟨"秦淮区人民政府", "根据风景名胜区相关规划，会同市相关行政主管部门在风景名胜区内确定实行步行管理的区域", .permission⟩
theorem rule_76c6519fcf02_46 (e : Evidence) :
    review check_76c6519fcf02_46 e = finding check_76c6519fcf02_46.role true ↔ e.sameCase = true ∧
    e.identity check_76c6519fcf02_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76c6519fcf02_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76c6519fcf02_46.office check_76c6519fcf02_46.remit = .yes :=
  seen_iff check_76c6519fcf02_46 e
example : tests check_76c6519fcf02_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
