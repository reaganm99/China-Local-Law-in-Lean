import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第三十八条（节选）　国家机关及其工作人员在浑江流域水环境保护工作中，玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8f5c0d76b74b_38 : Rule :=
  ⟨"国家机关及其工作人员在浑江流域水环境保护工作中，玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他责任人员依法给予处分", .discipline⟩
theorem rule_8f5c0d76b74b_38 (e : Evidence) :
    inspectCase check_8f5c0d76b74b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f5c0d76b74b_38.situation = .yes ∧ e.responseScope check_8f5c0d76b74b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f5c0d76b74b_38.branch e = .yes ∧
    e.record check_8f5c0d76b74b_38.branch check_8f5c0d76b74b_38.response = .yes :=
  documented_iff check_8f5c0d76b74b_38 e
example : tests check_8f5c0d76b74b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
