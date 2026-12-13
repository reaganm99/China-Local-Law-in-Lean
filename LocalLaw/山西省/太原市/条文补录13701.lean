import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十五条（节选）　违反本办法，在校园内兴建住宅和与教学无关的建筑物、构筑物和其他设施的，由市、县（市）人民政府责令收回，用于教学，并对主要负责人给予行政处分。
处分对象及认定核对
-/
def check_22dbd4157278_15 : Rule :=
  ⟨"违反本办法，在校园内兴建住宅和与教学无关的建筑物、构筑物和其他设施的", "由市、县（市）人民政府责令收回，用于教学，并对主要负责人给予行政处分", .discipline⟩
theorem rule_22dbd4157278_15 (e : Evidence) :
    inspectCase check_22dbd4157278_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22dbd4157278_15.situation = .yes ∧ e.responseScope check_22dbd4157278_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22dbd4157278_15.branch e = .yes ∧
    e.record check_22dbd4157278_15.branch check_22dbd4157278_15.response = .yes :=
  documented_iff check_22dbd4157278_15 e
example : tests check_22dbd4157278_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第四十一条（节选）　违反本条例规定，市住房公积金管理中心向他人提供担保的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_9910a0d76cfa_41 : Rule :=
  ⟨"违反本条例规定，市住房公积金管理中心向他人提供担保的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_9910a0d76cfa_41 (e : Evidence) :
    inspectCase check_9910a0d76cfa_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9910a0d76cfa_41.situation = .yes ∧ e.responseScope check_9910a0d76cfa_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9910a0d76cfa_41.branch e = .yes ∧
    e.record check_9910a0d76cfa_41.branch check_9910a0d76cfa_41.response = .yes :=
  documented_iff check_9910a0d76cfa_41 e
example : tests check_9910a0d76cfa_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第四十七条（节选）　违反城市规划管理、文物管理、游乐设施管理规定的，按照有关规定处罚。
处理依据转引核对
-/
def check_22daefde6d10_47 : Rule :=
  ⟨"违反城市规划管理、文物管理、游乐设施管理规定的", "按照有关规定处罚", .refer⟩
theorem rule_22daefde6d10_47 (e : Evidence) :
    inspectCase check_22daefde6d10_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22daefde6d10_47.situation = .yes ∧ e.responseScope check_22daefde6d10_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22daefde6d10_47.branch e = .yes ∧
    e.record check_22daefde6d10_47.branch check_22daefde6d10_47.response = .yes :=
  documented_iff check_22daefde6d10_47 e
example : tests check_22daefde6d10_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第六十条（节选）　违反本条例规定，在犬只交易市场外销售犬只的，由市场监管部门按照有关法律法规规章的规定予以处罚。
处罚条件及认定核对
-/
def check_8d9d6755b5dc_60 : Rule :=
  ⟨"违反本条例规定，在犬只交易市场外销售犬只的", "由市场监管部门按照有关法律法规规章的规定予以处罚", .impose⟩
theorem rule_8d9d6755b5dc_60 (e : Evidence) :
    inspectCase check_8d9d6755b5dc_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d9d6755b5dc_60.situation = .yes ∧ e.responseScope check_8d9d6755b5dc_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d9d6755b5dc_60.branch e = .yes ∧
    e.record check_8d9d6755b5dc_60.branch check_8d9d6755b5dc_60.response = .yes :=
  documented_iff check_8d9d6755b5dc_60 e
example : tests check_8d9d6755b5dc_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第六十一条（节选）　违反本条例规定，未经许可设立养老机构或者养老机构变更住所后未重新办理申请设立许可手续的，由实施许可的民政部门责令限期改正；符合养老机构设立条件的，依法补办相关手续；逾期达不到法定条件的，责令停办并妥善安置收住的老年人；造成损害的，依法承担法律责任。
责令事项及前提核对
-/
def check_b05487710c02_61 : Rule :=
  ⟨"违反本条例规定，未经许可设立养老机构或者养老机构变更住所后未重新办理申请设立许可手续的", "由实施许可的民政部门责令限期改正", .rectify⟩
theorem rule_b05487710c02_61 (e : Evidence) :
    inspectCase check_b05487710c02_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b05487710c02_61.situation = .yes ∧ e.responseScope check_b05487710c02_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b05487710c02_61.branch e = .yes ∧
    e.record check_b05487710c02_61.branch check_b05487710c02_61.response = .yes :=
  documented_iff check_b05487710c02_61 e
