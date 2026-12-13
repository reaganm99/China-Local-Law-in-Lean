import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第二十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_93f65d7999e0_20 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_93f65d7999e0_20 (e : Evidence) :
    inspectCase check_93f65d7999e0_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93f65d7999e0_20.situation = .yes ∧ e.responseScope check_93f65d7999e0_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93f65d7999e0_20.branch e = .yes ∧
    e.record check_93f65d7999e0_20.branch check_93f65d7999e0_20.response = .yes :=
  documented_iff check_93f65d7999e0_20 e
example : tests check_93f65d7999e0_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十四条（节选）　见义勇为致残人员，其伤残等级由有关部门依法评定，有单位的，伤残待遇依照国家有关因公（工）负伤人员的规定办理；
明列前提下的处理依据转引核对
-/
def check_9d688e19a9fb_24 : Rule :=
  ⟨"见义勇为致残人员，其伤残等级由有关部门依法评定，有单位的", "伤残待遇依照国家有关因公（工）负伤人员的规定办理", .refer⟩
theorem rule_9d688e19a9fb_24 (e : Evidence) :
    inspectCase check_9d688e19a9fb_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d688e19a9fb_24.situation = .yes ∧ e.responseScope check_9d688e19a9fb_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d688e19a9fb_24.branch e = .yes ∧
    e.record check_9d688e19a9fb_24.branch check_9d688e19a9fb_24.response = .yes :=
  documented_iff check_9d688e19a9fb_24 e
example : tests check_9d688e19a9fb_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
