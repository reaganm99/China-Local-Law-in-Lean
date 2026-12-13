import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第二条（节选）　本条例适用于本市城市建成区、县城建成区和市、县（区）人民政府确定实行城镇化管理的其他区域，具体范围由市、县（区）人民政府向社会公布。
指定主体实际经办的核对
-/
def check_2ce4053916b3_2 : Rule :=
  ⟨"本条例适用于本市城市建成区、县城建成区和市、县（区）人民政府确定实行城镇化管理的其他区域，具体范围由", "市、县（区）人民政府", "向社会公布", .routine⟩
theorem rule_2ce4053916b3_2 (e : Evidence) :
    completed check_2ce4053916b3_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ce4053916b3_2.scope = .yes ∧
    e.identity check_2ce4053916b3_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ce4053916b3_2.office check_2ce4053916b3_2.task = .yes ∧
    e.recorded check_2ce4053916b3_2.office check_2ce4053916b3_2.task = .yes ∧ routeCheck check_2ce4053916b3_2.route e = .yes :=
  completed_iff check_2ce4053916b3_2 e
example : tests check_2ce4053916b3_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第四条（节选）　市生态环境主管部门对大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_4b13ea9cd0e2_4 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_4b13ea9cd0e2_4 (e : Evidence) :
    completed check_4b13ea9cd0e2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b13ea9cd0e2_4.scope = .yes ∧
    e.identity check_4b13ea9cd0e2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b13ea9cd0e2_4.office check_4b13ea9cd0e2_4.task = .yes ∧
    e.recorded check_4b13ea9cd0e2_4.office check_4b13ea9cd0e2_4.task = .yes ∧ routeCheck check_4b13ea9cd0e2_4.route e = .yes :=
  completed_iff check_4b13ea9cd0e2_4 e
example : tests check_4b13ea9cd0e2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《铜川市野生鸟类保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
原文节选
第三条（节选）　市、县（区）人民政府负责本行政区域内野生鸟类保护工作，定期研究、协调野生鸟类保护工作。
指定主体实际经办的核对
-/
def check_032095b10e67_3 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "负责本行政区域内野生鸟类保护工作，定期研究、协调野生鸟类保护工作", .routine⟩
theorem rule_032095b10e67_3 (e : Evidence) :
    completed check_032095b10e67_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_032095b10e67_3.scope = .yes ∧
    e.identity check_032095b10e67_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_032095b10e67_3.office check_032095b10e67_3.task = .yes ∧
    e.recorded check_032095b10e67_3.office check_032095b10e67_3.task = .yes ∧ routeCheck check_032095b10e67_3.route e = .yes :=
  completed_iff check_032095b10e67_3 e
example : tests check_032095b10e67_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
