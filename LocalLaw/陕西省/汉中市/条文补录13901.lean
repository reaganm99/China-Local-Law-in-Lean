import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第七条（节选）　生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_dec71b6852e1_7 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_dec71b6852e1_7 (e : Evidence) :
    completed check_dec71b6852e1_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_dec71b6852e1_7.scope = .yes ∧
    e.identity check_dec71b6852e1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dec71b6852e1_7.office check_dec71b6852e1_7.task = .yes ∧
    e.recorded check_dec71b6852e1_7.office check_dec71b6852e1_7.task = .yes ∧ routeCheck check_dec71b6852e1_7.route e = .yes :=
  completed_iff check_dec71b6852e1_7 e
example : tests check_dec71b6852e1_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十七条（节选）　鼓励和支持居民委员会、村民委员会建立“城市文明银行”“乡村道德银行”等文明行为激励回馈制度，并进行奖励。
指定主体实际经办的核对
-/
def check_a28afd057b94_27 : Rule :=
  ⟨"鼓励和支持居民委员会、村民委员会", "鼓励和支持居民委员会、村民委员会", "建立“城市文明银行”“乡村道德银行”等文明行为激励回馈制度，并进行奖励", .routine⟩
theorem rule_a28afd057b94_27 (e : Evidence) :
    completed check_a28afd057b94_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_a28afd057b94_27.scope = .yes ∧
    e.identity check_a28afd057b94_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a28afd057b94_27.office check_a28afd057b94_27.task = .yes ∧
    e.recorded check_a28afd057b94_27.office check_a28afd057b94_27.task = .yes ∧ routeCheck check_a28afd057b94_27.route e = .yes :=
  completed_iff check_a28afd057b94_27 e
example : tests check_a28afd057b94_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
