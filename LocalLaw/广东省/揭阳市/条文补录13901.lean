import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第三条（节选）　建立健全党建引领下的村（居）民委员会、业主委员会、物业管理委员会、物业服务人协调运行机制，形成基层治理合力。
指定主体实际经办的核对
-/
def check_a0526a89e243_3 : Rule :=
  ⟨"建立健全党建引领下的村（居）民委员会、业主委员会、物业管理委员会、物业服务人", "建立健全党建引领下的村（居）民委员会、业主委员会、物业管理委员会、物业服务人", "协调运行机制，形成基层治理合力", .routine⟩
theorem rule_a0526a89e243_3 (e : Evidence) :
    completed check_a0526a89e243_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_a0526a89e243_3.scope = .yes ∧
    e.identity check_a0526a89e243_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a0526a89e243_3.office check_a0526a89e243_3.task = .yes ∧
    e.recorded check_a0526a89e243_3.office check_a0526a89e243_3.task = .yes ∧ routeCheck check_a0526a89e243_3.route e = .yes :=
  completed_iff check_a0526a89e243_3 e
example : tests check_a0526a89e243_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第三十七条（节选）　自行管理方案的示范文本由市住房城乡建设主管部门制定公布。
指定主体实际经办的核对
-/
def check_a0526a89e243_37 : Rule :=
  ⟨"自行管理方案的示范文本由", "市住房城乡建设主管部门", "制定公布", .routine⟩
theorem rule_a0526a89e243_37 (e : Evidence) :
    completed check_a0526a89e243_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_a0526a89e243_37.scope = .yes ∧
    e.identity check_a0526a89e243_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a0526a89e243_37.office check_a0526a89e243_37.task = .yes ∧
    e.recorded check_a0526a89e243_37.office check_a0526a89e243_37.task = .yes ∧ routeCheck check_a0526a89e243_37.route e = .yes :=
  completed_iff check_a0526a89e243_37 e
example : tests check_a0526a89e243_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
