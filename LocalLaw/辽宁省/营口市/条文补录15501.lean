import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第四十一条（节选）　违反本条例规定的行为，《辽宁省城市供热条例》等有关法律、法规已有处罚规定的，从其规定；
明示条件分句·处理依据转引核对
-/
def check_1c75d3640d9e_41 : Rule :=
  ⟨"违反本条例规定的行为，《辽宁省城市供热条例》等有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_1c75d3640d9e_41 (e : Evidence) :
    inspectCase check_1c75d3640d9e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c75d3640d9e_41.situation = .yes ∧ e.responseScope check_1c75d3640d9e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c75d3640d9e_41.branch e = .yes ∧
    e.record check_1c75d3640d9e_41.branch check_1c75d3640d9e_41.response = .yes :=
  documented_iff check_1c75d3640d9e_41 e
example : tests check_1c75d3640d9e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四十七条（节选）　违反本条例规定的行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的，从其规定；
明示条件分句·处理依据转引核对
-/
def check_9fe317f3f6e9_47 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_9fe317f3f6e9_47 (e : Evidence) :
    inspectCase check_9fe317f3f6e9_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fe317f3f6e9_47.situation = .yes ∧ e.responseScope check_9fe317f3f6e9_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fe317f3f6e9_47.branch e = .yes ∧
    e.record check_9fe317f3f6e9_47.branch check_9fe317f3f6e9_47.response = .yes :=
  documented_iff check_9fe317f3f6e9_47 e
example : tests check_9fe317f3f6e9_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
