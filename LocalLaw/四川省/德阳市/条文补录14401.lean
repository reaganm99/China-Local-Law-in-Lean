import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第二十六条（节选）　国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处理。
处理依据转引核对
-/
def check_6807aac419f3_26 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的", "依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处理", .refer⟩
theorem rule_6807aac419f3_26 (e : Evidence) :
    inspectCase check_6807aac419f3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6807aac419f3_26.situation = .yes ∧ e.responseScope check_6807aac419f3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6807aac419f3_26.branch e = .yes ∧
    e.record check_6807aac419f3_26.branch check_6807aac419f3_26.response = .yes :=
  documented_iff check_6807aac419f3_26 e
example : tests check_6807aac419f3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