example : tests check_b05487710c02_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十四条（节选）　未经依法登记，擅自以博物馆名义进行活动或者被撤销博物馆登记的博物馆继续以博物馆名义进行活动的，由登记管理机关依法予以处罚。
处罚条件及认定核对
-/
def check_d61fdf7a08d0_34 : Rule :=
  ⟨"未经依法登记，擅自以博物馆名义进行活动或者被撤销博物馆登记的博物馆继续以博物馆名义进行活动的", "由登记管理机关依法予以处罚", .impose⟩
theorem rule_d61fdf7a08d0_34 (e : Evidence) :
    inspectCase check_d61fdf7a08d0_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d61fdf7a08d0_34.situation = .yes ∧ e.responseScope check_d61fdf7a08d0_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d61fdf7a08d0_34.branch e = .yes ∧
    e.record check_d61fdf7a08d0_34.branch check_d61fdf7a08d0_34.response = .yes :=
  documented_iff check_d61fdf7a08d0_34 e
example : tests check_d61fdf7a08d0_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四十七条（节选）　违反本条例第二十二条、第二十三条规定的，由上级人民政府责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
责令事项及前提核对
-/
def check_0484d56bea63_47 : Rule :=
  ⟨"违反本条例第二十二条、第二十三条规定的", "由上级人民政府责令改正", .rectify⟩
theorem rule_0484d56bea63_47 (e : Evidence) :
    inspectCase check_0484d56bea63_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0484d56bea63_47.situation = .yes ∧ e.responseScope check_0484d56bea63_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0484d56bea63_47.branch e = .yes ∧
    e.record check_0484d56bea63_47.branch check_0484d56bea63_47.response = .yes :=
  documented_iff check_0484d56bea63_47 e
example : tests check_0484d56bea63_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第二十七条（节选）　违反本条例规定，建设工程竣工验收后，建设单位未按规定移交档案的，按照《建设工程质量管理条例》的有关规定处罚。
处理依据转引核对
-/
def check_3241ce50f9c9_27 : Rule :=
  ⟨"违反本条例规定，建设工程竣工验收后，建设单位未按规定移交档案的", "按照《建设工程质量管理条例》的有关规定处罚", .refer⟩
theorem rule_3241ce50f9c9_27 (e : Evidence) :
    inspectCase check_3241ce50f9c9_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3241ce50f9c9_27.situation = .yes ∧ e.responseScope check_3241ce50f9c9_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3241ce50f9c9_27.branch e = .yes ∧
    e.record check_3241ce50f9c9_27.branch check_3241ce50f9c9_27.response = .yes :=
  documented_iff check_3241ce50f9c9_27 e
example : tests check_3241ce50f9c9_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第三十七条（节选）　违反本条例规定，未经批准的履带车、铁轮车或者超过城市桥梁限载标准的车辆等，擅自经过城市桥梁造成损害的，依法予以赔偿。
赔偿和致损归属核对
-/
def check_51625aff058f_37 : Rule :=
  ⟨"违反本条例规定，未经批准的履带车、铁轮车或者超过城市桥梁限载标准的车辆等，擅自经过城市桥梁造成损害的", "依法予以赔偿", .compensate⟩
theorem rule_51625aff058f_37 (e : Evidence) :
    inspectCase check_51625aff058f_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51625aff058f_37.situation = .yes ∧ e.responseScope check_51625aff058f_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51625aff058f_37.branch e = .yes ∧
    e.record check_51625aff058f_37.branch check_51625aff058f_37.response = .yes :=
  documented_iff check_51625aff058f_37 e
example : tests check_51625aff058f_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第四十条（节选）　任何单位和个人给城市桥梁造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_51625aff058f_40 : Rule :=
  ⟨"任何单位和个人给城市桥梁造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_51625aff058f_40 (e : Evidence) :
    inspectCase check_51625aff058f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51625aff058f_40.situation = .yes ∧ e.responseScope check_51625aff058f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51625aff058f_40.branch e = .yes ∧
    e.record check_51625aff058f_40.branch check_51625aff058f_40.response = .yes :=
  documented_iff check_51625aff058f_40 e
