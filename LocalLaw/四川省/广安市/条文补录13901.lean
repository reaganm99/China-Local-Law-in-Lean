import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十五条（节选）　市人民政府根据邓小平故里历史文化遗存性质确定保护名录。
指定主体实际经办的核对
-/
def check_23d23624f703_15 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据邓小平故里历史文化遗存性质确定保护名录", .routine⟩
theorem rule_23d23624f703_15 (e : Evidence) :
    completed check_23d23624f703_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_23d23624f703_15.scope = .yes ∧
    e.identity check_23d23624f703_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_23d23624f703_15.office check_23d23624f703_15.task = .yes ∧
    e.recorded check_23d23624f703_15.office check_23d23624f703_15.task = .yes ∧ routeCheck check_23d23624f703_15.route e = .yes :=
  completed_iff check_23d23624f703_15 e
example : tests check_23d23624f703_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十八条（节选）　市人民政府按照保护对象的特征和价值分别制定二级保护、一级保护、特级保护措施，并向社会公布。
指定主体实际经办的核对
-/
def check_23d23624f703_18 : Rule :=
  ⟨"市人民政府", "市人民政府", "按照保护对象的特征和价值分别制定二级保护、一级保护、特级保护措施，并向社会公布", .routine⟩
theorem rule_23d23624f703_18 (e : Evidence) :
    completed check_23d23624f703_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_23d23624f703_18.scope = .yes ∧
    e.identity check_23d23624f703_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_23d23624f703_18.office check_23d23624f703_18.task = .yes ∧
    e.recorded check_23d23624f703_18.office check_23d23624f703_18.task = .yes ∧ routeCheck check_23d23624f703_18.route e = .yes :=
  completed_iff check_23d23624f703_18 e
example : tests check_23d23624f703_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
