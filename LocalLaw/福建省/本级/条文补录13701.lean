import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第五十一条（节选）　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款。
处罚条件及认定核对
-/
def check_88fe87251209_51 : Rule :=
  ⟨"依照本条例规定，给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款", .impose⟩
theorem rule_88fe87251209_51 (e : Evidence) :
    inspectCase check_88fe87251209_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88fe87251209_51.situation = .yes ∧ e.responseScope check_88fe87251209_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88fe87251209_51.branch e = .yes ∧
    e.record check_88fe87251209_51.branch check_88fe87251209_51.response = .yes :=
  documented_iff check_88fe87251209_51 e
example : tests check_88fe87251209_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十三条（节选）　久拖不决，造成严重后果的，应追究主管人员的责任。
追责前提及认定核对
-/
def check_cb1dedc137d1_23 : Rule :=
  ⟨"久拖不决，造成严重后果的", "应追究主管人员的责任", .liability⟩
theorem rule_cb1dedc137d1_23 (e : Evidence) :
    inspectCase check_cb1dedc137d1_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb1dedc137d1_23.situation = .yes ∧ e.responseScope check_cb1dedc137d1_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb1dedc137d1_23.branch e = .yes ∧
    e.record check_cb1dedc137d1_23.branch check_cb1dedc137d1_23.response = .yes :=
  documented_iff check_cb1dedc137d1_23 e
example : tests check_cb1dedc137d1_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第二十五条（节选）　违反本条例规定，不履行扶持义务或者不按规定使用资金的，责令限期改正；情节严重的，依法追究直接责任人和有关负责人的责任。
责令事项及前提核对
-/
def check_c2f246ebaae2_25 : Rule :=
  ⟨"违反本条例规定，不履行扶持义务或者不按规定使用资金的", "责令限期改正", .rectify⟩
theorem rule_c2f246ebaae2_25 (e : Evidence) :
    inspectCase check_c2f246ebaae2_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c2f246ebaae2_25.situation = .yes ∧ e.responseScope check_c2f246ebaae2_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c2f246ebaae2_25.branch e = .yes ∧
    e.record check_c2f246ebaae2_25.branch check_c2f246ebaae2_25.response = .yes :=
  documented_iff check_c2f246ebaae2_25 e
example : tests check_c2f246ebaae2_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十七条（节选）　违反本条例规定，造成农民损失的，应当赔偿损失。
赔偿和致损归属核对
-/
def check_0e82387f850e_27 : Rule :=
  ⟨"违反本条例规定，造成农民损失的", "应当赔偿损失", .compensate⟩
theorem rule_0e82387f850e_27 (e : Evidence) :
    inspectCase check_0e82387f850e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e82387f850e_27.situation = .yes ∧ e.responseScope check_0e82387f850e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e82387f850e_27.branch e = .yes ∧
    e.record check_0e82387f850e_27.branch check_0e82387f850e_27.response = .yes :=
  documented_iff check_0e82387f850e_27 e
example : tests check_0e82387f850e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第三十条（节选）　捐赠工程的建筑质量不符合国家标准的，由有关部门依法追究有关单位和直接负责的主管人员的责任。
追责前提及认定核对
-/
def check_6549541c9c36_30 : Rule :=
  ⟨"捐赠工程的建筑质量不符合国家标准的", "由有关部门依法追究有关单位和直接负责的主管人员的责任", .liability⟩
theorem rule_6549541c9c36_30 (e : Evidence) :
    inspectCase check_6549541c9c36_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6549541c9c36_30.situation = .yes ∧ e.responseScope check_6549541c9c36_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6549541c9c36_30.branch e = .yes ∧
    e.record check_6549541c9c36_30.branch check_6549541c9c36_30.response = .yes :=
  documented_iff check_6549541c9c36_30 e
