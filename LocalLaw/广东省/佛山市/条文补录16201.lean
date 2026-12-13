import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第五条（节选）　市人民政府城市管理和综合执法部门主管本市养犬管理工作，负责组织实施本条例，建设和管理养犬管理服务系统。
分句明示机构与承办事项
-/
def check_f5c7de060190_5 : Rule :=
  ⟨"市人民政府城市管理和综合执法部门", "主管本市养犬管理工作，负责组织实施本条例，建设和管理养犬管理服务系统", .responsible⟩
theorem rule_f5c7de060190_5 (e : Evidence) :
    review check_f5c7de060190_5 e = finding check_f5c7de060190_5.role true ↔ e.sameCase = true ∧
    e.identity check_f5c7de060190_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f5c7de060190_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f5c7de060190_5.office check_f5c7de060190_5.remit = .yes :=
  seen_iff check_f5c7de060190_5 e
example : tests check_f5c7de060190_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十九条（节选）　区人民政府负责建立激励补偿机制，统筹指导本行政区域内连片面积的水产养殖场建设尾水处理设施，支持行业协会或地方龙头企业牵头组织水产养殖尾水净化机制建设；
分句明示机构与承办事项
-/
def check_a0cb29cc9591_29 : Rule :=
  ⟨"区人民政府", "负责建立激励补偿机制，统筹指导本行政区域内连片面积的水产养殖场建设尾水处理设施，支持行业协会或地方龙头企业牵头组织水产养殖尾水净化机制建设", .responsible⟩
theorem rule_a0cb29cc9591_29 (e : Evidence) :
    review check_a0cb29cc9591_29 e = finding check_a0cb29cc9591_29.role true ↔ e.sameCase = true ∧
    e.identity check_a0cb29cc9591_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a0cb29cc9591_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a0cb29cc9591_29.office check_a0cb29cc9591_29.remit = .yes :=
  seen_iff check_a0cb29cc9591_29 e
example : tests check_a0cb29cc9591_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
