import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十六条（节选）　违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_4b196dc35cd1_26 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_4b196dc35cd1_26 (e : Evidence) :
    inspectCase check_4b196dc35cd1_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b196dc35cd1_26.situation = .yes ∧ e.responseScope check_4b196dc35cd1_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b196dc35cd1_26.branch e = .yes ∧
    e.record check_4b196dc35cd1_26.branch check_4b196dc35cd1_26.response = .yes :=
  documented_iff check_4b196dc35cd1_26 e
example : tests check_4b196dc35cd1_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_b81ffa0b4bf9_38 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_b81ffa0b4bf9_38 (e : Evidence) :
    inspectCase check_b81ffa0b4bf9_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b81ffa0b4bf9_38.situation = .yes ∧ e.responseScope check_b81ffa0b4bf9_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b81ffa0b4bf9_38.branch e = .yes ∧
    e.record check_b81ffa0b4bf9_38.branch check_b81ffa0b4bf9_38.response = .yes :=
  documented_iff check_b81ffa0b4bf9_38 e
example : tests check_b81ffa0b4bf9_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第二十三条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_85a8039595e2_23 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_85a8039595e2_23 (e : Evidence) :
    inspectCase check_85a8039595e2_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85a8039595e2_23.situation = .yes ∧ e.responseScope check_85a8039595e2_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85a8039595e2_23.branch e = .yes ∧
    e.record check_85a8039595e2_23.branch check_85a8039595e2_23.response = .yes :=
  documented_iff check_85a8039595e2_23 e
example : tests check_85a8039595e2_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
