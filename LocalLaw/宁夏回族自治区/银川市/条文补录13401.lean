import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十条（节选）　市、县（市）房地产开发主管部门负责定期对房地产开发企业资质进行动态核查，对资质条件发生变化或者有不良经营行为的房地产开发企业，向原资质审批部门提出调整其资质等级或者注销其资质证书。
机构身份与职责记录
-/
def check_1b968d79ad37_10 : Rule :=
  ⟨"市、县（市）房地产开发主管部门", "定期对房地产开发企业资质进行动态核查，对资质条件发生变化或者有不良经营行为的房地产开发企业，向原资质审批部门提出调整其资质等级或者注销其资质证书", .responsible⟩
theorem rule_1b968d79ad37_10 (e : Evidence) :
    review check_1b968d79ad37_10 e = finding check_1b968d79ad37_10.role true ↔ e.sameCase = true ∧
    e.identity check_1b968d79ad37_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b968d79ad37_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b968d79ad37_10.office check_1b968d79ad37_10.remit = .yes :=
  seen_iff check_1b968d79ad37_10 e
example : tests check_1b968d79ad37_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十三条（节选）　市、县（市）区人民政府住房和城乡建设、水务、城市管理、林草和园林等相关部门应当将建设单位、设计单位、施工单位、监理单位、施工图设计文件审查机构等在海绵城市建设过程中的违法信息推送至银川市公共信用信息共享平台。
机构身份与应办事项记录
-/
def check_3d73bede9706_23 : Rule :=
  ⟨"市、县（市）区人民政府住房和城乡建设、水务、城市管理、林草和园林等相关部门", "将建设单位、设计单位、施工单位、监理单位、施工图设计文件审查机构等在海绵城市建设过程中的违法信息推送至银川市公共信用信息共享平台", .duty⟩
theorem rule_3d73bede9706_23 (e : Evidence) :
    review check_3d73bede9706_23 e = finding check_3d73bede9706_23.role true ↔ e.sameCase = true ∧
    e.identity check_3d73bede9706_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d73bede9706_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d73bede9706_23.office check_3d73bede9706_23.remit = .yes :=
  seen_iff check_3d73bede9706_23 e
example : tests check_3d73bede9706_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第五条（节选）　物业管理协会可以在物业主管部门的指导下，建立行业自律机制，规范行业自我管理行为。
机构身份与可选事项记录
-/
def check_c722dd296872_5 : Rule :=
  ⟨"物业管理协会", "在物业主管部门的指导下，建立行业自律机制，规范行业自我管理行为", .permission⟩
theorem rule_c722dd296872_5 (e : Evidence) :
    review check_c722dd296872_5 e = finding check_c722dd296872_5.role true ↔ e.sameCase = true ∧
    e.identity check_c722dd296872_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c722dd296872_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c722dd296872_5.office check_c722dd296872_5.remit = .yes :=
  seen_iff check_c722dd296872_5 e
example : tests check_c722dd296872_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
