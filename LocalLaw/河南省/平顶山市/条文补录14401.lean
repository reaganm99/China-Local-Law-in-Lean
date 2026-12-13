import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_06d138934ef5_37 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_06d138934ef5_37 (e : Evidence) :
    inspectCase check_06d138934ef5_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06d138934ef5_37.situation = .yes ∧ e.responseScope check_06d138934ef5_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06d138934ef5_37.branch e = .yes ∧
    e.record check_06d138934ef5_37.branch check_06d138934ef5_37.response = .yes :=
  documented_iff check_06d138934ef5_37 e
example : tests check_06d138934ef5_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十五条（节选）　违反本条例第三十二条第一款规定，超量开采的，由自然资源和规划主管部门没收违法所得，并处违法所得百分之十以上百分之三十以下罚款；破坏性开采的，由自然资源和规划主管部门没收违法所得，并处相当于原材料资源损失价值百分之十以上百分之五十以下罚款。
处罚条件及认定核对
-/
def check_501c16c9925d_35 : Rule :=
  ⟨"违反本条例第三十二条第一款规定，超量开采的", "由自然资源和规划主管部门没收违法所得，并处违法所得百分之十以上百分之三十以下罚款", .impose⟩
theorem rule_501c16c9925d_35 (e : Evidence) :
    inspectCase check_501c16c9925d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_501c16c9925d_35.situation = .yes ∧ e.responseScope check_501c16c9925d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_501c16c9925d_35.branch e = .yes ∧
    e.record check_501c16c9925d_35.branch check_501c16c9925d_35.response = .yes :=
  documented_iff check_501c16c9925d_35 e
example : tests check_501c16c9925d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
