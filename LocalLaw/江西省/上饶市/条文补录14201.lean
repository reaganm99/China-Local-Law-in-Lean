import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第十九条（节选）　国家机关及其工作人员在矿区生态修复与利用工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_b3860ac16f17_19 : Rule :=
  ⟨"国家机关及其工作人员在矿区生态修复与利用工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b3860ac16f17_19 (e : Evidence) :
    inspectCase check_b3860ac16f17_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3860ac16f17_19.situation = .yes ∧ e.responseScope check_b3860ac16f17_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3860ac16f17_19.branch e = .yes ∧
    e.record check_b3860ac16f17_19.branch check_b3860ac16f17_19.response = .yes :=
  documented_iff check_b3860ac16f17_19 e
example : tests check_b3860ac16f17_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
