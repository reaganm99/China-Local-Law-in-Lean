import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十九条（节选）　市场监督管理部门负责关闭相关动物、动物产品交易市场；
同一办理主体的机构身份与职责记录
-/
def check_1328765c49c7_19 : Rule :=
  ⟨"市场监督管理部门", "关闭相关动物、动物产品交易市场", .responsible⟩
theorem rule_1328765c49c7_19 (e : Evidence) :
    review check_1328765c49c7_19 e = finding check_1328765c49c7_19.role true ↔ e.sameCase = true ∧
    e.identity check_1328765c49c7_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1328765c49c7_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1328765c49c7_19.office check_1328765c49c7_19.remit = .yes :=
  seen_iff check_1328765c49c7_19 e
example : tests check_1328765c49c7_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第六条（节选）　发展改革、教育、科技、公安、财政、自然资源、住房城乡建设、交通运输、水利、商务、文化和旅游、工业和信息化、市场监管、新闻出版、通信管理、气象等部门，负责职责范围内的相关地名管理工作。
同一办理主体的机构身份与职责记录
-/
def check_fb58d434371f_6 : Rule :=
  ⟨"发展改革、教育、科技、公安、财政、自然资源、住房城乡建设、交通运输、水利、商务、文化和旅游、工业和信息化、市场监管、新闻出版、通信管理、气象等部门", "职责范围内的相关地名管理工作", .responsible⟩
theorem rule_fb58d434371f_6 (e : Evidence) :
    review check_fb58d434371f_6 e = finding check_fb58d434371f_6.role true ↔ e.sameCase = true ∧
    e.identity check_fb58d434371f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb58d434371f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb58d434371f_6.office check_fb58d434371f_6.remit = .yes :=
  seen_iff check_fb58d434371f_6 e
example : tests check_fb58d434371f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十一条（节选）　理事会、监事会向会员代表大会负责并报告工作，接受其监督。
同一办理主体的机构身份与职责记录
-/
def check_b65dfe32da79_11 : Rule :=
  ⟨"理事会、监事会向会员代表大会", "并报告工作，接受其监督", .responsible⟩
theorem rule_b65dfe32da79_11 (e : Evidence) :
    review check_b65dfe32da79_11 e = finding check_b65dfe32da79_11.role true ↔ e.sameCase = true ∧
    e.identity check_b65dfe32da79_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b65dfe32da79_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b65dfe32da79_11.office check_b65dfe32da79_11.remit = .yes :=
  seen_iff check_b65dfe32da79_11 e
example : tests check_b65dfe32da79_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
