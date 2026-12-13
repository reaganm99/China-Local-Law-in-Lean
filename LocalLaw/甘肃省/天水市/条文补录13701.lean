import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第三十四条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_a1631e0166f2_34 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_a1631e0166f2_34 (e : Evidence) :
    inspectCase check_a1631e0166f2_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1631e0166f2_34.situation = .yes ∧ e.responseScope check_a1631e0166f2_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1631e0166f2_34.branch e = .yes ∧
    e.record check_a1631e0166f2_34.branch check_a1631e0166f2_34.response = .yes :=
  documented_iff check_a1631e0166f2_34 e
example : tests check_a1631e0166f2_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十八条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_0b7f46101442_18 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_0b7f46101442_18 (e : Evidence) :
    inspectCase check_0b7f46101442_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7f46101442_18.situation = .yes ∧ e.responseScope check_0b7f46101442_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7f46101442_18.branch e = .yes ∧
    e.record check_0b7f46101442_18.branch check_0b7f46101442_18.response = .yes :=
  documented_iff check_0b7f46101442_18 e
example : tests check_0b7f46101442_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
