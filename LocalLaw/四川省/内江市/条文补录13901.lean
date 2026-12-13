import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十一条（节选）　发展改革、自然资源和规划、住建等有关部门对不影响安全和公共利益的非关键要件在审批流程中探索试点“容缺后补”机制，允许市场主体在竣工验收备案前补齐相关材料。
指定主体实际经办的核对
-/
def check_8dd29563165c_21 : Rule :=
  ⟨"发展改革、自然资源和规划、住建等有关部门", "发展改革、自然资源和规划、住建等有关部门", "对不影响安全和公共利益的非关键要件在审批流程中探索试点“容缺后补”机制，允许市场主体在竣工验收备案前补齐相关材料", .routine⟩
theorem rule_8dd29563165c_21 (e : Evidence) :
    completed check_8dd29563165c_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_8dd29563165c_21.scope = .yes ∧
    e.identity check_8dd29563165c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8dd29563165c_21.office check_8dd29563165c_21.task = .yes ∧
    e.recorded check_8dd29563165c_21.office check_8dd29563165c_21.task = .yes ∧ routeCheck check_8dd29563165c_21.route e = .yes :=
  completed_iff check_8dd29563165c_21 e
example : tests check_8dd29563165c_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
