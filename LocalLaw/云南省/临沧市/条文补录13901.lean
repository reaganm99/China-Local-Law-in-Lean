import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第四条（节选）　市、县（区）人民政府统一领导本行政区域内城市绿化工作，将城市绿化纳入国民经济和社会发展规划，保障绿化用地供应和公共绿地建设管护经费，促进城市绿化事业可持续发展。
指定主体实际经办的核对
-/
def check_977cd93c1be2_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "统一领导本行政区域内城市绿化工作，将城市绿化纳入国民经济和社会发展规划，保障绿化用地供应和公共绿地建设管护经费，促进城市绿化事业可持续发展", .routine⟩
theorem rule_977cd93c1be2_4 (e : Evidence) :
    completed check_977cd93c1be2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_977cd93c1be2_4.scope = .yes ∧
    e.identity check_977cd93c1be2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_977cd93c1be2_4.office check_977cd93c1be2_4.task = .yes ∧
    e.recorded check_977cd93c1be2_4.office check_977cd93c1be2_4.task = .yes ∧ routeCheck check_977cd93c1be2_4.route e = .yes :=
  completed_iff check_977cd93c1be2_4 e
example : tests check_977cd93c1be2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
