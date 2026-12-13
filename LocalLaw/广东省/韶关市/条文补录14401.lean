import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第四十一条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_f2c5ccbe066d_41 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_f2c5ccbe066d_41 (e : Evidence) :
    inspectCase check_f2c5ccbe066d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2c5ccbe066d_41.situation = .yes ∧ e.responseScope check_f2c5ccbe066d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2c5ccbe066d_41.branch e = .yes ∧
    e.record check_f2c5ccbe066d_41.branch check_f2c5ccbe066d_41.response = .yes :=
  documented_iff check_f2c5ccbe066d_41 e
example : tests check_f2c5ccbe066d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
