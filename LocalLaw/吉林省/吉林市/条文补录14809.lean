import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第三十三条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
指定主体实际经办的核对
-/
def check_0939d49d0a2d_33 : Rule :=
  ⟨"本条例由", "吉林市人民代表大会常务委员会", "负责解释", .routine⟩
theorem rule_0939d49d0a2d_33 (e : Evidence) :
    completed check_0939d49d0a2d_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_0939d49d0a2d_33.scope = .yes ∧
    e.identity check_0939d49d0a2d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0939d49d0a2d_33.office check_0939d49d0a2d_33.task = .yes ∧
    e.recorded check_0939d49d0a2d_33.office check_0939d49d0a2d_33.task = .yes ∧ routeCheck check_0939d49d0a2d_33.route e = .yes :=
  completed_iff check_0939d49d0a2d_33 e
example : tests check_0939d49d0a2d_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
