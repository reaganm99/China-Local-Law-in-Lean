import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第三十三条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚、处理规定的，从其规定。
处理依据转引核对
-/
def check_39f3af7ad3ce_33 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规已有处罚、处理规定的", "从其规定", .refer⟩
theorem rule_39f3af7ad3ce_33 (e : Evidence) :
    inspectCase check_39f3af7ad3ce_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39f3af7ad3ce_33.situation = .yes ∧ e.responseScope check_39f3af7ad3ce_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39f3af7ad3ce_33.branch e = .yes ∧
    e.record check_39f3af7ad3ce_33.branch check_39f3af7ad3ce_33.response = .yes :=
  documented_iff check_39f3af7ad3ce_33 e
example : tests check_39f3af7ad3ce_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
