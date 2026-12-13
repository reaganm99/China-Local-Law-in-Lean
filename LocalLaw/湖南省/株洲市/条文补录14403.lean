import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第四十八条（节选）　本条例经省人民代表大会常务委员会批准，由市人民代表大会常务委员会公布施行。
指定主体实际经办的核对
-/
def check_ed2baa808c77_48 : Rule :=
  ⟨"本条例经省人民代表大会常务委员会批准，由", "市人民代表大会常务委员会", "公布施行", .routine⟩
theorem rule_ed2baa808c77_48 (e : Evidence) :
    completed check_ed2baa808c77_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_ed2baa808c77_48.scope = .yes ∧
    e.identity check_ed2baa808c77_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ed2baa808c77_48.office check_ed2baa808c77_48.task = .yes ∧
    e.recorded check_ed2baa808c77_48.office check_ed2baa808c77_48.task = .yes ∧ routeCheck check_ed2baa808c77_48.route e = .yes :=
  completed_iff check_ed2baa808c77_48 e
example : tests check_ed2baa808c77_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
