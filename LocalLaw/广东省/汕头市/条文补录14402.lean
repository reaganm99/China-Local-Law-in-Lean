import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四条（节选）　常务委员会审议议案、决定问题实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_bc010170df86_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_bc010170df86_4 (e : Evidence) :
    completed check_bc010170df86_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc010170df86_4.scope = .yes ∧
    e.identity check_bc010170df86_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc010170df86_4.office check_bc010170df86_4.task = .yes ∧
    e.recorded check_bc010170df86_4.office check_bc010170df86_4.task = .yes ∧ routeCheck check_bc010170df86_4.route e = .yes :=
  completed_iff check_bc010170df86_4 e
example : tests check_bc010170df86_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
