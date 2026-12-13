import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十五条（节选）　国家机关工作人员在计划生育工作中玩忽职守、滥用职权、徇私舞弊、侵犯公民合法权益，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_eb2e8e50a99c_45 : Rule :=
  ⟨"国家机关工作人员在计划生育工作中玩忽职守、滥用职权、徇私舞弊、侵犯公民合法权益，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_eb2e8e50a99c_45 (e : Evidence) :
    inspectCase check_eb2e8e50a99c_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb2e8e50a99c_45.situation = .yes ∧ e.responseScope check_eb2e8e50a99c_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb2e8e50a99c_45.branch e = .yes ∧
    e.record check_eb2e8e50a99c_45.branch check_eb2e8e50a99c_45.response = .yes :=
  documented_iff check_eb2e8e50a99c_45 e
example : tests check_eb2e8e50a99c_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第三十条（节选）　国家机关工作人员损害台湾同胞投资者合法权益的，县级以上地方人民政府台湾事务办事机构可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时办理并告知办理结果。
追责前提及认定核对
-/
def check_0ceedc21338d_30 : Rule :=
  ⟨"国家机关工作人员损害台湾同胞投资者合法权益的", "县级以上地方人民政府台湾事务办事机构可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时办理并告知办理结果", .liability⟩
theorem rule_0ceedc21338d_30 (e : Evidence) :
    inspectCase check_0ceedc21338d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ceedc21338d_30.situation = .yes ∧ e.responseScope check_0ceedc21338d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ceedc21338d_30.branch e = .yes ∧
    e.record check_0ceedc21338d_30.branch check_0ceedc21338d_30.response = .yes :=
  documented_iff check_0ceedc21338d_30 e
example : tests check_0ceedc21338d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第五十一条（节选）　国家机关工作人员以及受委托从事公务的人员的行为损害港澳投资者和港澳投资企业、个体工商户合法权益的，县级以上地方人民政府港澳事务办事机构可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时办理并告知办理结果。
追责前提及认定核对
-/
def check_9387840c209b_51 : Rule :=
  ⟨"国家机关工作人员以及受委托从事公务的人员的行为损害港澳投资者和港澳投资企业、个体工商户合法权益的", "县级以上地方人民政府港澳事务办事机构可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时办理并告知办理结果", .liability⟩
theorem rule_9387840c209b_51 (e : Evidence) :
    inspectCase check_9387840c209b_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9387840c209b_51.situation = .yes ∧ e.responseScope check_9387840c209b_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9387840c209b_51.branch e = .yes ∧
    e.record check_9387840c209b_51.branch check_9387840c209b_51.response = .yes :=
  documented_iff check_9387840c209b_51 e
example : tests check_9387840c209b_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四十三条（节选）　公证机构及其公证员违反规定收取公证费的，按照有关法律、法规等规定给予处罚。
处理依据转引核对
-/
def check_0b7b3c3720a4_43 : Rule :=
  ⟨"公证机构及其公证员违反规定收取公证费的", "按照有关法律、法规等规定给予处罚", .refer⟩
theorem rule_0b7b3c3720a4_43 (e : Evidence) :
    inspectCase check_0b7b3c3720a4_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7b3c3720a4_43.situation = .yes ∧ e.responseScope check_0b7b3c3720a4_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7b3c3720a4_43.branch e = .yes ∧
    e.record check_0b7b3c3720a4_43.branch check_0b7b3c3720a4_43.response = .yes :=
  documented_iff check_0b7b3c3720a4_43 e
example : tests check_0b7b3c3720a4_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第四十五条（节选）　公证机构及其公证员与当事人恶意串通，出具错误的公证书，给他人造成损失的，由公证机构与当事人承担连带赔偿责任；构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_0b7b3c3720a4_45 : Rule :=
  ⟨"公证机构及其公证员与当事人恶意串通，出具错误的公证书，给他人造成损失的", "由公证机构与当事人承担连带赔偿责任", .compensate⟩
theorem rule_0b7b3c3720a4_45 (e : Evidence) :
    inspectCase check_0b7b3c3720a4_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7b3c3720a4_45.situation = .yes ∧ e.responseScope check_0b7b3c3720a4_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7b3c3720a4_45.branch e = .yes ∧
    e.record check_0b7b3c3720a4_45.branch check_0b7b3c3720a4_45.response = .yes :=
  documented_iff check_0b7b3c3720a4_45 e
example : tests check_0b7b3c3720a4_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第六十二条（节选）　公路建设单位和勘察设计、施工、监理单位违反本条例第十八条、第二十条、第二十二条规定的，由交通运输主管部门或者其他有关部门依照有关法律、行政法规的规定给予处罚。
处罚条件及认定核对
-/
def check_e1ae4f51926f_62 : Rule :=
  ⟨"公路建设单位和勘察设计、施工、监理单位违反本条例第十八条、第二十条、第二十二条规定的", "由交通运输主管部门或者其他有关部门依照有关法律、行政法规的规定给予处罚", .impose⟩
theorem rule_e1ae4f51926f_62 (e : Evidence) :
    inspectCase check_e1ae4f51926f_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e1ae4f51926f_62.situation = .yes ∧ e.responseScope check_e1ae4f51926f_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e1ae4f51926f_62.branch e = .yes ∧
    e.record check_e1ae4f51926f_62.branch check_e1ae4f51926f_62.response = .yes :=
  documented_iff check_e1ae4f51926f_62 e
