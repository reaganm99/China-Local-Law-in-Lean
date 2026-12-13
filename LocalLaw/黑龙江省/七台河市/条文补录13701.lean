import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第十二条（节选）　违反本条例制造、销售违反法律法规或者违背公序良俗祭祀用品的，依据有关法律法规规定进行处罚。
处理依据转引核对
-/
def check_5e45bb5eadd5_12 : Rule :=
  ⟨"违反本条例制造、销售违反法律法规或者违背公序良俗祭祀用品的", "依据有关法律法规规定进行处罚", .refer⟩
theorem rule_5e45bb5eadd5_12 (e : Evidence) :
    inspectCase check_5e45bb5eadd5_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5e45bb5eadd5_12.situation = .yes ∧ e.responseScope check_5e45bb5eadd5_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5e45bb5eadd5_12.branch e = .yes ∧
    e.record check_5e45bb5eadd5_12.branch check_5e45bb5eadd5_12.response = .yes :=
  documented_iff check_5e45bb5eadd5_12 e
example : tests check_5e45bb5eadd5_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
