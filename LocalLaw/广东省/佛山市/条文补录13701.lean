import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第十六条（节选）　有关行政管理部门及其工作人员违反本条例规定，不依法履行职责的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分；涉嫌犯罪的，移送司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_180ad57e456b_16 : Rule :=
  ⟨"有关行政管理部门及其工作人员违反本条例规定，不依法履行职责的", "由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_180ad57e456b_16 (e : Evidence) :
    inspectCase check_180ad57e456b_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_180ad57e456b_16.situation = .yes ∧ e.responseScope check_180ad57e456b_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_180ad57e456b_16.branch e = .yes ∧
    e.record check_180ad57e456b_16.branch check_180ad57e456b_16.response = .yes :=
  documented_iff check_180ad57e456b_16 e
example : tests check_180ad57e456b_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第二十五条（节选）　住房城乡建设部门或者其他负有经营性自建房使用安全监督管理职责的部门及其工作人员未依法履行本条例规定的职责的，由有权机关依法责令改正，并可对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，移送司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_e9b4d559a1b3_25 : Rule :=
  ⟨"住房城乡建设部门或者其他负有经营性自建房使用安全监督管理职责的部门及其工作人员未依法履行本条例规定的职责的", "由有权机关依法责令改正，并可对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_e9b4d559a1b3_25 (e : Evidence) :
    inspectCase check_e9b4d559a1b3_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9b4d559a1b3_25.situation = .yes ∧ e.responseScope check_e9b4d559a1b3_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9b4d559a1b3_25.branch e = .yes ∧
    e.record check_e9b4d559a1b3_25.branch check_e9b4d559a1b3_25.response = .yes :=
  documented_iff check_e9b4d559a1b3_25 e
example : tests check_e9b4d559a1b3_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