example : tests check_6549541c9c36_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十四条（节选）　《土地违法案件行政处罚决定书》或《土地侵权行为处理决定书》送达后，作出行政处罚（理）决定的机关应督促当事人履行，并将执行情况记入执行笔录。
处罚条件及认定核对
-/
def check_358088361cfc_24 : Rule :=
  ⟨"《土地违法案件行政处罚决定书》或《土地侵权行为处理决定书》送达后", "作出行政处罚（理）决定的机关应督促当事人履行，并将执行情况记入执行笔录", .impose⟩
theorem rule_358088361cfc_24 (e : Evidence) :
    inspectCase check_358088361cfc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_358088361cfc_24.situation = .yes ∧ e.responseScope check_358088361cfc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_358088361cfc_24.branch e = .yes ∧
    e.record check_358088361cfc_24.branch check_358088361cfc_24.response = .yes :=
  documented_iff check_358088361cfc_24 e
example : tests check_358088361cfc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十七条（节选）　违反本条例第三十一条第二款规定，擅自转让、占用国有建设用地或者国有未利用地，不符合国土空间规划的，由县级以上地方人民政府自然资源主管部门责令限期拆除在非法转让或者占用的土地上新建的建筑物和其他设施，恢复土地原状，可以并处罚款；对符合国土空间规划的，没收在非法转让或者占用的土地上新建的建筑物和其他设施，可以并处罚款。
责令事项及前提核对
-/
def check_a6764ba02342_57 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，擅自转让、占用国有建设用地或者国有未利用地，不符合国土空间规划的", "由县级以上地方人民政府自然资源主管部门责令限期拆除在非法转让或者占用的土地上新建的建筑物和其他设施，恢复土地原状，可以并处罚款", .rectify⟩
theorem rule_a6764ba02342_57 (e : Evidence) :
    inspectCase check_a6764ba02342_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6764ba02342_57.situation = .yes ∧ e.responseScope check_a6764ba02342_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6764ba02342_57.branch e = .yes ∧
    e.record check_a6764ba02342_57.branch check_a6764ba02342_57.response = .yes :=
  documented_iff check_a6764ba02342_57 e
example : tests check_a6764ba02342_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第六十六条（节选）　违反本条例规定，供水单位未公示收费项目和标准，或者擅自设立收费项目、变更收费标准的，由县级以上地方人民政府市场监督管理部门依法予以处罚。
处罚条件及认定核对
-/
def check_0188c5294eeb_66 : Rule :=
  ⟨"违反本条例规定，供水单位未公示收费项目和标准，或者擅自设立收费项目、变更收费标准的", "由县级以上地方人民政府市场监督管理部门依法予以处罚", .impose⟩
theorem rule_0188c5294eeb_66 (e : Evidence) :
    inspectCase check_0188c5294eeb_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0188c5294eeb_66.situation = .yes ∧ e.responseScope check_0188c5294eeb_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0188c5294eeb_66.branch e = .yes ∧
    e.record check_0188c5294eeb_66.branch check_0188c5294eeb_66.response = .yes :=
  documented_iff check_0188c5294eeb_66 e
example : tests check_0188c5294eeb_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十五条（节选）　（七）违反本条例第二十一条规定之一的，责令立即停止损害行为、采取补救措施、赔偿损失，并处以5元至500元罚款。
责令事项及前提核对
-/
def check_437065f75dd8_25 : Rule :=
  ⟨"（七）违反本条例第二十一条规定之一的", "责令立即停止损害行为、采取补救措施、赔偿损失，并处以5元至500元罚款", .rectify⟩
theorem rule_437065f75dd8_25 (e : Evidence) :
    inspectCase check_437065f75dd8_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_437065f75dd8_25.situation = .yes ∧ e.responseScope check_437065f75dd8_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_437065f75dd8_25.branch e = .yes ∧
    e.record check_437065f75dd8_25.branch check_437065f75dd8_25.response = .yes :=
  documented_iff check_437065f75dd8_25 e
example : tests check_437065f75dd8_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第七十七条（节选）　违反本条例规定，在用机动船排放大气污染物超过规定排放标准的，由县级以上地方人民政府交通运输、海洋与渔业主管部门以及海事管理机构按照职责责令改正，并依法予以处罚。
责令事项及前提核对
-/
def check_451fcd34a361_77 : Rule :=
  ⟨"违反本条例规定，在用机动船排放大气污染物超过规定排放标准的", "由县级以上地方人民政府交通运输、海洋与渔业主管部门以及海事管理机构按照职责责令改正，并依法予以处罚", .rectify⟩
