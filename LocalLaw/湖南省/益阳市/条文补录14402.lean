import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第六条（节选）　公民、法人和其他组织依法享有参与和监督扬尘污染防治及投诉、举报扬尘污染行为的权利，并负有防治扬尘污染的义务。
指定主体实际经办的核对
-/
def check_729396205fcc_6 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "依法享有参与和监督扬尘污染防治及投诉、举报扬尘污染行为的权利，并负有防治扬尘污染的义务", .routine⟩
theorem rule_729396205fcc_6 (e : Evidence) :
    completed check_729396205fcc_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_729396205fcc_6.scope = .yes ∧
    e.identity check_729396205fcc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_729396205fcc_6.office check_729396205fcc_6.task = .yes ∧
    e.recorded check_729396205fcc_6.office check_729396205fcc_6.task = .yes ∧ routeCheck check_729396205fcc_6.route e = .yes :=
  completed_iff check_729396205fcc_6 e
example : tests check_729396205fcc_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第三十五条（节选）　益阳市高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会在职权范围内履行文明行为促进工作职责。
指定主体实际经办的核对
-/
def check_9c19719dea49_35 : Rule :=
  ⟨"益阳市高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "益阳市高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "在职权范围内履行文明行为促进工作职责", .routine⟩
theorem rule_9c19719dea49_35 (e : Evidence) :
    completed check_9c19719dea49_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c19719dea49_35.scope = .yes ∧
    e.identity check_9c19719dea49_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c19719dea49_35.office check_9c19719dea49_35.task = .yes ∧
    e.recorded check_9c19719dea49_35.office check_9c19719dea49_35.task = .yes ∧ routeCheck check_9c19719dea49_35.route e = .yes :=
  completed_iff check_9c19719dea49_35 e
example : tests check_9c19719dea49_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
