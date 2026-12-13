import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十六条（节选）　机关、团体、企事业单位和个体经营者负责门前责任区域的定期清洗，保持整洁有序、绿地完好。
机构身份与职责记录
-/
def check_9618c25b6bd6_16 : Rule :=
  ⟨"机关、团体、企事业单位和个体经营者", "门前责任区域的定期清洗，保持整洁有序、绿地完好", .responsible⟩
theorem rule_9618c25b6bd6_16 (e : Evidence) :
    review check_9618c25b6bd6_16 e = finding check_9618c25b6bd6_16.role true ↔ e.sameCase = true ∧
    e.identity check_9618c25b6bd6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9618c25b6bd6_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9618c25b6bd6_16.office check_9618c25b6bd6_16.remit = .yes :=
  seen_iff check_9618c25b6bd6_16 e
example : tests check_9618c25b6bd6_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十九条（节选）　市、县（区）人民政府市场监督管理、中小企业、科技、商务、工业和信息化等部门和国有资产监督管理机构应当引导和支持数字经济龙头企业、高新技术企业、专精特新中小企业等市场主体的发展，推动行业领军企业、国有企业实施平台化发展战略，做大数字产业市场主体，培育多层次的企业梯队。
机构身份与应办事项记录
-/
def check_807617607413_59 : Rule :=
  ⟨"市、县（区）人民政府市场监督管理、中小企业、科技、商务、工业和信息化等部门和国有资产监督管理机构", "引导和支持数字经济龙头企业、高新技术企业、专精特新中小企业等市场主体的发展，推动行业领军企业、国有企业实施平台化发展战略，做大数字产业市场主体，培育多层次的企业梯队", .duty⟩
theorem rule_807617607413_59 (e : Evidence) :
    review check_807617607413_59 e = finding check_807617607413_59.role true ↔ e.sameCase = true ∧
    e.identity check_807617607413_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_807617607413_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_807617607413_59.office check_807617607413_59.remit = .yes :=
  seen_iff check_807617607413_59 e
example : tests check_807617607413_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
