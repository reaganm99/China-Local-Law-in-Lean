import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第四十二条（节选）　有关单位及其工作人员在文明行为促进工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4000e221409e_42 : Rule :=
  ⟨"有关单位及其工作人员在文明行为促进工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4000e221409e_42 (e : Evidence) :
    inspectCase check_4000e221409e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4000e221409e_42.situation = .yes ∧ e.responseScope check_4000e221409e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4000e221409e_42.branch e = .yes ∧
    e.record check_4000e221409e_42.branch check_4000e221409e_42.response = .yes :=
  documented_iff check_4000e221409e_42 e
example : tests check_4000e221409e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
