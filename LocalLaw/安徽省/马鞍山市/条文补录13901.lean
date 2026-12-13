import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第四条（节选）　市、县（区）人民政府文物主管部门对本行政区域内文物保护实施监督管理。
指定主体实际经办的核对
-/
def check_ca0e308ea003_4 : Rule :=
  ⟨"市、县（区）人民政府文物主管部门", "市、县（区）人民政府文物主管部门", "对本行政区域内文物保护实施监督管理", .routine⟩
theorem rule_ca0e308ea003_4 (e : Evidence) :
    completed check_ca0e308ea003_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ca0e308ea003_4.scope = .yes ∧
    e.identity check_ca0e308ea003_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ca0e308ea003_4.office check_ca0e308ea003_4.task = .yes ∧
    e.recorded check_ca0e308ea003_4.office check_ca0e308ea003_4.task = .yes ∧ routeCheck check_ca0e308ea003_4.route e = .yes :=
  completed_iff check_ca0e308ea003_4 e
example : tests check_ca0e308ea003_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文节选
第八条（节选）　本条例由市、县（区）人民政府组织实施。
指定主体实际经办的核对
-/
def check_84c167969dd8_8 : Rule :=
  ⟨"本条例由", "市、县（区）人民政府", "组织实施", .routine⟩
theorem rule_84c167969dd8_8 (e : Evidence) :
    completed check_84c167969dd8_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_84c167969dd8_8.scope = .yes ∧
    e.identity check_84c167969dd8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84c167969dd8_8.office check_84c167969dd8_8.task = .yes ∧
    e.recorded check_84c167969dd8_8.office check_84c167969dd8_8.task = .yes ∧ routeCheck check_84c167969dd8_8.route e = .yes :=
  completed_iff check_84c167969dd8_8 e
example : tests check_84c167969dd8_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
