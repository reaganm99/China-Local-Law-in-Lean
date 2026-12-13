import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十六条（节选）　违反本条例第十四条第二款规定，在赣南脐橙生产经营过程中使用国家禁止使用的农业投入品或者其他有毒有害物质的，依照《中华人民共和国农产品质量安全法》的有关规定处罚。
明列前提下的处理依据转引核对
-/
def check_b5b0f644db03_36 : Rule :=
  ⟨"违反本条例第十四条第二款规定，在赣南脐橙生产经营过程中使用国家禁止使用的农业投入品或者其他有毒有害物质的", "依照《中华人民共和国农产品质量安全法》的有关规定处罚", .refer⟩
theorem rule_b5b0f644db03_36 (e : Evidence) :
    inspectCase check_b5b0f644db03_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5b0f644db03_36.situation = .yes ∧ e.responseScope check_b5b0f644db03_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5b0f644db03_36.branch e = .yes ∧
    e.record check_b5b0f644db03_36.branch check_b5b0f644db03_36.response = .yes :=
  documented_iff check_b5b0f644db03_36 e
example : tests check_b5b0f644db03_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
