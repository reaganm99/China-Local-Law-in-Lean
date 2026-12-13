import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第四条（节选）　市人民政府对市辖区集中式饮用水水环境质量和饮用水安全负总责。
指定主体实际经办的核对
-/
def check_45ea263bbe27_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "对市辖区集中式饮用水水环境质量和饮用水安全负总责", .routine⟩
theorem rule_45ea263bbe27_4 (e : Evidence) :
    completed check_45ea263bbe27_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_45ea263bbe27_4.scope = .yes ∧
    e.identity check_45ea263bbe27_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_45ea263bbe27_4.office check_45ea263bbe27_4.task = .yes ∧
    e.recorded check_45ea263bbe27_4.office check_45ea263bbe27_4.task = .yes ∧ routeCheck check_45ea263bbe27_4.route e = .yes :=
  completed_iff check_45ea263bbe27_4 e
example : tests check_45ea263bbe27_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
