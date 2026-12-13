import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第三十一条（节选）　城市绿化主管部门以及其他有关行政部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；涉嫌犯罪的，移送司法机关处理。
处分对象及认定核对
-/
def check_31bf17b1427c_31 : Rule :=
  ⟨"城市绿化主管部门以及其他有关行政部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管机关给予行政处分", .discipline⟩
theorem rule_31bf17b1427c_31 (e : Evidence) :
    inspectCase check_31bf17b1427c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31bf17b1427c_31.situation = .yes ∧ e.responseScope check_31bf17b1427c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31bf17b1427c_31.branch e = .yes ∧
    e.record check_31bf17b1427c_31.branch check_31bf17b1427c_31.response = .yes :=
  documented_iff check_31bf17b1427c_31 e
example : tests check_31bf17b1427c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
