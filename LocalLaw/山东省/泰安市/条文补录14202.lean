import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_b547e52de0d2_45 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_b547e52de0d2_45 (e : Evidence) :
    inspectCase check_b547e52de0d2_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b547e52de0d2_45.situation = .yes ∧ e.responseScope check_b547e52de0d2_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b547e52de0d2_45.branch e = .yes ∧
    e.record check_b547e52de0d2_45.branch check_b547e52de0d2_45.response = .yes :=
  documented_iff check_b547e52de0d2_45 e
example : tests check_b547e52de0d2_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第四十一条（节选）　各级人民政府、泰山景区管委会和其他负有管理职责的部门单位的工作人员，玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_5d28ef99fd9b_41 : Rule :=
  ⟨"各级人民政府、泰山景区管委会和其他负有管理职责的部门单位的工作人员，玩忽职守、滥用职权、徇私舞弊构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5d28ef99fd9b_41 (e : Evidence) :
    inspectCase check_5d28ef99fd9b_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d28ef99fd9b_41.situation = .yes ∧ e.responseScope check_5d28ef99fd9b_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d28ef99fd9b_41.branch e = .yes ∧
    e.record check_5d28ef99fd9b_41.branch check_5d28ef99fd9b_41.response = .yes :=
  documented_iff check_5d28ef99fd9b_41 e
example : tests check_5d28ef99fd9b_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
