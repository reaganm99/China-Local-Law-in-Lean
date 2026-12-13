import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第六十条（节选）　市人民代表大会常务委员会有关工作机构在地方性法规实施满两年后组织立法后评估。
指定主体实际经办的核对
-/
def check_fe4c05c628f2_60 : Rule :=
  ⟨"市人民代表大会常务委员会有关工作机构", "市人民代表大会常务委员会有关工作机构", "在地方性法规实施满两年后组织立法后评估", .routine⟩
theorem rule_fe4c05c628f2_60 (e : Evidence) :
    completed check_fe4c05c628f2_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe4c05c628f2_60.scope = .yes ∧
    e.identity check_fe4c05c628f2_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe4c05c628f2_60.office check_fe4c05c628f2_60.task = .yes ∧
    e.recorded check_fe4c05c628f2_60.office check_fe4c05c628f2_60.task = .yes ∧ routeCheck check_fe4c05c628f2_60.route e = .yes :=
  completed_iff check_fe4c05c628f2_60 e
example : tests check_fe4c05c628f2_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第五条（节选）　物业服务人按照物业服务合同约定，履行供热用热服务职责。
指定主体实际经办的核对
-/
def check_f61ebcd47d51_5 : Rule :=
  ⟨"物业服务人", "物业服务人", "按照物业服务合同约定，履行供热用热服务职责", .routine⟩
theorem rule_f61ebcd47d51_5 (e : Evidence) :
    completed check_f61ebcd47d51_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f61ebcd47d51_5.scope = .yes ∧
    e.identity check_f61ebcd47d51_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f61ebcd47d51_5.office check_f61ebcd47d51_5.task = .yes ∧
    e.recorded check_f61ebcd47d51_5.office check_f61ebcd47d51_5.task = .yes ∧ routeCheck check_f61ebcd47d51_5.route e = .yes :=
  completed_iff check_f61ebcd47d51_5 e
example : tests check_f61ebcd47d51_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十一条（节选）　建设单位依法承担供热系统保修期内的保修责任。
指定主体实际经办的核对
-/
def check_f61ebcd47d51_11 : Rule :=
  ⟨"建设单位", "建设单位", "依法承担供热系统保修期内的保修责任", .routine⟩
theorem rule_f61ebcd47d51_11 (e : Evidence) :
    completed check_f61ebcd47d51_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_f61ebcd47d51_11.scope = .yes ∧
    e.identity check_f61ebcd47d51_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f61ebcd47d51_11.office check_f61ebcd47d51_11.task = .yes ∧
    e.recorded check_f61ebcd47d51_11.office check_f61ebcd47d51_11.task = .yes ∧ routeCheck check_f61ebcd47d51_11.route e = .yes :=
  completed_iff check_f61ebcd47d51_11 e
example : tests check_f61ebcd47d51_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