example : tests check_e1ae4f51926f_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第五十九条（节选）　违反本条例规定，地方各级人民政府、有关部门、单位及其工作人员在农村水利工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_f9e081984c0b_59 : Rule :=
  ⟨"违反本条例规定，地方各级人民政府、有关部门、单位及其工作人员在农村水利工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f9e081984c0b_59 (e : Evidence) :
    inspectCase check_f9e081984c0b_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9e081984c0b_59.situation = .yes ∧ e.responseScope check_f9e081984c0b_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9e081984c0b_59.branch e = .yes ∧
    e.record check_f9e081984c0b_59.branch check_f9e081984c0b_59.response = .yes :=
  documented_iff check_f9e081984c0b_59 e
example : tests check_f9e081984c0b_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十九条（节选）　违反本条例规定批准建设项目的，其批准行为无效，由批准机关的上级机关责令原批准机关予以变更或者撤销，对有关负责人由其上级主管机关给予行政处分；对直接责任人员由其所在单位给予行政处分。
处分对象及认定核对
-/
def check_2890a8c09f0c_39 : Rule :=
  ⟨"违反本条例规定批准建设项目的", "其批准行为无效，由批准机关的上级机关责令原批准机关予以变更或者撤销，对有关负责人由其上级主管机关给予行政处分", .discipline⟩
theorem rule_2890a8c09f0c_39 (e : Evidence) :
    inspectCase check_2890a8c09f0c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890a8c09f0c_39.situation = .yes ∧ e.responseScope check_2890a8c09f0c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890a8c09f0c_39.branch e = .yes ∧
    e.record check_2890a8c09f0c_39.branch check_2890a8c09f0c_39.response = .yes :=
  documented_iff check_2890a8c09f0c_39 e
example : tests check_2890a8c09f0c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第三十三条（节选）　违反发展规划以及专项规划、区域规划禁止性、约束性规定的，由有权机关责令限期改正，可以予以通报；逾期不改正或者情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_e55bd150b552_33 : Rule :=
  ⟨"违反发展规划以及专项规划、区域规划禁止性、约束性规定的", "由有权机关责令限期改正，可以予以通报", .rectify⟩
theorem rule_e55bd150b552_33 (e : Evidence) :
    inspectCase check_e55bd150b552_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e55bd150b552_33.situation = .yes ∧ e.responseScope check_e55bd150b552_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e55bd150b552_33.branch e = .yes ∧
    e.record check_e55bd150b552_33.branch check_e55bd150b552_33.response = .yes :=
  documented_iff check_e55bd150b552_33 e
example : tests check_e55bd150b552_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四十五条（节选）　违反国家财政、财务制度，挪用、克扣、截留财政用于高新技术及其产业化经费的，由上级机关责令限期归还被挪用、克扣、截留的经费；情节严重的，由上级主管部门或者其所在单位对直接责任人员给予处分；构成犯罪的，由司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_84326c0042c0_45 : Rule :=
  ⟨"违反国家财政、财务制度，挪用、克扣、截留财政用于高新技术及其产业化经费的", "由上级机关责令限期归还被挪用、克扣、截留的经费", .rectify⟩
theorem rule_84326c0042c0_45 (e : Evidence) :
    inspectCase check_84326c0042c0_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84326c0042c0_45.situation = .yes ∧ e.responseScope check_84326c0042c0_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84326c0042c0_45.branch e = .yes ∧
    e.record check_84326c0042c0_45.branch check_84326c0042c0_45.response = .yes :=
  documented_iff check_84326c0042c0_45 e
example : tests check_84326c0042c0_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十五条（节选）　违反国土空间规划，未经批准，或者采取欺骗手段骗取批准，或者超过批准的数量非法占用建设用地、未利用地的，由自然资源主管部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的建筑物和其他设施，可以按照非法占用土地每平方米一百元的标准处以罚款。
责令事项及前提核对
-/
def check_9ab3ca9b6267_75 : Rule :=
  ⟨"违反国土空间规划，未经批准，或者采取欺骗手段骗取批准，或者超过批准的数量非法占用建设用地、未利用地的", "由自然资源主管部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的建筑物和其他设施，可以按照非法占用土地每平方米一百元的标准处以罚款", .rectify⟩
theorem rule_9ab3ca9b6267_75 (e : Evidence) :
    inspectCase check_9ab3ca9b6267_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ab3ca9b6267_75.situation = .yes ∧ e.responseScope check_9ab3ca9b6267_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ab3ca9b6267_75.branch e = .yes ∧
    e.record check_9ab3ca9b6267_75.branch check_9ab3ca9b6267_75.response = .yes :=
  documented_iff check_9ab3ca9b6267_75 e
example : tests check_9ab3ca9b6267_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十九条（节选）　侵占、挪用土地补偿费、安置补助费、地上附着物和青苗补偿费以及在征地中发生的其他费用，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_9ab3ca9b6267_79 : Rule :=
  ⟨"侵占、挪用土地补偿费、安置补助费、地上附着物和青苗补偿费以及在征地中发生的其他费用，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9ab3ca9b6267_79 (e : Evidence) :
    inspectCase check_9ab3ca9b6267_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ab3ca9b6267_79.situation = .yes ∧ e.responseScope check_9ab3ca9b6267_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ab3ca9b6267_79.branch e = .yes ∧
    e.record check_9ab3ca9b6267_79.branch check_9ab3ca9b6267_79.response = .yes :=
  documented_iff check_9ab3ca9b6267_79 e
