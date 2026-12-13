import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十八条（节选）　市场监督管理部门负责关闭相关动物和动物产品交易市场；
同一办理主体的机构身份与职责记录
-/
def check_5ece0de69ede_28 : Rule :=
  ⟨"市场监督管理部门", "关闭相关动物和动物产品交易市场", .responsible⟩
theorem rule_5ece0de69ede_28 (e : Evidence) :
    review check_5ece0de69ede_28 e = finding check_5ece0de69ede_28.role true ↔ e.sameCase = true ∧
    e.identity check_5ece0de69ede_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ece0de69ede_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ece0de69ede_28.office check_5ece0de69ede_28.remit = .yes :=
  seen_iff check_5ece0de69ede_28 e
example : tests check_5ece0de69ede_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第十一条（节选）　开发区管理机构、工业园区管理机构等人民政府的派出机关，负责管理区域内的消防工作，按照本条例履行同级别人民政府的消防工作职责。
同一办理主体的机构身份与职责记录
-/
def check_f1006d1b24f5_11 : Rule :=
  ⟨"开发区管理机构、工业园区管理机构等人民政府的派出机关", "管理区域内的消防工作，按照本条例履行同级别人民政府的消防工作职责", .responsible⟩
theorem rule_f1006d1b24f5_11 (e : Evidence) :
    review check_f1006d1b24f5_11 e = finding check_f1006d1b24f5_11.role true ↔ e.sameCase = true ∧
    e.identity check_f1006d1b24f5_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1006d1b24f5_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1006d1b24f5_11.office check_f1006d1b24f5_11.remit = .yes :=
  seen_iff check_f1006d1b24f5_11 e
example : tests check_f1006d1b24f5_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第五十条（节选）　旗县级以上人民政府及其有关部门可以通过政府购买服务等方式，引导、培育、扶持医疗机构、社会组织、社会工作者和志愿者参与禁毒宣传教育、戒毒治疗、戒毒康复指导和吸毒人员心理干预等社会服务。
同一办理主体的机构身份与可选事项记录
-/
def check_ebdd3694c9a4_50 : Rule :=
  ⟨"旗县级以上人民政府及其有关部门", "通过政府购买服务等方式，引导、培育、扶持医疗机构、社会组织、社会工作者和志愿者参与禁毒宣传教育、戒毒治疗、戒毒康复指导和吸毒人员心理干预等社会服务", .permission⟩
theorem rule_ebdd3694c9a4_50 (e : Evidence) :
    review check_ebdd3694c9a4_50 e = finding check_ebdd3694c9a4_50.role true ↔ e.sameCase = true ∧
    e.identity check_ebdd3694c9a4_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebdd3694c9a4_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebdd3694c9a4_50.office check_ebdd3694c9a4_50.remit = .yes :=
  seen_iff check_ebdd3694c9a4_50 e
example : tests check_ebdd3694c9a4_50 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
