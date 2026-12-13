import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十八条（节选）　国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，由有权机关依照法律法规和国家有关规定对直接负责的主管人员和其他直接责任人员追究责任。
追责前提及认定核对
-/
def check_5e4999fb96d6_28 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的", "由有权机关依照法律法规和国家有关规定对直接负责的主管人员和其他直接责任人员追究责任", .liability⟩
theorem rule_5e4999fb96d6_28 (e : Evidence) :
    inspectCase check_5e4999fb96d6_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5e4999fb96d6_28.situation = .yes ∧ e.responseScope check_5e4999fb96d6_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5e4999fb96d6_28.branch e = .yes ∧
    e.record check_5e4999fb96d6_28.branch check_5e4999fb96d6_28.response = .yes :=
  documented_iff check_5e4999fb96d6_28 e
example : tests check_5e4999fb96d6_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
