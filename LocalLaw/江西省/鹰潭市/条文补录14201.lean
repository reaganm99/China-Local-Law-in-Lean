import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_b61346a612a5_34 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已设定处罚的", "从其规定", .refer⟩
theorem rule_b61346a612a5_34 (e : Evidence) :
    inspectCase check_b61346a612a5_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b61346a612a5_34.situation = .yes ∧ e.responseScope check_b61346a612a5_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b61346a612a5_34.branch e = .yes ∧
    e.record check_b61346a612a5_34.branch check_b61346a612a5_34.response = .yes :=
  documented_iff check_b61346a612a5_34 e
example : tests check_b61346a612a5_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
