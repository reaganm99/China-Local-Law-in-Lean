import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十九条（节选）　有关主体根据本章规定承担行政法律责任或者依法承担刑事责任的，不能作为其向受害人承担民事责任的抗辩事由。
明列前提下的追责前提及认定核对
-/
def check_999769ae7558_59 : Rule :=
  ⟨"有关主体根据本章规定承担行政法律责任或者依法承担刑事责任的", "不能作为其向受害人承担民事责任的抗辩事由", .liability⟩
theorem rule_999769ae7558_59 (e : Evidence) :
    inspectCase check_999769ae7558_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_999769ae7558_59.situation = .yes ∧ e.responseScope check_999769ae7558_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_999769ae7558_59.branch e = .yes ∧
    e.record check_999769ae7558_59.branch check_999769ae7558_59.response = .yes :=
  documented_iff check_999769ae7558_59 e
example : tests check_999769ae7558_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
