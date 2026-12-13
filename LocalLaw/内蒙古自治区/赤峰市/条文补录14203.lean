import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十四条（节选）　管理职责不明或者交叉的，由本级人民政府指定负责部门或者牵头部门。
指定主体实际经办的核对
-/
def check_d778c271d5ab_24 : Rule :=
  ⟨"管理职责不明或者交叉的，由", "本级人民政府", "指定负责部门或者牵头部门", .routine⟩
theorem rule_d778c271d5ab_24 (e : Evidence) :
    completed check_d778c271d5ab_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_d778c271d5ab_24.scope = .yes ∧
    e.identity check_d778c271d5ab_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d778c271d5ab_24.office check_d778c271d5ab_24.task = .yes ∧
    e.recorded check_d778c271d5ab_24.office check_d778c271d5ab_24.task = .yes ∧ routeCheck check_d778c271d5ab_24.route e = .yes :=
  completed_iff check_d778c271d5ab_24 e
example : tests check_d778c271d5ab_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