example : tests check_9ab3ca9b6267_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十三条（节选）　地方各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未依照本条例规定履行职责的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_0a2b1f5bf235_73 : Rule :=
  ⟨"地方各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未依照本条例规定履行职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_0a2b1f5bf235_73 (e : Evidence) :
    inspectCase check_0a2b1f5bf235_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a2b1f5bf235_73.situation = .yes ∧ e.responseScope check_0a2b1f5bf235_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a2b1f5bf235_73.branch e = .yes ∧
    e.record check_0a2b1f5bf235_73.branch check_0a2b1f5bf235_73.response = .yes :=
  documented_iff check_0a2b1f5bf235_73 e
example : tests check_0a2b1f5bf235_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十二条（节选）　人为造成水土流失、土壤沙化、盐碱化、地力退化的，责令限期治理，恢复耕种条件，培肥地力，并按有关法律、法规的规定处罚。
责令事项及前提核对
-/
def check_34af40edb745_32 : Rule :=
  ⟨"人为造成水土流失、土壤沙化、盐碱化、地力退化的", "责令限期治理，恢复耕种条件，培肥地力，并按有关法律、法规的规定处罚", .rectify⟩
theorem rule_34af40edb745_32 (e : Evidence) :
    inspectCase check_34af40edb745_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34af40edb745_32.situation = .yes ∧ e.responseScope check_34af40edb745_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34af40edb745_32.branch e = .yes ∧
    e.record check_34af40edb745_32.branch check_34af40edb745_32.response = .yes :=
  documented_iff check_34af40edb745_32 e
example : tests check_34af40edb745_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第八十四条（节选）　违反法律、法规和本条例规定，排放大气污染物，造成严重污染，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_30fd59594ff7_84 : Rule :=
  ⟨"违反法律、法规和本条例规定，排放大气污染物，造成严重污染，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_30fd59594ff7_84 (e : Evidence) :
    inspectCase check_30fd59594ff7_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30fd59594ff7_84.situation = .yes ∧ e.responseScope check_30fd59594ff7_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30fd59594ff7_84.branch e = .yes ∧
    e.record check_30fd59594ff7_84.branch check_30fd59594ff7_84.response = .yes :=
  documented_iff check_30fd59594ff7_84 e
example : tests check_30fd59594ff7_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六十四条（节选）　造成重大经济损失或者人身伤亡的，对直接责任人员和有关负责人依法追究刑事责任。
追责前提及认定核对
-/
def check_f5c26ac4078e_64 : Rule :=
  ⟨"造成重大经济损失或者人身伤亡的", "对直接责任人员和有关负责人依法追究刑事责任", .liability⟩
theorem rule_f5c26ac4078e_64 (e : Evidence) :
    inspectCase check_f5c26ac4078e_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5c26ac4078e_64.situation = .yes ∧ e.responseScope check_f5c26ac4078e_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5c26ac4078e_64.branch e = .yes ∧
    e.record check_f5c26ac4078e_64.branch check_f5c26ac4078e_64.response = .yes :=
  documented_iff check_f5c26ac4078e_64 e
example : tests check_f5c26ac4078e_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六十五条（节选）　违反本条例其他规定的，由生态环境主管部门或者其他依照法律、法规规定行使监督管理职责的部门依法实施处罚。
处罚条件及认定核对
-/
def check_f5c26ac4078e_65 : Rule :=
  ⟨"违反本条例其他规定的", "由生态环境主管部门或者其他依照法律、法规规定行使监督管理职责的部门依法实施处罚", .impose⟩
theorem rule_f5c26ac4078e_65 (e : Evidence) :
    inspectCase check_f5c26ac4078e_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5c26ac4078e_65.situation = .yes ∧ e.responseScope check_f5c26ac4078e_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5c26ac4078e_65.branch e = .yes ∧
    e.record check_f5c26ac4078e_65.branch check_f5c26ac4078e_65.response = .yes :=
  documented_iff check_f5c26ac4078e_65 e
example : tests check_f5c26ac4078e_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第三十六条（节选）　违反本条例规定，未经市、县管理机构审核，在太湖风景名胜区内设置、张贴商业广告、举办大型游乐等活动的，由市、县管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以五万元以上十万元以下的罚款；情节严重的，并处以十万元以上二十万元以下的罚款。
责令事项及前提核对
-/
def check_7cb34833cf75_36 : Rule :=
  ⟨"违反本条例规定，未经市、县管理机构审核，在太湖风景名胜区内设置、张贴商业广告、举办大型游乐等活动的", "由市、县管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以五万元以上十万元以下的罚款", .rectify⟩
theorem rule_7cb34833cf75_36 (e : Evidence) :
    inspectCase check_7cb34833cf75_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cb34833cf75_36.situation = .yes ∧ e.responseScope check_7cb34833cf75_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cb34833cf75_36.branch e = .yes ∧
    e.record check_7cb34833cf75_36.branch check_7cb34833cf75_36.response = .yes :=
  documented_iff check_7cb34833cf75_36 e
