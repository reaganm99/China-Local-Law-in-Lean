import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十三条（节选）　违反本条例规定，擅自改变土地用途、性质或者超出批准范围占用山体进行建设的，由自然资源部门、住建部门按职责分工责令停止违法行为、限期退出占用土地、拆除违法建筑物、恢复原状，并依法予以处罚。
责令事项及前提核对
-/
def check_3672ba66ac04_23 : Rule :=
  ⟨"违反本条例规定，擅自改变土地用途、性质或者超出批准范围占用山体进行建设的", "由自然资源部门、住建部门按职责分工责令停止违法行为、限期退出占用土地、拆除违法建筑物、恢复原状，并依法予以处罚", .rectify⟩
theorem rule_3672ba66ac04_23 (e : Evidence) :
    inspectCase check_3672ba66ac04_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3672ba66ac04_23.situation = .yes ∧ e.responseScope check_3672ba66ac04_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3672ba66ac04_23.branch e = .yes ∧
    e.record check_3672ba66ac04_23.branch check_3672ba66ac04_23.response = .yes :=
  documented_iff check_3672ba66ac04_23 e
example : tests check_3672ba66ac04_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三十条（节选）　（二）违反本条例第九条规定，未经验收或者验收不合格供热设施投入使用的，责令停止使用，限期改正，处供热工程合同价款的百分之十五罚款。
责令事项及前提核对
-/
def check_d01c37a854c2_30 : Rule :=
  ⟨"（二）违反本条例第九条规定，未经验收或者验收不合格供热设施投入使用的", "责令停止使用，限期改正，处供热工程合同价款的百分之十五罚款", .rectify⟩
theorem rule_d01c37a854c2_30 (e : Evidence) :
    inspectCase check_d01c37a854c2_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d01c37a854c2_30.situation = .yes ∧ e.responseScope check_d01c37a854c2_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d01c37a854c2_30.branch e = .yes ∧
    e.record check_d01c37a854c2_30.branch check_d01c37a854c2_30.response = .yes :=
  documented_iff check_d01c37a854c2_30 e
example : tests check_d01c37a854c2_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三十一条（节选）　（三）违反本条例第十七条规定，未按时存入或补齐供热质量保证金的，责令限期存入；逾期仍未存入的，处三万元罚款。
责令事项及前提核对
-/
def check_d01c37a854c2_31 : Rule :=
  ⟨"（三）违反本条例第十七条规定，未按时存入或补齐供热质量保证金的", "责令限期存入", .rectify⟩
theorem rule_d01c37a854c2_31 (e : Evidence) :
    inspectCase check_d01c37a854c2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d01c37a854c2_31.situation = .yes ∧ e.responseScope check_d01c37a854c2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d01c37a854c2_31.branch e = .yes ∧
    e.record check_d01c37a854c2_31.branch check_d01c37a854c2_31.response = .yes :=
  documented_iff check_d01c37a854c2_31 e
example : tests check_d01c37a854c2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第四十二条（节选）　公共汽车驾驶员、乘务员违反本条例第三十四条第（四）项、第（五）项、第（六）项、第（七）项规定的，由道路运输管理机构责令改正，并对城市公共交通经营者处以500元罚款。
责令事项及前提核对
-/
def check_85417078c8b3_42 : Rule :=
  ⟨"公共汽车驾驶员、乘务员违反本条例第三十四条第（四）项、第（五）项、第（六）项、第（七）项规定的", "由道路运输管理机构责令改正，并对城市公共交通经营者处以500元罚款", .rectify⟩
theorem rule_85417078c8b3_42 (e : Evidence) :
    inspectCase check_85417078c8b3_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85417078c8b3_42.situation = .yes ∧ e.responseScope check_85417078c8b3_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85417078c8b3_42.branch e = .yes ∧
    e.record check_85417078c8b3_42.branch check_85417078c8b3_42.response = .yes :=
  documented_iff check_85417078c8b3_42 e
example : tests check_85417078c8b3_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第二十三条（节选）　在景区内擅自蓄水、排水，影响景区水面景观，造成人身财产损害的，依法承担法律责任。
追责前提及认定核对
-/
def check_a96037fe70b4_23 : Rule :=
  ⟨"在景区内擅自蓄水、排水，影响景区水面景观，造成人身财产损害的", "依法承担法律责任", .liability⟩
theorem rule_a96037fe70b4_23 (e : Evidence) :
    inspectCase check_a96037fe70b4_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a96037fe70b4_23.situation = .yes ∧ e.responseScope check_a96037fe70b4_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a96037fe70b4_23.branch e = .yes ∧
    e.record check_a96037fe70b4_23.branch check_a96037fe70b4_23.response = .yes :=
  documented_iff check_a96037fe70b4_23 e
example : tests check_a96037fe70b4_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第四十一条（节选）　违反本条例规定，侵犯残疾人合法权益的，依照《中华人民共和国残疾人保障法》和有关法律、法规的规定处理。
处理依据转引核对
-/
def check_c08150552c65_41 : Rule :=
  ⟨"违反本条例规定，侵犯残疾人合法权益的", "依照《中华人民共和国残疾人保障法》和有关法律、法规的规定处理", .refer⟩
