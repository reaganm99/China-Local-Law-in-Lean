import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二十三条（节选）　（四）鼓励文明单位开展城乡结对共建行动，建立完善帮扶机制，明确内容、落实责任。
指定主体实际经办的核对
-/
def check_18b744163704_23 : Rule :=
  ⟨"（四）鼓励文明单位", "（四）鼓励文明单位", "开展城乡结对共建行动，建立完善帮扶机制，明确内容、落实责任", .routine⟩
theorem rule_18b744163704_23 (e : Evidence) :
    completed check_18b744163704_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_18b744163704_23.scope = .yes ∧
    e.identity check_18b744163704_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18b744163704_23.office check_18b744163704_23.task = .yes ∧
    e.recorded check_18b744163704_23.office check_18b744163704_23.task = .yes ∧ routeCheck check_18b744163704_23.route e = .yes :=
  completed_iff check_18b744163704_23 e
example : tests check_18b744163704_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十条（节选）　业主在物业管理活动中根据法律法规、管理规约和物业服务合同，享有业主权利，承担业主义务。
指定主体实际经办的核对
-/
def check_098003c0081d_10 : Rule :=
  ⟨"业主", "业主", "在物业管理活动中根据法律法规、管理规约和物业服务合同，享有业主权利，承担业主义务", .routine⟩
theorem rule_098003c0081d_10 (e : Evidence) :
    completed check_098003c0081d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_098003c0081d_10.scope = .yes ∧
    e.identity check_098003c0081d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_098003c0081d_10.office check_098003c0081d_10.task = .yes ∧
    e.recorded check_098003c0081d_10.office check_098003c0081d_10.task = .yes ∧ routeCheck check_098003c0081d_10.route e = .yes :=
  completed_iff check_098003c0081d_10 e
example : tests check_098003c0081d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三十二条（节选）　业主在固定车位（库）建设的充电设施由充电设施所有人或者其使用人负责管理维护，并承担安全主体责任。
指定主体实际经办的核对
-/
def check_098003c0081d_32 : Rule :=
  ⟨"业主在固定车位（库）建设的充电设施由", "充电设施所有人或者其使用人", "负责管理维护，并承担安全主体责任", .routine⟩
theorem rule_098003c0081d_32 (e : Evidence) :
    completed check_098003c0081d_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_098003c0081d_32.scope = .yes ∧
    e.identity check_098003c0081d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_098003c0081d_32.office check_098003c0081d_32.task = .yes ∧
    e.recorded check_098003c0081d_32.office check_098003c0081d_32.task = .yes ∧ routeCheck check_098003c0081d_32.route e = .yes :=
  completed_iff check_098003c0081d_32 e
example : tests check_098003c0081d_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