theorem rule_451fcd34a361_77 (e : Evidence) :
    inspectCase check_451fcd34a361_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_451fcd34a361_77.situation = .yes ∧ e.responseScope check_451fcd34a361_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_451fcd34a361_77.branch e = .yes ∧
    e.record check_451fcd34a361_77.branch check_451fcd34a361_77.response = .yes :=
  documented_iff check_451fcd34a361_77 e
example : tests check_451fcd34a361_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十九条（节选）　国家机关工作人员损害台湾同胞投资者合法权益的，由有关行政机关依法对负有责任的领导人员和直接责任人员给予处分；县级以上地方人民政府台湾事务主管部门可以向其所在单位或者主管部门提出追究其责任的意见和建议，有关主管部门或者单位应当将处理结果告知台湾同胞投资者及地方人民政府台湾事务主管部门。
处分对象及认定核对
-/
def check_c72ec35c080a_29 : Rule :=
  ⟨"国家机关工作人员损害台湾同胞投资者合法权益的", "由有关行政机关依法对负有责任的领导人员和直接责任人员给予处分", .discipline⟩
theorem rule_c72ec35c080a_29 (e : Evidence) :
    inspectCase check_c72ec35c080a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c72ec35c080a_29.situation = .yes ∧ e.responseScope check_c72ec35c080a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c72ec35c080a_29.branch e = .yes ∧
    e.record check_c72ec35c080a_29.branch check_c72ec35c080a_29.response = .yes :=
  documented_iff check_c72ec35c080a_29 e
example : tests check_c72ec35c080a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十条（节选）　消费者因购买、使用商品或者接受服务，致使其生命权、健康权、姓名权、肖像权、名誉权、荣誉权、隐私权等人身权及财产权受到损害的，有权要求经营者依法赔偿或者承担其他民事责任。
赔偿和致损归属核对
-/
def check_daa5c4dc28a9_10 : Rule :=
  ⟨"消费者因购买、使用商品或者接受服务，致使其生命权、健康权、姓名权、肖像权、名誉权、荣誉权、隐私权等人身权及财产权受到损害的", "有权要求经营者依法赔偿或者承担其他民事责任", .compensate⟩
theorem rule_daa5c4dc28a9_10 (e : Evidence) :
    inspectCase check_daa5c4dc28a9_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_daa5c4dc28a9_10.situation = .yes ∧ e.responseScope check_daa5c4dc28a9_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_daa5c4dc28a9_10.branch e = .yes ∧
    e.record check_daa5c4dc28a9_10.branch check_daa5c4dc28a9_10.response = .yes :=
  documented_iff check_daa5c4dc28a9_10 e
example : tests check_daa5c4dc28a9_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十六条（节选）　违反本办法第十七条第一款规定，销售的水产苗种不符合规定的质量标准要求的，责令停止销售，并对苗种作必要技术处理；经技术处理后仍不符合质量标准要求的，责令销毁；对拒不作技术处理的，处二千元至一万元的罚款；造成他人损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_8324ad2d5752_46 : Rule :=
  ⟨"违反本办法第十七条第一款规定，销售的水产苗种不符合规定的质量标准要求的", "责令停止销售，并对苗种作必要技术处理", .rectify⟩
theorem rule_8324ad2d5752_46 (e : Evidence) :
    inspectCase check_8324ad2d5752_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8324ad2d5752_46.situation = .yes ∧ e.responseScope check_8324ad2d5752_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8324ad2d5752_46.branch e = .yes ∧
    e.record check_8324ad2d5752_46.branch check_8324ad2d5752_46.response = .yes :=
  documented_iff check_8324ad2d5752_46 e
