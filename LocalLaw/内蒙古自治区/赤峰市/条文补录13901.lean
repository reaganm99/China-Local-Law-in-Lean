import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十六条（节选）　市、旗县区人民政府生态环境主管部门负责组织建设扬尘污染监测网络，整合扬尘污染信息，与有关监督管理部门实行监测网络和监测信息共享，并及时向社会公布相关信息。
指定主体实际经办的核对
-/
def check_ae57c8ed8677_26 : Rule :=
  ⟨"市、旗县区人民政府生态环境主管部门", "市、旗县区人民政府生态环境主管部门", "负责组织建设扬尘污染监测网络，整合扬尘污染信息，与有关监督管理部门实行监测网络和监测信息共享，并及时向社会公布相关信息", .routine⟩
theorem rule_ae57c8ed8677_26 (e : Evidence) :
    completed check_ae57c8ed8677_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_ae57c8ed8677_26.scope = .yes ∧
    e.identity check_ae57c8ed8677_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ae57c8ed8677_26.office check_ae57c8ed8677_26.task = .yes ∧
    e.recorded check_ae57c8ed8677_26.office check_ae57c8ed8677_26.task = .yes ∧ routeCheck check_ae57c8ed8677_26.route e = .yes :=
  completed_iff check_ae57c8ed8677_26 e
example : tests check_ae57c8ed8677_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
