import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第七条（节选）　市、县（区）人民政府应当立足商贸物流特色优势，对接国际高标准经济贸易规则，深度融入高质量共建“一带一路”，加强与国内外城市在贸易、物流、会展等领域的合作交流，扩大双边贸易往来。
机构身份与应办事项记录
-/
def check_83876447cc30_7 : Rule :=
  ⟨"市、县（区）人民政府", "立足商贸物流特色优势，对接国际高标准经济贸易规则，深度融入高质量共建“一带一路”，加强与国内外城市在贸易、物流、会展等领域的合作交流，扩大双边贸易往来", .duty⟩
theorem rule_83876447cc30_7 (e : Evidence) :
    review check_83876447cc30_7 e = finding check_83876447cc30_7.role true ↔ e.sameCase = true ∧
    e.identity check_83876447cc30_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83876447cc30_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83876447cc30_7.office check_83876447cc30_7.remit = .yes :=
  seen_iff check_83876447cc30_7 e
example : tests check_83876447cc30_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十二条（节选）　市、县（区）部门、单位应当弘扬和践行沂蒙精神，加强服务型机关建设，多为群众办实事、办好事，密切新时代党与人民群众的血肉联系。
机构身份与应办事项记录
-/
def check_8f262eb76525_42 : Rule :=
  ⟨"市、县（区）部门、单位", "弘扬和践行沂蒙精神，加强服务型机关建设，多为群众办实事、办好事，密切新时代党与人民群众的血肉联系", .duty⟩
theorem rule_8f262eb76525_42 (e : Evidence) :
    review check_8f262eb76525_42 e = finding check_8f262eb76525_42.role true ↔ e.sameCase = true ∧
    e.identity check_8f262eb76525_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8f262eb76525_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8f262eb76525_42.office check_8f262eb76525_42.remit = .yes :=
  seen_iff check_8f262eb76525_42 e
example : tests check_8f262eb76525_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
