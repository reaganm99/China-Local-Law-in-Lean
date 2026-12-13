import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十九条（节选）　违反本条例第二十五条的规定，物业服务人未按照规定如实公示有关信息的，由县（区）房地产行政主管部门给予警告，责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_b6f896f333dd_39 : Rule :=
  ⟨"违反本条例第二十五条的规定，物业服务人未按照规定如实公示有关信息的", "由县（区）房地产行政主管部门给予警告，责令改正", .impose⟩
theorem rule_b6f896f333dd_39 (e : Evidence) :
    inspectCase check_b6f896f333dd_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6f896f333dd_39.situation = .yes ∧ e.responseScope check_b6f896f333dd_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6f896f333dd_39.branch e = .yes ∧
    e.record check_b6f896f333dd_39.branch check_b6f896f333dd_39.response = .yes :=
  documented_iff check_b6f896f333dd_39 e
example : tests check_b6f896f333dd_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
