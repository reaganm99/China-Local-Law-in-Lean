import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第三十条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_e4f296a0cd49_30 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_e4f296a0cd49_30 (e : Evidence) :
    inspectCase check_e4f296a0cd49_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4f296a0cd49_30.situation = .yes ∧ e.responseScope check_e4f296a0cd49_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4f296a0cd49_30.branch e = .yes ∧
    e.record check_e4f296a0cd49_30.branch check_e4f296a0cd49_30.response = .yes :=
  documented_iff check_e4f296a0cd49_30 e
example : tests check_e4f296a0cd49_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
