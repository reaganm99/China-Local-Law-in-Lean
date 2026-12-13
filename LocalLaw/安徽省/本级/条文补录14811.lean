import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第四十五条（节选）　违反本办法第二十二条第一款、第二款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除相关设施；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_d947b7882b46_45 : Rule :=
  ⟨"违反本办法第二十二条第一款、第二款规定的", "由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续", .rectify⟩
theorem rule_d947b7882b46_45 (e : Evidence) :
    inspectCase check_d947b7882b46_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d947b7882b46_45.situation = .yes ∧ e.responseScope check_d947b7882b46_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d947b7882b46_45.branch e = .yes ∧
    e.record check_d947b7882b46_45.branch check_d947b7882b46_45.response = .yes :=
  documented_iff check_d947b7882b46_45 e
example : tests check_d947b7882b46_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
