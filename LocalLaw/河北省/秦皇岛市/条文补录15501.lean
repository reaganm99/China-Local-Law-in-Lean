import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第三十四条（节选）　其他违反本条例规定的行为，法律法规已有相关规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_f0827efcffa1_34 : Rule :=
  ⟨"其他违反本条例规定的行为，法律法规已有相关规定的", "从其规定", .refer⟩
theorem rule_f0827efcffa1_34 (e : Evidence) :
    inspectCase check_f0827efcffa1_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0827efcffa1_34.situation = .yes ∧ e.responseScope check_f0827efcffa1_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0827efcffa1_34.branch e = .yes ∧
    e.record check_f0827efcffa1_34.branch check_f0827efcffa1_34.response = .yes :=
  documented_iff check_f0827efcffa1_34 e
example : tests check_f0827efcffa1_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第三十五条（节选）　违反本条例规定，驾驶人在行驶的车辆内向外抛撒物品的，由公安机关交通管理部门处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c340d8a07de7_35 : Rule :=
  ⟨"违反本条例规定，驾驶人在行驶的车辆内向外抛撒物品的", "由公安机关交通管理部门处警告或者五十元罚款", .impose⟩
theorem rule_c340d8a07de7_35 (e : Evidence) :
    inspectCase check_c340d8a07de7_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c340d8a07de7_35.situation = .yes ∧ e.responseScope check_c340d8a07de7_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c340d8a07de7_35.branch e = .yes ∧
    e.record check_c340d8a07de7_35.branch check_c340d8a07de7_35.response = .yes :=
  documented_iff check_c340d8a07de7_35 e
example : tests check_c340d8a07de7_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六十四条（节选）　违反本条例规定，构成强买强卖商品，强迫他人提供服务或者强迫他人接受服务等违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c815a808ddc9_64 : Rule :=
  ⟨"违反本条例规定，构成强买强卖商品，强迫他人提供服务或者强迫他人接受服务等违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚", .impose⟩
theorem rule_c815a808ddc9_64 (e : Evidence) :
    inspectCase check_c815a808ddc9_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c815a808ddc9_64.situation = .yes ∧ e.responseScope check_c815a808ddc9_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c815a808ddc9_64.branch e = .yes ∧
    e.record check_c815a808ddc9_64.branch check_c815a808ddc9_64.response = .yes :=
  documented_iff check_c815a808ddc9_64 e
example : tests check_c815a808ddc9_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第三十五条（节选）　违反本条例第二十六条第二项规定，非法采伐沿海防护林林木的，由市、县（区）林业行政主管部门依据《中华人民共和国森林法》等有关法律、法规规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ca4279ab4aa8_35 : Rule :=
  ⟨"违反本条例第二十六条第二项规定，非法采伐沿海防护林林木的", "由市、县（区）林业行政主管部门依据《中华人民共和国森林法》等有关法律、法规规定进行处罚", .impose⟩
theorem rule_ca4279ab4aa8_35 (e : Evidence) :
    inspectCase check_ca4279ab4aa8_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca4279ab4aa8_35.situation = .yes ∧ e.responseScope check_ca4279ab4aa8_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca4279ab4aa8_35.branch e = .yes ∧
    e.record check_ca4279ab4aa8_35.branch check_ca4279ab4aa8_35.response = .yes :=
  documented_iff check_ca4279ab4aa8_35 e
example : tests check_ca4279ab4aa8_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第三十六条（节选）　违反本条例第二十八条规定，造成沿海防护林火灾的，由市、县（区）林业行政主管部门依据《森林防火条例》等有关法律、法规规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ca4279ab4aa8_36 : Rule :=
  ⟨"违反本条例第二十八条规定，造成沿海防护林火灾的", "由市、县（区）林业行政主管部门依据《森林防火条例》等有关法律、法规规定进行处罚", .impose⟩
