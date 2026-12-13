import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十五条（节选）　市人民政府、临泽县人民政府、肃南县人民政府对单位和个人因保护七彩丹霞受到的损失予以适当补偿。
指定主体实际经办的核对
-/
def check_b7e42252e9a9_15 : Rule :=
  ⟨"市人民政府、临泽县人民政府、肃南县人民政府", "市人民政府、临泽县人民政府、肃南县人民政府", "对单位和个人因保护七彩丹霞受到的损失予以适当补偿", .routine⟩
theorem rule_b7e42252e9a9_15 (e : Evidence) :
    completed check_b7e42252e9a9_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7e42252e9a9_15.scope = .yes ∧
    e.identity check_b7e42252e9a9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7e42252e9a9_15.office check_b7e42252e9a9_15.task = .yes ∧
    e.recorded check_b7e42252e9a9_15.office check_b7e42252e9a9_15.task = .yes ∧ routeCheck check_b7e42252e9a9_15.route e = .yes :=
  completed_iff check_b7e42252e9a9_15 e
example : tests check_b7e42252e9a9_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
