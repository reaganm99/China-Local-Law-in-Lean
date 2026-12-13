import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十六条（节选）　无固定收入的代表履行代表职务时，由本级财政给予补贴。
指定主体实际经办的核对
-/
def check_fc288d91b5cd_56 : Rule :=
  ⟨"无固定收入的代表履行代表职务时，由", "本级财政", "给予补贴", .routine⟩
theorem rule_fc288d91b5cd_56 (e : Evidence) :
    completed check_fc288d91b5cd_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc288d91b5cd_56.scope = .yes ∧
    e.identity check_fc288d91b5cd_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc288d91b5cd_56.office check_fc288d91b5cd_56.task = .yes ∧
    e.recorded check_fc288d91b5cd_56.office check_fc288d91b5cd_56.task = .yes ∧ routeCheck check_fc288d91b5cd_56.route e = .yes :=
  completed_iff check_fc288d91b5cd_56 e
example : tests check_fc288d91b5cd_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
