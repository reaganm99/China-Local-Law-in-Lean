import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七十四条（节选）　业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业使用人、物业服务企业造成损害的，由签字同意该决定的业主委员会委员承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_834934156f6d_74 : Rule :=
  ⟨"业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业使用人、物业服务企业造成损害的", "由签字同意该决定的业主委员会委员承担民事责任", .liability⟩
theorem rule_834934156f6d_74 (e : Evidence) :
    inspectCase check_834934156f6d_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_834934156f6d_74.situation = .yes ∧ e.responseScope check_834934156f6d_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_834934156f6d_74.branch e = .yes ∧
    e.record check_834934156f6d_74.branch check_834934156f6d_74.response = .yes :=
  documented_iff check_834934156f6d_74 e
example : tests check_834934156f6d_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第八十条（节选）　违反本条例的规定，挪用住宅专项维修资金的，由市、县（市、区）物业管理行政主管部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_834934156f6d_80 : Rule :=
  ⟨"违反本条例的规定，挪用住宅专项维修资金的", "由市、县（市、区）物业管理行政主管部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款", .impose⟩
theorem rule_834934156f6d_80 (e : Evidence) :
    inspectCase check_834934156f6d_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_834934156f6d_80.situation = .yes ∧ e.responseScope check_834934156f6d_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_834934156f6d_80.branch e = .yes ∧
    e.record check_834934156f6d_80.branch check_834934156f6d_80.response = .yes :=
  documented_iff check_834934156f6d_80 e
example : tests check_834934156f6d_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十三条（节选）　电动自行车、超标电动自行车、电动轮椅车驾驶人违反法律法规和本条例规定，情节轻微，未影响道路通行的，由公安机关交通管理部门责令改正，给予口头警告；
明示条件分句·责令事项及前提核对
-/
def check_9eb4f95aee79_23 : Rule :=
  ⟨"电动自行车、超标电动自行车、电动轮椅车驾驶人违反法律法规和本条例规定，情节轻微，未影响道路通行的", "由公安机关交通管理部门责令改正，给予口头警告", .rectify⟩
theorem rule_9eb4f95aee79_23 (e : Evidence) :
    inspectCase check_9eb4f95aee79_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9eb4f95aee79_23.situation = .yes ∧ e.responseScope check_9eb4f95aee79_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9eb4f95aee79_23.branch e = .yes ∧
    e.record check_9eb4f95aee79_23.branch check_9eb4f95aee79_23.response = .yes :=
  documented_iff check_9eb4f95aee79_23 e
example : tests check_9eb4f95aee79_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
