import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第三十四条（节选）　违反本条例，有关法律、法规有处罚规定的，由有关部门按照规定处罚。
处罚条件及认定核对
-/
def check_d4abce5eb44e_34 : Rule :=
  ⟨"违反本条例，有关法律、法规有处罚规定的", "由有关部门按照规定处罚", .impose⟩
theorem rule_d4abce5eb44e_34 (e : Evidence) :
    inspectCase check_d4abce5eb44e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4abce5eb44e_34.situation = .yes ∧ e.responseScope check_d4abce5eb44e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4abce5eb44e_34.branch e = .yes ∧
    e.record check_d4abce5eb44e_34.branch check_d4abce5eb44e_34.response = .yes :=
  documented_iff check_d4abce5eb44e_34 e
example : tests check_d4abce5eb44e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第二十条（节选）　侵占中小学校、幼儿园规划用地或擅自改作他用的，由自然资源和规划部门或城市管理行政执法机关按照职责分工，责令限期改正，并依照有关法律、法规的规定处罚。
责令事项及前提核对
-/
def check_8967444abba4_20 : Rule :=
  ⟨"侵占中小学校、幼儿园规划用地或擅自改作他用的", "由自然资源和规划部门或城市管理行政执法机关按照职责分工，责令限期改正，并依照有关法律、法规的规定处罚", .rectify⟩
theorem rule_8967444abba4_20 (e : Evidence) :
    inspectCase check_8967444abba4_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8967444abba4_20.situation = .yes ∧ e.responseScope check_8967444abba4_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8967444abba4_20.branch e = .yes ∧
    e.record check_8967444abba4_20.branch check_8967444abba4_20.response = .yes :=
  documented_iff check_8967444abba4_20 e
example : tests check_8967444abba4_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第二十二条（节选）　违反本条例规定，擅自批准或同意他人占用中小学校、幼儿园教学用地或教学用房，改变其土地、校舍用途或将其转为经营性资产的，由有关部门或单位对主管人员和直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_8967444abba4_22 : Rule :=
  ⟨"违反本条例规定，擅自批准或同意他人占用中小学校、幼儿园教学用地或教学用房，改变其土地、校舍用途或将其转为经营性资产的", "由有关部门或单位对主管人员和直接责任人员给予行政处分", .discipline⟩
theorem rule_8967444abba4_22 (e : Evidence) :
    inspectCase check_8967444abba4_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8967444abba4_22.situation = .yes ∧ e.responseScope check_8967444abba4_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8967444abba4_22.branch e = .yes ∧
    e.record check_8967444abba4_22.branch check_8967444abba4_22.response = .yes :=
  documented_iff check_8967444abba4_22 e
example : tests check_8967444abba4_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五十四条（节选）　违反本条例第二十五条第二款规定，拒不执行停产、限产决定的，由生态环境主管部门处一万元以上十万元以下罚款；拒不执行停止工地土石方作业、建筑物拆除施工的，由城乡建设行政主管部门处一万元以上十万元以下罚款。
处罚条件及认定核对
-/
def check_9879d3c21ec6_54 : Rule :=
  ⟨"违反本条例第二十五条第二款规定，拒不执行停产、限产决定的", "由生态环境主管部门处一万元以上十万元以下罚款", .impose⟩
theorem rule_9879d3c21ec6_54 (e : Evidence) :
    inspectCase check_9879d3c21ec6_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9879d3c21ec6_54.situation = .yes ∧ e.responseScope check_9879d3c21ec6_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9879d3c21ec6_54.branch e = .yes ∧
    e.record check_9879d3c21ec6_54.branch check_9879d3c21ec6_54.response = .yes :=
  documented_iff check_9879d3c21ec6_54 e
example : tests check_9879d3c21ec6_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第三十条（节选）　违反本条例的行为，触犯其他法律、法规规定的，由有关部门依照有关法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_77057484193a_30 : Rule :=
  ⟨"违反本条例的行为，触犯其他法律、法规规定的", "由有关部门依照有关法律、法规规定予以处罚", .impose⟩
theorem rule_77057484193a_30 (e : Evidence) :
    inspectCase check_77057484193a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77057484193a_30.situation = .yes ∧ e.responseScope check_77057484193a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77057484193a_30.branch e = .yes ∧
    e.record check_77057484193a_30.branch check_77057484193a_30.response = .yes :=
  documented_iff check_77057484193a_30 e
