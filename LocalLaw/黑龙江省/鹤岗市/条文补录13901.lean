import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第二十条（节选）　市人民政府按照“谁受益、谁补偿”的原则，建立建筑垃圾跨区、县处置补偿机制，推进处置设施共建共享，提高协同处置能力。
指定主体实际经办的核对
-/
def check_2c926536c027_20 : Rule :=
  ⟨"市人民政府", "市人民政府", "按照“谁受益、谁补偿”的原则，建立建筑垃圾跨区、县处置补偿机制，推进处置设施共建共享，提高协同处置能力", .routine⟩
theorem rule_2c926536c027_20 (e : Evidence) :
    completed check_2c926536c027_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c926536c027_20.scope = .yes ∧
    e.identity check_2c926536c027_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c926536c027_20.office check_2c926536c027_20.task = .yes ∧
    e.recorded check_2c926536c027_20.office check_2c926536c027_20.task = .yes ∧ routeCheck check_2c926536c027_20.route e = .yes :=
  completed_iff check_2c926536c027_20 e
example : tests check_2c926536c027_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第七条（节选）　市、县（区）人民政府设立河长制办公室，负责本行政区域内河道管理的组织协调、调度督导、检查考核、举报受理等工作，并承办本级河长交办的工作。
指定主体实际经办的核对
-/
def check_b1c99735ff53_7 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "设立河长制办公室，负责本行政区域内河道管理的组织协调、调度督导、检查考核、举报受理等工作，并承办本级河长交办的工作", .routine⟩
theorem rule_b1c99735ff53_7 (e : Evidence) :
    completed check_b1c99735ff53_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b1c99735ff53_7.scope = .yes ∧
    e.identity check_b1c99735ff53_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b1c99735ff53_7.office check_b1c99735ff53_7.task = .yes ∧
    e.recorded check_b1c99735ff53_7.office check_b1c99735ff53_7.task = .yes ∧ routeCheck check_b1c99735ff53_7.route e = .yes :=
  completed_iff check_b1c99735ff53_7 e
example : tests check_b1c99735ff53_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
