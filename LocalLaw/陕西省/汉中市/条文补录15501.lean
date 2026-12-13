import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第五十八条（节选）　违反本条例规定，物业服务人不履行物业服务合同义务或者履行物业服务合同义务不符合约定，导致业主人身、财产受到损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_6e1c84881818_58 : Rule :=
  ⟨"违反本条例规定，物业服务人不履行物业服务合同义务或者履行物业服务合同义务不符合约定，导致业主人身、财产受到损害的", "依法承担民事责任", .liability⟩
theorem rule_6e1c84881818_58 (e : Evidence) :
    inspectCase check_6e1c84881818_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e1c84881818_58.situation = .yes ∧ e.responseScope check_6e1c84881818_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e1c84881818_58.branch e = .yes ∧
    e.record check_6e1c84881818_58.branch check_6e1c84881818_58.response = .yes :=
  documented_iff check_6e1c84881818_58 e
example : tests check_6e1c84881818_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
