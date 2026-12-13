import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第三十二条（节选）　有本条例第二十二条第一项至第四项、第六项至第七项规定行为之一，或者有本条例第二十三条第一款规定行为的，由交通运输部门依照《中华人民共和国公路法》规定予以处罚。
处罚条件及认定核对
-/
def check_755d4a1cd18f_32 : Rule :=
  ⟨"有本条例第二十二条第一项至第四项、第六项至第七项规定行为之一，或者有本条例第二十三条第一款规定行为的", "由交通运输部门依照《中华人民共和国公路法》规定予以处罚", .impose⟩
theorem rule_755d4a1cd18f_32 (e : Evidence) :
    inspectCase check_755d4a1cd18f_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_755d4a1cd18f_32.situation = .yes ∧ e.responseScope check_755d4a1cd18f_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_755d4a1cd18f_32.branch e = .yes ∧
    e.record check_755d4a1cd18f_32.branch check_755d4a1cd18f_32.response = .yes :=
  documented_iff check_755d4a1cd18f_32 e
example : tests check_755d4a1cd18f_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第六十四条（节选）　本章规定由城乡规划主管部门负责处理的违法行为，按照相对集中行使行政处罚权的相关规定，确定由有关执法部门或者机构处理的，从其规定。
处理依据转引核对
-/
def check_1e8de67a4b4a_64 : Rule :=
  ⟨"本章规定由城乡规划主管部门负责处理的违法行为，按照相对集中行使行政处罚权的相关规定，确定由有关执法部门或者机构处理的", "从其规定", .refer⟩
theorem rule_1e8de67a4b4a_64 (e : Evidence) :
    inspectCase check_1e8de67a4b4a_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e8de67a4b4a_64.situation = .yes ∧ e.responseScope check_1e8de67a4b4a_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e8de67a4b4a_64.branch e = .yes ∧
    e.record check_1e8de67a4b4a_64.branch check_1e8de67a4b4a_64.response = .yes :=
  documented_iff check_1e8de67a4b4a_64 e
example : tests check_1e8de67a4b4a_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
