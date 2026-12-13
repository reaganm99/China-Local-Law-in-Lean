import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十九条（节选）　阻挠、破坏既有住宅加装电梯施工，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_9b64ef0f7cd7_29 : Rule :=
  ⟨"阻挠、破坏既有住宅加装电梯施工，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_9b64ef0f7cd7_29 (e : Evidence) :
    inspectCase check_9b64ef0f7cd7_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b64ef0f7cd7_29.situation = .yes ∧ e.responseScope check_9b64ef0f7cd7_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b64ef0f7cd7_29.branch e = .yes ∧
    e.record check_9b64ef0f7cd7_29.branch check_9b64ef0f7cd7_29.response = .yes :=
  documented_iff check_9b64ef0f7cd7_29 e
example : tests check_9b64ef0f7cd7_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