example : tests check_8324ad2d5752_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十六条（节选）　对违反《中华人民共和国集会游行示威法》及其实施条例和本实施办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_1f0192212018_26 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》及其实施条例和本实施办法的", "依法追究法律责任", .liability⟩
theorem rule_1f0192212018_26 (e : Evidence) :
    inspectCase check_1f0192212018_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f0192212018_26.situation = .yes ∧ e.responseScope check_1f0192212018_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f0192212018_26.branch e = .yes ∧
    e.record check_1f0192212018_26.branch check_1f0192212018_26.response = .yes :=
  documented_iff check_1f0192212018_26 e
example : tests check_1f0192212018_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第四十一条（节选）　父母或者其他监护人被有关机关责令接受家庭教育指导，无正当理由拒不参加的，作出决定的机关可以责令改正，依法对其进行训诫。
责令事项及前提核对
-/
def check_a6192947366f_41 : Rule :=
  ⟨"父母或者其他监护人被有关机关责令接受家庭教育指导，无正当理由拒不参加的", "作出决定的机关可以责令改正，依法对其进行训诫", .rectify⟩
theorem rule_a6192947366f_41 (e : Evidence) :
    inspectCase check_a6192947366f_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6192947366f_41.situation = .yes ∧ e.responseScope check_a6192947366f_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6192947366f_41.branch e = .yes ∧
    e.record check_a6192947366f_41.branch check_a6192947366f_41.response = .yes :=
  documented_iff check_a6192947366f_41 e
example : tests check_a6192947366f_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第四十九条（节选）　违反本条例第十九条第二款规定的，责令改正，没收违法所得，并处以工程合同价款百分之零点五以上百分之一以下的罚款；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
责令事项及前提核对
-/
def check_e9cdd2da3691_49 : Rule :=
  ⟨"违反本条例第十九条第二款规定的", "责令改正，没收违法所得，并处以工程合同价款百分之零点五以上百分之一以下的罚款", .rectify⟩
theorem rule_e9cdd2da3691_49 (e : Evidence) :
    inspectCase check_e9cdd2da3691_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9cdd2da3691_49.situation = .yes ∧ e.responseScope check_e9cdd2da3691_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9cdd2da3691_49.branch e = .yes ∧
    e.record check_e9cdd2da3691_49.branch check_e9cdd2da3691_49.response = .yes :=
  documented_iff check_e9cdd2da3691_49 e
example : tests check_e9cdd2da3691_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十四条（节选）　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款。
处罚条件及认定核对
-/
def check_e9cdd2da3691_54 : Rule :=
  ⟨"依照本条例规定，给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款", .impose⟩
theorem rule_e9cdd2da3691_54 (e : Evidence) :
    inspectCase check_e9cdd2da3691_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9cdd2da3691_54.situation = .yes ∧ e.responseScope check_e9cdd2da3691_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9cdd2da3691_54.branch e = .yes ∧
    e.record check_e9cdd2da3691_54.branch check_e9cdd2da3691_54.response = .yes :=
  documented_iff check_e9cdd2da3691_54 e
example : tests check_e9cdd2da3691_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第七十二条（节选）　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款。
处罚条件及认定核对
-/
def check_acc8978a5a84_72 : Rule :=
  ⟨"依照本条例规定，给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款", .impose⟩
theorem rule_acc8978a5a84_72 (e : Evidence) :
    inspectCase check_acc8978a5a84_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_acc8978a5a84_72.situation = .yes ∧ e.responseScope check_acc8978a5a84_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_acc8978a5a84_72.branch e = .yes ∧
    e.record check_acc8978a5a84_72.branch check_acc8978a5a84_72.response = .yes :=
  documented_iff check_acc8978a5a84_72 e
example : tests check_acc8978a5a84_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六十七条（节选）　《中华人民共和国招标投标法》等法律、行政法规对违反本条例规定的行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e6718b0a6d5c_67 : Rule :=
  ⟨"《中华人民共和国招标投标法》等法律、行政法规对违反本条例规定的行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_e6718b0a6d5c_67 (e : Evidence) :
    inspectCase check_e6718b0a6d5c_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6718b0a6d5c_67.situation = .yes ∧ e.responseScope check_e6718b0a6d5c_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6718b0a6d5c_67.branch e = .yes ∧
    e.record check_e6718b0a6d5c_67.branch check_e6718b0a6d5c_67.response = .yes :=
  documented_iff check_e6718b0a6d5c_67 e
