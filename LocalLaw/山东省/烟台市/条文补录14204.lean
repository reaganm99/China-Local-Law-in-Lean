import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第六条（节选）　生产经营单位对本单位的安全生产承担主体责任，并实行全员安全生产责任制。
指定主体实际经办的核对
-/
def check_a3518b1c0700_6 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "对本单位的安全生产承担主体责任，并实行全员安全生产责任制", .routine⟩
theorem rule_a3518b1c0700_6 (e : Evidence) :
    completed check_a3518b1c0700_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3518b1c0700_6.scope = .yes ∧
    e.identity check_a3518b1c0700_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3518b1c0700_6.office check_a3518b1c0700_6.task = .yes ∧
    e.recorded check_a3518b1c0700_6.office check_a3518b1c0700_6.task = .yes ∧ routeCheck check_a3518b1c0700_6.route e = .yes :=
  completed_iff check_a3518b1c0700_6 e
example : tests check_a3518b1c0700_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第八条（节选）　生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督，维护职工在安全生产方面的合法权益。
指定主体实际经办的核对
-/
def check_a3518b1c0700_8 : Rule :=
  ⟨"生产经营单位的工会", "生产经营单位的工会", "依法组织职工参加本单位安全生产工作的民主管理和民主监督，维护职工在安全生产方面的合法权益", .routine⟩
theorem rule_a3518b1c0700_8 (e : Evidence) :
    completed check_a3518b1c0700_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3518b1c0700_8.scope = .yes ∧
    e.identity check_a3518b1c0700_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3518b1c0700_8.office check_a3518b1c0700_8.task = .yes ∧
    e.recorded check_a3518b1c0700_8.office check_a3518b1c0700_8.task = .yes ∧ routeCheck check_a3518b1c0700_8.route e = .yes :=
  completed_iff check_a3518b1c0700_8 e
example : tests check_a3518b1c0700_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
