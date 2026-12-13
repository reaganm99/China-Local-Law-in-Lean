import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第五条（节选）　市人民政府生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_6706978b09b5_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_6706978b09b5_5 (e : Evidence) :
    completed check_6706978b09b5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6706978b09b5_5.scope = .yes ∧
    e.identity check_6706978b09b5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6706978b09b5_5.office check_6706978b09b5_5.task = .yes ∧
    e.recorded check_6706978b09b5_5.office check_6706978b09b5_5.task = .yes ∧ routeCheck check_6706978b09b5_5.route e = .yes :=
  completed_iff check_6706978b09b5_5 e
example : tests check_6706978b09b5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十三条（节选）　相关单位对自动监测数据的真实性、准确性和完整性负责。
指定主体实际经办的核对
-/
def check_6706978b09b5_13 : Rule :=
  ⟨"相关单位", "相关单位", "对自动监测数据的真实性、准确性和完整性负责", .routine⟩
theorem rule_6706978b09b5_13 (e : Evidence) :
    completed check_6706978b09b5_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_6706978b09b5_13.scope = .yes ∧
    e.identity check_6706978b09b5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6706978b09b5_13.office check_6706978b09b5_13.task = .yes ∧
    e.recorded check_6706978b09b5_13.office check_6706978b09b5_13.task = .yes ∧ routeCheck check_6706978b09b5_13.route e = .yes :=
  completed_iff check_6706978b09b5_13 e
example : tests check_6706978b09b5_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
