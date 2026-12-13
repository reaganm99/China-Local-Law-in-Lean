import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第五条（节选）　住房和城乡建设主管部门会同文化和旅游部门负责历史文化名城的申报、保护规划的编制与实施、监督、管理等具体工作。
指定主体共同办理的核对
-/
def check_1ee4ce11d046_5 : Rule :=
  ⟨"住房和城乡建设主管部门", "住房和城乡建设主管部门", "会同文化和旅游部门负责历史文化名城的申报、保护规划的编制与实施、监督、管理等具体工作", .coordination⟩
theorem rule_1ee4ce11d046_5 (e : Evidence) :
    completed check_1ee4ce11d046_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1ee4ce11d046_5.scope = .yes ∧
    e.identity check_1ee4ce11d046_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1ee4ce11d046_5.office check_1ee4ce11d046_5.task = .yes ∧
    e.recorded check_1ee4ce11d046_5.office check_1ee4ce11d046_5.task = .yes ∧ routeCheck check_1ee4ce11d046_5.route e = .yes :=
  completed_iff check_1ee4ce11d046_5 e
example : tests check_1ee4ce11d046_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
