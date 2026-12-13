import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十一条（节选）　违反本条例第十九条规定，未建设必要防护设施或设施不符合要求的，由县级以上渔业行政主管部门责令限期改正，并处五万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_44a28eeead2a_31 : Rule :=
  ⟨"违反本条例第十九条规定，未建设必要防护设施或设施不符合要求的", "由县级以上渔业行政主管部门责令限期改正，并处五万元以下罚款", .impose⟩
theorem rule_44a28eeead2a_31 (e : Evidence) :
    inspectCase check_44a28eeead2a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44a28eeead2a_31.situation = .yes ∧ e.responseScope check_44a28eeead2a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44a28eeead2a_31.branch e = .yes ∧
    e.record check_44a28eeead2a_31.branch check_44a28eeead2a_31.response = .yes :=
  documented_iff check_44a28eeead2a_31 e
example : tests check_44a28eeead2a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
