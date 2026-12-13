import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十四条（节选）　对列入红色资源名录的遗址、旧址、纪念设施或者场所，由核定公布的市、县（市）、区人民政府设置纪念标识和保护标识。
指定主体实际经办的核对
-/
def check_481235dcac19_14 : Rule :=
  ⟨"对列入红色资源名录的遗址、旧址、纪念设施或者场所，由", "核定公布的市、县（市）、区人民政府", "设置纪念标识和保护标识", .routine⟩
theorem rule_481235dcac19_14 (e : Evidence) :
    completed check_481235dcac19_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_481235dcac19_14.scope = .yes ∧
    e.identity check_481235dcac19_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_481235dcac19_14.office check_481235dcac19_14.task = .yes ∧
    e.recorded check_481235dcac19_14.office check_481235dcac19_14.task = .yes ∧ routeCheck check_481235dcac19_14.route e = .yes :=
  completed_iff check_481235dcac19_14 e
example : tests check_481235dcac19_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
