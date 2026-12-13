import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第六条（节选）　市、县（市）、区总工会与同级人民政府有关行政部门应当联合建立劳动法律监督检查制度、劳动违法案件处理反馈制度、劳动者权益保障评价制度和严重违反劳动法律、法规单位的记录、公示制度。
机构身份与应办事项记录
-/
def check_48f8df0f15a1_6 : Rule :=
  ⟨"市、县（市）、区总工会与同级人民政府有关行政部门", "联合建立劳动法律监督检查制度、劳动违法案件处理反馈制度、劳动者权益保障评价制度和严重违反劳动法律、法规单位的记录、公示制度", .duty⟩
theorem rule_48f8df0f15a1_6 (e : Evidence) :
    review check_48f8df0f15a1_6 e = finding check_48f8df0f15a1_6.role true ↔ e.sameCase = true ∧
    e.identity check_48f8df0f15a1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48f8df0f15a1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48f8df0f15a1_6.office check_48f8df0f15a1_6.remit = .yes :=
  seen_iff check_48f8df0f15a1_6 e
example : tests check_48f8df0f15a1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十五条（节选）　县（市、区）人民政府应当整合邮政、交通、供销、电商等资源，利用农村社区（村）综合服务中心、村邮站等公共设施，建设“多点合一、一点多能”的村级寄递物流综合服务站。
机构身份与应办事项记录
-/
def check_6d93102ff9e3_15 : Rule :=
  ⟨"县（市、区）人民政府", "整合邮政、交通、供销、电商等资源，利用农村社区（村）综合服务中心、村邮站等公共设施，建设“多点合一、一点多能”的村级寄递物流综合服务站", .duty⟩
theorem rule_6d93102ff9e3_15 (e : Evidence) :
    review check_6d93102ff9e3_15 e = finding check_6d93102ff9e3_15.role true ↔ e.sameCase = true ∧
    e.identity check_6d93102ff9e3_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6d93102ff9e3_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6d93102ff9e3_15.office check_6d93102ff9e3_15.remit = .yes :=
  seen_iff check_6d93102ff9e3_15 e
example : tests check_6d93102ff9e3_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十一条（节选）　村集体经济组织应当按照章程规定，从当年的净收益中提取一定比例的公积金、公益金后，进行收益分配。
机构身份与应办事项记录
-/
def check_430f518651dd_21 : Rule :=
  ⟨"村集体经济组织", "按照章程规定，从当年的净收益中提取一定比例的公积金、公益金后，进行收益分配", .duty⟩
theorem rule_430f518651dd_21 (e : Evidence) :
    review check_430f518651dd_21 e = finding check_430f518651dd_21.role true ↔ e.sameCase = true ∧
    e.identity check_430f518651dd_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_430f518651dd_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_430f518651dd_21.office check_430f518651dd_21.remit = .yes :=
  seen_iff check_430f518651dd_21 e
example : tests check_430f518651dd_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
