import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第六十条（节选）　本细则应用中的问题，由省人民代表大会常务委员会负责解释。
指定主体实际经办的核对
-/
def check_187968d4aeae_60 : Rule :=
  ⟨"本细则应用中的问题，由", "省人民代表大会常务委员会", "负责解释", .routine⟩
theorem rule_187968d4aeae_60 (e : Evidence) :
    completed check_187968d4aeae_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_187968d4aeae_60.scope = .yes ∧
    e.identity check_187968d4aeae_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_187968d4aeae_60.office check_187968d4aeae_60.task = .yes ∧
    e.recorded check_187968d4aeae_60.office check_187968d4aeae_60.task = .yes ∧ routeCheck check_187968d4aeae_60.route e = .yes :=
  completed_iff check_187968d4aeae_60 e
example : tests check_187968d4aeae_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
