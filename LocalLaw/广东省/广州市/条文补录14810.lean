import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第十一条（节选）　建设单位应当保障配套站场与主体工程同步验收、同步投入使用。
机构身份与应办事项记录
-/
def check_ac70a1a9a5c4_11 : Rule :=
  ⟨"建设单位", "保障配套站场与主体工程同步验收、同步投入使用", .duty⟩
theorem rule_ac70a1a9a5c4_11 (e : Evidence) :
    review check_ac70a1a9a5c4_11 e = finding check_ac70a1a9a5c4_11.role true ↔ e.sameCase = true ∧
    e.identity check_ac70a1a9a5c4_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac70a1a9a5c4_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac70a1a9a5c4_11.office check_ac70a1a9a5c4_11.remit = .yes :=
  seen_iff check_ac70a1a9a5c4_11 e
example : tests check_ac70a1a9a5c4_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十一条（节选）　市、区人民政府及发展改革、工业和信息化、商务、市场监管等部门应当统筹推动平台经济与共享经济创新发展，支持企业建设生产服务、生活服务、科技创新、公共服务等互联网平台，推动平台企业建立数据开放机制，鼓励探索共享设备、共享车间、共享工厂、共享科技资源、共享物流、共享出行等共享经济新型组织模式。
机构身份与应办事项记录
-/
def check_7fd2a85a6232_21 : Rule :=
  ⟨"市、区人民政府及发展改革、工业和信息化、商务、市场监管等部门", "统筹推动平台经济与共享经济创新发展，支持企业建设生产服务、生活服务、科技创新、公共服务等互联网平台，推动平台企业建立数据开放机制，鼓励探索共享设备、共享车间、共享工厂、共享科技资源、共享物流、共享出行等共享经济新型组织模式", .duty⟩
theorem rule_7fd2a85a6232_21 (e : Evidence) :
    review check_7fd2a85a6232_21 e = finding check_7fd2a85a6232_21.role true ↔ e.sameCase = true ∧
    e.identity check_7fd2a85a6232_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fd2a85a6232_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fd2a85a6232_21.office check_7fd2a85a6232_21.remit = .yes :=
  seen_iff check_7fd2a85a6232_21 e
example : tests check_7fd2a85a6232_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第二十六条（节选）　市、区人民政府应当支持智能网联汽车应用场景创新，按照从简单到复杂、低风险到高风险等原则，稳妥有序推进智能网联汽车规模化应用。
机构身份与应办事项记录
-/
def check_892ede9c75cb_26 : Rule :=
  ⟨"市、区人民政府", "支持智能网联汽车应用场景创新，按照从简单到复杂、低风险到高风险等原则，稳妥有序推进智能网联汽车规模化应用", .duty⟩
theorem rule_892ede9c75cb_26 (e : Evidence) :
    review check_892ede9c75cb_26 e = finding check_892ede9c75cb_26.role true ↔ e.sameCase = true ∧
    e.identity check_892ede9c75cb_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_892ede9c75cb_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_892ede9c75cb_26.office check_892ede9c75cb_26.remit = .yes :=
  seen_iff check_892ede9c75cb_26 e
example : tests check_892ede9c75cb_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
