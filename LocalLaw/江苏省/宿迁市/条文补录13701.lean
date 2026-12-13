import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八十一条（节选）　物业服务企业违反价格管理规定的，由市场监督管理部门按照价格法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_9df7081475d8_81 : Rule :=
  ⟨"物业服务企业违反价格管理规定的", "由市场监督管理部门按照价格法律、法规的规定处罚", .impose⟩
theorem rule_9df7081475d8_81 (e : Evidence) :
    inspectCase check_9df7081475d8_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9df7081475d8_81.situation = .yes ∧ e.responseScope check_9df7081475d8_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9df7081475d8_81.branch e = .yes ∧
    e.record check_9df7081475d8_81.branch check_9df7081475d8_81.response = .yes :=
  documented_iff check_9df7081475d8_81 e
example : tests check_9df7081475d8_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
