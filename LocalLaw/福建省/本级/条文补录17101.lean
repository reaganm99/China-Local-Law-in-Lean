import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十四条（节选）　依照《中华人民共和国土地管理法》第七十四条规定处以罚款的，罚款额为违法所得的百分之十以上百分之五十以下；
明列前提下的处罚条件及认定核对
-/
def check_a6764ba02342_54 : Rule :=
  ⟨"依照《中华人民共和国土地管理法》第七十四条规定处以罚款的", "罚款额为违法所得的百分之十以上百分之五十以下", .impose⟩
theorem rule_a6764ba02342_54 (e : Evidence) :
    inspectCase check_a6764ba02342_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6764ba02342_54.situation = .yes ∧ e.responseScope check_a6764ba02342_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6764ba02342_54.branch e = .yes ∧
    e.record check_a6764ba02342_54.branch check_a6764ba02342_54.response = .yes :=
  documented_iff check_a6764ba02342_54 e
example : tests check_a6764ba02342_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十三条（节选）　违反本条例第十三条规定，拒绝或者故意拖延救治见义勇为负伤人员的，由县级以上地方人民政府卫生行政部门依法给予处罚。
明列前提下的处罚条件及认定核对
-/
def check_0f8ef197873c_33 : Rule :=
  ⟨"违反本条例第十三条规定，拒绝或者故意拖延救治见义勇为负伤人员的", "由县级以上地方人民政府卫生行政部门依法给予处罚", .impose⟩
theorem rule_0f8ef197873c_33 (e : Evidence) :
    inspectCase check_0f8ef197873c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f8ef197873c_33.situation = .yes ∧ e.responseScope check_0f8ef197873c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f8ef197873c_33.branch e = .yes ∧
    e.record check_0f8ef197873c_33.branch check_0f8ef197873c_33.response = .yes :=
  documented_iff check_0f8ef197873c_33 e
example : tests check_0f8ef197873c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十六条（节选）　建设单位、设计单位、施工单位、工程监理单位违反国家规定，降低工程质量标准，造成重大安全事故，构成犯罪的，对直接责任人员依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_e9cdd2da3691_56 : Rule :=
  ⟨"建设单位、设计单位、施工单位、工程监理单位违反国家规定，降低工程质量标准，造成重大安全事故，构成犯罪的", "对直接责任人员依法追究刑事责任", .liability⟩
theorem rule_e9cdd2da3691_56 (e : Evidence) :
    inspectCase check_e9cdd2da3691_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9cdd2da3691_56.situation = .yes ∧ e.responseScope check_e9cdd2da3691_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9cdd2da3691_56.branch e = .yes ∧
    e.record check_e9cdd2da3691_56.branch check_e9cdd2da3691_56.response = .yes :=
  documented_iff check_e9cdd2da3691_56 e
example : tests check_e9cdd2da3691_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第十三条（节选）　违反第八条第二款规定，向苗种、亲体自然生长繁殖保护区排放污染物或者倾倒废弃物的，由县级以上人民政府环境保护部门依照有关法律法规规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_5620425e5eb3_13 : Rule :=
  ⟨"违反第八条第二款规定，向苗种、亲体自然生长繁殖保护区排放污染物或者倾倒废弃物的", "由县级以上人民政府环境保护部门依照有关法律法规规定予以处罚", .impose⟩
theorem rule_5620425e5eb3_13 (e : Evidence) :
    inspectCase check_5620425e5eb3_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5620425e5eb3_13.situation = .yes ∧ e.responseScope check_5620425e5eb3_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5620425e5eb3_13.branch e = .yes ∧
    e.record check_5620425e5eb3_13.branch check_5620425e5eb3_13.response = .yes :=
  documented_iff check_5620425e5eb3_13 e
example : tests check_5620425e5eb3_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
