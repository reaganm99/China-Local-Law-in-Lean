import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十六条（节选）　有关部门及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊或者有其他不履行、不正确履行职责行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9d349b93e0eb_26 : Rule :=
  ⟨"有关部门及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊或者有其他不履行、不正确履行职责行为的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9d349b93e0eb_26 (e : Evidence) :
    inspectCase check_9d349b93e0eb_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d349b93e0eb_26.situation = .yes ∧ e.responseScope check_9d349b93e0eb_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d349b93e0eb_26.branch e = .yes ∧
    e.record check_9d349b93e0eb_26.branch check_9d349b93e0eb_26.response = .yes :=
  documented_iff check_9d349b93e0eb_26 e
example : tests check_9d349b93e0eb_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