example : tests check_7cb34833cf75_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第六十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚、处理规定的，从其规定。
处理依据转引核对
-/
def check_d09616cdb5f5_61 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已有处罚、处理规定的", "从其规定", .refer⟩
theorem rule_d09616cdb5f5_61 (e : Evidence) :
    inspectCase check_d09616cdb5f5_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d09616cdb5f5_61.situation = .yes ∧ e.responseScope check_d09616cdb5f5_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d09616cdb5f5_61.branch e = .yes ∧
    e.record check_d09616cdb5f5_61.branch check_d09616cdb5f5_61.response = .yes :=
  documented_iff check_d09616cdb5f5_61 e
example : tests check_d09616cdb5f5_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第六十二条（节选）　违法行为人属于公职人员的，由有关机关或者所在单位依法给予处分；不属于公职人员的，由所在单位按照本单位规章制度予以处分或者处理。
处分对象及认定核对
-/
def check_d09616cdb5f5_62 : Rule :=
  ⟨"违法行为人属于公职人员的", "由有关机关或者所在单位依法给予处分", .discipline⟩
theorem rule_d09616cdb5f5_62 (e : Evidence) :
    inspectCase check_d09616cdb5f5_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d09616cdb5f5_62.situation = .yes ∧ e.responseScope check_d09616cdb5f5_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d09616cdb5f5_62.branch e = .yes ∧
    e.record check_d09616cdb5f5_62.branch check_d09616cdb5f5_62.response = .yes :=
  documented_iff check_d09616cdb5f5_62 e
example : tests check_d09616cdb5f5_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十七条（节选）　对违反本条例规定行为的行政处罚，可以按照相对集中行使行政处罚权规定，由相关执法部门行使。
处罚条件及认定核对
-/
def check_35d9f85b351c_67 : Rule :=
  ⟨"对违反本条例规定行为的行政处罚", "可以按照相对集中行使行政处罚权规定，由相关执法部门行使", .impose⟩
theorem rule_35d9f85b351c_67 (e : Evidence) :
    inspectCase check_35d9f85b351c_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35d9f85b351c_67.situation = .yes ∧ e.responseScope check_35d9f85b351c_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35d9f85b351c_67.branch e = .yes ∧
    e.record check_35d9f85b351c_67.branch check_35d9f85b351c_67.response = .yes :=
  documented_iff check_35d9f85b351c_67 e
example : tests check_35d9f85b351c_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十五条（节选）　违反《中华人民共和国集会游行示威法》和本办法的，依法追究集会、游行、示威的负责人和直接责任人的法律责任。
追责前提及认定核对
-/
def check_222e627e9f62_25 : Rule :=
  ⟨"违反《中华人民共和国集会游行示威法》和本办法的", "依法追究集会、游行、示威的负责人和直接责任人的法律责任", .liability⟩
theorem rule_222e627e9f62_25 (e : Evidence) :
    inspectCase check_222e627e9f62_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_222e627e9f62_25.situation = .yes ∧ e.responseScope check_222e627e9f62_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_222e627e9f62_25.branch e = .yes ∧
    e.record check_222e627e9f62_25.branch check_222e627e9f62_25.response = .yes :=
  documented_iff check_222e627e9f62_25 e
example : tests check_222e627e9f62_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十四条（节选）　违反本条例第九条第二款至第五款规定，发布广告未明示有关内容的，由市场监督管理部门责令停止发布，对广告主处以一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_48cf6f57df5d_54 : Rule :=
  ⟨"违反本条例第九条第二款至第五款规定，发布广告未明示有关内容的", "由市场监督管理部门责令停止发布，对广告主处以一万元以上十万元以下的罚款", .rectify⟩
theorem rule_48cf6f57df5d_54 (e : Evidence) :
    inspectCase check_48cf6f57df5d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48cf6f57df5d_54.situation = .yes ∧ e.responseScope check_48cf6f57df5d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48cf6f57df5d_54.branch e = .yes ∧
    e.record check_48cf6f57df5d_54.branch check_48cf6f57df5d_54.response = .yes :=
  documented_iff check_48cf6f57df5d_54 e
example : tests check_48cf6f57df5d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第五十六条（节选）　违反本条例第十一条第一款规定，对未完成分解落实到本单位的能源和煤炭消费、主要污染物排放、碳排放总量控制指标的重点单位，县级以上地方人民政府相关主管部门可以责令其限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
责令事项及前提核对
-/
def check_e3de8dab7a2d_56 : Rule :=
  ⟨"违反本条例第十一条第一款规定", "对未完成分解落实到本单位的能源和煤炭消费、主要污染物排放、碳排放总量控制指标的重点单位，县级以上地方人民政府相关主管部门可以责令其限制生产、停产整治", .rectify⟩
theorem rule_e3de8dab7a2d_56 (e : Evidence) :
    inspectCase check_e3de8dab7a2d_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3de8dab7a2d_56.situation = .yes ∧ e.responseScope check_e3de8dab7a2d_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3de8dab7a2d_56.branch e = .yes ∧
    e.record check_e3de8dab7a2d_56.branch check_e3de8dab7a2d_56.response = .yes :=
  documented_iff check_e3de8dab7a2d_56 e
