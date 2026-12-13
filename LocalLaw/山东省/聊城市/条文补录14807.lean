import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十一条（节选）　物业服务企业、其他物业管理单位或者居（村）民委员会应当在住宅小区或者居（村）委会所在地显著位置公示犬只信息登记情况。
机构身份与应办事项记录
-/
def check_9ff6b7dfdd39_21 : Rule :=
  ⟨"物业服务企业、其他物业管理单位或者居（村）民委员会", "在住宅小区或者居（村）委会所在地显著位置公示犬只信息登记情况", .duty⟩
theorem rule_9ff6b7dfdd39_21 (e : Evidence) :
    review check_9ff6b7dfdd39_21 e = finding check_9ff6b7dfdd39_21.role true ↔ e.sameCase = true ∧
    e.identity check_9ff6b7dfdd39_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ff6b7dfdd39_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ff6b7dfdd39_21.office check_9ff6b7dfdd39_21.remit = .yes :=
  seen_iff check_9ff6b7dfdd39_21 e
example : tests check_9ff6b7dfdd39_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
