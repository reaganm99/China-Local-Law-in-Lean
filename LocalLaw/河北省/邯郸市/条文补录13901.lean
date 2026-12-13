import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第五条（节选）　市教育行政部门对全市学校安全工作进行指导和监督。
指定主体实际经办的核对
-/
def check_a968ed3179a0_5 : Rule :=
  ⟨"市教育行政部门", "市教育行政部门", "对全市学校安全工作进行指导和监督", .routine⟩
theorem rule_a968ed3179a0_5 (e : Evidence) :
    completed check_a968ed3179a0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a968ed3179a0_5.scope = .yes ∧
    e.identity check_a968ed3179a0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a968ed3179a0_5.office check_a968ed3179a0_5.task = .yes ∧
    e.recorded check_a968ed3179a0_5.office check_a968ed3179a0_5.task = .yes ∧ routeCheck check_a968ed3179a0_5.route e = .yes :=
  completed_iff check_a968ed3179a0_5 e
example : tests check_a968ed3179a0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第六条（节选）　学校对本校安全工作负有管理责任，校长是学校安全工作的第一责任人。
指定主体实际经办的核对
-/
def check_a968ed3179a0_6 : Rule :=
  ⟨"学校", "学校", "对本校安全工作负有管理责任，校长是学校安全工作的第一责任人", .routine⟩
theorem rule_a968ed3179a0_6 (e : Evidence) :
    completed check_a968ed3179a0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a968ed3179a0_6.scope = .yes ∧
    e.identity check_a968ed3179a0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a968ed3179a0_6.office check_a968ed3179a0_6.task = .yes ∧
    e.recorded check_a968ed3179a0_6.office check_a968ed3179a0_6.task = .yes ∧ routeCheck check_a968ed3179a0_6.route e = .yes :=
  completed_iff check_a968ed3179a0_6 e
example : tests check_a968ed3179a0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第五条（节选）　居住证的申领、发放、使用等相关服务管理工作所需经费由各级人民政府列入同级财政预算，确保相关工作正常开展。
指定主体实际经办的核对
-/
def check_6a37607592b5_5 : Rule :=
  ⟨"居住证的申领、发放、使用等相关服务管理工作所需经费由", "各级人民政府", "列入同级财政预算，确保相关工作正常开展", .routine⟩
theorem rule_6a37607592b5_5 (e : Evidence) :
    completed check_6a37607592b5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6a37607592b5_5.scope = .yes ∧
    e.identity check_6a37607592b5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6a37607592b5_5.office check_6a37607592b5_5.task = .yes ∧
    e.recorded check_6a37607592b5_5.office check_6a37607592b5_5.task = .yes ∧ routeCheck check_6a37607592b5_5.route e = .yes :=
  completed_iff check_6a37607592b5_5 e
example : tests check_6a37607592b5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内气象灾害防御工作的组织、协调、领导，设立气象灾害防御指挥机构，将气象灾害的防御纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算。
指定主体实际经办的核对
-/
def check_f1b305a135e4_4 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "负责本行政区域内气象灾害防御工作的组织、协调、领导，设立气象灾害防御指挥机构，将气象灾害的防御纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算", .routine⟩
theorem rule_f1b305a135e4_4 (e : Evidence) :
    completed check_f1b305a135e4_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f1b305a135e4_4.scope = .yes ∧
    e.identity check_f1b305a135e4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f1b305a135e4_4.office check_f1b305a135e4_4.task = .yes ∧
    e.recorded check_f1b305a135e4_4.office check_f1b305a135e4_4.task = .yes ∧ routeCheck check_f1b305a135e4_4.route e = .yes :=
  completed_iff check_f1b305a135e4_4 e
example : tests check_f1b305a135e4_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
