import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十条（节选）　市、相关县（市）、区人民政府应当采取下列措施，加强北山生态环境的修复治理：（一）对废弃矿山、开山采石点进行摸底调查，因地制宜进行修复治理；（二）加强宜林荒山荒地造林绿化，提倡、鼓励单位和个人在指定区域种植纪念树，营造纪念林；（三）加强涉及北山生态环境保护专项资金的统筹使用和管理，开展矿山地质环境治理、森林植被恢复、水土保持、土地复垦等方面综合治理，提高资金使用效率；（四）制定北山生态环境保护修复治理优惠政策，鼓励社会资本参与生态环境修复治理。
按项核对办理要求
-/
def check_1083206f7556_30 : Rule :=
  ⟨"市、相关县（市）、区人民政府应当采取下列措施，加强北山生态环境的修复治理：", .duty, ["对废弃矿山、开山采石点进行摸底调查，因地制宜进行修复治理", "加强宜林荒山荒地造林绿化，提倡、鼓励单位和个人在指定区域种植纪念树，营造纪念林", "加强涉及北山生态环境保护专项资金的统筹使用和管理，开展矿山地质环境治理、森林植被恢复、水土保持、土地复垦等方面综合治理，提高资金使用效率", "制定北山生态环境保护修复治理优惠政策，鼓励社会资本参与生态环境修复治理"]⟩
theorem rule_1083206f7556_30 (i : Nat) (e : Evidence) :
    review check_1083206f7556_30 i e = positive check_1083206f7556_30.mode ↔
    e.scope check_1083206f7556_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1083206f7556_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1083206f7556_30 i e
example : tests check_1083206f7556_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十一条（节选）　国土空间总体规划应当按照下列规定组织编制、审批：（一）市国土空间总体规划由市人民政府组织编制，经市人民代表大会常务委员会审议后，报省人民政府审批；（二）县（市）国土空间总体规划由县（市）人民政府组织编制，经县（市）人民代表大会常务委员会审议、市人民政府审查同意后，报省人民政府审批；（三）乡镇国土空间规划由乡镇人民政府组织编制，经乡镇人民代表大会审议、县（市）人民政府审查同意后，报市人民政府审批；（四）相邻多个乡镇可以由其共同的上一级人民政府组织编制片区（乡镇级）国土空间规划，经共同的上一级人民代表大会常务委员会审议后，报市人民政府审批。
按项核对办理要求
-/
def check_ad3f4c51018f_11 : Rule :=
  ⟨"国土空间总体规划应当按照下列规定组织编制、审批：", .duty, ["市国土空间总体规划由市人民政府组织编制，经市人民代表大会常务委员会审议后，报省人民政府审批", "县（市）国土空间总体规划由县（市）人民政府组织编制，经县（市）人民代表大会常务委员会审议、市人民政府审查同意后，报省人民政府审批", "乡镇国土空间规划由乡镇人民政府组织编制，经乡镇人民代表大会审议、县（市）人民政府审查同意后，报市人民政府审批", "相邻多个乡镇可以由其共同的上一级人民政府组织编制片区（乡镇级）国土空间规划，经共同的上一级人民代表大会常务委员会审议后，报市人民政府审批"]⟩
theorem rule_ad3f4c51018f_11 (i : Nat) (e : Evidence) :
    review check_ad3f4c51018f_11 i e = positive check_ad3f4c51018f_11.mode ↔
    e.scope check_ad3f4c51018f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad3f4c51018f_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad3f4c51018f_11 i e
example : tests check_ad3f4c51018f_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十二条（节选）　详细规划应当按照下列规定组织编制、审批：（一）城镇开发边界内的详细规划，由市、县（市）自然资源和规划主管部门组织编制，报同级人民政府审批；（二）城镇开发边界外的村庄规划作为详细规划，由乡镇人民政府组织编制，经村民会议或者村民代表会议讨论同意后，报县（市）人民政府审批，其中市辖区内的村庄规划报市人民政府审批。
按项核对办理要求
-/
def check_ad3f4c51018f_12 : Rule :=
  ⟨"详细规划应当按照下列规定组织编制、审批：", .duty, ["城镇开发边界内的详细规划，由市、县（市）自然资源和规划主管部门组织编制，报同级人民政府审批", "城镇开发边界外的村庄规划作为详细规划，由乡镇人民政府组织编制，经村民会议或者村民代表会议讨论同意后，报县（市）人民政府审批，其中市辖区内的村庄规划报市人民政府审批"]⟩