example : tests check_e6718b0a6d5c_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十条（节选）　建设单位未取得建设许可证或违反建设规划要求进行建设的，由县（市）人民政府建设行政主管部门责令其立即停止建设，限期改正，并按已形成的建筑面积每平方米处以一百元至二百元罚款。
责令事项及前提核对
-/
def check_75a7ddc08d4e_30 : Rule :=
  ⟨"建设单位未取得建设许可证或违反建设规划要求进行建设的", "由县（市）人民政府建设行政主管部门责令其立即停止建设，限期改正，并按已形成的建筑面积每平方米处以一百元至二百元罚款", .rectify⟩
theorem rule_75a7ddc08d4e_30 (e : Evidence) :
    inspectCase check_75a7ddc08d4e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75a7ddc08d4e_30.situation = .yes ∧ e.responseScope check_75a7ddc08d4e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75a7ddc08d4e_30.branch e = .yes ∧
    e.record check_75a7ddc08d4e_30.branch check_75a7ddc08d4e_30.response = .yes :=
  documented_iff check_75a7ddc08d4e_30 e
example : tests check_75a7ddc08d4e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第四十一条（节选）　保护区管理人员滥用职权、玩忽职守、徇私舞弊的，由保护区管理机构或其林业行政主管部门予以行政处分；情节严重，构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_8c2a5e439b99_41 : Rule :=
  ⟨"保护区管理人员滥用职权、玩忽职守、徇私舞弊的", "由保护区管理机构或其林业行政主管部门予以行政处分", .discipline⟩
theorem rule_8c2a5e439b99_41 (e : Evidence) :
    inspectCase check_8c2a5e439b99_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c2a5e439b99_41.situation = .yes ∧ e.responseScope check_8c2a5e439b99_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c2a5e439b99_41.branch e = .yes ∧
    e.record check_8c2a5e439b99_41.branch check_8c2a5e439b99_41.response = .yes :=
  documented_iff check_8c2a5e439b99_41 e
example : tests check_8c2a5e439b99_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七十六条（节选）　大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的，依法承担法律责任。
追责前提及认定核对
-/
def check_7598e0f34fdd_76 : Rule :=
  ⟨"大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的", "依法承担法律责任", .liability⟩
theorem rule_7598e0f34fdd_76 (e : Evidence) :
    inspectCase check_7598e0f34fdd_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7598e0f34fdd_76.situation = .yes ∧ e.responseScope check_7598e0f34fdd_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7598e0f34fdd_76.branch e = .yes ∧
    e.record check_7598e0f34fdd_76.branch check_7598e0f34fdd_76.response = .yes :=
  documented_iff check_7598e0f34fdd_76 e
example : tests check_7598e0f34fdd_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二十八条（节选）　县级以上人民政府渔业行政主管部门对其所属的渔政监督管理机构和下级渔业行政主管部门违法或者不当的行政执法行为，应当责令其限期改正。
责令事项及前提核对
-/
def check_c9b5488f0aca_28 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门对其所属的渔政监督管理机构和下级渔业行政主管部门违法或者不当的行政执法行为", "应当责令其限期改正", .rectify⟩
theorem rule_c9b5488f0aca_28 (e : Evidence) :
    inspectCase check_c9b5488f0aca_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9b5488f0aca_28.situation = .yes ∧ e.responseScope check_c9b5488f0aca_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9b5488f0aca_28.branch e = .yes ∧
    e.record check_c9b5488f0aca_28.branch check_c9b5488f0aca_28.response = .yes :=
  documented_iff check_c9b5488f0aca_28 e
