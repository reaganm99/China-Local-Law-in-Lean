import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第九条（节选）　医疗机构所在地、患者户籍所在地或者居住地乡镇人民政府、街道办事处、村（居）民委员会以及相关单位，负责配合县级以上人民政府及其相关部门做好医疗纠纷预防与处理工作。
同一办理主体的机构身份与职责记录
-/
def check_6bc161365c4e_9 : Rule :=
  ⟨"医疗机构所在地、患者户籍所在地或者居住地乡镇人民政府、街道办事处、村（居）民委员会以及相关单位", "配合县级以上人民政府及其相关部门做好医疗纠纷预防与处理工作", .responsible⟩
theorem rule_6bc161365c4e_9 (e : Evidence) :
    review check_6bc161365c4e_9 e = finding check_6bc161365c4e_9.role true ↔ e.sameCase = true ∧
    e.identity check_6bc161365c4e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bc161365c4e_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bc161365c4e_9.office check_6bc161365c4e_9.remit = .yes :=
  seen_iff check_6bc161365c4e_9 e
example : tests check_6bc161365c4e_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四十四条（节选）　设区的市人民政府应当设立专门医院，或者在有条件的医疗机构内开辟专门区域，收治强制隔离戒毒场所无法收戒的病残强制隔离戒毒人员。
同一办理主体的机构身份与应办事项记录
-/
def check_e7b1b9dea823_44 : Rule :=
  ⟨"设区的市人民政府", "设立专门医院，或者在有条件的医疗机构内开辟专门区域，收治强制隔离戒毒场所无法收戒的病残强制隔离戒毒人员", .duty⟩
theorem rule_e7b1b9dea823_44 (e : Evidence) :
    review check_e7b1b9dea823_44 e = finding check_e7b1b9dea823_44.role true ↔ e.sameCase = true ∧
    e.identity check_e7b1b9dea823_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7b1b9dea823_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7b1b9dea823_44.office check_e7b1b9dea823_44.remit = .yes :=
  seen_iff check_e7b1b9dea823_44 e
example : tests check_e7b1b9dea823_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
