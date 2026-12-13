import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当加强“井冈山”农产品区域公用品牌推广，拓展国内外销售渠道，引导和规范销售行为，推进品牌营销体系建设。
机构身份与应办事项记录
-/
def check_f1694e5fcd24_10 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "加强“井冈山”农产品区域公用品牌推广，拓展国内外销售渠道，引导和规范销售行为，推进品牌营销体系建设", .duty⟩
theorem rule_f1694e5fcd24_10 (e : Evidence) :
    review check_f1694e5fcd24_10 e = finding check_f1694e5fcd24_10.role true ↔ e.sameCase = true ∧
    e.identity check_f1694e5fcd24_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1694e5fcd24_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1694e5fcd24_10.office check_f1694e5fcd24_10.remit = .yes :=
  seen_iff check_f1694e5fcd24_10 e
example : tests check_f1694e5fcd24_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十二条（节选）　市、县（市、区）人民政府及有关部门应当加强“井冈山”农产品区域公用品牌宣传，鼓励和支持机关、企业事业单位、社会组织、新闻媒体和个人等开展“井冈山”农产品区域公用品牌宣传，提升品牌影响力。
机构身份与应办事项记录
-/
def check_f1694e5fcd24_12 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门", "加强“井冈山”农产品区域公用品牌宣传，鼓励和支持机关、企业事业单位、社会组织、新闻媒体和个人等开展“井冈山”农产品区域公用品牌宣传，提升品牌影响力", .duty⟩
theorem rule_f1694e5fcd24_12 (e : Evidence) :
    review check_f1694e5fcd24_12 e = finding check_f1694e5fcd24_12.role true ↔ e.sameCase = true ∧
    e.identity check_f1694e5fcd24_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1694e5fcd24_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1694e5fcd24_12.office check_f1694e5fcd24_12.remit = .yes :=
  seen_iff check_f1694e5fcd24_12 e
example : tests check_f1694e5fcd24_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强对“井冈山”农产品区域公用品牌农产品质量监管，建立生产、加工、流通、销售全过程质量安全追溯体系。
机构身份与应办事项记录
-/
def check_f1694e5fcd24_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强对“井冈山”农产品区域公用品牌农产品质量监管，建立生产、加工、流通、销售全过程质量安全追溯体系", .duty⟩
theorem rule_f1694e5fcd24_18 (e : Evidence) :
    review check_f1694e5fcd24_18 e = finding check_f1694e5fcd24_18.role true ↔ e.sameCase = true ∧
    e.identity check_f1694e5fcd24_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1694e5fcd24_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1694e5fcd24_18.office check_f1694e5fcd24_18.remit = .yes :=
  seen_iff check_f1694e5fcd24_18 e
example : tests check_f1694e5fcd24_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
