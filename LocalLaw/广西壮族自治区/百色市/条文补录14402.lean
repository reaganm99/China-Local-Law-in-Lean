import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第三十条（节选）　道路停车泊位的经营权依法通过公开招标等公平竞争方式选择经营者，由市、县（市、区）人民政府确定的管理机构与经营者签订道路停车泊位有偿使用合同，并依法办理市场主体登记等手续，经营者缴纳的国有资源有偿使用费纳入非税收入管理，统筹用于道路交通设施的建设和管理。
指定主体实际经办的核对
-/
def check_d8bfaac483b1_30 : Rule :=
  ⟨"道路停车泊位的经营权依法通过公开招标等公平竞争方式选择经营者，由", "市、县（市、区）人民政府", "确定的管理机构与经营者签订道路停车泊位有偿使用合同，并依法办理市场主体登记等手续，经营者缴纳的国有资源有偿使用费纳入非税收入管理，统筹用于道路交通设施的建设和管理", .routine⟩
theorem rule_d8bfaac483b1_30 (e : Evidence) :
    completed check_d8bfaac483b1_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_d8bfaac483b1_30.scope = .yes ∧
    e.identity check_d8bfaac483b1_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d8bfaac483b1_30.office check_d8bfaac483b1_30.task = .yes ∧
    e.recorded check_d8bfaac483b1_30.office check_d8bfaac483b1_30.task = .yes ∧ routeCheck check_d8bfaac483b1_30.route e = .yes :=
  completed_iff check_d8bfaac483b1_30 e
example : tests check_d8bfaac483b1_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
