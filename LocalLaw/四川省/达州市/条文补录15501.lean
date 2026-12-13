import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第三十六条（节选）　任何单位或者个人违反本条例第十八条规定的，由公安机关交通管理部门责令恢复原状；
明示条件分句·责令事项及前提核对
-/
def check_845971afebf1_36 : Rule :=
  ⟨"任何单位或者个人违反本条例第十八条规定的", "由公安机关交通管理部门责令恢复原状", .rectify⟩
theorem rule_845971afebf1_36 (e : Evidence) :
    inspectCase check_845971afebf1_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_845971afebf1_36.situation = .yes ∧ e.responseScope check_845971afebf1_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_845971afebf1_36.branch e = .yes ∧
    e.record check_845971afebf1_36.branch check_845971afebf1_36.response = .yes :=
  documented_iff check_845971afebf1_36 e
example : tests check_845971afebf1_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第四十一条（节选）　违反本条例规定，造成损害、污染的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_2e4ec1da35e5_41 : Rule :=
  ⟨"违反本条例规定，造成损害、污染的", "依法承担民事责任", .liability⟩
theorem rule_2e4ec1da35e5_41 (e : Evidence) :
    inspectCase check_2e4ec1da35e5_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4ec1da35e5_41.situation = .yes ∧ e.responseScope check_2e4ec1da35e5_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4ec1da35e5_41.branch e = .yes ∧
    e.record check_2e4ec1da35e5_41.branch check_2e4ec1da35e5_41.response = .yes :=
  documented_iff check_2e4ec1da35e5_41 e
example : tests check_2e4ec1da35e5_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
