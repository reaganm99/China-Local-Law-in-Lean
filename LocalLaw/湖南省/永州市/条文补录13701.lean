import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第八条（节选）　国家机关及其工作人员违反本规定滥用职权、玩忽职守、徇私舞弊造成摩崖石刻损毁、流失等严重后果的，对负有责任的主管人员和其他直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_3ba2dc92127c_8 : Rule :=
  ⟨"国家机关及其工作人员违反本规定滥用职权、玩忽职守、徇私舞弊造成摩崖石刻损毁、流失等严重后果的", "对负有责任的主管人员和其他直接责任人员依法追究责任", .liability⟩
theorem rule_3ba2dc92127c_8 (e : Evidence) :
    inspectCase check_3ba2dc92127c_8 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ba2dc92127c_8.situation = .yes ∧ e.responseScope check_3ba2dc92127c_8.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ba2dc92127c_8.branch e = .yes ∧
    e.record check_3ba2dc92127c_8.branch check_3ba2dc92127c_8.response = .yes :=
  documented_iff check_3ba2dc92127c_8 e
example : tests check_3ba2dc92127c_8 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