example : tests check_c9b5488f0aca_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三十七条（节选）　违反本条例第十三条规定，未依法取得渔港经营许可，从事渔港经营活动的，责令停止违法经营，没收违法所得；违法所得十万元以上的，并处违法所得二倍罚款；违法所得不足十万元的，处以五万元罚款。
责令事项及前提核对
-/
def check_e15f6fdb746a_37 : Rule :=
  ⟨"违反本条例第十三条规定，未依法取得渔港经营许可，从事渔港经营活动的", "责令停止违法经营，没收违法所得", .rectify⟩
theorem rule_e15f6fdb746a_37 (e : Evidence) :
    inspectCase check_e15f6fdb746a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e15f6fdb746a_37.situation = .yes ∧ e.responseScope check_e15f6fdb746a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e15f6fdb746a_37.branch e = .yes ∧
    e.record check_e15f6fdb746a_37.branch check_e15f6fdb746a_37.response = .yes :=
  documented_iff check_e15f6fdb746a_37 e
example : tests check_e15f6fdb746a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第四十二条（节选）　违反本条例第十五条规定，逾期三个月未按规定投资建设的，处以项目总投资额百分之十的罚款；逾期六个月未按规定投资建设的，处以项目总投资额百分之二十的罚款；逾期一年未按规定投资建设的，由批准部门依法注销港口岸线使用许可。
处罚条件及认定核对
-/
def check_5ab1fd097ab2_42 : Rule :=
  ⟨"违反本条例第十五条规定，逾期三个月未按规定投资建设的", "处以项目总投资额百分之十的罚款", .impose⟩
theorem rule_5ab1fd097ab2_42 (e : Evidence) :
    inspectCase check_5ab1fd097ab2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ab1fd097ab2_42.situation = .yes ∧ e.responseScope check_5ab1fd097ab2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ab1fd097ab2_42.branch e = .yes ∧
    e.record check_5ab1fd097ab2_42.branch check_5ab1fd097ab2_42.response = .yes :=
  documented_iff check_5ab1fd097ab2_42 e
example : tests check_5ab1fd097ab2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十五条（节选）　有关单位及其工作人员违反该规定的，由所在单位或者上级主管部门依法给予处分。
处分对象及认定核对
-/
def check_87af5dab2e76_25 : Rule :=
  ⟨"有关单位及其工作人员违反该规定的", "由所在单位或者上级主管部门依法给予处分", .discipline⟩
theorem rule_87af5dab2e76_25 (e : Evidence) :
    inspectCase check_87af5dab2e76_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87af5dab2e76_25.situation = .yes ∧ e.responseScope check_87af5dab2e76_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87af5dab2e76_25.branch e = .yes ∧
    e.record check_87af5dab2e76_25.branch check_87af5dab2e76_25.response = .yes :=
  documented_iff check_87af5dab2e76_25 e
example : tests check_87af5dab2e76_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十三条（节选）　违反本条例第二十三条、第二十四条、第二十五条、第二十六条规定，非法利用生态公益林地的，由县级以上地方人民政府林业主管部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_f4396bc09c9d_43 : Rule :=
  ⟨"违反本条例第二十三条、第二十四条、第二十五条、第二十六条规定，非法利用生态公益林地的", "由县级以上地方人民政府林业主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_f4396bc09c9d_43 (e : Evidence) :
    inspectCase check_f4396bc09c9d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4396bc09c9d_43.situation = .yes ∧ e.responseScope check_f4396bc09c9d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4396bc09c9d_43.branch e = .yes ∧
    e.record check_f4396bc09c9d_43.branch check_f4396bc09c9d_43.response = .yes :=
  documented_iff check_f4396bc09c9d_43 e
example : tests check_f4396bc09c9d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第五十九条（节选）　违反本条例第二十七条第一项、第二十八条、第二十九条规定，供电企业没有按照规定公示收费项目和标准，或者不执行国家规定的电价政策，擅自设立收费项目、调整收费标准或者在电费中加收其他费用的，由县级以上地方人民政府价格主管部门依照价格法律、法规予以处罚。
处罚条件及认定核对
-/
def check_e3195043a382_59 : Rule :=
  ⟨"违反本条例第二十七条第一项、第二十八条、第二十九条规定，供电企业没有按照规定公示收费项目和标准，或者不执行国家规定的电价政策，擅自设立收费项目、调整收费标准或者在电费中加收其他费用的", "由县级以上地方人民政府价格主管部门依照价格法律、法规予以处罚", .impose⟩