example : tests check_51625aff058f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四十五条（节选）　违反本条例规定，建设单位未按照规定将代征绿地移交的，由市、县（市）人民政府城市绿化主管部门责令限期交回；逾期未交回的，处每日每平方米0.5元的罚款。
责令事项及前提核对
-/
def check_c2ddfae5d921_45 : Rule :=
  ⟨"违反本条例规定，建设单位未按照规定将代征绿地移交的", "由市、县（市）人民政府城市绿化主管部门责令限期交回", .rectify⟩
theorem rule_c2ddfae5d921_45 (e : Evidence) :
    inspectCase check_c2ddfae5d921_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c2ddfae5d921_45.situation = .yes ∧ e.responseScope check_c2ddfae5d921_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c2ddfae5d921_45.branch e = .yes ∧
    e.record check_c2ddfae5d921_45.branch check_c2ddfae5d921_45.response = .yes :=
  documented_iff check_c2ddfae5d921_45 e
example : tests check_c2ddfae5d921_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十九条（节选）　违反本办法规定，未取得户外广告设施建设工程规划许可证或者未按照户外广告设施建设工程规划许可证要求设置户外广告设施阵地的，由规划行政部门依法处罚。
处罚条件及认定核对
-/
def check_ade98f2ce3fb_29 : Rule :=
  ⟨"违反本办法规定，未取得户外广告设施建设工程规划许可证或者未按照户外广告设施建设工程规划许可证要求设置户外广告设施阵地的", "由规划行政部门依法处罚", .impose⟩
theorem rule_ade98f2ce3fb_29 (e : Evidence) :
    inspectCase check_ade98f2ce3fb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ade98f2ce3fb_29.situation = .yes ∧ e.responseScope check_ade98f2ce3fb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ade98f2ce3fb_29.branch e = .yes ∧
    e.record check_ade98f2ce3fb_29.branch check_ade98f2ce3fb_29.response = .yes :=
  documented_iff check_ade98f2ce3fb_29 e
example : tests check_ade98f2ce3fb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第三十三条（节选）　违反本条例规定，行政执法部门实施行政处罚，纠正违法行为，应当坚持处罚与教育相结合，教育公民、法人、其他组织自觉遵守文明行为规范。
处罚条件及认定核对
-/
def check_d817394c7037_33 : Rule :=
  ⟨"违反本条例规定", "行政执法部门实施行政处罚，纠正违法行为，应当坚持处罚与教育相结合，教育公民、法人、其他组织自觉遵守文明行为规范", .impose⟩
theorem rule_d817394c7037_33 (e : Evidence) :
    inspectCase check_d817394c7037_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d817394c7037_33.situation = .yes ∧ e.responseScope check_d817394c7037_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d817394c7037_33.branch e = .yes ∧
    e.record check_d817394c7037_33.branch check_d817394c7037_33.response = .yes :=
  documented_iff check_d817394c7037_33 e
example : tests check_d817394c7037_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十七条（节选）　违反本办法规定的，按照《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》的有关规定实施处罚。
处理依据转引核对
-/
def check_b305528cc6c1_27 : Rule :=
  ⟨"违反本办法规定的", "按照《中华人民共和国文物保护法》和《中华人民共和国文物保护法实施条例》的有关规定实施处罚", .refer⟩
theorem rule_b305528cc6c1_27 (e : Evidence) :
    inspectCase check_b305528cc6c1_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b305528cc6c1_27.situation = .yes ∧ e.responseScope check_b305528cc6c1_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b305528cc6c1_27.branch e = .yes ∧
    e.record check_b305528cc6c1_27.branch check_b305528cc6c1_27.response = .yes :=
  documented_iff check_b305528cc6c1_27 e
example : tests check_b305528cc6c1_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十七条（节选）　盗掘晋阳古城遗址、非法买卖晋阳古城遗址出土文物或者有其他严重破坏晋阳古城遗址行为，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_ce1786100d58_27 : Rule :=
  ⟨"盗掘晋阳古城遗址、非法买卖晋阳古城遗址出土文物或者有其他严重破坏晋阳古城遗址行为，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ce1786100d58_27 (e : Evidence) :
    inspectCase check_ce1786100d58_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce1786100d58_27.situation = .yes ∧ e.responseScope check_ce1786100d58_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce1786100d58_27.branch e = .yes ∧
    e.record check_ce1786100d58_27.branch check_ce1786100d58_27.response = .yes :=
  documented_iff check_ce1786100d58_27 e
