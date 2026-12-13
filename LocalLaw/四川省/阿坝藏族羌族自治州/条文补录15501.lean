import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十八条（节选）　拒不遵守禁火令野外用火的，由自治州、县（市）人民政府林业和草原行政主管部门责令停止违法行为，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处二万元以上五万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_16a9b8ecc40f_48 : Rule :=
  ⟨"拒不遵守禁火令野外用火的", "由自治州、县（市）人民政府林业和草原行政主管部门责令停止违法行为，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处二万元以上五万元以下罚款", .impose⟩
theorem rule_16a9b8ecc40f_48 (e : Evidence) :
    inspectCase check_16a9b8ecc40f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16a9b8ecc40f_48.situation = .yes ∧ e.responseScope check_16a9b8ecc40f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16a9b8ecc40f_48.branch e = .yes ∧
    e.record check_16a9b8ecc40f_48.branch check_16a9b8ecc40f_48.response = .yes :=
  documented_iff check_16a9b8ecc40f_48 e
example : tests check_16a9b8ecc40f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
