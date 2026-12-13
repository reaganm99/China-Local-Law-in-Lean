import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第二十八条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，县（区）住房和城乡建设主管部门或者街道办事处、乡（镇）人民政府，应当责令限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_e39cb1f0f207_28 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "县（区）住房和城乡建设主管部门或者街道办事处、乡（镇）人民政府，应当责令限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_e39cb1f0f207_28 (e : Evidence) :
    inspectCase check_e39cb1f0f207_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e39cb1f0f207_28.situation = .yes ∧ e.responseScope check_e39cb1f0f207_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e39cb1f0f207_28.branch e = .yes ∧
    e.record check_e39cb1f0f207_28.branch check_e39cb1f0f207_28.response = .yes :=
  documented_iff check_e39cb1f0f207_28 e
example : tests check_e39cb1f0f207_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十四条（节选）　物业服务人未能履行物业服务合同的约定，导致业主人身、财产安全受到损害的，应当依法承担相应的法律责任。
追责前提及认定核对
-/
def check_e39cb1f0f207_54 : Rule :=
  ⟨"物业服务人未能履行物业服务合同的约定，导致业主人身、财产安全受到损害的", "应当依法承担相应的法律责任", .liability⟩
theorem rule_e39cb1f0f207_54 (e : Evidence) :
    inspectCase check_e39cb1f0f207_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e39cb1f0f207_54.situation = .yes ∧ e.responseScope check_e39cb1f0f207_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e39cb1f0f207_54.branch e = .yes ∧
    e.record check_e39cb1f0f207_54.branch check_e39cb1f0f207_54.response = .yes :=
  documented_iff check_e39cb1f0f207_54 e
example : tests check_e39cb1f0f207_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
