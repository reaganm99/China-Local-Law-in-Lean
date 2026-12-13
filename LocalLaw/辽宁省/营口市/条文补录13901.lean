import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五条（节选）　生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_326ad5b7b7fa_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_326ad5b7b7fa_5 (e : Evidence) :
    completed check_326ad5b7b7fa_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_326ad5b7b7fa_5.scope = .yes ∧
    e.identity check_326ad5b7b7fa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_326ad5b7b7fa_5.office check_326ad5b7b7fa_5.task = .yes ∧
    e.recorded check_326ad5b7b7fa_5.office check_326ad5b7b7fa_5.task = .yes ∧ routeCheck check_326ad5b7b7fa_5.route e = .yes :=
  completed_iff check_326ad5b7b7fa_5 e
example : tests check_326ad5b7b7fa_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第六条（节选）　生态环境主管部门对河流水污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_9fe317f3f6e9_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对河流水污染防治实施统一监督管理", .routine⟩
theorem rule_9fe317f3f6e9_6 (e : Evidence) :
    completed check_9fe317f3f6e9_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fe317f3f6e9_6.scope = .yes ∧
    e.identity check_9fe317f3f6e9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fe317f3f6e9_6.office check_9fe317f3f6e9_6.task = .yes ∧
    e.recorded check_9fe317f3f6e9_6.office check_9fe317f3f6e9_6.task = .yes ∧ routeCheck check_9fe317f3f6e9_6.route e = .yes :=
  completed_iff check_9fe317f3f6e9_6 e
example : tests check_9fe317f3f6e9_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第八条（节选）　市和县（市）区人民政府根据河流水环境保护目标，实行目标责任制和考核评价制度，将河流水环境保护目标完成情况纳入对本级人民政府部门和下级人民政府及其负责人的考核内容。
指定主体实际经办的核对
-/
def check_9fe317f3f6e9_8 : Rule :=
  ⟨"市和县（市）区人民政府", "市和县（市）区人民政府", "根据河流水环境保护目标，实行目标责任制和考核评价制度，将河流水环境保护目标完成情况纳入对本级人民政府部门和下级人民政府及其负责人的考核内容", .routine⟩
theorem rule_9fe317f3f6e9_8 (e : Evidence) :
    completed check_9fe317f3f6e9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fe317f3f6e9_8.scope = .yes ∧
    e.identity check_9fe317f3f6e9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fe317f3f6e9_8.office check_9fe317f3f6e9_8.task = .yes ∧
    e.recorded check_9fe317f3f6e9_8.office check_9fe317f3f6e9_8.task = .yes ∧ routeCheck check_9fe317f3f6e9_8.route e = .yes :=
  completed_iff check_9fe317f3f6e9_8 e
example : tests check_9fe317f3f6e9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
