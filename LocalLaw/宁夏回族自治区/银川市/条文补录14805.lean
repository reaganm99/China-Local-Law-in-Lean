import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十六条（节选）　国家机关及其工作人员在全民健身工作中不依法履行职责，或者滥用职权、徇私舞弊、玩忽职守的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4e84499d2e10_46 : Rule :=
  ⟨"国家机关及其工作人员在全民健身工作中不依法履行职责，或者滥用职权、徇私舞弊、玩忽职守的", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4e84499d2e10_46 (e : Evidence) :
    inspectCase check_4e84499d2e10_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e84499d2e10_46.situation = .yes ∧ e.responseScope check_4e84499d2e10_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e84499d2e10_46.branch e = .yes ∧
    e.record check_4e84499d2e10_46.branch check_4e84499d2e10_46.response = .yes :=
  documented_iff check_4e84499d2e10_46 e
example : tests check_4e84499d2e10_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
