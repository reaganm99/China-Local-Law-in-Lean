import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十六条（节选）　市、县人民政府根据本行政区域重点大气污染物排放总量控制指标的要求，将重点大气污染物排放总量控制指标分解落实到排污单位。
指定主体实际经办的核对
-/
def check_c35d5f74b45e_16 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "根据本行政区域重点大气污染物排放总量控制指标的要求，将重点大气污染物排放总量控制指标分解落实到排污单位", .routine⟩
theorem rule_c35d5f74b45e_16 (e : Evidence) :
    completed check_c35d5f74b45e_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_c35d5f74b45e_16.scope = .yes ∧
    e.identity check_c35d5f74b45e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c35d5f74b45e_16.office check_c35d5f74b45e_16.task = .yes ∧
    e.recorded check_c35d5f74b45e_16.office check_c35d5f74b45e_16.task = .yes ∧ routeCheck check_c35d5f74b45e_16.route e = .yes :=
  completed_iff check_c35d5f74b45e_16 e
example : tests check_c35d5f74b45e_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
