import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第四十九条（节选）　违反本办法规定，法律、行政法规已经规定法律责任的，从其规定。
处理依据转引核对
-/
def check_62a7c8aac3fc_49 : Rule :=
  ⟨"违反本办法规定，法律、行政法规已经规定法律责任的", "从其规定", .refer⟩
theorem rule_62a7c8aac3fc_49 (e : Evidence) :
    inspectCase check_62a7c8aac3fc_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62a7c8aac3fc_49.situation = .yes ∧ e.responseScope check_62a7c8aac3fc_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62a7c8aac3fc_49.branch e = .yes ∧
    e.record check_62a7c8aac3fc_49.branch check_62a7c8aac3fc_49.response = .yes :=
  documented_iff check_62a7c8aac3fc_49 e
example : tests check_62a7c8aac3fc_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第六十九条（节选）　违反本办法规定的其他行为，相关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_eb986fca3ed3_69 : Rule :=
  ⟨"违反本办法规定的其他行为，相关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_eb986fca3ed3_69 (e : Evidence) :
    inspectCase check_eb986fca3ed3_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb986fca3ed3_69.situation = .yes ∧ e.responseScope check_eb986fca3ed3_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb986fca3ed3_69.branch e = .yes ∧
    e.record check_eb986fca3ed3_69.branch check_eb986fca3ed3_69.response = .yes :=
  documented_iff check_eb986fca3ed3_69 e
example : tests check_eb986fca3ed3_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_cc96109000b4_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_cc96109000b4_39 (e : Evidence) :
    inspectCase check_cc96109000b4_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc96109000b4_39.situation = .yes ∧ e.responseScope check_cc96109000b4_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc96109000b4_39.branch e = .yes ∧
    e.record check_cc96109000b4_39.branch check_cc96109000b4_39.response = .yes :=
  documented_iff check_cc96109000b4_39 e
example : tests check_cc96109000b4_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