example : tests check_e3de8dab7a2d_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第十九条（节选）　生产、销售的商品有本条例第六条第一项规定情形的，责令停止生产、销售，没收违法生产、销售的商品，并处违法生产、销售商品（包括已售出的和未售出的商品，下同）货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得；情节严重的，吊销营业执照。
责令事项及前提核对
-/
def check_afb0a8326d07_19 : Rule :=
  ⟨"生产、销售的商品有本条例第六条第一项规定情形的", "责令停止生产、销售，没收违法生产、销售的商品，并处违法生产、销售商品（包括已售出的和未售出的商品，下同）货值金额等值以上三倍以下的罚款", .rectify⟩
theorem rule_afb0a8326d07_19 (e : Evidence) :
    inspectCase check_afb0a8326d07_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_afb0a8326d07_19.situation = .yes ∧ e.responseScope check_afb0a8326d07_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_afb0a8326d07_19.branch e = .yes ∧
    e.record check_afb0a8326d07_19.branch check_afb0a8326d07_19.response = .yes :=
  documented_iff check_afb0a8326d07_19 e
example : tests check_afb0a8326d07_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十四条（节选）　法律、行政法规对违反本条例规定行为的行政处罚另有规定的，从其规定。
处理依据转引核对
-/
def check_afb0a8326d07_24 : Rule :=
  ⟨"法律、行政法规对违反本条例规定行为的行政处罚另有规定的", "从其规定", .refer⟩
theorem rule_afb0a8326d07_24 (e : Evidence) :
    inspectCase check_afb0a8326d07_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_afb0a8326d07_24.situation = .yes ∧ e.responseScope check_afb0a8326d07_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_afb0a8326d07_24.branch e = .yes ∧
    e.record check_afb0a8326d07_24.branch check_afb0a8326d07_24.response = .yes :=
  documented_iff check_afb0a8326d07_24 e
example : tests check_afb0a8326d07_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二十三条（节选）　非法出借、转让本人社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的，由相关部门依法追究法律责任，并按照规定将有关失信信息归集至公共信用信息服务平台，依法实施信用惩戒措施。
追责前提及认定核对
-/
def check_a0f37e75dc86_23 : Rule :=
  ⟨"非法出借、转让本人社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的", "由相关部门依法追究法律责任，并按照规定将有关失信信息归集至公共信用信息服务平台，依法实施信用惩戒措施", .liability⟩
theorem rule_a0f37e75dc86_23 (e : Evidence) :
    inspectCase check_a0f37e75dc86_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0f37e75dc86_23.situation = .yes ∧ e.responseScope check_a0f37e75dc86_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0f37e75dc86_23.branch e = .yes ∧
    e.record check_a0f37e75dc86_23.branch check_a0f37e75dc86_23.response = .yes :=
  documented_iff check_a0f37e75dc86_23 e
example : tests check_a0f37e75dc86_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第八十四条（节选）　国家机关工作人员在数字经济促进工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_fbaa91550a49_84 : Rule :=
  ⟨"国家机关工作人员在数字经济促进工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_fbaa91550a49_84 (e : Evidence) :
    inspectCase check_fbaa91550a49_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbaa91550a49_84.situation = .yes ∧ e.responseScope check_fbaa91550a49_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbaa91550a49_84.branch e = .yes ∧
    e.record check_fbaa91550a49_84.branch check_fbaa91550a49_84.response = .yes :=
  documented_iff check_fbaa91550a49_84 e
example : tests check_fbaa91550a49_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第七十五条（节选）　旅游者在旅游过程中，对社会秩序和公共安全造成妨害的，依法追究其法律责任。
追责前提及认定核对
-/
def check_744ed1c0d3b9_75 : Rule :=
  ⟨"旅游者在旅游过程中，对社会秩序和公共安全造成妨害的", "依法追究其法律责任", .liability⟩
theorem rule_744ed1c0d3b9_75 (e : Evidence) :
    inspectCase check_744ed1c0d3b9_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_744ed1c0d3b9_75.situation = .yes ∧ e.responseScope check_744ed1c0d3b9_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_744ed1c0d3b9_75.branch e = .yes ∧
    e.record check_744ed1c0d3b9_75.branch check_744ed1c0d3b9_75.response = .yes :=
  documented_iff check_744ed1c0d3b9_75 e
example : tests check_744ed1c0d3b9_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第五十五条（节选）　违反本条例第二十一条第二款规定，运输企业、非道路移动机械的使用单位使用不符合有关标准的燃料、氮氧化物还原剂的，由设区的市、县（市）人民政府确定的部门责令停止使用；对知道或者应当知道所使用的产品不符合有关标准的，处违法使用的产品（包括已使用和尚未使用的产品）的货值金额等值以上三倍以下罚款。
责令事项及前提核对
-/
def check_8efdf5b0b9d4_55 : Rule :=
  ⟨"违反本条例第二十一条第二款规定，运输企业、非道路移动机械的使用单位使用不符合有关标准的燃料、氮氧化物还原剂的", "由设区的市、县（市）人民政府确定的部门责令停止使用", .rectify⟩
