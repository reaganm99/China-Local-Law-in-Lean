import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十六条（节选）　违反本条例规定，已列为文物保护的红色文化遗址，文物保护法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7dbe70dc532a_36 : Rule :=
  ⟨"违反本条例规定，已列为文物保护的红色文化遗址，文物保护法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_7dbe70dc532a_36 (e : Evidence) :
    inspectCase check_7dbe70dc532a_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dbe70dc532a_36.situation = .yes ∧ e.responseScope check_7dbe70dc532a_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dbe70dc532a_36.branch e = .yes ∧
    e.record check_7dbe70dc532a_36.branch check_7dbe70dc532a_36.response = .yes :=
  documented_iff check_7dbe70dc532a_36 e
example : tests check_7dbe70dc532a_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
