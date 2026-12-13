import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_63307f983d56_49 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_63307f983d56_49 (e : Evidence) :
    inspectCase check_63307f983d56_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63307f983d56_49.situation = .yes ∧ e.responseScope check_63307f983d56_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63307f983d56_49.branch e = .yes ∧
    e.record check_63307f983d56_49.branch check_63307f983d56_49.response = .yes :=
  documented_iff check_63307f983d56_49 e
example : tests check_63307f983d56_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
