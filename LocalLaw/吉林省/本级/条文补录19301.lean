import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十二条（节选）　违反本条例第三十三条、第三十四条规定，未经水行政主管部门批准在农村水利工程管理和保护范围内，从事危害农村水利工程安全活动的，责令其改正，赔偿损失，并视情节轻重处以200元至5000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_0499cfb75e65_42 : Rule :=
  ⟨"违反本条例第三十三条、第三十四条规定，未经水行政主管部门批准在农村水利工程管理和保护范围内，从事危害农村水利工程安全活动的", "责令其改正，赔偿损失，并视情节轻重处以200元至5000元罚款", .impose⟩
theorem rule_0499cfb75e65_42 (e : Evidence) :
    inspectCase check_0499cfb75e65_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0499cfb75e65_42.situation = .yes ∧ e.responseScope check_0499cfb75e65_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0499cfb75e65_42.branch e = .yes ∧
    e.record check_0499cfb75e65_42.branch check_0499cfb75e65_42.response = .yes :=
  documented_iff check_0499cfb75e65_42 e
example : tests check_0499cfb75e65_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十七条（节选）　依照本条例规定应当给予行政处罚，城乡规划主管部门不给予行政处罚的，上级人民政府城乡规划主管部门应当责令其作出行政处罚决定或者建议有关人民政府责令其给予行政处罚，并可直接作出行政处罚决定。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_65f2c8c814b3_67 : Rule :=
  ⟨"依照本条例规定应当给予行政处罚，城乡规划主管部门不给予行政处罚的", "上级人民政府城乡规划主管部门应当责令其作出行政处罚决定或者建议有关人民政府责令其给予行政处罚，并可直接作出行政处罚决定", .impose⟩
theorem rule_65f2c8c814b3_67 (e : Evidence) :
    inspectCase check_65f2c8c814b3_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65f2c8c814b3_67.situation = .yes ∧ e.responseScope check_65f2c8c814b3_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65f2c8c814b3_67.branch e = .yes ∧
    e.record check_65f2c8c814b3_67.branch check_65f2c8c814b3_67.response = .yes :=
  documented_iff check_65f2c8c814b3_67 e
example : tests check_65f2c8c814b3_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十七条（节选）　对假冒、盗用志愿服务组织或者志愿者名义、标志的，侵占、私分或者挪用志愿服务经费和物资的，依法追究有关人员的法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_00447b73b3b8_37 : Rule :=
  ⟨"对假冒、盗用志愿服务组织或者志愿者名义、标志的，侵占、私分或者挪用志愿服务经费和物资的", "依法追究有关人员的法律责任", .liability⟩
theorem rule_00447b73b3b8_37 (e : Evidence) :
    inspectCase check_00447b73b3b8_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00447b73b3b8_37.situation = .yes ∧ e.responseScope check_00447b73b3b8_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00447b73b3b8_37.branch e = .yes ∧
    e.record check_00447b73b3b8_37.branch check_00447b73b3b8_37.response = .yes :=
  documented_iff check_00447b73b3b8_37 e
example : tests check_00447b73b3b8_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十五条（节选）　有下列情形之一的，属乱罚款、乱没收。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bc76a49b776c_15 : Rule :=
  ⟨"有下列情形之一的", "属乱罚款、乱没收", .impose⟩
theorem rule_bc76a49b776c_15 (e : Evidence) :
    inspectCase check_bc76a49b776c_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc76a49b776c_15.situation = .yes ∧ e.responseScope check_bc76a49b776c_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc76a49b776c_15.branch e = .yes ∧
    e.record check_bc76a49b776c_15.branch check_bc76a49b776c_15.response = .yes :=
  documented_iff check_bc76a49b776c_15 e
example : tests check_bc76a49b776c_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十二条（节选）　对违反本条例第十五条规定乱罚款、乱没收和违反第十三条规定伪造票据的，财政、审计部门应按有关规定责令其退还或没收其全部违法所得，并视其情节，处以违法所得额百分之十至两倍的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bc76a49b776c_22 : Rule :=
  ⟨"对违反本条例第十五条规定乱罚款、乱没收和违反第十三条规定伪造票据的", "财政、审计部门应按有关规定责令其退还或没收其全部违法所得，并视其情节，处以违法所得额百分之十至两倍的罚款", .impose⟩
theorem rule_bc76a49b776c_22 (e : Evidence) :
    inspectCase check_bc76a49b776c_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc76a49b776c_22.situation = .yes ∧ e.responseScope check_bc76a49b776c_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc76a49b776c_22.branch e = .yes ∧
    e.record check_bc76a49b776c_22.branch check_bc76a49b776c_22.response = .yes :=
  documented_iff check_bc76a49b776c_22 e
example : tests check_bc76a49b776c_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十三条（节选）　对违反本条例第十六条规定，提成、截留、挪用罚款、没收收入的，财政、审计部门应责令其退还全部提成、截留、挪用款，并视其情节，处以违法动用额百分之十至两倍的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_bc76a49b776c_23 : Rule :=
  ⟨"对违反本条例第十六条规定，提成、截留、挪用罚款、没收收入的", "财政、审计部门应责令其退还全部提成、截留、挪用款，并视其情节，处以违法动用额百分之十至两倍的罚款", .impose⟩
theorem rule_bc76a49b776c_23 (e : Evidence) :
    inspectCase check_bc76a49b776c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc76a49b776c_23.situation = .yes ∧ e.responseScope check_bc76a49b776c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc76a49b776c_23.branch e = .yes ∧
    e.record check_bc76a49b776c_23.branch check_bc76a49b776c_23.response = .yes :=
  documented_iff check_bc76a49b776c_23 e
example : tests check_bc76a49b776c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第六十八条（节选）　公安机关消防机构、公安派出所的工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_25a3e998ed82_68 : Rule :=
  ⟨"公安机关消防机构、公安派出所的工作人员滥用职权、玩忽职守、徇私舞弊，有下列行为之一的", "依法给予行政处分", .discipline⟩
theorem rule_25a3e998ed82_68 (e : Evidence) :
    inspectCase check_25a3e998ed82_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25a3e998ed82_68.situation = .yes ∧ e.responseScope check_25a3e998ed82_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25a3e998ed82_68.branch e = .yes ∧
    e.record check_25a3e998ed82_68.branch check_25a3e998ed82_68.response = .yes :=
  documented_iff check_25a3e998ed82_68 e
example : tests check_25a3e998ed82_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十八条（节选）　违反本条例规定，执法机关及其执法人员有下列行为之一的，由财政部门或者有关部门将案件移送监察机关，对负有责任的主管人员和其他直接责任人员依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_f01f6b2c7517_28 : Rule :=
  ⟨"违反本条例规定，执法机关及其执法人员有下列行为之一的", "由财政部门或者有关部门将案件移送监察机关，对负有责任的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_f01f6b2c7517_28 (e : Evidence) :
    inspectCase check_f01f6b2c7517_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f01f6b2c7517_28.situation = .yes ∧ e.responseScope check_f01f6b2c7517_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f01f6b2c7517_28.branch e = .yes ∧
    e.record check_f01f6b2c7517_28.branch check_f01f6b2c7517_28.response = .yes :=
  documented_iff check_f01f6b2c7517_28 e
example : tests check_f01f6b2c7517_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
