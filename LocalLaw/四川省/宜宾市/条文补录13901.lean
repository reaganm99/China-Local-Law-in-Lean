import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第五条（节选）　市人民政府生态环境主管部门对南广河流域生态环境保护实施统一监督管理。
指定主体实际经办的核对
-/
def check_3e0cae0666fa_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对南广河流域生态环境保护实施统一监督管理", .routine⟩
theorem rule_3e0cae0666fa_5 (e : Evidence) :
    completed check_3e0cae0666fa_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3e0cae0666fa_5.scope = .yes ∧
    e.identity check_3e0cae0666fa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3e0cae0666fa_5.office check_3e0cae0666fa_5.task = .yes ∧
    e.recorded check_3e0cae0666fa_5.office check_3e0cae0666fa_5.task = .yes ∧ routeCheck check_3e0cae0666fa_5.route e = .yes :=
  completed_iff check_3e0cae0666fa_5 e
example : tests check_3e0cae0666fa_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
