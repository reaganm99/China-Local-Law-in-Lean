import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第十六条（节选）　各级人民政府、有关部门及其工作人员在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的，依法追究责任。
追责前提及认定核对
-/
def check_7eb5eaa6fd6e_16 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的", "依法追究责任", .liability⟩
theorem rule_7eb5eaa6fd6e_16 (e : Evidence) :
    inspectCase check_7eb5eaa6fd6e_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7eb5eaa6fd6e_16.situation = .yes ∧ e.responseScope check_7eb5eaa6fd6e_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7eb5eaa6fd6e_16.branch e = .yes ∧
    e.record check_7eb5eaa6fd6e_16.branch check_7eb5eaa6fd6e_16.response = .yes :=
  documented_iff check_7eb5eaa6fd6e_16 e
example : tests check_7eb5eaa6fd6e_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第九条（节选）　违反本条例规定，网格员在网格化服务管理工作中滥用职权、徇私舞弊、玩忽职守的，由相关部门依法追究责任。
追责前提及认定核对
-/
def check_618d67787c0f_9 : Rule :=
  ⟨"违反本条例规定，网格员在网格化服务管理工作中滥用职权、徇私舞弊、玩忽职守的", "由相关部门依法追究责任", .liability⟩
theorem rule_618d67787c0f_9 (e : Evidence) :
    inspectCase check_618d67787c0f_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618d67787c0f_9.situation = .yes ∧ e.responseScope check_618d67787c0f_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618d67787c0f_9.branch e = .yes ∧
    e.record check_618d67787c0f_9.branch check_618d67787c0f_9.response = .yes :=
  documented_iff check_618d67787c0f_9 e
example : tests check_618d67787c0f_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第四十条（节选）　市城市综合管理部门发现县（市、区）城市综合管理部门有不当或者违法的行政行为，应当责令限期改正并依法处理。
责令事项及前提核对
-/
def check_41f9608dc501_40 : Rule :=
  ⟨"市城市综合管理部门发现县（市、区）城市综合管理部门有不当或者违法的行政行为", "应当责令限期改正并依法处理", .rectify⟩
theorem rule_41f9608dc501_40 (e : Evidence) :
    inspectCase check_41f9608dc501_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41f9608dc501_40.situation = .yes ∧ e.responseScope check_41f9608dc501_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41f9608dc501_40.branch e = .yes ∧
    e.record check_41f9608dc501_40.branch check_41f9608dc501_40.response = .yes :=
  documented_iff check_41f9608dc501_40 e
example : tests check_41f9608dc501_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第三十八条（节选）　违反本条例规定应负法律责任的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_cb872867fa85_38 : Rule :=
  ⟨"违反本条例规定应负法律责任的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_cb872867fa85_38 (e : Evidence) :
    inspectCase check_cb872867fa85_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb872867fa85_38.situation = .yes ∧ e.responseScope check_cb872867fa85_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb872867fa85_38.branch e = .yes ∧
    e.record check_cb872867fa85_38.branch check_cb872867fa85_38.response = .yes :=
  documented_iff check_cb872867fa85_38 e
example : tests check_cb872867fa85_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
