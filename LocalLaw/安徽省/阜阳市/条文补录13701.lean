import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十七条（节选）　违反本条例规定，在公共场所随地吐痰、便溺，乱扔果皮、烟头、纸屑等废弃物的，由城管执法部门依法给予处罚。
处罚条件及认定核对
-/
def check_a05c95beddff_37 : Rule :=
  ⟨"违反本条例规定，在公共场所随地吐痰、便溺，乱扔果皮、烟头、纸屑等废弃物的", "由城管执法部门依法给予处罚", .impose⟩
theorem rule_a05c95beddff_37 (e : Evidence) :
    inspectCase check_a05c95beddff_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a05c95beddff_37.situation = .yes ∧ e.responseScope check_a05c95beddff_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a05c95beddff_37.branch e = .yes ∧
    e.record check_a05c95beddff_37.branch check_a05c95beddff_37.response = .yes :=
  documented_iff check_a05c95beddff_37 e
example : tests check_a05c95beddff_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第四十条（节选）　违反本条例规定，饲养人未即时清除宠物在公共场所遗留粪便，影响环境卫生的，由城管执法部门对其处二百元罚款。
处罚条件及认定核对
-/
def check_a05c95beddff_40 : Rule :=
  ⟨"违反本条例规定，饲养人未即时清除宠物在公共场所遗留粪便，影响环境卫生的", "由城管执法部门对其处二百元罚款", .impose⟩
theorem rule_a05c95beddff_40 (e : Evidence) :
    inspectCase check_a05c95beddff_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a05c95beddff_40.situation = .yes ∧ e.responseScope check_a05c95beddff_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a05c95beddff_40.branch e = .yes ∧
    e.record check_a05c95beddff_40.branch check_a05c95beddff_40.response = .yes :=
  documented_iff check_a05c95beddff_40 e
example : tests check_a05c95beddff_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