theorem rule_8efdf5b0b9d4_55 (e : Evidence) :
    inspectCase check_8efdf5b0b9d4_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8efdf5b0b9d4_55.situation = .yes ∧ e.responseScope check_8efdf5b0b9d4_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8efdf5b0b9d4_55.branch e = .yes ∧
    e.record check_8efdf5b0b9d4_55.branch check_8efdf5b0b9d4_55.response = .yes :=
  documented_iff check_8efdf5b0b9d4_55 e
example : tests check_8efdf5b0b9d4_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第五十九条（节选）　机动车所属单位逾期未按照维修复检告知单的要求对机动车进行维修并复检合格，机动车上道路行驶的，由生态环境主管部门按每辆机动车一千元以上三千元以下对机动车所属单位处以罚款。
处罚条件及认定核对
-/
def check_8efdf5b0b9d4_59 : Rule :=
  ⟨"机动车所属单位逾期未按照维修复检告知单的要求对机动车进行维修并复检合格，机动车上道路行驶的", "由生态环境主管部门按每辆机动车一千元以上三千元以下对机动车所属单位处以罚款", .impose⟩
theorem rule_8efdf5b0b9d4_59 (e : Evidence) :
    inspectCase check_8efdf5b0b9d4_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8efdf5b0b9d4_59.situation = .yes ∧ e.responseScope check_8efdf5b0b9d4_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8efdf5b0b9d4_59.branch e = .yes ∧
    e.record check_8efdf5b0b9d4_59.branch check_8efdf5b0b9d4_59.response = .yes :=
  documented_iff check_8efdf5b0b9d4_59 e
example : tests check_8efdf5b0b9d4_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第三十二条（节选）　违反本条例规定，机动车维修经营者使用假冒伪劣配件维修机动车，承修已报废的机动车，擅自改装机动车，或者利用配件拼装机动车的，依照《中华人民共和国道路交通安全法》、《中华人民共和国道路运输条例》和国务院《报废机动车回收管理办法》等有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_dfc0bd9a91ff_32 : Rule :=
  ⟨"违反本条例规定，机动车维修经营者使用假冒伪劣配件维修机动车，承修已报废的机动车，擅自改装机动车，或者利用配件拼装机动车的", "依照《中华人民共和国道路交通安全法》、《中华人民共和国道路运输条例》和国务院《报废机动车回收管理办法》等有关法律、法规的规定予以处罚", .refer⟩
theorem rule_dfc0bd9a91ff_32 (e : Evidence) :
    inspectCase check_dfc0bd9a91ff_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfc0bd9a91ff_32.situation = .yes ∧ e.responseScope check_dfc0bd9a91ff_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfc0bd9a91ff_32.branch e = .yes ∧
    e.record check_dfc0bd9a91ff_32.branch check_dfc0bd9a91ff_32.response = .yes :=
  documented_iff check_dfc0bd9a91ff_32 e
example : tests check_dfc0bd9a91ff_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第四十二条（节选）　航空器的相关人员违反本条例规定的，由其主管部门依法追究行政责任。
追责前提及认定核对
-/
def check_87c1b1e47fd8_42 : Rule :=
  ⟨"航空器的相关人员违反本条例规定的", "由其主管部门依法追究行政责任", .liability⟩
theorem rule_87c1b1e47fd8_42 (e : Evidence) :
    inspectCase check_87c1b1e47fd8_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87c1b1e47fd8_42.situation = .yes ∧ e.responseScope check_87c1b1e47fd8_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87c1b1e47fd8_42.branch e = .yes ∧
    e.record check_87c1b1e47fd8_42.branch check_87c1b1e47fd8_42.response = .yes :=
  documented_iff check_87c1b1e47fd8_42 e
example : tests check_87c1b1e47fd8_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十四条（节选）　违反本条例第十四条第一款规定，在地下水禁止开采区内开凿深井的，责令限期封井；逾期不封井的，由水行政主管部门代为封井，所需费用由违法行为人承担，可以处一万元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_2ec49ccdef84_44 : Rule :=
  ⟨"违反本条例第十四条第一款规定，在地下水禁止开采区内开凿深井的", "责令限期封井", .rectify⟩
theorem rule_2ec49ccdef84_44 (e : Evidence) :
    inspectCase check_2ec49ccdef84_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ec49ccdef84_44.situation = .yes ∧ e.responseScope check_2ec49ccdef84_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ec49ccdef84_44.branch e = .yes ∧
    e.record check_2ec49ccdef84_44.branch check_2ec49ccdef84_44.response = .yes :=
  documented_iff check_2ec49ccdef84_44 e
example : tests check_2ec49ccdef84_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第七十一条（节选）　违反本条例规定的其他违法行为，有关法律、法规已有处罚规定的，按照有关法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_cea0c0e1bcaa_71 : Rule :=
  ⟨"违反本条例规定的其他违法行为，有关法律、法规已有处罚规定的", "按照有关法律、法规的规定进行处罚", .refer⟩
theorem rule_cea0c0e1bcaa_71 (e : Evidence) :
    inspectCase check_cea0c0e1bcaa_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cea0c0e1bcaa_71.situation = .yes ∧ e.responseScope check_cea0c0e1bcaa_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cea0c0e1bcaa_71.branch e = .yes ∧
    e.record check_cea0c0e1bcaa_71.branch check_cea0c0e1bcaa_71.response = .yes :=
  documented_iff check_cea0c0e1bcaa_71 e
