import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第五条（节选）　生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_2a5cc839d0b2_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_2a5cc839d0b2_5 (e : Evidence) :
    completed check_2a5cc839d0b2_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2a5cc839d0b2_5.scope = .yes ∧
    e.identity check_2a5cc839d0b2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2a5cc839d0b2_5.office check_2a5cc839d0b2_5.task = .yes ∧
    e.recorded check_2a5cc839d0b2_5.office check_2a5cc839d0b2_5.task = .yes ∧ routeCheck check_2a5cc839d0b2_5.route e = .yes :=
  completed_iff check_2a5cc839d0b2_5 e
example : tests check_2a5cc839d0b2_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十九条（节选）　市、有关县（区）水行政主管部门对马颊河河道实行定期清淤疏浚，保证河道畅通。
指定主体实际经办的核对
-/
def check_64efa20cae60_29 : Rule :=
  ⟨"市、有关县（区）水行政主管部门", "市、有关县（区）水行政主管部门", "对马颊河河道实行定期清淤疏浚，保证河道畅通", .routine⟩
theorem rule_64efa20cae60_29 (e : Evidence) :
    completed check_64efa20cae60_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_64efa20cae60_29.scope = .yes ∧
    e.identity check_64efa20cae60_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64efa20cae60_29.office check_64efa20cae60_29.task = .yes ∧
    e.recorded check_64efa20cae60_29.office check_64efa20cae60_29.task = .yes ∧ routeCheck check_64efa20cae60_29.route e = .yes :=
  completed_iff check_64efa20cae60_29 e
example : tests check_64efa20cae60_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
