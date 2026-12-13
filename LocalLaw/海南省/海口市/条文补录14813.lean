import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十一条（节选）　环境保护和水行政主管部门根据各自的职责分别负责对排水户的污水水质、水量进行监测和检查，并建立监测档案。
指定主体实际经办的核对
-/
def check_e7d249ff2f7c_51 : Rule :=
  ⟨"环境保护和水行政主管部门", "环境保护和水行政主管部门", "根据各自的职责分别负责对排水户的污水水质、水量进行监测和检查，并建立监测档案", .routine⟩
theorem rule_e7d249ff2f7c_51 (e : Evidence) :
    completed check_e7d249ff2f7c_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7d249ff2f7c_51.scope = .yes ∧
    e.identity check_e7d249ff2f7c_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7d249ff2f7c_51.office check_e7d249ff2f7c_51.task = .yes ∧
    e.recorded check_e7d249ff2f7c_51.office check_e7d249ff2f7c_51.task = .yes ∧ routeCheck check_e7d249ff2f7c_51.route e = .yes :=
  completed_iff check_e7d249ff2f7c_51 e
example : tests check_e7d249ff2f7c_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
