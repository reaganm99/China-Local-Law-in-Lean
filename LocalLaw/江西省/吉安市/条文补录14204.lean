import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第六条（节选）　市、县（市、区）人民政府农业农村主管部门负责“井冈山”农产品区域公用品牌的制度建设、工作指导，并组织开展培育、推广、保护、监管等工作。
指定主体实际经办的核对
-/
def check_f1694e5fcd24_6 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", "市、县（市、区）人民政府农业农村主管部门", "负责“井冈山”农产品区域公用品牌的制度建设、工作指导，并组织开展培育、推广、保护、监管等工作", .routine⟩
theorem rule_f1694e5fcd24_6 (e : Evidence) :
    completed check_f1694e5fcd24_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f1694e5fcd24_6.scope = .yes ∧
    e.identity check_f1694e5fcd24_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f1694e5fcd24_6.office check_f1694e5fcd24_6.task = .yes ∧
    e.recorded check_f1694e5fcd24_6.office check_f1694e5fcd24_6.task = .yes ∧ routeCheck check_f1694e5fcd24_6.route e = .yes :=
  completed_iff check_f1694e5fcd24_6 e
example : tests check_f1694e5fcd24_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