theorem rule_e3195043a382_59 (e : Evidence) :
    inspectCase check_e3195043a382_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3195043a382_59.situation = .yes ∧ e.responseScope check_e3195043a382_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3195043a382_59.branch e = .yes ∧
    e.record check_e3195043a382_59.branch check_e3195043a382_59.response = .yes :=
  documented_iff check_e3195043a382_59 e
example : tests check_e3195043a382_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第五十五条（节选）　科学技术行政部门和其他有关行政部门工作人员在科学技术进步活动中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由主管部门或者行政监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
追责前提及认定核对
-/
def check_4463078aba46_55 : Rule :=
  ⟨"科学技术行政部门和其他有关行政部门工作人员在科学技术进步活动中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4463078aba46_55 (e : Evidence) :
    inspectCase check_4463078aba46_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4463078aba46_55.situation = .yes ∧ e.responseScope check_4463078aba46_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4463078aba46_55.branch e = .yes ∧
    e.record check_4463078aba46_55.branch check_4463078aba46_55.response = .yes :=
  documented_iff check_4463078aba46_55 e
example : tests check_4463078aba46_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第三十一条（节选）　违反本条例第二十四条第（二）项规定的，由上级地方人民政府、上级地方人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对有关责任人依法给予处分。
责令事项及前提核对
-/
def check_94ec5413429e_31 : Rule :=
  ⟨"违反本条例第二十四条第（二）项规定的", "由上级地方人民政府、上级地方人民政府统计机构或者本级人民政府统计机构责令改正，予以通报", .rectify⟩
theorem rule_94ec5413429e_31 (e : Evidence) :
    inspectCase check_94ec5413429e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94ec5413429e_31.situation = .yes ∧ e.responseScope check_94ec5413429e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94ec5413429e_31.branch e = .yes ∧
    e.record check_94ec5413429e_31.branch check_94ec5413429e_31.response = .yes :=
  documented_iff check_94ec5413429e_31 e
example : tests check_94ec5413429e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二十七条（节选）　违反本条例规定或者有其他财政违法行为的，按照国务院《财政违法行为处罚处分条例》和其他有关法律、法规处理。
处理依据转引核对
-/
def check_69957600e75c_27 : Rule :=
  ⟨"违反本条例规定或者有其他财政违法行为的", "按照国务院《财政违法行为处罚处分条例》和其他有关法律、法规处理", .refer⟩
theorem rule_69957600e75c_27 (e : Evidence) :
    inspectCase check_69957600e75c_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69957600e75c_27.situation = .yes ∧ e.responseScope check_69957600e75c_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69957600e75c_27.branch e = .yes ∧
    e.record check_69957600e75c_27.branch check_69957600e75c_27.response = .yes :=
  documented_iff check_69957600e75c_27 e
example : tests check_69957600e75c_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十七条（节选）　违反本条例第三条第三款规定，买卖遗体的，由卫生行政部门没收违法所得，并对买卖双方处以交易额三至五倍的罚款。
处罚条件及认定核对
-/
def check_4c08378a8bc7_27 : Rule :=
  ⟨"违反本条例第三条第三款规定，买卖遗体的", "由卫生行政部门没收违法所得，并对买卖双方处以交易额三至五倍的罚款", .impose⟩
theorem rule_4c08378a8bc7_27 (e : Evidence) :
    inspectCase check_4c08378a8bc7_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c08378a8bc7_27.situation = .yes ∧ e.responseScope check_4c08378a8bc7_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c08378a8bc7_27.branch e = .yes ∧
    e.record check_4c08378a8bc7_27.branch check_4c08378a8bc7_27.response = .yes :=
  documented_iff check_4c08378a8bc7_27 e
example : tests check_4c08378a8bc7_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
