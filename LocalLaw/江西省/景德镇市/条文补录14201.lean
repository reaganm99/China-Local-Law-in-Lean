import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十七条（节选）　市、县（市、区）人民政府及其有关部门在陶瓷文化传承创新工作中未依照有关法律、法规和本条例规定履行职责的，对直接负责的主管人员和其他责任人员，依法给予处分。
处分对象及认定核对
-/
def check_1b8a3df69929_47 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门在陶瓷文化传承创新工作中未依照有关法律、法规和本条例规定履行职责的", "对直接负责的主管人员和其他责任人员，依法给予处分", .discipline⟩
theorem rule_1b8a3df69929_47 (e : Evidence) :
    inspectCase check_1b8a3df69929_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b8a3df69929_47.situation = .yes ∧ e.responseScope check_1b8a3df69929_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b8a3df69929_47.branch e = .yes ∧
    e.record check_1b8a3df69929_47.branch check_1b8a3df69929_47.response = .yes :=
  documented_iff check_1b8a3df69929_47 e
example : tests check_1b8a3df69929_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
