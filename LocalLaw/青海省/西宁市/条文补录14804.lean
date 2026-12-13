import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第六十一条（节选）　违反本条例的其他行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_c36ce0762149_61 : Rule :=
  ⟨"违反本条例的其他行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_c36ce0762149_61 (e : Evidence) :
    inspectCase check_c36ce0762149_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c36ce0762149_61.situation = .yes ∧ e.responseScope check_c36ce0762149_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c36ce0762149_61.branch e = .yes ∧
    e.record check_c36ce0762149_61.branch check_c36ce0762149_61.response = .yes :=
  documented_iff check_c36ce0762149_61 e
example : tests check_c36ce0762149_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第五十六条（节选）　城市管理等主管部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_31c67b253720_56 : Rule :=
  ⟨"城市管理等主管部门的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", "依法给予处分", .discipline⟩
theorem rule_31c67b253720_56 (e : Evidence) :
    inspectCase check_31c67b253720_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31c67b253720_56.situation = .yes ∧ e.responseScope check_31c67b253720_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31c67b253720_56.branch e = .yes ∧
    e.record check_31c67b253720_56.branch check_31c67b253720_56.response = .yes :=
  documented_iff check_31c67b253720_56 e
example : tests check_31c67b253720_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