example : tests check_cea0c0e1bcaa_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第五十六条（节选）　本省已有地方性法规对违反采砂管理的行为以及河道管理范围内其他违法行为的行政处罚，与本条例不一致的，按照本条例执行。
处理依据转引核对
-/
def check_8acff79b0580_56 : Rule :=
  ⟨"本省已有地方性法规对违反采砂管理的行为以及河道管理范围内其他违法行为的行政处罚，与本条例不一致的", "按照本条例执行", .refer⟩
theorem rule_8acff79b0580_56 (e : Evidence) :
    inspectCase check_8acff79b0580_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8acff79b0580_56.situation = .yes ∧ e.responseScope check_8acff79b0580_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8acff79b0580_56.branch e = .yes ∧
    e.record check_8acff79b0580_56.branch check_8acff79b0580_56.response = .yes :=
  documented_iff check_8acff79b0580_56 e
example : tests check_8acff79b0580_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第四十二条（节选）　对违反本条例规定的其他行为，海域使用管理法等有关法律、法规已有行政处罚规定的，从其规定。
处理依据转引核对
-/
def check_4a1e892b9c1c_42 : Rule :=
  ⟨"对违反本条例规定的其他行为，海域使用管理法等有关法律、法规已有行政处罚规定的", "从其规定", .refer⟩
theorem rule_4a1e892b9c1c_42 (e : Evidence) :
    inspectCase check_4a1e892b9c1c_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a1e892b9c1c_42.situation = .yes ∧ e.responseScope check_4a1e892b9c1c_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a1e892b9c1c_42.branch e = .yes ∧
    e.record check_4a1e892b9c1c_42.branch check_4a1e892b9c1c_42.response = .yes :=
  documented_iff check_4a1e892b9c1c_42 e
example : tests check_4a1e892b9c1c_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第三十四条（节选）　其它违反本条例规定行为的，按照国家有关法律、法规处罚。
处理依据转引核对
-/
def check_d0f5e6a79d4f_34 : Rule :=
  ⟨"其它违反本条例规定行为的", "按照国家有关法律、法规处罚", .refer⟩
theorem rule_d0f5e6a79d4f_34 (e : Evidence) :
    inspectCase check_d0f5e6a79d4f_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0f5e6a79d4f_34.situation = .yes ∧ e.responseScope check_d0f5e6a79d4f_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0f5e6a79d4f_34.branch e = .yes ∧
    e.record check_d0f5e6a79d4f_34.branch check_d0f5e6a79d4f_34.response = .yes :=
  documented_iff check_d0f5e6a79d4f_34 e
example : tests check_d0f5e6a79d4f_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第六十条（节选）　违反社会保险基金法律、法规，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_c4ffbea6240c_60 : Rule :=
  ⟨"违反社会保险基金法律、法规，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c4ffbea6240c_60 (e : Evidence) :
    inspectCase check_c4ffbea6240c_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4ffbea6240c_60.situation = .yes ∧ e.responseScope check_c4ffbea6240c_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4ffbea6240c_60.branch e = .yes ∧
    e.record check_c4ffbea6240c_60.branch check_c4ffbea6240c_60.response = .yes :=
  documented_iff check_c4ffbea6240c_60 e
example : tests check_c4ffbea6240c_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第五十条（节选）　违反本条例规定的其他违法行为，有关法律、法规已有处罚规定的，按照有关法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_29db3561825c_50 : Rule :=
  ⟨"违反本条例规定的其他违法行为，有关法律、法规已有处罚规定的", "按照有关法律、法规的规定进行处罚", .refer⟩
theorem rule_29db3561825c_50 (e : Evidence) :
    inspectCase check_29db3561825c_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_29db3561825c_50.situation = .yes ∧ e.responseScope check_29db3561825c_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_29db3561825c_50.branch e = .yes ∧
    e.record check_29db3561825c_50.branch check_29db3561825c_50.response = .yes :=
  documented_iff check_29db3561825c_50 e
example : tests check_29db3561825c_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第四十三条（节选）　地方各级人民政府、政府统计机构或者有关部门、单位的主要负责人及其他负责人有本条例第十七条第一款规定行为的，由任免机关、单位或者监察机关依法给予处分，并由政府统计机构予以通报。
处分对象及认定核对
-/
def check_b2af5621c42d_43 : Rule :=
  ⟨"地方各级人民政府、政府统计机构或者有关部门、单位的主要负责人及其他负责人有本条例第十七条第一款规定行为的", "由任免机关、单位或者监察机关依法给予处分，并由政府统计机构予以通报", .discipline⟩
theorem rule_b2af5621c42d_43 (e : Evidence) :
    inspectCase check_b2af5621c42d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2af5621c42d_43.situation = .yes ∧ e.responseScope check_b2af5621c42d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2af5621c42d_43.branch e = .yes ∧
    e.record check_b2af5621c42d_43.branch check_b2af5621c42d_43.response = .yes :=
  documented_iff check_b2af5621c42d_43 e
