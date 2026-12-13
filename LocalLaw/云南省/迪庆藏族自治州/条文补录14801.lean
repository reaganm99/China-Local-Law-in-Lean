import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十三条（节选）　违反第十条第三项、第四项规定的，责令限期改正，没收违法所得，对个人处2000元以上1万元以下罚款，对单位处1万元以上5万元以下罚款。
责令事项及前提核对
-/
def check_1d9ccb0f1607_43 : Rule :=
  ⟨"违反第十条第三项、第四项规定的", "责令限期改正，没收违法所得，对个人处2000元以上1万元以下罚款，对单位处1万元以上5万元以下罚款", .rectify⟩
theorem rule_1d9ccb0f1607_43 (e : Evidence) :
    inspectCase check_1d9ccb0f1607_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d9ccb0f1607_43.situation = .yes ∧ e.responseScope check_1d9ccb0f1607_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d9ccb0f1607_43.branch e = .yes ∧
    e.record check_1d9ccb0f1607_43.branch check_1d9ccb0f1607_43.response = .yes :=
  documented_iff check_1d9ccb0f1607_43 e
example : tests check_1d9ccb0f1607_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
