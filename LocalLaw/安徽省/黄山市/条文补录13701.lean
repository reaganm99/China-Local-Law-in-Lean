import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第二十五条（节选）　违反本条例第十九条第一项规定的，由管委会责令恢复原状，可以并处五百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_cd4986b2bce7_25 : Rule :=
  ⟨"违反本条例第十九条第一项规定的", "由管委会责令恢复原状，可以并处五百元以上二千元以下罚款", .rectify⟩
theorem rule_cd4986b2bce7_25 (e : Evidence) :
    inspectCase check_cd4986b2bce7_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd4986b2bce7_25.situation = .yes ∧ e.responseScope check_cd4986b2bce7_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd4986b2bce7_25.branch e = .yes ∧
    e.record check_cd4986b2bce7_25.branch check_cd4986b2bce7_25.response = .yes :=
  documented_iff check_cd4986b2bce7_25 e
example : tests check_cd4986b2bce7_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
