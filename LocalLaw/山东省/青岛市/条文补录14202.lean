import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第七十二条（节选）　对违反本条例规定的行为，法律、法规已有规定的，依照相关规定处理。
处理依据转引核对
-/
def check_01de1bcc0d36_72 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已有规定的", "依照相关规定处理", .refer⟩
theorem rule_01de1bcc0d36_72 (e : Evidence) :
    inspectCase check_01de1bcc0d36_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01de1bcc0d36_72.situation = .yes ∧ e.responseScope check_01de1bcc0d36_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01de1bcc0d36_72.branch e = .yes ∧
    e.record check_01de1bcc0d36_72.branch check_01de1bcc0d36_72.response = .yes :=
  documented_iff check_01de1bcc0d36_72 e
example : tests check_01de1bcc0d36_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第八十条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定由城管执法部门实施的，依照其规定。
处理依据转引核对
-/
def check_01de1bcc0d36_80 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定由城管执法部门实施的", "依照其规定", .refer⟩
theorem rule_01de1bcc0d36_80 (e : Evidence) :
    inspectCase check_01de1bcc0d36_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01de1bcc0d36_80.situation = .yes ∧ e.responseScope check_01de1bcc0d36_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01de1bcc0d36_80.branch e = .yes ∧
    e.record check_01de1bcc0d36_80.branch check_01de1bcc0d36_80.response = .yes :=
  documented_iff check_01de1bcc0d36_80 e
example : tests check_01de1bcc0d36_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
