import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十八条（节选）　各级人民政府和有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，由有关主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_8c5dca763ec2_48 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", "由有关主管机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_8c5dca763ec2_48 (e : Evidence) :
    inspectCase check_8c5dca763ec2_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c5dca763ec2_48.situation = .yes ∧ e.responseScope check_8c5dca763ec2_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c5dca763ec2_48.branch e = .yes ∧
    e.record check_8c5dca763ec2_48.branch check_8c5dca763ec2_48.response = .yes :=
  documented_iff check_8c5dca763ec2_48 e
example : tests check_8c5dca763ec2_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
