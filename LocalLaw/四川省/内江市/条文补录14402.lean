import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十八条（节选）　市人民政府生态环境主管部门开展甜城湖保护范围内水环境质量监测工作，并依法公开监测结果。
指定主体实际经办的核对
-/
def check_5df02355e17d_18 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "开展甜城湖保护范围内水环境质量监测工作，并依法公开监测结果", .routine⟩
theorem rule_5df02355e17d_18 (e : Evidence) :
    completed check_5df02355e17d_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_5df02355e17d_18.scope = .yes ∧
    e.identity check_5df02355e17d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5df02355e17d_18.office check_5df02355e17d_18.task = .yes ∧
    e.recorded check_5df02355e17d_18.office check_5df02355e17d_18.task = .yes ∧ routeCheck check_5df02355e17d_18.route e = .yes :=
  completed_iff check_5df02355e17d_18 e
example : tests check_5df02355e17d_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
