import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十二条（节选）　州、县（市）人民政府水行政主管部门对同仁市扎毛水库水源地、尖扎县李家峡水库水源地、泽库县第一水源地、河南县大雪朵水源地以及县（市）备用水源地、乡（镇）集中式饮用水水源地实行分级保护。
指定主体实际经办的核对
-/
def check_77c69c4c8cf1_32 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门", "州、县（市）人民政府水行政主管部门", "对同仁市扎毛水库水源地、尖扎县李家峡水库水源地、泽库县第一水源地、河南县大雪朵水源地以及县（市）备用水源地、乡（镇）集中式饮用水水源地实行分级保护", .routine⟩
theorem rule_77c69c4c8cf1_32 (e : Evidence) :
    completed check_77c69c4c8cf1_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_77c69c4c8cf1_32.scope = .yes ∧
    e.identity check_77c69c4c8cf1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77c69c4c8cf1_32.office check_77c69c4c8cf1_32.task = .yes ∧
    e.recorded check_77c69c4c8cf1_32.office check_77c69c4c8cf1_32.task = .yes ∧ routeCheck check_77c69c4c8cf1_32.route e = .yes :=
  completed_iff check_77c69c4c8cf1_32 e
example : tests check_77c69c4c8cf1_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
