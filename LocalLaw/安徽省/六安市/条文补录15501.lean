import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第五十一条（节选）　违反本条例第四十三条第二款的规定，在疏散通道、安全出口、楼梯间停放电动车以及私拉电线为电动车充电，影响消防安全的，依照《中华人民共和国消防法》的相关规定处罚。
明示条件分句·处理依据转引核对
-/
def check_f884e4c798b8_51 : Rule :=
  ⟨"违反本条例第四十三条第二款的规定，在疏散通道、安全出口、楼梯间停放电动车以及私拉电线为电动车充电，影响消防安全的", "依照《中华人民共和国消防法》的相关规定处罚", .refer⟩
theorem rule_f884e4c798b8_51 (e : Evidence) :
    inspectCase check_f884e4c798b8_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f884e4c798b8_51.situation = .yes ∧ e.responseScope check_f884e4c798b8_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f884e4c798b8_51.branch e = .yes ∧
    e.record check_f884e4c798b8_51.branch check_f884e4c798b8_51.response = .yes :=
  documented_iff check_f884e4c798b8_51 e
example : tests check_f884e4c798b8_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