theorem rule_ca4279ab4aa8_36 (e : Evidence) :
    inspectCase check_ca4279ab4aa8_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca4279ab4aa8_36.situation = .yes ∧ e.responseScope check_ca4279ab4aa8_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca4279ab4aa8_36.branch e = .yes ∧
    e.record check_ca4279ab4aa8_36.branch check_ca4279ab4aa8_36.response = .yes :=
  documented_iff check_ca4279ab4aa8_36 e
example : tests check_ca4279ab4aa8_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第三十八条（节选）　违反本条例第二十九条规定，在海水浴场内违规举办大型群众性活动的，由县、区人民政府海水浴场主管部门会同公安机关、旅游和文化广电等部门依照《大型群众性活动安全管理条例》《营业性演出管理条例》等法规的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_89e5066661fc_38 : Rule :=
  ⟨"违反本条例第二十九条规定，在海水浴场内违规举办大型群众性活动的", "由县、区人民政府海水浴场主管部门会同公安机关、旅游和文化广电等部门依照《大型群众性活动安全管理条例》《营业性演出管理条例》等法规的有关规定处理", .refer⟩
theorem rule_89e5066661fc_38 (e : Evidence) :
    inspectCase check_89e5066661fc_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89e5066661fc_38.situation = .yes ∧ e.responseScope check_89e5066661fc_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89e5066661fc_38.branch e = .yes ∧
    e.record check_89e5066661fc_38.branch check_89e5066661fc_38.response = .yes :=
  documented_iff check_89e5066661fc_38 e
example : tests check_89e5066661fc_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三十条（节选）　违反本条例规定，擅自在依法划定的电力设施保护区内修建建筑物、构筑物或者种植植物、堆放物品，危及电力设施安全的，依据《中华人民共和国电力法》《中华人民共和国城乡规划法》《电力设施保护条例》等有关法律、法规规定予以处罚，必要时，依法强制拆除、砍伐或者清除。
明示条件分句·处理依据转引核对
-/
def check_c52397c7c526_30 : Rule :=
  ⟨"违反本条例规定，擅自在依法划定的电力设施保护区内修建建筑物、构筑物或者种植植物、堆放物品，危及电力设施安全的", "依据《中华人民共和国电力法》《中华人民共和国城乡规划法》《电力设施保护条例》等有关法律、法规规定予以处罚，必要时，依法强制拆除、砍伐或者清除", .refer⟩
theorem rule_c52397c7c526_30 (e : Evidence) :
    inspectCase check_c52397c7c526_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c52397c7c526_30.situation = .yes ∧ e.responseScope check_c52397c7c526_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c52397c7c526_30.branch e = .yes ∧
    e.record check_c52397c7c526_30.branch check_c52397c7c526_30.response = .yes :=
  documented_iff check_c52397c7c526_30 e
example : tests check_c52397c7c526_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十六条（节选）　违反本条例第十三条规定，在酿酒葡萄种植过程中违法违规使用农业投入品的，由市、县（区）农业农村行政主管部门依照《中华人民共和国农产品质量安全法》、国务院《农药管理条例》等法律法规规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f0eaa9326ff2_26 : Rule :=
  ⟨"违反本条例第十三条规定，在酿酒葡萄种植过程中违法违规使用农业投入品的", "由市、县（区）农业农村行政主管部门依照《中华人民共和国农产品质量安全法》、国务院《农药管理条例》等法律法规规定处罚", .impose⟩
theorem rule_f0eaa9326ff2_26 (e : Evidence) :
    inspectCase check_f0eaa9326ff2_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0eaa9326ff2_26.situation = .yes ∧ e.responseScope check_f0eaa9326ff2_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0eaa9326ff2_26.branch e = .yes ∧
    e.record check_f0eaa9326ff2_26.branch check_f0eaa9326ff2_26.response = .yes :=
  documented_iff check_f0eaa9326ff2_26 e
example : tests check_f0eaa9326ff2_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
