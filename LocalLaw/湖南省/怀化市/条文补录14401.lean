import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第四十七条（节选）　违反本条例规定的行为，本条例未规定处罚的，按照相关法律、法规的规定处理。
处理依据转引核对
-/
def check_4aadcdb051c4_47 : Rule :=
  ⟨"违反本条例规定的行为，本条例未规定处罚的", "按照相关法律、法规的规定处理", .refer⟩
theorem rule_4aadcdb051c4_47 (e : Evidence) :
    inspectCase check_4aadcdb051c4_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4aadcdb051c4_47.situation = .yes ∧ e.responseScope check_4aadcdb051c4_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4aadcdb051c4_47.branch e = .yes ∧
    e.record check_4aadcdb051c4_47.branch check_4aadcdb051c4_47.response = .yes :=
  documented_iff check_4aadcdb051c4_47 e
example : tests check_4aadcdb051c4_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
