import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门建立志愿服务保障和激励机制，为志愿服务提供指导和帮助，维护志愿者和志愿服务组织的合法权益，推动“志愿之城”建设。
指定主体实际经办的核对
-/
def check_43dc1652ebf3_18 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "建立志愿服务保障和激励机制，为志愿服务提供指导和帮助，维护志愿者和志愿服务组织的合法权益，推动“志愿之城”建设", .routine⟩
theorem rule_43dc1652ebf3_18 (e : Evidence) :
    completed check_43dc1652ebf3_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_43dc1652ebf3_18.scope = .yes ∧
    e.identity check_43dc1652ebf3_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43dc1652ebf3_18.office check_43dc1652ebf3_18.task = .yes ∧
    e.recorded check_43dc1652ebf3_18.office check_43dc1652ebf3_18.task = .yes ∧ routeCheck check_43dc1652ebf3_18.route e = .yes :=
  completed_iff check_43dc1652ebf3_18 e
example : tests check_43dc1652ebf3_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
