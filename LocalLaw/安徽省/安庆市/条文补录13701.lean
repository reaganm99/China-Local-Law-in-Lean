import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第四十一条（节选）　各级人民政府、有关部门及其工作人员有徇私舞弊、滥用职权、玩忽职守等损害营商环境行为的，依法依规追究责任。
追责前提及认定核对
-/
def check_7cdc6358b6c6_41 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员有徇私舞弊、滥用职权、玩忽职守等损害营商环境行为的", "依法依规追究责任", .liability⟩
theorem rule_7cdc6358b6c6_41 (e : Evidence) :
    inspectCase check_7cdc6358b6c6_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cdc6358b6c6_41.situation = .yes ∧ e.responseScope check_7cdc6358b6c6_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cdc6358b6c6_41.branch e = .yes ∧
    e.record check_7cdc6358b6c6_41.branch check_7cdc6358b6c6_41.response = .yes :=
  documented_iff check_7cdc6358b6c6_41 e
example : tests check_7cdc6358b6c6_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十一条（节选）　物业服务企业未履行物业服务合同义务或者履行合同义务不符合约定，导致业主、物业使用人人身、财产受到损害的，应当依法承担相应的法律责任。
追责前提及认定核对
-/
def check_469875f9e9c1_21 : Rule :=
  ⟨"物业服务企业未履行物业服务合同义务或者履行合同义务不符合约定，导致业主、物业使用人人身、财产受到损害的", "应当依法承担相应的法律责任", .liability⟩
theorem rule_469875f9e9c1_21 (e : Evidence) :
    inspectCase check_469875f9e9c1_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_469875f9e9c1_21.situation = .yes ∧ e.responseScope check_469875f9e9c1_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_469875f9e9c1_21.branch e = .yes ∧
    e.record check_469875f9e9c1_21.branch check_469875f9e9c1_21.response = .yes :=
  documented_iff check_469875f9e9c1_21 e
example : tests check_469875f9e9c1_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
