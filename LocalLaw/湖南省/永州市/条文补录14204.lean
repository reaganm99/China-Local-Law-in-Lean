import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第五十条（节选）　本条例经湖南省人民代表大会常务委员会批准，由永州市人民代表大会常务委员会公布，自2018年6月1日起施行。
指定主体实际经办的核对
-/
def check_bb2df585d2b3_50 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准，由", "永州市人民代表大会常务委员会", "公布，自2018年6月1日起施行", .routine⟩
theorem rule_bb2df585d2b3_50 (e : Evidence) :
    completed check_bb2df585d2b3_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb2df585d2b3_50.scope = .yes ∧
    e.identity check_bb2df585d2b3_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb2df585d2b3_50.office check_bb2df585d2b3_50.task = .yes ∧
    e.recorded check_bb2df585d2b3_50.office check_bb2df585d2b3_50.task = .yes ∧ routeCheck check_bb2df585d2b3_50.route e = .yes :=
  completed_iff check_bb2df585d2b3_50 e
example : tests check_bb2df585d2b3_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