example : tests check_77057484193a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十四条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e743afd45c70_44 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_e743afd45c70_44 (e : Evidence) :
    inspectCase check_e743afd45c70_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e743afd45c70_44.situation = .yes ∧ e.responseScope check_e743afd45c70_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e743afd45c70_44.branch e = .yes ∧
    e.record check_e743afd45c70_44.branch check_e743afd45c70_44.response = .yes :=
  documented_iff check_e743afd45c70_44 e
example : tests check_e743afd45c70_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四十八条（节选）　违反本条例规定的行为，触犯其他法律、法规规定的，由有关部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_c436ee3d9097_48 : Rule :=
  ⟨"违反本条例规定的行为，触犯其他法律、法规规定的", "由有关部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_c436ee3d9097_48 (e : Evidence) :
    inspectCase check_c436ee3d9097_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c436ee3d9097_48.situation = .yes ∧ e.responseScope check_c436ee3d9097_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c436ee3d9097_48.branch e = .yes ∧
    e.record check_c436ee3d9097_48.branch check_c436ee3d9097_48.response = .yes :=
  documented_iff check_c436ee3d9097_48 e
example : tests check_c436ee3d9097_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十九条（节选）　违反本条例规定未经批准从事旅游开发、休闲娱乐等经营活动的，由市或者县（市）、区林业行政主管部门责令限期改正；逾期拒不改正的，由有关部门依法采取强制措施。
责令事项及前提核对
-/
def check_ffd240a1b87f_39 : Rule :=
  ⟨"违反本条例规定未经批准从事旅游开发、休闲娱乐等经营活动的", "由市或者县（市）、区林业行政主管部门责令限期改正", .rectify⟩
theorem rule_ffd240a1b87f_39 (e : Evidence) :
    inspectCase check_ffd240a1b87f_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffd240a1b87f_39.situation = .yes ∧ e.responseScope check_ffd240a1b87f_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffd240a1b87f_39.branch e = .yes ∧
    e.record check_ffd240a1b87f_39.branch check_ffd240a1b87f_39.response = .yes :=
  documented_iff check_ffd240a1b87f_39 e
example : tests check_ffd240a1b87f_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十九条（节选）　违反本条例规定的矿产资源勘查、开采行为，《中华人民共和国矿产资源法》、《河南省实施〈中华人民共和国矿产资源法〉办法》等有关法律、法规已规定处罚的，依照其规定执行。
处理依据转引核对
-/
def check_6360480652f7_39 : Rule :=
  ⟨"违反本条例规定的矿产资源勘查、开采行为，《中华人民共和国矿产资源法》、《河南省实施〈中华人民共和国矿产资源法〉办法》等有关法律、法规已规定处罚的", "依照其规定执行", .refer⟩
theorem rule_6360480652f7_39 (e : Evidence) :
    inspectCase check_6360480652f7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6360480652f7_39.situation = .yes ∧ e.responseScope check_6360480652f7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6360480652f7_39.branch e = .yes ∧
    e.record check_6360480652f7_39.branch check_6360480652f7_39.response = .yes :=
  documented_iff check_6360480652f7_39 e
example : tests check_6360480652f7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十六条（节选）　滥用职权、以权谋私、失职渎职造成科技资金损失的，由有关部门对直接责任人给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f1bcee1d83e9_36 : Rule :=
  ⟨"滥用职权、以权谋私、失职渎职造成科技资金损失的", "由有关部门对直接责任人给予行政处分", .discipline⟩
theorem rule_f1bcee1d83e9_36 (e : Evidence) :
    inspectCase check_f1bcee1d83e9_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1bcee1d83e9_36.situation = .yes ∧ e.responseScope check_f1bcee1d83e9_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1bcee1d83e9_36.branch e = .yes ∧
    e.record check_f1bcee1d83e9_36.branch check_f1bcee1d83e9_36.response = .yes :=
  documented_iff check_f1bcee1d83e9_36 e
example : tests check_f1bcee1d83e9_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第四十一条（节选）　滥用职权、失职渎职造成科普经费损失的，由有关部门对负有领导责任和直接责任的人员给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0ed205d25778_41 : Rule :=
  ⟨"滥用职权、失职渎职造成科普经费损失的", "由有关部门对负有领导责任和直接责任的人员给予行政处分", .discipline⟩
theorem rule_0ed205d25778_41 (e : Evidence) :
    inspectCase check_0ed205d25778_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ed205d25778_41.situation = .yes ∧ e.responseScope check_0ed205d25778_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ed205d25778_41.branch e = .yes ∧
    e.record check_0ed205d25778_41.branch check_0ed205d25778_41.response = .yes :=
  documented_iff check_0ed205d25778_41 e
example : tests check_0ed205d25778_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
