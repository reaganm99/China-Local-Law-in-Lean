import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第四十条（节选）　违反本条例第二十三条第八项规定的，依照国务院《殡葬管理条例》的相关规定处罚。
处理依据转引核对
-/
def check_f0eecf66679a_40 : Rule :=
  ⟨"违反本条例第二十三条第八项规定的", "依照国务院《殡葬管理条例》的相关规定处罚", .refer⟩
theorem rule_f0eecf66679a_40 (e : Evidence) :
    inspectCase check_f0eecf66679a_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0eecf66679a_40.situation = .yes ∧ e.responseScope check_f0eecf66679a_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0eecf66679a_40.branch e = .yes ∧
    e.record check_f0eecf66679a_40.branch check_f0eecf66679a_40.response = .yes :=
  documented_iff check_f0eecf66679a_40 e
example : tests check_f0eecf66679a_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十八条（节选）　违反本条例第十四条第三款规定骗取用血优惠待遇的，依法追回其所获相关经济利益并追究相关单位和个人的责任。
追责前提及认定核对
-/
def check_393ad164f86e_18 : Rule :=
  ⟨"违反本条例第十四条第三款规定骗取用血优惠待遇的", "依法追回其所获相关经济利益并追究相关单位和个人的责任", .liability⟩
theorem rule_393ad164f86e_18 (e : Evidence) :
    inspectCase check_393ad164f86e_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_393ad164f86e_18.situation = .yes ∧ e.responseScope check_393ad164f86e_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_393ad164f86e_18.branch e = .yes ∧
    e.record check_393ad164f86e_18.branch check_393ad164f86e_18.response = .yes :=
  documented_iff check_393ad164f86e_18 e
example : tests check_393ad164f86e_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十九条（节选）　对故意散布谣言，或者以其他方法故意扰乱献血秩序的，依法追究法律责任。
追责前提及认定核对
-/
def check_393ad164f86e_19 : Rule :=
  ⟨"对故意散布谣言，或者以其他方法故意扰乱献血秩序的", "依法追究法律责任", .liability⟩
theorem rule_393ad164f86e_19 (e : Evidence) :
    inspectCase check_393ad164f86e_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_393ad164f86e_19.situation = .yes ∧ e.responseScope check_393ad164f86e_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_393ad164f86e_19.branch e = .yes ∧
    e.record check_393ad164f86e_19.branch check_393ad164f86e_19.response = .yes :=
  documented_iff check_393ad164f86e_19 e
example : tests check_393ad164f86e_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第三十九条（节选）　违反本条例规定，在饮用水水源保护区取土、采矿、采石、采砂的，按照管理权限，由县级以上人民政府自然资源主管部门或者水行政主管部门责令停止违法行为，依法予以处罚。
处理依据转引核对
-/
def check_a65a7667c67c_39 : Rule :=
  ⟨"违反本条例规定，在饮用水水源保护区取土、采矿、采石、采砂的", "按照管理权限，由县级以上人民政府自然资源主管部门或者水行政主管部门责令停止违法行为，依法予以处罚", .refer⟩
theorem rule_a65a7667c67c_39 (e : Evidence) :
    inspectCase check_a65a7667c67c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a65a7667c67c_39.situation = .yes ∧ e.responseScope check_a65a7667c67c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a65a7667c67c_39.branch e = .yes ∧
    e.record check_a65a7667c67c_39.branch check_a65a7667c67c_39.response = .yes :=
  documented_iff check_a65a7667c67c_39 e
example : tests check_a65a7667c67c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
