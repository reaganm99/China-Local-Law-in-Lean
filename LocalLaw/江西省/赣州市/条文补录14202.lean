import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第四十二条（节选）　违反本条例规定，在赣南客家围屋保护范围或者建设控制地带内，建设污染赣南客家围屋及其环境的设施的，由生态环境主管部门依照有关法律、法规的规定给予处罚。
处罚条件及认定核对
-/
def check_c6344acd3aa4_42 : Rule :=
  ⟨"违反本条例规定，在赣南客家围屋保护范围或者建设控制地带内，建设污染赣南客家围屋及其环境的设施的", "由生态环境主管部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_c6344acd3aa4_42 (e : Evidence) :
    inspectCase check_c6344acd3aa4_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6344acd3aa4_42.situation = .yes ∧ e.responseScope check_c6344acd3aa4_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6344acd3aa4_42.branch e = .yes ∧
    e.record check_c6344acd3aa4_42.branch check_c6344acd3aa4_42.response = .yes :=
  documented_iff check_c6344acd3aa4_42 e
example : tests check_c6344acd3aa4_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第三十九条（节选）　（二）未按照指定车道行驶或者逆向行驶的，处五十元罚款；在受阻路段借道行驶后不迅速驶回原车道的，处三十元罚款。
处罚条件及认定核对
-/
def check_ea365291c51e_39 : Rule :=
  ⟨"（二）未按照指定车道行驶或者逆向行驶的", "处五十元罚款", .impose⟩
theorem rule_ea365291c51e_39 (e : Evidence) :
    inspectCase check_ea365291c51e_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_39.situation = .yes ∧ e.responseScope check_ea365291c51e_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_39.branch e = .yes ∧
    e.record check_ea365291c51e_39.branch check_ea365291c51e_39.response = .yes :=
  documented_iff check_ea365291c51e_39 e
example : tests check_ea365291c51e_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十五条（节选）　摩托车、不符合国家标准的电动自行车未按照规定停放，处五十元罚款；非机动车未按照规定停放，处十元罚款。
处罚条件及认定核对
-/
def check_ea365291c51e_45 : Rule :=
  ⟨"摩托车、不符合国家标准的电动自行车未按照规定停放", "处五十元罚款", .impose⟩
theorem rule_ea365291c51e_45 (e : Evidence) :
    inspectCase check_ea365291c51e_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_45.situation = .yes ∧ e.responseScope check_ea365291c51e_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_45.branch e = .yes ∧
    e.record check_ea365291c51e_45.branch check_ea365291c51e_45.response = .yes :=
  documented_iff check_ea365291c51e_45 e
example : tests check_ea365291c51e_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
