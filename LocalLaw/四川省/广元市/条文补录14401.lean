import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第三十一条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责，对直接负责的主管人员和直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_b4f5e94db980_31 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责", "对直接负责的主管人员和直接责任人员依法追究责任", .liability⟩
theorem rule_b4f5e94db980_31 (e : Evidence) :
    inspectCase check_b4f5e94db980_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4f5e94db980_31.situation = .yes ∧ e.responseScope check_b4f5e94db980_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4f5e94db980_31.branch e = .yes ∧
    e.record check_b4f5e94db980_31.branch check_b4f5e94db980_31.response = .yes :=
  documented_iff check_b4f5e94db980_31 e
example : tests check_b4f5e94db980_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
