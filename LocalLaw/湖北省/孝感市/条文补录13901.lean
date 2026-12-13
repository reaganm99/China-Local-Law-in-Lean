import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第六条（节选）　各级河湖长分级分段组织领导相应河湖的管理和保护工作，督促落实上下游、左右岸联防联控责任，并对相应河湖下一级河湖长履职情况进行指导和检查。
指定主体实际经办的核对
-/
def check_8876d6ab3c17_6 : Rule :=
  ⟨"各级河湖长分级分段组织", "各级河湖长分级分段组织", "领导相应河湖的管理和保护工作，督促落实上下游、左右岸联防联控责任，并对相应河湖下一级河湖长履职情况进行指导和检查", .routine⟩
theorem rule_8876d6ab3c17_6 (e : Evidence) :
    completed check_8876d6ab3c17_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_8876d6ab3c17_6.scope = .yes ∧
    e.identity check_8876d6ab3c17_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8876d6ab3c17_6.office check_8876d6ab3c17_6.task = .yes ∧
    e.recorded check_8876d6ab3c17_6.office check_8876d6ab3c17_6.task = .yes ∧ routeCheck check_8876d6ab3c17_6.route e = .yes :=
  completed_iff check_8876d6ab3c17_6 e
example : tests check_8876d6ab3c17_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
