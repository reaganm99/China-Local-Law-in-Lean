import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第三十三条（节选）　市、县（区）红色资源行政主管部门或者其他有关部门及其工作人员，违反本条例规定，滥用职权、玩忽职守、徇私舞弊，造成红色资源损坏或者灭失的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_36b7e20ad8e0_33 : Rule :=
  ⟨"市、县（区）红色资源行政主管部门或者其他有关部门及其工作人员，违反本条例规定，滥用职权、玩忽职守、徇私舞弊，造成红色资源损坏或者灭失的", "对负有责任的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_36b7e20ad8e0_33 (e : Evidence) :
    inspectCase check_36b7e20ad8e0_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36b7e20ad8e0_33.situation = .yes ∧ e.responseScope check_36b7e20ad8e0_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36b7e20ad8e0_33.branch e = .yes ∧
    e.record check_36b7e20ad8e0_33.branch check_36b7e20ad8e0_33.response = .yes :=
  documented_iff check_36b7e20ad8e0_33 e
example : tests check_36b7e20ad8e0_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
