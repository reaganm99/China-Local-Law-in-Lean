import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第六条（节选）　市、县（区）人民政府对本行政区域内的市政公用设施管理工作实行统一领导。
指定主体实际经办的核对
-/
def check_cf855e6c3864_6 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对本行政区域内的市政公用设施管理工作实行统一领导", .routine⟩
theorem rule_cf855e6c3864_6 (e : Evidence) :
    completed check_cf855e6c3864_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf855e6c3864_6.scope = .yes ∧
    e.identity check_cf855e6c3864_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf855e6c3864_6.office check_cf855e6c3864_6.task = .yes ∧
    e.recorded check_cf855e6c3864_6.office check_cf855e6c3864_6.task = .yes ∧ routeCheck check_cf855e6c3864_6.route e = .yes :=
  completed_iff check_cf855e6c3864_6 e
example : tests check_cf855e6c3864_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
