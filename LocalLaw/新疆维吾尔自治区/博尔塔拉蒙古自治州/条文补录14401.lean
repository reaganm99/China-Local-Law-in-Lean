import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第二十七条（节选）　违反本条例规定，应当给予处罚的其他行为，依照《中华人民共和国森林法》等有关法律、法规的规定执行。
处罚条件及认定核对
-/
def check_89e37bd3c846_27 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照《中华人民共和国森林法》等有关法律、法规的规定执行", .impose⟩
theorem rule_89e37bd3c846_27 (e : Evidence) :
    inspectCase check_89e37bd3c846_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89e37bd3c846_27.situation = .yes ∧ e.responseScope check_89e37bd3c846_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89e37bd3c846_27.branch e = .yes ∧
    e.record check_89e37bd3c846_27.branch check_89e37bd3c846_27.response = .yes :=
  documented_iff check_89e37bd3c846_27 e
example : tests check_89e37bd3c846_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
