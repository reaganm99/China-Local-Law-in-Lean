import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二条（节选）　法律、法规对森林资源、城市公园、古树名木有规定的，适用其规定。
另有规定援引核对
-/
def check_141d63126827_2 : Rule :=
  ⟨"", "法律、法规对森林资源、城市公园、古树名木有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_141d63126827_2 (e : Evidence) :
    review check_141d63126827_2 e = branch check_141d63126827_2 ↔ matched check_141d63126827_2 e :=
  branch_iff check_141d63126827_2 e
example : tests check_141d63126827_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十三条（节选）　当事人就调解协议的履行或者调解协议的内容、效力发生争议的，可以依法向人民法院提起诉讼，但法律另有规定的除外。
另有规定例外核对
-/
def check_a15f76180be2_33 : Rule :=
  ⟨"当事人就调解协议的履行或者调解协议的内容、效力发生争议的，可以依法向人民法院提起诉讼，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_a15f76180be2_33 (e : Evidence) :
    review check_a15f76180be2_33 e = branch check_a15f76180be2_33 ↔ matched check_a15f76180be2_33 e :=
  branch_iff check_a15f76180be2_33 e
example : tests check_a15f76180be2_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十九条（节选）　法律、法规对旧城风貌区和文物保护单位使用墙体材料另有规定的，从其规定。
另有规定援引核对
-/
def check_72b048b017f6_29 : Rule :=
  ⟨"", "法律、法规对旧城风貌区和文物保护单位使用墙体材料另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_72b048b017f6_29 (e : Evidence) :
    review check_72b048b017f6_29 e = branch check_72b048b017f6_29 ↔ matched check_72b048b017f6_29 e :=
  branch_iff check_72b048b017f6_29 e
example : tests check_72b048b017f6_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第五十四条（节选）　违反本条例规定，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_8ae7d6606ffe_54 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_8ae7d6606ffe_54 (e : Evidence) :
    review check_8ae7d6606ffe_54 e = branch check_8ae7d6606ffe_54 ↔ matched check_8ae7d6606ffe_54 e :=
  branch_iff check_8ae7d6606ffe_54 e
example : tests check_8ae7d6606ffe_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_319b0441d5e1_35 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_319b0441d5e1_35 (e : Evidence) :
    review check_319b0441d5e1_35 e = branch check_319b0441d5e1_35 ↔ matched check_319b0441d5e1_35 e :=
  branch_iff check_319b0441d5e1_35 e
example : tests check_319b0441d5e1_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十八条（节选）　共用部位、共用设施设备的维修、更新、改造，由全体业主共同承担，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e20e554c4e88_58 : Rule :=
  ⟨"共用部位、共用设施设备的维修、更新、改造，由全体业主共同承担，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e20e554c4e88_58 (e : Evidence) :
    review check_e20e554c4e88_58 e = branch check_e20e554c4e88_58 ↔ matched check_e20e554c4e88_58 e :=
  branch_iff check_e20e554c4e88_58 e
example : tests check_e20e554c4e88_58 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有处理规定的，从其规定；
另有规定援引核对
-/
def check_61745e5b11f8_46 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_61745e5b11f8_46 (e : Evidence) :
    review check_61745e5b11f8_46 e = branch check_61745e5b11f8_46 ↔ matched check_61745e5b11f8_46 e :=
  branch_iff check_61745e5b11f8_46 e
example : tests check_61745e5b11f8_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十四条（节选）　对违反本条例的行为，法律、法规已有处理规定的，适用其规定。
另有规定援引核对
-/
def check_1de8a7f27c28_34 : Rule :=
  ⟨"对违反本条例的行为，", "法律、法规已有处理规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_1de8a7f27c28_34 (e : Evidence) :
    review check_1de8a7f27c28_34 e = branch check_1de8a7f27c28_34 ↔ matched check_1de8a7f27c28_34 e :=
  branch_iff check_1de8a7f27c28_34 e
example : tests check_1de8a7f27c28_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十二条（节选）　违反本条例规定，法律、法规已有处罚规定的，适用其规定；
另有规定援引核对
-/
def check_be3d90d59304_32 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_be3d90d59304_32 (e : Evidence) :
    review check_be3d90d59304_32 e = branch check_be3d90d59304_32 ↔ matched check_be3d90d59304_32 e :=
  branch_iff check_be3d90d59304_32 e
example : tests check_be3d90d59304_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十七条（节选）　违反本条例的行为，法律、法规已有处理规定的，依照其规定。
另有规定援引核对
-/
def check_4d444733aee1_37 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规已有处理规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_4d444733aee1_37 (e : Evidence) :
    review check_4d444733aee1_37 e = branch check_4d444733aee1_37 ↔ matched check_4d444733aee1_37 e :=
  branch_iff check_4d444733aee1_37 e
example : tests check_4d444733aee1_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十条（节选）　在开发区投资的外商和国外技职人员，携带进口安家物品和自用的交通工具（限合理数量），经海关核准，免征关税、增值税和消费税，国家另有规定的除外。
另有规定例外核对
-/
def check_159c8e3f5e67_30 : Rule :=
  ⟨"在开发区投资的外商和国外技职人员，携带进口安家物品和自用的交通工具（限合理数量），经海关核准，免征关税、增值税和消费税，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_159c8e3f5e67_30 (e : Evidence) :
    review check_159c8e3f5e67_30 e = branch check_159c8e3f5e67_30 ↔ matched check_159c8e3f5e67_30 e :=
  branch_iff check_159c8e3f5e67_30 e
example : tests check_159c8e3f5e67_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
