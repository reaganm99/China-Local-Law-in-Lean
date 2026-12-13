import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十六条（节选）　违反本条例，对农村公路及其附属设施造成损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_d68e3d3cfcfe_46 : Rule :=
  ⟨"违反本条例，对农村公路及其附属设施造成损害的", "依法承担民事责任", .liability⟩
theorem rule_d68e3d3cfcfe_46 (e : Evidence) :
    inspectCase check_d68e3d3cfcfe_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d68e3d3cfcfe_46.situation = .yes ∧ e.responseScope check_d68e3d3cfcfe_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d68e3d3cfcfe_46.branch e = .yes ∧
    e.record check_d68e3d3cfcfe_46.branch check_d68e3d3cfcfe_46.response = .yes :=
  documented_iff check_d68e3d3cfcfe_46 e
example : tests check_d68e3d3cfcfe_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第三十三条（节选）　国家工作人员在制定、实施发展规划及其有关管理活动中，有其他玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d41f376829e3_33 : Rule :=
  ⟨"国家工作人员在制定、实施发展规划及其有关管理活动中，有其他玩忽职守、滥用职权、徇私舞弊行为的", "依法给予处分", .discipline⟩
theorem rule_d41f376829e3_33 (e : Evidence) :
    inspectCase check_d41f376829e3_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d41f376829e3_33.situation = .yes ∧ e.responseScope check_d41f376829e3_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d41f376829e3_33.branch e = .yes ∧
    e.record check_d41f376829e3_33.branch check_d41f376829e3_33.response = .yes :=
  documented_iff check_d41f376829e3_33 e
example : tests check_d41f376829e3_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第七十二条（节选）　国家规定的生态环境损害赔偿权利人及其指定的部门或者机构，有权请求赔偿义务人依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_7c44ac69deaa_72 : Rule :=
  ⟨"国家规定的生态环境损害赔偿权利人及其指定的部门或者机构", "有权请求赔偿义务人依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_7c44ac69deaa_72 (e : Evidence) :
    inspectCase check_7c44ac69deaa_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c44ac69deaa_72.situation = .yes ∧ e.responseScope check_7c44ac69deaa_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c44ac69deaa_72.branch e = .yes ∧
    e.record check_7c44ac69deaa_72.branch check_7c44ac69deaa_72.response = .yes :=
  documented_iff check_7c44ac69deaa_72 e
example : tests check_7c44ac69deaa_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第三十四条（节选）　劳动保障行政部门及其社会保险经办机构、地方税务机关及其工作人员违法行政，造成缴费单位经济损失的，应当依法赔偿并追究有关人员的法律责任。
赔偿和致损归属核对
-/
def check_86cf78450574_34 : Rule :=
  ⟨"劳动保障行政部门及其社会保险经办机构、地方税务机关及其工作人员违法行政，造成缴费单位经济损失的", "应当依法赔偿并追究有关人员的法律责任", .compensate⟩
theorem rule_86cf78450574_34 (e : Evidence) :
    inspectCase check_86cf78450574_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86cf78450574_34.situation = .yes ∧ e.responseScope check_86cf78450574_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86cf78450574_34.branch e = .yes ∧
    e.record check_86cf78450574_34.branch check_86cf78450574_34.response = .yes :=
  documented_iff check_86cf78450574_34 e
example : tests check_86cf78450574_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
