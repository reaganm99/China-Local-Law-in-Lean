import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第四十四条（节选）　国家机关工作人员在住房公积金监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_ed219cc9e0fa_44 : Rule :=
  ⟨"国家机关工作人员在住房公积金监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ed219cc9e0fa_44 (e : Evidence) :
    inspectCase check_ed219cc9e0fa_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed219cc9e0fa_44.situation = .yes ∧ e.responseScope check_ed219cc9e0fa_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed219cc9e0fa_44.branch e = .yes ∧
    e.record check_ed219cc9e0fa_44.branch check_ed219cc9e0fa_44.response = .yes :=
  documented_iff check_ed219cc9e0fa_44 e
example : tests check_ed219cc9e0fa_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十二条（节选）　违反本条例第八条、第十二条第一款、第十三条、第三十三条第三款规定的，由市容和环境卫生行政主管部门责令其停止违法行为，限期清理，或者采取其他补救措施，并可处以罚款。
责令事项及前提核对
-/
def check_04c0d6be4552_42 : Rule :=
  ⟨"违反本条例第八条、第十二条第一款、第十三条、第三十三条第三款规定的", "由市容和环境卫生行政主管部门责令其停止违法行为，限期清理，或者采取其他补救措施，并可处以罚款", .rectify⟩
theorem rule_04c0d6be4552_42 (e : Evidence) :
    inspectCase check_04c0d6be4552_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04c0d6be4552_42.situation = .yes ∧ e.responseScope check_04c0d6be4552_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04c0d6be4552_42.branch e = .yes ∧
    e.record check_04c0d6be4552_42.branch check_04c0d6be4552_42.response = .yes :=
  documented_iff check_04c0d6be4552_42 e
example : tests check_04c0d6be4552_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十四条（节选）　因使用人过错造成房屋及其附属设施损坏，或者给他人造成人身、财产损失的，由房屋使用人承担赔偿责任。
赔偿和致损归属核对
-/
def check_0b7d940cc60a_24 : Rule :=
  ⟨"因使用人过错造成房屋及其附属设施损坏，或者给他人造成人身、财产损失的", "由房屋使用人承担赔偿责任", .compensate⟩
theorem rule_0b7d940cc60a_24 (e : Evidence) :
    inspectCase check_0b7d940cc60a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7d940cc60a_24.situation = .yes ∧ e.responseScope check_0b7d940cc60a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7d940cc60a_24.branch e = .yes ∧
    e.record check_0b7d940cc60a_24.branch check_0b7d940cc60a_24.response = .yes :=
  documented_iff check_0b7d940cc60a_24 e
example : tests check_0b7d940cc60a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十五条（节选）　给他人造成财产损失的，由责任人负责赔偿。
赔偿和致损归属核对
-/
def check_0b7d940cc60a_25 : Rule :=
  ⟨"给他人造成财产损失的", "由责任人负责赔偿", .compensate⟩
theorem rule_0b7d940cc60a_25 (e : Evidence) :
    inspectCase check_0b7d940cc60a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7d940cc60a_25.situation = .yes ∧ e.responseScope check_0b7d940cc60a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7d940cc60a_25.branch e = .yes ∧
    e.record check_0b7d940cc60a_25.branch check_0b7d940cc60a_25.response = .yes :=
  documented_iff check_0b7d940cc60a_25 e
example : tests check_0b7d940cc60a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第三十七条（节选）　给房屋造成重大损失的，依法追究其经济或刑事责任。
追责前提及认定核对
-/
def check_0b7d940cc60a_37 : Rule :=
  ⟨"给房屋造成重大损失的", "依法追究其经济或刑事责任", .liability⟩
theorem rule_0b7d940cc60a_37 (e : Evidence) :
    inspectCase check_0b7d940cc60a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7d940cc60a_37.situation = .yes ∧ e.responseScope check_0b7d940cc60a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7d940cc60a_37.branch e = .yes ∧
    e.record check_0b7d940cc60a_37.branch check_0b7d940cc60a_37.response = .yes :=
  documented_iff check_0b7d940cc60a_37 e
example : tests check_0b7d940cc60a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十七条（节选）　违反本条例第十四条规定，使用国家明令淘汰的用能设备的，由市、县（市）节能管理机构责令停止使用，没收国家明令淘汰的用能设备；情节严重的，市、县（市）节能行政主管部门可以提出意见，依法报请同级人民政府按照国务院规定的权限责令停业整顿或者关闭。
责令事项及前提核对
-/
def check_8849bf7d82dd_27 : Rule :=
  ⟨"违反本条例第十四条规定，使用国家明令淘汰的用能设备的", "由市、县（市）节能管理机构责令停止使用，没收国家明令淘汰的用能设备", .rectify⟩
theorem rule_8849bf7d82dd_27 (e : Evidence) :
    inspectCase check_8849bf7d82dd_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8849bf7d82dd_27.situation = .yes ∧ e.responseScope check_8849bf7d82dd_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8849bf7d82dd_27.branch e = .yes ∧
    e.record check_8849bf7d82dd_27.branch check_8849bf7d82dd_27.response = .yes :=
  documented_iff check_8849bf7d82dd_27 e
example : tests check_8849bf7d82dd_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十八条（节选）　违反本条例规定，涉及其他有关部门权限的，由有关部门依据相关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_8849bf7d82dd_28 : Rule :=
  ⟨"违反本条例规定，涉及其他有关部门权限的", "由有关部门依据相关法律、法规予以处罚", .impose⟩
theorem rule_8849bf7d82dd_28 (e : Evidence) :
    inspectCase check_8849bf7d82dd_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8849bf7d82dd_28.situation = .yes ∧ e.responseScope check_8849bf7d82dd_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8849bf7d82dd_28.branch e = .yes ∧
    e.record check_8849bf7d82dd_28.branch check_8849bf7d82dd_28.response = .yes :=
  documented_iff check_8849bf7d82dd_28 e
example : tests check_8849bf7d82dd_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十九条（节选）　国家工作人员在节能工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由其所在单位或者上级主管部门给予行政处分。
追责前提及认定核对
-/
def check_8849bf7d82dd_29 : Rule :=
  ⟨"国家工作人员在节能工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8849bf7d82dd_29 (e : Evidence) :
    inspectCase check_8849bf7d82dd_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8849bf7d82dd_29.situation = .yes ∧ e.responseScope check_8849bf7d82dd_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8849bf7d82dd_29.branch e = .yes ∧
    e.record check_8849bf7d82dd_29.branch check_8849bf7d82dd_29.response = .yes :=
  documented_iff check_8849bf7d82dd_29 e
example : tests check_8849bf7d82dd_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
