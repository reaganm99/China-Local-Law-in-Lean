import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三十一条（节选）　市、县（市、区）人民政府鼓励、支持和指导公民、法人和其他组织对六堡茶进行良种选育、工艺改良、技术创新。
指定主体实际经办的核对
-/
def check_679791455ea8_31 : Rule :=
  ⟨"市、县（市、区）人民政府鼓励、支持和指导公民、法人和其他组织", "市、县（市、区）人民政府鼓励、支持和指导公民、法人和其他组织", "对六堡茶进行良种选育、工艺改良、技术创新", .routine⟩
theorem rule_679791455ea8_31 (e : Evidence) :
    completed check_679791455ea8_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_679791455ea8_31.scope = .yes ∧
    e.identity check_679791455ea8_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_679791455ea8_31.office check_679791455ea8_31.task = .yes ∧
    e.recorded check_679791455ea8_31.office check_679791455ea8_31.task = .yes ∧ routeCheck check_679791455ea8_31.route e = .yes :=
  completed_iff check_679791455ea8_31 e
example : tests check_679791455ea8_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第六条（节选）　乡镇人民政府、街道办事处按照职责，做好红色文化遗存的保护利用工作。
指定主体实际经办的核对
-/
def check_63389f3fca5b_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "按照职责，做好红色文化遗存的保护利用工作", .routine⟩
theorem rule_63389f3fca5b_6 (e : Evidence) :
    completed check_63389f3fca5b_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_63389f3fca5b_6.scope = .yes ∧
    e.identity check_63389f3fca5b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_63389f3fca5b_6.office check_63389f3fca5b_6.task = .yes ∧
    e.recorded check_63389f3fca5b_6.office check_63389f3fca5b_6.task = .yes ∧ routeCheck check_63389f3fca5b_6.route e = .yes :=
  completed_iff check_63389f3fca5b_6 e
example : tests check_63389f3fca5b_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
