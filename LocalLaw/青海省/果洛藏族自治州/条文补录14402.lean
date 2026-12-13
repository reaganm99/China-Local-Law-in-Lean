import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_ce04c12af57f_47 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_ce04c12af57f_47 (e : Evidence) :
    inspectCase check_ce04c12af57f_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce04c12af57f_47.situation = .yes ∧ e.responseScope check_ce04c12af57f_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce04c12af57f_47.branch e = .yes ∧
    e.record check_ce04c12af57f_47.branch check_ce04c12af57f_47.response = .yes :=
  documented_iff check_ce04c12af57f_47 e
example : tests check_ce04c12af57f_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
