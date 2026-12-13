import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十九条（节选）　国家机关及其工作人员未按照本条例的规定依法履行职责或者侵犯经营主体合法权益的，依法依规追究责任。
追责前提及认定核对
-/
def check_6933ba02e798_69 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例的规定依法履行职责或者侵犯经营主体合法权益的", "依法依规追究责任", .liability⟩
theorem rule_6933ba02e798_69 (e : Evidence) :
    inspectCase check_6933ba02e798_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6933ba02e798_69.situation = .yes ∧ e.responseScope check_6933ba02e798_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6933ba02e798_69.branch e = .yes ∧
    e.record check_6933ba02e798_69.branch check_6933ba02e798_69.response = .yes :=
  documented_iff check_6933ba02e798_69 e
example : tests check_6933ba02e798_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
