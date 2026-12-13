import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第六条（节选）　市、县（市）区文化行政管理部门对有重要历史、艺术、科学价值和纪念意义的不可移动文物，有计划地申报该级人民政府核准公布为市、县（市）区级文物保护单位，同时报上一级人民政府备案。
明示公共机构与工作事项核对
-/
def check_c63d367dcba8_6 : Rule :=
  ⟨"市、县（市）区文化行政管理部门", "对有重要历史、艺术、科学价值和纪念意义的不可移动文物，有计划地申报该级人民政府核准公布为市、县（市）区级文物保护单位，同时报上一级人民政府备案", .responsible⟩
theorem rule_c63d367dcba8_6 (e : Evidence) :
    review check_c63d367dcba8_6 e = finding check_c63d367dcba8_6.role true ↔ e.sameCase = true ∧
    e.identity check_c63d367dcba8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c63d367dcba8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c63d367dcba8_6.office check_c63d367dcba8_6.remit = .yes :=
  seen_iff check_c63d367dcba8_6 e
example : tests check_c63d367dcba8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
