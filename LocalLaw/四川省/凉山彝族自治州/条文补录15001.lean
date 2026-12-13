import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第三十一条（节选）　违反本条例规定的行为，按照相关法律法规处罚规定执行。
处理依据转引核对
-/
def check_24060305691a_31 : Rule :=
  ⟨"违反本条例规定的行为", "按照相关法律法规处罚规定执行", .refer⟩
theorem rule_24060305691a_31 (e : Evidence) :
    inspectCase check_24060305691a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_24060305691a_31.situation = .yes ∧ e.responseScope check_24060305691a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_24060305691a_31.branch e = .yes ∧
    e.record check_24060305691a_31.branch check_24060305691a_31.response = .yes :=
  documented_iff check_24060305691a_31 e
example : tests check_24060305691a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
