import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十二条（节选）　建设单位不得明示或者暗示勘察、设计、监理、施工、试验检测单位违反工程建设强制性标准或者降低工程质量。
同一办理主体的机构身份与禁止事项记录
-/
def check_296239ff5565_12 : Rule :=
  ⟨"建设单位", "明示或者暗示勘察、设计、监理、施工、试验检测单位违反工程建设强制性标准或者降低工程质量", .prohibition⟩
theorem rule_296239ff5565_12 (e : Evidence) :
    review check_296239ff5565_12 e = finding check_296239ff5565_12.role true ↔ e.sameCase = true ∧
    e.identity check_296239ff5565_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_296239ff5565_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_296239ff5565_12.office check_296239ff5565_12.remit = .yes :=
  seen_iff check_296239ff5565_12 e
example : tests check_296239ff5565_12 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十三条（节选）　县级以上人民政府应当建立完善特殊需求家庭教育指导服务机制，鼓励和组织、引导专业社会组织等力量，对离异和重组家庭、父母长期分离家庭、收养家庭、流动未成年人家庭、留守未成年人家庭、强制隔离戒毒人员家庭、服刑人员家庭、残疾人家庭、曾遭受违法犯罪侵害未成年人的家庭等有特殊需求的家庭开展常态化、专业化、精准化的家庭教育指导服务。
同一办理主体的机构身份与应办事项记录
-/
def check_fc88c3d63b66_23 : Rule :=
  ⟨"县级以上人民政府", "建立完善特殊需求家庭教育指导服务机制，鼓励和组织、引导专业社会组织等力量，对离异和重组家庭、父母长期分离家庭、收养家庭、流动未成年人家庭、留守未成年人家庭、强制隔离戒毒人员家庭、服刑人员家庭、残疾人家庭、曾遭受违法犯罪侵害未成年人的家庭等有特殊需求的家庭开展常态化、专业化、精准化的家庭教育指导服务", .duty⟩
theorem rule_fc88c3d63b66_23 (e : Evidence) :
    review check_fc88c3d63b66_23 e = finding check_fc88c3d63b66_23.role true ↔ e.sameCase = true ∧
    e.identity check_fc88c3d63b66_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc88c3d63b66_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc88c3d63b66_23.office check_fc88c3d63b66_23.remit = .yes :=
  seen_iff check_fc88c3d63b66_23 e
example : tests check_fc88c3d63b66_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
