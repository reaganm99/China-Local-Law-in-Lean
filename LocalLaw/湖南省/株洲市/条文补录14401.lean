import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第七十四条（节选）　公民、法人或者其他组织违反本条例规定，本条例没有规定行政处罚，其他法律法规规章规定了行政处罚的，从其规定。
处理依据转引核对
-/
def check_28ac0bec9152_74 : Rule :=
  ⟨"公民、法人或者其他组织违反本条例规定，本条例没有规定行政处罚，其他法律法规规章规定了行政处罚的", "从其规定", .refer⟩
theorem rule_28ac0bec9152_74 (e : Evidence) :
    inspectCase check_28ac0bec9152_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28ac0bec9152_74.situation = .yes ∧ e.responseScope check_28ac0bec9152_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28ac0bec9152_74.branch e = .yes ∧
    e.record check_28ac0bec9152_74.branch check_28ac0bec9152_74.response = .yes :=
  documented_iff check_28ac0bec9152_74 e
example : tests check_28ac0bec9152_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
