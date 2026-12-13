import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十五条（节选）　临时停车场设置的程序、标准和监督管理具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_845971afebf1_15 : Rule :=
  ⟨"临时停车场设置的程序、标准和监督管理具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_845971afebf1_15 (e : Evidence) :
    completed check_845971afebf1_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_845971afebf1_15.scope = .yes ∧
    e.identity check_845971afebf1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_845971afebf1_15.office check_845971afebf1_15.task = .yes ∧
    e.recorded check_845971afebf1_15.office check_845971afebf1_15.task = .yes ∧ routeCheck check_845971afebf1_15.route e = .yes :=
  completed_iff check_845971afebf1_15 e
example : tests check_845971afebf1_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处按照职责，做好辖区内红色文化遗存保护利用工作。
指定主体实际经办的核对
-/
def check_79bd50ab3973_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "按照职责，做好辖区内红色文化遗存保护利用工作", .routine⟩
theorem rule_79bd50ab3973_7 (e : Evidence) :
    completed check_79bd50ab3973_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_79bd50ab3973_7.scope = .yes ∧
    e.identity check_79bd50ab3973_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_79bd50ab3973_7.office check_79bd50ab3973_7.task = .yes ∧
    e.recorded check_79bd50ab3973_7.office check_79bd50ab3973_7.task = .yes ∧ routeCheck check_79bd50ab3973_7.route e = .yes :=
  completed_iff check_79bd50ab3973_7 e
example : tests check_79bd50ab3973_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
