import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第六条（节选）　市、县级精神文明建设机构负责组织开展制止餐饮浪费的国情教育、宣传动员、经验推广和文明实践活动，将制止餐饮浪费工作纳入文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动内容。
机构身份与职责记录
-/
def check_ae4a7c487d4c_6 : Rule :=
  ⟨"市、县级精神文明建设机构", "组织开展制止餐饮浪费的国情教育、宣传动员、经验推广和文明实践活动，将制止餐饮浪费工作纳入文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动内容", .responsible⟩
theorem rule_ae4a7c487d4c_6 (e : Evidence) :
    review check_ae4a7c487d4c_6 e = finding check_ae4a7c487d4c_6.role true ↔ e.sameCase = true ∧
    e.identity check_ae4a7c487d4c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae4a7c487d4c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae4a7c487d4c_6.office check_ae4a7c487d4c_6.remit = .yes :=
  seen_iff check_ae4a7c487d4c_6 e
example : tests check_ae4a7c487d4c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
