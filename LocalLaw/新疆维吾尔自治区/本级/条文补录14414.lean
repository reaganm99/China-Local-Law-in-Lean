import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第八条（节选）　卡山自然保护区管理机构应当会同保护区所在地和毗邻的县（市）、乡（镇）人民政府以及产业园区等有关单位，制订保护公约，建立联防保护机制，划定责任区，共同做好保护工作。
机构身份与应办事项记录
-/
def check_0741402ce39f_8 : Rule :=
  ⟨"卡山自然保护区管理机构", "会同保护区所在地和毗邻的县（市）、乡（镇）人民政府以及产业园区等有关单位，制订保护公约，建立联防保护机制，划定责任区，共同做好保护工作", .duty⟩
theorem rule_0741402ce39f_8 (e : Evidence) :
    review check_0741402ce39f_8 e = finding check_0741402ce39f_8.role true ↔ e.sameCase = true ∧
    e.identity check_0741402ce39f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0741402ce39f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0741402ce39f_8.office check_0741402ce39f_8.remit = .yes :=
  seen_iff check_0741402ce39f_8 e
example : tests check_0741402ce39f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十四条（节选）　卡山自然保护区管理机构应当根据批准的卡山自然保护区范围和功能区划，设置界线标志和功能区界线标志，并予以公告。
机构身份与应办事项记录
-/
def check_0741402ce39f_14 : Rule :=
  ⟨"卡山自然保护区管理机构", "根据批准的卡山自然保护区范围和功能区划，设置界线标志和功能区界线标志，并予以公告", .duty⟩
theorem rule_0741402ce39f_14 (e : Evidence) :
    review check_0741402ce39f_14 e = finding check_0741402ce39f_14.role true ↔ e.sameCase = true ∧
    e.identity check_0741402ce39f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0741402ce39f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0741402ce39f_14.office check_0741402ce39f_14.remit = .yes :=
  seen_iff check_0741402ce39f_14 e
example : tests check_0741402ce39f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十六条（节选）　卡山自然保护区管理机构应当建立日常巡护制度，合理配备巡护人员，提升巡护装备的信息化、智能化水平，加强巡护站点建设。
机构身份与应办事项记录
-/
def check_0741402ce39f_26 : Rule :=
  ⟨"卡山自然保护区管理机构", "建立日常巡护制度，合理配备巡护人员，提升巡护装备的信息化、智能化水平，加强巡护站点建设", .duty⟩
theorem rule_0741402ce39f_26 (e : Evidence) :
    review check_0741402ce39f_26 e = finding check_0741402ce39f_26.role true ↔ e.sameCase = true ∧
    e.identity check_0741402ce39f_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0741402ce39f_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0741402ce39f_26.office check_0741402ce39f_26.remit = .yes :=
  seen_iff check_0741402ce39f_26 e
example : tests check_0741402ce39f_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十条（节选）　行政机关、企业、事业单位可以根据需要建设电动自行车停放场所，并配置智能充电控制设施。
机构身份与可选事项记录
-/
def check_a2e0db76f97d_40 : Rule :=
  ⟨"行政机关、企业、事业单位", "根据需要建设电动自行车停放场所，并配置智能充电控制设施", .permission⟩
theorem rule_a2e0db76f97d_40 (e : Evidence) :
    review check_a2e0db76f97d_40 e = finding check_a2e0db76f97d_40.role true ↔ e.sameCase = true ∧
    e.identity check_a2e0db76f97d_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2e0db76f97d_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2e0db76f97d_40.office check_a2e0db76f97d_40.remit = .yes :=
  seen_iff check_a2e0db76f97d_40 e
example : tests check_a2e0db76f97d_40 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十一条（节选）　受理检举、控告的机关应当及时查处，并依照有关规定将查处结果告知检举人、控告人。
机构身份与应办事项记录
-/
def check_9287342dd5f6_41 : Rule :=
  ⟨"受理检举、控告的机关", "及时查处，并依照有关规定将查处结果告知检举人、控告人", .duty⟩
theorem rule_9287342dd5f6_41 (e : Evidence) :
    review check_9287342dd5f6_41 e = finding check_9287342dd5f6_41.role true ↔ e.sameCase = true ∧
    e.identity check_9287342dd5f6_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9287342dd5f6_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9287342dd5f6_41.office check_9287342dd5f6_41.remit = .yes :=
  seen_iff check_9287342dd5f6_41 e
example : tests check_9287342dd5f6_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
