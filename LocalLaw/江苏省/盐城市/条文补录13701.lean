import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十八条（节选）　违反本条例第四十三条第六项规定，物业服务人挪用、侵占住宅专项维修资金、公共收益等业主共有财产的，由物业所在地的县（市、区）物业管理行政主管部门追回挪用、侵占的资金，没收违法所得，可以并处挪用、侵占金额二倍以下的罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。
处罚条件及认定核对
-/
def check_f185a5f37f86_58 : Rule :=
  ⟨"违反本条例第四十三条第六项规定，物业服务人挪用、侵占住宅专项维修资金、公共收益等业主共有财产的", "由物业所在地的县（市、区）物业管理行政主管部门追回挪用、侵占的资金，没收违法所得，可以并处挪用、侵占金额二倍以下的罚款", .impose⟩
theorem rule_f185a5f37f86_58 (e : Evidence) :
    inspectCase check_f185a5f37f86_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f185a5f37f86_58.situation = .yes ∧ e.responseScope check_f185a5f37f86_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f185a5f37f86_58.branch e = .yes ∧
    e.record check_f185a5f37f86_58.branch check_f185a5f37f86_58.response = .yes :=
  documented_iff check_f185a5f37f86_58 e
example : tests check_f185a5f37f86_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
