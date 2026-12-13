import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第三十六条（节选）　国家机关及其工作人员违反本条例规定，不履行优化营商环境职责或者损害营商环境的，依法依规追究责任。
追责前提及认定核对
-/
def check_04431e27f7f3_36 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行优化营商环境职责或者损害营商环境的", "依法依规追究责任", .liability⟩
theorem rule_04431e27f7f3_36 (e : Evidence) :
    inspectCase check_04431e27f7f3_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04431e27f7f3_36.situation = .yes ∧ e.responseScope check_04431e27f7f3_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04431e27f7f3_36.branch e = .yes ∧
    e.record check_04431e27f7f3_36.branch check_04431e27f7f3_36.response = .yes :=
  documented_iff check_04431e27f7f3_36 e
example : tests check_04431e27f7f3_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
