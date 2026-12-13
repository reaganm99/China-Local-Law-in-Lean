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
第七十五条（节选）　建设单位、物业服务企业违反本条例第三十八条规定，故意泄露业主信息资料或者将业主信息资料用于与物业管理服务无关的活动，造成严重后果的，由公安机关依照相关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_9df7081475d8_75 : Rule :=
  ⟨"建设单位、物业服务企业违反本条例第三十八条规定，故意泄露业主信息资料或者将业主信息资料用于与物业管理服务无关的活动，造成严重后果的", "由公安机关依照相关法律、法规的规定处罚", .impose⟩
theorem rule_9df7081475d8_75 (e : Evidence) :
    inspectCase check_9df7081475d8_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9df7081475d8_75.situation = .yes ∧ e.responseScope check_9df7081475d8_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9df7081475d8_75.branch e = .yes ∧
    e.record check_9df7081475d8_75.branch check_9df7081475d8_75.response = .yes :=
  documented_iff check_9df7081475d8_75 e
example : tests check_9df7081475d8_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
