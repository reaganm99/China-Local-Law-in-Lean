import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第五条（节选）　机场、铁路的管理机构根据国家规定负责本行业相关场所的控制吸烟工作。
明示公共机构与工作事项核对
-/
def check_6468c4915423_5 : Rule :=
  ⟨"机场、铁路的管理机构", "根据国家规定负责本行业相关场所的控制吸烟工作", .responsible⟩
theorem rule_6468c4915423_5 (e : Evidence) :
    review check_6468c4915423_5 e = finding check_6468c4915423_5.role true ↔ e.sameCase = true ∧
    e.identity check_6468c4915423_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6468c4915423_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6468c4915423_5.office check_6468c4915423_5.remit = .yes :=
  seen_iff check_6468c4915423_5 e
example : tests check_6468c4915423_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第十八条（节选）　卫生健康、生态环境、民族宗教、体育等部门依法履行旅游市场监督管理的相关职责。
明示公共机构与工作事项核对
-/
def check_282bce5024c0_18 : Rule :=
  ⟨"卫生健康、生态环境、民族宗教、体育等部门", "依法履行旅游市场监督管理的相关职责", .responsible⟩
theorem rule_282bce5024c0_18 (e : Evidence) :
    review check_282bce5024c0_18 e = finding check_282bce5024c0_18.role true ↔ e.sameCase = true ∧
    e.identity check_282bce5024c0_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_282bce5024c0_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_282bce5024c0_18.office check_282bce5024c0_18.remit = .yes :=
  seen_iff check_282bce5024c0_18 e
example : tests check_282bce5024c0_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十七条（节选）　市、县（区）人民政府加强与湟水流域上下游、左右岸、干支流同级人民政府的联系，协商建立湟水流域生态保护信息共享、生态环境风险评估与预警、联合执法、突发生态环境事件和重大自然灾害应急联动等生态保护与修复协作机制，解决湟水流域生态保护与修复中的重大问题。
明示公共机构与工作事项核对
-/
def check_6ace1ba4279a_17 : Rule :=
  ⟨"市、县（区）人民政府", "加强与湟水流域上下游、左右岸、干支流同级人民政府的联系，协商建立湟水流域生态保护信息共享、生态环境风险评估与预警、联合执法、突发生态环境事件和重大自然灾害应急联动等生态保护与修复协作机制，解决湟水流域生态保护与修复中的重大问题", .responsible⟩
theorem rule_6ace1ba4279a_17 (e : Evidence) :
    review check_6ace1ba4279a_17 e = finding check_6ace1ba4279a_17.role true ↔ e.sameCase = true ∧
    e.identity check_6ace1ba4279a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ace1ba4279a_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ace1ba4279a_17.office check_6ace1ba4279a_17.remit = .yes :=
  seen_iff check_6ace1ba4279a_17 e
example : tests check_6ace1ba4279a_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第五条（节选）　生活垃圾分类管理工作坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行原则，推动实现生活垃圾减量化、资源化、无害化。
明示公共机构与工作事项核对
-/
def check_31c67b253720_5 : Rule :=
  ⟨"生活垃圾分类管理工作坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行原则，推动实现生活垃圾减量化、资源化、无害化", .responsible⟩
theorem rule_31c67b253720_5 (e : Evidence) :
    review check_31c67b253720_5 e = finding check_31c67b253720_5.role true ↔ e.sameCase = true ∧
    e.identity check_31c67b253720_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c67b253720_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c67b253720_5.office check_31c67b253720_5.remit = .yes :=
  seen_iff check_31c67b253720_5 e
example : tests check_31c67b253720_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