example : tests check_b2af5621c42d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第五十三条（节选）　国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_aab5993d91c1_53 : Rule :=
  ⟨"国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_aab5993d91c1_53 (e : Evidence) :
    inspectCase check_aab5993d91c1_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aab5993d91c1_53.situation = .yes ∧ e.responseScope check_aab5993d91c1_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aab5993d91c1_53.branch e = .yes ∧
    e.record check_aab5993d91c1_53.branch check_aab5993d91c1_53.response = .yes :=
  documented_iff check_aab5993d91c1_53 e
example : tests check_aab5993d91c1_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第三十条（节选）　行业协会有违反本条例第二十四条第二款规定情形的，由市场监管部门予以处罚。
处罚条件及认定核对
-/
def check_13a0435d95ff_30 : Rule :=
  ⟨"行业协会有违反本条例第二十四条第二款规定情形的", "由市场监管部门予以处罚", .impose⟩
theorem rule_13a0435d95ff_30 (e : Evidence) :
    inspectCase check_13a0435d95ff_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13a0435d95ff_30.situation = .yes ∧ e.responseScope check_13a0435d95ff_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13a0435d95ff_30.branch e = .yes ∧
    e.record check_13a0435d95ff_30.branch check_13a0435d95ff_30.response = .yes :=
  documented_iff check_13a0435d95ff_30 e
example : tests check_13a0435d95ff_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第三十六条（节选）　违反本条例有关规定，情节严重构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_cd12087beec2_36 : Rule :=
  ⟨"违反本条例有关规定，情节严重构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_cd12087beec2_36 (e : Evidence) :
    inspectCase check_cd12087beec2_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd12087beec2_36.situation = .yes ∧ e.responseScope check_cd12087beec2_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd12087beec2_36.branch e = .yes ∧
    e.record check_cd12087beec2_36.branch check_cd12087beec2_36.response = .yes :=
  documented_iff check_cd12087beec2_36 e
example : tests check_cd12087beec2_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第七十九条（节选）　未按照规定配建、增建停车场（库）的，由自然资源部门依法给予处罚。
处罚条件及认定核对
-/
def check_ea992f929534_79 : Rule :=
  ⟨"未按照规定配建、增建停车场（库）的", "由自然资源部门依法给予处罚", .impose⟩
theorem rule_ea992f929534_79 (e : Evidence) :
    inspectCase check_ea992f929534_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea992f929534_79.situation = .yes ∧ e.responseScope check_ea992f929534_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea992f929534_79.branch e = .yes ∧
    e.record check_ea992f929534_79.branch check_ea992f929534_79.response = .yes :=
  documented_iff check_ea992f929534_79 e
example : tests check_ea992f929534_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十四条（节选）　（二）将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、被暂扣期间的人驾驶的，对营运汽车所有人、管理人处二千元罚款，对非营运汽车所有人、管理人处一千元罚款，对其他机动车所有人、管理人处二百元罚款。
处罚条件及认定核对
-/
def check_ea992f929534_84 : Rule :=
  ⟨"（二）将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、被暂扣期间的人驾驶的", "对营运汽车所有人、管理人处二千元罚款，对非营运汽车所有人、管理人处一千元罚款，对其他机动车所有人、管理人处二百元罚款", .impose⟩
theorem rule_ea992f929534_84 (e : Evidence) :
    inspectCase check_ea992f929534_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea992f929534_84.situation = .yes ∧ e.responseScope check_ea992f929534_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea992f929534_84.branch e = .yes ∧
    e.record check_ea992f929534_84.branch check_ea992f929534_84.response = .yes :=
  documented_iff check_ea992f929534_84 e
example : tests check_ea992f929534_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十九条（节选）　违反本条例第十四条规定，开发利用项目不符合本地区的防洪规划或者河口整治规划的，其项目批准文件无效，责令停止违法行为，限期拆除，恢复原状或者采取其他补救措施；对项目批准机关负有直接责任的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_3744af96fb70_39 : Rule :=
  ⟨"违反本条例第十四条规定，开发利用项目不符合本地区的防洪规划或者河口整治规划的", "其项目批准文件无效，责令停止违法行为，限期拆除，恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_3744af96fb70_39 (e : Evidence) :
    inspectCase check_3744af96fb70_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3744af96fb70_39.situation = .yes ∧ e.responseScope check_3744af96fb70_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3744af96fb70_39.branch e = .yes ∧
    e.record check_3744af96fb70_39.branch check_3744af96fb70_39.response = .yes :=
  documented_iff check_3744af96fb70_39 e
example : tests check_3744af96fb70_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第五十五条（节选）　违反本条例规定，承担地震安全性评价工作的单位未办理项目备案手续的，由县级以上负责管理地震工作的部门责令限期改正。
责令事项及前提核对
-/
def check_63d1cbdae674_55 : Rule :=
  ⟨"违反本条例规定，承担地震安全性评价工作的单位未办理项目备案手续的", "由县级以上负责管理地震工作的部门责令限期改正", .rectify⟩
theorem rule_63d1cbdae674_55 (e : Evidence) :
    inspectCase check_63d1cbdae674_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63d1cbdae674_55.situation = .yes ∧ e.responseScope check_63d1cbdae674_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63d1cbdae674_55.branch e = .yes ∧
    e.record check_63d1cbdae674_55.branch check_63d1cbdae674_55.response = .yes :=
  documented_iff check_63d1cbdae674_55 e
example : tests check_63d1cbdae674_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
