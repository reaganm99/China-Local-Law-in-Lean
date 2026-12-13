import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第四十条（节选）　市、县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团依法对文明行为促进工作进行监督，组织人大代表对文明行为促进工作进行视察、检查。
指定主体实际经办的核对
-/
def check_8f3d0a0a6e65_40 : Rule :=
  ⟨"市、县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团", "市、县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团", "依法对文明行为促进工作进行监督，组织人大代表对文明行为促进工作进行视察、检查", .routine⟩
theorem rule_8f3d0a0a6e65_40 (e : Evidence) :
    completed check_8f3d0a0a6e65_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_8f3d0a0a6e65_40.scope = .yes ∧
    e.identity check_8f3d0a0a6e65_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8f3d0a0a6e65_40.office check_8f3d0a0a6e65_40.task = .yes ∧
    e.recorded check_8f3d0a0a6e65_40.office check_8f3d0a0a6e65_40.task = .yes ∧ routeCheck check_8f3d0a0a6e65_40.route e = .yes :=
  completed_iff check_8f3d0a0a6e65_40 e
example : tests check_8f3d0a0a6e65_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
