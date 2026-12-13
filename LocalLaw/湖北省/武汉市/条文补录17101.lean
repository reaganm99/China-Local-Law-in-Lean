import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四十九条（节选）　危害国家主权或者安全，损害国家利益，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_b34aa2023799_49 : Rule :=
  ⟨"危害国家主权或者安全，损害国家利益，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b34aa2023799_49 (e : Evidence) :
    inspectCase check_b34aa2023799_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b34aa2023799_49.situation = .yes ∧ e.responseScope check_b34aa2023799_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b34aa2023799_49.branch e = .yes ∧
    e.record check_b34aa2023799_49.branch check_b34aa2023799_49.response = .yes :=
  documented_iff check_b34aa2023799_49 e
example : tests check_b34aa2023799_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
