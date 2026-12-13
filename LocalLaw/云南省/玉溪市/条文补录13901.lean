import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第四条（节选）　本市建立城市更新组织领导和工作协调机制。
指定主体实际经办的核对
-/
def check_bf961083adc0_4 : Rule :=
  ⟨"本市建立城市更新组织", "本市建立城市更新组织", "领导和工作协调机制", .routine⟩
theorem rule_bf961083adc0_4 (e : Evidence) :
    completed check_bf961083adc0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_bf961083adc0_4.scope = .yes ∧
    e.identity check_bf961083adc0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bf961083adc0_4.office check_bf961083adc0_4.task = .yes ∧
    e.recorded check_bf961083adc0_4.office check_bf961083adc0_4.task = .yes ∧ routeCheck check_bf961083adc0_4.route e = .yes :=
  completed_iff check_bf961083adc0_4 e
example : tests check_bf961083adc0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
