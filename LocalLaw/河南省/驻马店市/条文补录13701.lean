import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四十九条（节选）　违反第十九条第三款规定，机动车辆违规停放的，处二百元的罚款。
处罚条件及认定核对
-/
def check_6e0584873b33_49 : Rule :=
  ⟨"违反第十九条第三款规定，机动车辆违规停放的", "处二百元的罚款", .impose⟩
theorem rule_6e0584873b33_49 (e : Evidence) :
    inspectCase check_6e0584873b33_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e0584873b33_49.situation = .yes ∧ e.responseScope check_6e0584873b33_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e0584873b33_49.branch e = .yes ∧
    e.record check_6e0584873b33_49.branch check_6e0584873b33_49.response = .yes :=
  documented_iff check_6e0584873b33_49 e
example : tests check_6e0584873b33_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