example : tests check_ce1786100d58_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第二十八条（节选）　殡葬服务单位和生产、销售丧葬用品的单位和个人违反物价管理规定的，由价格主管部门给予处罚。
处罚条件及认定核对
-/
def check_da2ff37411b1_28 : Rule :=
  ⟨"殡葬服务单位和生产、销售丧葬用品的单位和个人违反物价管理规定的", "由价格主管部门给予处罚", .impose⟩
theorem rule_da2ff37411b1_28 (e : Evidence) :
    inspectCase check_da2ff37411b1_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da2ff37411b1_28.situation = .yes ∧ e.responseScope check_da2ff37411b1_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da2ff37411b1_28.branch e = .yes ∧
    e.record check_da2ff37411b1_28.branch check_da2ff37411b1_28.response = .yes :=
  documented_iff check_da2ff37411b1_28 e
example : tests check_da2ff37411b1_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十三条（节选）　对违反本条例规定的行为，由有关行政管理部门依法处罚。
处罚条件及认定核对
-/
def check_85861e3d6f3a_53 : Rule :=
  ⟨"对违反本条例规定的行为", "由有关行政管理部门依法处罚", .impose⟩
theorem rule_85861e3d6f3a_53 (e : Evidence) :
    inspectCase check_85861e3d6f3a_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85861e3d6f3a_53.situation = .yes ∧ e.responseScope check_85861e3d6f3a_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85861e3d6f3a_53.branch e = .yes ∧
    e.record check_85861e3d6f3a_53.branch check_85861e3d6f3a_53.response = .yes :=
  documented_iff check_85861e3d6f3a_53 e
example : tests check_85861e3d6f3a_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十五条（节选）　不履行保护老年人合法权益职责的单位或者组织，其上级主管部门应当给予批评教育，责令改正。
责令事项及前提核对
-/
def check_8a3ff8ccc4bd_35 : Rule :=
  ⟨"不履行保护老年人合法权益职责的单位或者组织", "其上级主管部门应当给予批评教育，责令改正", .rectify⟩
theorem rule_8a3ff8ccc4bd_35 (e : Evidence) :
    inspectCase check_8a3ff8ccc4bd_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a3ff8ccc4bd_35.situation = .yes ∧ e.responseScope check_8a3ff8ccc4bd_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a3ff8ccc4bd_35.branch e = .yes ∧
    e.record check_8a3ff8ccc4bd_35.branch check_8a3ff8ccc4bd_35.response = .yes :=
  documented_iff check_8a3ff8ccc4bd_35 e
example : tests check_8a3ff8ccc4bd_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十八条（节选）　对未经法定程序，擅自改变老年福利设施、老年服务设施和活动场所用途的，由市或者县（市、区）人民政府责令限期恢复或者补建，并依法追究责任人责任。
责令事项及前提核对
-/
def check_8a3ff8ccc4bd_38 : Rule :=
  ⟨"对未经法定程序，擅自改变老年福利设施、老年服务设施和活动场所用途的", "由市或者县（市、区）人民政府责令限期恢复或者补建，并依法追究责任人责任", .rectify⟩
theorem rule_8a3ff8ccc4bd_38 (e : Evidence) :
    inspectCase check_8a3ff8ccc4bd_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a3ff8ccc4bd_38.situation = .yes ∧ e.responseScope check_8a3ff8ccc4bd_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a3ff8ccc4bd_38.branch e = .yes ∧
    e.record check_8a3ff8ccc4bd_38.branch check_8a3ff8ccc4bd_38.response = .yes :=
  documented_iff check_8a3ff8ccc4bd_38 e
example : tests check_8a3ff8ccc4bd_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第十四条（节选）　对财政投资评审工作中发现的财政违法行为，按照《财政违法行为处罚处分条例》等有关法律法规予以处理。
处理依据转引核对
-/
def check_e3a1147da111_14 : Rule :=
  ⟨"对财政投资评审工作中发现的财政违法行为", "按照《财政违法行为处罚处分条例》等有关法律法规予以处理", .refer⟩
theorem rule_e3a1147da111_14 (e : Evidence) :
    inspectCase check_e3a1147da111_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3a1147da111_14.situation = .yes ∧ e.responseScope check_e3a1147da111_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3a1147da111_14.branch e = .yes ∧
    e.record check_e3a1147da111_14.branch check_e3a1147da111_14.response = .yes :=
  documented_iff check_e3a1147da111_14 e
example : tests check_e3a1147da111_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