theorem rule_ad3f4c51018f_12 (i : Nat) (e : Evidence) :
    review check_ad3f4c51018f_12 i e = positive check_ad3f4c51018f_12.mode ↔
    e.scope check_ad3f4c51018f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad3f4c51018f_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad3f4c51018f_12 i e
example : tests check_ad3f4c51018f_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十八条（节选）　在城镇开发边界内进行建筑物、构筑物、道路、管线和其他工程建设的，应当按照下列程序申请办理建设工程规划许可证：（一）建设单位或者个人持建设工程设计方案向自然资源和规划主管部门申请建设工程设计方案审查；（二）自然资源和规划主管部门对建设工程设计方案中涉及国土空间规划的内容，依据规划条件以及相关规定进行审查；（三）建设工程设计方案审查通过的，自然资源和规划主管部门依法核发建设工程规划许可证，并将审定的建设工程规划设计方案总平面图予以公布。
按项核对办理要求
-/
def check_ad3f4c51018f_28 : Rule :=
  ⟨"在城镇开发边界内进行建筑物、构筑物、道路、管线和其他工程建设的，应当按照下列程序申请办理建设工程规划许可证：", .duty, ["建设单位或者个人持建设工程设计方案向自然资源和规划主管部门申请建设工程设计方案审查", "自然资源和规划主管部门对建设工程设计方案中涉及国土空间规划的内容，依据规划条件以及相关规定进行审查", "建设工程设计方案审查通过的，自然资源和规划主管部门依法核发建设工程规划许可证，并将审定的建设工程规划设计方案总平面图予以公布"]⟩
theorem rule_ad3f4c51018f_28 (i : Nat) (e : Evidence) :
    review check_ad3f4c51018f_28 i e = positive check_ad3f4c51018f_28.mode ↔
    e.scope check_ad3f4c51018f_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad3f4c51018f_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad3f4c51018f_28 i e
example : tests check_ad3f4c51018f_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第九条（节选）　符合第七条规定的下列事项应当由市人民代表大会制定地方性法规：（一）本市特别重大事项；（二）规定市人民代表大会及其常务委员会立法程序的事项；（三）法律规定由市人民代表大会制定地方性法规的事项。
按项核对地方立法事项
-/
def check_2171a2ca3155_9 : Rule :=
  ⟨"符合第七条规定的下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大事项", "规定市人民代表大会及其常务委员会立法程序的事项", "法律规定由市人民代表大会制定地方性法规的事项"]⟩
theorem rule_2171a2ca3155_9 (i : Nat) (e : Evidence) :
    review check_2171a2ca3155_9 i e = positive check_2171a2ca3155_9.mode ↔
    e.scope check_2171a2ca3155_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2171a2ca3155_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2171a2ca3155_9 i e
example : tests check_2171a2ca3155_9 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第二十二条（节选）　管理责任人按照下列规定确定：（一）实行物业管理的居住小区，物业服务企业为管理责任人；（二）机关、企业事业单位、社会团体等单位的办公或者生产经营场所，本单位为管理责任人；（三）农贸市场、商场、宾馆、饭店等经营场所，其经营单位或者管理单位为管理责任人；（四）火车站、公共汽车始末站、停车场、广场、公园、公共绿地、公共厕所等公共场所，其管理单位为管理责任人；（五）建设工程的施工区域，其施工单位为管理责任人；（六）城市道路、公路及其附属设施，其清扫保洁单位为管理责任人。
按项核对办理规定
-/
def check_a155eacb85eb_22 : Rule :=
  ⟨"管理责任人按照下列规定确定：", .standard, ["实行物业管理的居住小区，物业服务企业为管理责任人", "机关、企业事业单位、社会团体等单位的办公或者生产经营场所，本单位为管理责任人", "农贸市场、商场、宾馆、饭店等经营场所，其经营单位或者管理单位为管理责任人", "火车站、公共汽车始末站、停车场、广场、公园、公共绿地、公共厕所等公共场所，其管理单位为管理责任人", "建设工程的施工区域，其施工单位为管理责任人", "城市道路、公路及其附属设施，其清扫保洁单位为管理责任人"]⟩
theorem rule_a155eacb85eb_22 (i : Nat) (e : Evidence) :
    review check_a155eacb85eb_22 i e = positive check_a155eacb85eb_22.mode ↔
    e.scope check_a155eacb85eb_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a155eacb85eb_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a155eacb85eb_22 i e
example : tests check_a155eacb85eb_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
