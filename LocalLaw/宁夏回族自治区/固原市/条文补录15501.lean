import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第二十二条（节选）　违反本条例第十四条第一项规定，在禁止吸烟场所吸烟的，由县级以上人民政府卫生健康、教育、交通运输、文化和旅游等部门按照各自职责，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_17f1a77338db_22 : Rule :=
  ⟨"违反本条例第十四条第一项规定，在禁止吸烟场所吸烟的", "由县级以上人民政府卫生健康、教育、交通运输、文化和旅游等部门按照各自职责，责令改正", .rectify⟩
theorem rule_17f1a77338db_22 (e : Evidence) :
    inspectCase check_17f1a77338db_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_17f1a77338db_22.situation = .yes ∧ e.responseScope check_17f1a77338db_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_17f1a77338db_22.branch e = .yes ∧
    e.record check_17f1a77338db_22.branch check_17f1a77338db_22.response = .yes :=
  documented_iff check_17f1a77338db_22 e
example : tests check_17f1a77338db_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
