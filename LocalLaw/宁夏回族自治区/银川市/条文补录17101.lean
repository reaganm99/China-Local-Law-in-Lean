import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十四条（节选）　行政执法人员有违法违纪、渎职失职行为的，所在行政执法主体或有关部门可视情节给予批评教育或行政处分；
明列前提下的处分对象及认定核对
-/
def check_2ce60144cea6_24 : Rule :=
  ⟨"行政执法人员有违法违纪、渎职失职行为的", "所在行政执法主体或有关部门可视情节给予批评教育或行政处分", .discipline⟩
theorem rule_2ce60144cea6_24 (e : Evidence) :
    inspectCase check_2ce60144cea6_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ce60144cea6_24.situation = .yes ∧ e.responseScope check_2ce60144cea6_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ce60144cea6_24.branch e = .yes ∧
    e.record check_2ce60144cea6_24.branch check_2ce60144cea6_24.response = .yes :=
  documented_iff check_2ce60144cea6_24 e
example : tests check_2ce60144cea6_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
