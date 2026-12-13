import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十五条（节选）　国家行政机关及其工作人员违反本条例，不依法履行监管职责、玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_7174ab8b42b3_15 : Rule :=
  ⟨"国家行政机关及其工作人员违反本条例，不依法履行监管职责、玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_7174ab8b42b3_15 (e : Evidence) :
    inspectCase check_7174ab8b42b3_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7174ab8b42b3_15.situation = .yes ∧ e.responseScope check_7174ab8b42b3_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7174ab8b42b3_15.branch e = .yes ∧
    e.record check_7174ab8b42b3_15.branch check_7174ab8b42b3_15.response = .yes :=
  documented_iff check_7174ab8b42b3_15 e
example : tests check_7174ab8b42b3_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第十六条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_7174ab8b42b3_16 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_7174ab8b42b3_16 (e : Evidence) :
    inspectCase check_7174ab8b42b3_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7174ab8b42b3_16.situation = .yes ∧ e.responseScope check_7174ab8b42b3_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7174ab8b42b3_16.branch e = .yes ∧
    e.record check_7174ab8b42b3_16.branch check_7174ab8b42b3_16.response = .yes :=
  documented_iff check_7174ab8b42b3_16 e
example : tests check_7174ab8b42b3_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