theorem rule_c08150552c65_41 (e : Evidence) :
    inspectCase check_c08150552c65_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c08150552c65_41.situation = .yes ∧ e.responseScope check_c08150552c65_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c08150552c65_41.branch e = .yes ∧
    e.record check_c08150552c65_41.branch check_c08150552c65_41.response = .yes :=
  documented_iff check_c08150552c65_41 e
example : tests check_c08150552c65_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四十五条（节选）　擅自制造销售殡葬用品的单位和个人，由县以上民政部门会同工商行政管理部门予以取缔，由工商行政管理部门依照有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_8e4aec44149c_45 : Rule :=
  ⟨"擅自制造销售殡葬用品的单位和个人", "由县以上民政部门会同工商行政管理部门予以取缔，由工商行政管理部门依照有关法律、法规予以处罚", .impose⟩
theorem rule_8e4aec44149c_45 (e : Evidence) :
    inspectCase check_8e4aec44149c_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e4aec44149c_45.situation = .yes ∧ e.responseScope check_8e4aec44149c_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e4aec44149c_45.branch e = .yes ∧
    e.record check_8e4aec44149c_45.branch check_8e4aec44149c_45.response = .yes :=
  documented_iff check_8e4aec44149c_45 e
example : tests check_8e4aec44149c_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第五十三条（节选）　违反本条例第二十五条和第二十六条其他相关规定的，由农业、水务、国土、交通（海事）等行政主管部门依照相关法律法规予以处罚。
处罚条件及认定核对
-/
def check_cc71a3922a2c_53 : Rule :=
  ⟨"违反本条例第二十五条和第二十六条其他相关规定的", "由农业、水务、国土、交通（海事）等行政主管部门依照相关法律法规予以处罚", .impose⟩
theorem rule_cc71a3922a2c_53 (e : Evidence) :
    inspectCase check_cc71a3922a2c_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc71a3922a2c_53.situation = .yes ∧ e.responseScope check_cc71a3922a2c_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc71a3922a2c_53.branch e = .yes ∧
    e.record check_cc71a3922a2c_53.branch check_cc71a3922a2c_53.response = .yes :=
  documented_iff check_cc71a3922a2c_53 e
example : tests check_cc71a3922a2c_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十二条（节选）　对滥用职权，压制科学技术发明或合理化建议，情节严重的，由主管部门或所在单位对直接责任者给予行政处分。
处分对象及认定核对
-/
def check_01507dc4aa16_42 : Rule :=
  ⟨"对滥用职权，压制科学技术发明或合理化建议，情节严重的", "由主管部门或所在单位对直接责任者给予行政处分", .discipline⟩
theorem rule_01507dc4aa16_42 (e : Evidence) :
    inspectCase check_01507dc4aa16_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01507dc4aa16_42.situation = .yes ∧ e.responseScope check_01507dc4aa16_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01507dc4aa16_42.branch e = .yes ∧
    e.record check_01507dc4aa16_42.branch check_01507dc4aa16_42.response = .yes :=
  documented_iff check_01507dc4aa16_42 e
example : tests check_01507dc4aa16_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十六条（节选）　科学技术人员业余时间到其他单位从事专业技术工作，违反有关规定，损害本单位技术经济权益的，给予行政处分，赔偿经济损失；构成犯罪的，由司法机关追究责任人的刑事责任。
赔偿和致损归属核对
-/
def check_01507dc4aa16_46 : Rule :=
  ⟨"科学技术人员业余时间到其他单位从事专业技术工作，违反有关规定，损害本单位技术经济权益的", "给予行政处分，赔偿经济损失", .compensate⟩
theorem rule_01507dc4aa16_46 (e : Evidence) :
    inspectCase check_01507dc4aa16_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01507dc4aa16_46.situation = .yes ∧ e.responseScope check_01507dc4aa16_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01507dc4aa16_46.branch e = .yes ∧
    e.record check_01507dc4aa16_46.branch check_01507dc4aa16_46.response = .yes :=
  documented_iff check_01507dc4aa16_46 e
example : tests check_01507dc4aa16_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二十七条（节选）　对既未经环城森林公园行政主管部门同意，又未经有关部门办理审批手续的，按职责权限，分别由市、区环城森林公园行政主管部门责令改正，赔偿损失，并会同有关部门按有关法律、法规予以处罚。
处理依据转引核对
-/
def check_98ce71ba8d75_27 : Rule :=
  ⟨"对既未经环城森林公园行政主管部门同意，又未经有关部门办理审批手续的", "按职责权限，分别由市、区环城森林公园行政主管部门责令改正，赔偿损失，并会同有关部门按有关法律、法规予以处罚", .refer⟩
theorem rule_98ce71ba8d75_27 (e : Evidence) :
    inspectCase check_98ce71ba8d75_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98ce71ba8d75_27.situation = .yes ∧ e.responseScope check_98ce71ba8d75_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98ce71ba8d75_27.branch e = .yes ∧
    e.record check_98ce71ba8d75_27.branch check_98ce71ba8d75_27.response = .yes :=
  documented_iff check_98ce71ba8d75_27 e
example : tests check_98ce71ba8d75_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
