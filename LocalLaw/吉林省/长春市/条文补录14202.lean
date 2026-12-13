import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十九条（节选）　档案管理人员违反本条例第三十四条规定，经教育不改的，由所在单位给予行政处分。
处分对象及认定核对
-/
def check_9ee2f44c6a15_39 : Rule :=
  ⟨"档案管理人员违反本条例第三十四条规定，经教育不改的", "由所在单位给予行政处分", .discipline⟩
theorem rule_9ee2f44c6a15_39 (e : Evidence) :
    inspectCase check_9ee2f44c6a15_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ee2f44c6a15_39.situation = .yes ∧ e.responseScope check_9ee2f44c6a15_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ee2f44c6a15_39.branch e = .yes ∧
    e.record check_9ee2f44c6a15_39.branch check_9ee2f44c6a15_39.response = .yes :=
  documented_iff check_9ee2f44c6a15_39 e
example : tests check_9ee2f44c6a15_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
