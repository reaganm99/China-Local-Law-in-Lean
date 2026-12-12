import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十二条（节选）　市、县（市）区人民政府应当逐步建立统一、公开的信用信息平台，
办理程度核对
-/
def check_ff2f8f34ec24_22 : Rule := ⟨"市、县（市）区人民政府", .quality, "逐步", "建立统一、公开的信用信息平台"⟩
theorem rule_ff2f8f34ec24_22 (e : Evidence) :
    review check_ff2f8f34ec24_22 e = .met ↔ fulfilled check_ff2f8f34ec24_22 e :=
  met_iff check_ff2f8f34ec24_22 e
example : tests check_ff2f8f34ec24_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十条（节选）　市、县（市）区人民政府有关部门应当按照规定实行现场检查，
行动与明示依据核对
-/
def check_b99e924cb398_40 : Rule := ⟨"市、县（市）区人民政府有关部门", .reference, "按照规定", "实行现场检查"⟩
theorem rule_b99e924cb398_40 (e : Evidence) :
    review check_b99e924cb398_40 e = .met ↔ fulfilled check_b99e924cb398_40 e :=
  met_iff check_b99e924cb398_40 e
example : tests check_b99e924cb398_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第二十四条（节选）　公共资源交易项目应当依法实行投标担保和履约担保。
行动合法性核对
-/
def check_8d9ba4f5e1fb_24 : Rule := ⟨"公共资源交易项目", .lawful, "依法", "实行投标担保和履约担保"⟩
theorem rule_8d9ba4f5e1fb_24 (e : Evidence) :
    review check_8d9ba4f5e1fb_24 e = .met ↔ fulfilled check_8d9ba4f5e1fb_24 e :=
  met_iff check_8d9ba4f5e1fb_24 e
example : tests check_8d9ba4f5e1fb_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十八条（节选）　自然资源和规划部门、公园主管部门，应当依法做好公园设计方案的审查工作，
行动合法性核对
-/
def check_d615cb1ded8d_18 : Rule := ⟨"自然资源和规划部门、公园主管部门，", .lawful, "依法", "做好公园设计方案的审查工作"⟩
theorem rule_d615cb1ded8d_18 (e : Evidence) :
    review check_d615cb1ded8d_18 e = .met ↔ fulfilled check_d615cb1ded8d_18 e :=
  met_iff check_d615cb1ded8d_18 e
example : tests check_d615cb1ded8d_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第六条（节选）　市、县（市）自然资源和规划部门以及有关部门编制、修改国土空间规划、交通运输规划和相关规划，应当合理安排大型交通基础设施、工业集中区等与噪声敏感建筑物集中区域之间的布局，
办理程度核对
-/
def check_c18dfeedc321_6 : Rule := ⟨"市、县（市）自然资源和规划部门以及有关部门编制、修改国土空间规划、交通运输规划和相关规划，", .quality, "合理", "安排大型交通基础设施、工业集中区等与噪声敏感建筑物集中区域之间的布局"⟩
theorem rule_c18dfeedc321_6 (e : Evidence) :
    review check_c18dfeedc321_6 e = .met ↔ fulfilled check_c18dfeedc321_6 e :=
  met_iff check_c18dfeedc321_6 e
example : tests check_c18dfeedc321_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四十四条（节选）　工业园区应当逐步实行噪声污染分区管理，
办理程度核对
-/
def check_c18dfeedc321_44 : Rule := ⟨"工业园区", .quality, "逐步", "实行噪声污染分区管理"⟩
theorem rule_c18dfeedc321_44 (e : Evidence) :
    review check_c18dfeedc321_44 e = .met ↔ fulfilled check_c18dfeedc321_44 e :=
  met_iff check_c18dfeedc321_44 e
example : tests check_c18dfeedc321_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第二十二条（节选）　工程建设单位在地下综合管廊安全保护范围内施工的，应当依法办理有关手续，
行动合法性核对
-/
def check_b6de4ce093af_22 : Rule := ⟨"工程建设单位在地下综合管廊安全保护范围内施工的，", .lawful, "依法", "办理有关手续"⟩
theorem rule_b6de4ce093af_22 (e : Evidence) :
    review check_b6de4ce093af_22 e = .met ↔ fulfilled check_b6de4ce093af_22 e :=
  met_iff check_b6de4ce093af_22 e
example : tests check_b6de4ce093af_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十九条（节选）　市、县（市）区网格化服务管理主管单位应当充分利用现有平台资源，
办理程度核对
-/
def check_82f0cc302c97_19 : Rule := ⟨"市、县（市）区网格化服务管理主管单位", .quality, "充分", "利用现有平台资源"⟩
theorem rule_82f0cc302c97_19 (e : Evidence) :
    review check_82f0cc302c97_19 e = .met ↔ fulfilled check_82f0cc302c97_19 e :=
  met_iff check_82f0cc302c97_19 e
example : tests check_82f0cc302c97_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十九条（节选）　用户应当妥善保护结算水表及其表箱，
办理程度核对
-/
def check_26073ceee461_49 : Rule := ⟨"用户", .quality, "妥善", "保护结算水表及其表箱"⟩
theorem rule_26073ceee461_49 (e : Evidence) :
    review check_26073ceee461_49 e = .met ↔ fulfilled check_26073ceee461_49 e :=
  met_iff check_26073ceee461_49 e
example : tests check_26073ceee461_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十七条（节选）　项目实施主体应当依法办理立项、备案、用地、规划、建设等手续推进项目实施。
行动合法性核对
-/
def check_efbf6f3cbffc_17 : Rule := ⟨"项目实施主体", .lawful, "依法", "办理立项、备案、用地、规划、建设等手续推进项目实施"⟩
theorem rule_efbf6f3cbffc_17 (e : Evidence) :
    review check_efbf6f3cbffc_17 e = .met ↔ fulfilled check_efbf6f3cbffc_17 e :=
  met_iff check_efbf6f3cbffc_17 e
example : tests check_efbf6f3cbffc_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第八条（节选）　计划用水户应当按照规定进行水平衡测试，
行动与明示依据核对
-/
def check_218386b4a27e_8 : Rule := ⟨"计划用水户", .reference, "按照规定", "进行水平衡测试"⟩
theorem rule_218386b4a27e_8 (e : Evidence) :
    review check_218386b4a27e_8 e = .met ↔ fulfilled check_218386b4a27e_8 e :=
  met_iff check_218386b4a27e_8 e
example : tests check_218386b4a27e_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十九条（节选）　供用热双方应当依法签订供用热合同，
行动合法性核对
-/
def check_ee7cbd50941c_19 : Rule := ⟨"供用热双方", .lawful, "依法", "签订供用热合同"⟩
theorem rule_ee7cbd50941c_19 (e : Evidence) :
    review check_ee7cbd50941c_19 e = .met ↔ fulfilled check_ee7cbd50941c_19 e :=
  met_iff check_ee7cbd50941c_19 e
example : tests check_ee7cbd50941c_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第二十三条（节选）　在正常天气状况下，满足供热设计规范标准和室内供热系统正常运行的条件，供热企业应当按照国家规定的标准保证居民冬季采暖、夏季供冷的室内温度。
行动与明示依据核对
-/
def check_ee7cbd50941c_23 : Rule := ⟨"在正常天气状况下，满足供热设计规范标准和室内供热系统正常运行的条件，供热企业", .reference, "按照国家规定的标准", "保证居民冬季采暖、夏季供冷的室内温度"⟩
theorem rule_ee7cbd50941c_23 (e : Evidence) :
    review check_ee7cbd50941c_23 e = .met ↔ fulfilled check_ee7cbd50941c_23 e :=
  met_iff check_ee7cbd50941c_23 e
example : tests check_ee7cbd50941c_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十五条（节选）　机动车、非道路移动机械的维修单位，应当按照国家有关技术标准进行维修。
行动与明示依据核对
-/
def check_efcd18cdaea5_25 : Rule := ⟨"机动车、非道路移动机械的维修单位，", .reference, "按照国家有关技术标准", "进行维修"⟩
theorem rule_efcd18cdaea5_25 (e : Evidence) :
    review check_efcd18cdaea5_25 e = .met ↔ fulfilled check_efcd18cdaea5_25 e :=
  met_iff check_efcd18cdaea5_25 e
example : tests check_efcd18cdaea5_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十四条（节选）　市、县（市）区人民政府应当优先推进社区坡道、扶手、电梯等与老年人日常生活密切相关的公共服务设施的无障碍规划、建设、改造、维护和监管。
行动优先性核对
-/
def check_de787ca0874e_24 : Rule := ⟨"市、县（市）区人民政府", .priority, "优先", "推进社区坡道、扶手、电梯等与老年人日常生活密切相关的公共服务设施的无障碍规划、建设、改造、维护和监管"⟩
theorem rule_de787ca0874e_24 (e : Evidence) :
    review check_de787ca0874e_24 e = .met ↔ fulfilled check_de787ca0874e_24 e :=
  met_iff check_de787ca0874e_24 e
example : tests check_de787ca0874e_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十五条（节选）　市、县（市）区人民政府应当按照规定建立基本养老服务清单。
行动与明示依据核对
-/
def check_de787ca0874e_25 : Rule := ⟨"市、县（市）区人民政府", .reference, "按照规定", "建立基本养老服务清单"⟩
theorem rule_de787ca0874e_25 (e : Evidence) :
    review check_de787ca0874e_25 e = .met ↔ fulfilled check_de787ca0874e_25 e :=
  met_iff check_de787ca0874e_25 e
example : tests check_de787ca0874e_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十九条（节选）　文物调查、勘探活动以及考古发掘应当依法履行报批手续，
行动合法性核对
-/
def check_c88ce677dfa7_19 : Rule := ⟨"文物调查、勘探活动以及考古发掘", .lawful, "依法", "履行报批手续"⟩
theorem rule_c88ce677dfa7_19 (e : Evidence) :
    review check_c88ce677dfa7_19 e = .met ↔ fulfilled check_c88ce677dfa7_19 e :=
  met_iff check_c88ce677dfa7_19 e
example : tests check_c88ce677dfa7_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十四条（节选）　文物藏品的调拨、交换、借用，应当依法履行报批手续。
行动合法性核对
-/
def check_c88ce677dfa7_24 : Rule := ⟨"文物藏品的调拨、交换、借用，", .lawful, "依法", "履行报批手续"⟩
theorem rule_c88ce677dfa7_24 (e : Evidence) :
    review check_c88ce677dfa7_24 e = .met ↔ fulfilled check_c88ce677dfa7_24 e :=
  met_iff check_c88ce677dfa7_24 e
example : tests check_c88ce677dfa7_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十条（节选）　遇恶劣天气、道路施工、大型活动等情形，道路测试、示范应用主体应当按照规定对运行路线、时间等作出相应调整。
行动与明示依据核对
-/
def check_58d4255729b2_20 : Rule := ⟨"遇恶劣天气、道路施工、大型活动等情形，道路测试、示范应用主体", .reference, "按照规定", "对运行路线、时间等作出相应调整"⟩
theorem rule_58d4255729b2_20 (e : Evidence) :
    review check_58d4255729b2_20 e = .met ↔ fulfilled check_58d4255729b2_20 e :=
  met_iff check_58d4255729b2_20 e
example : tests check_58d4255729b2_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四条（节选）　开发区和各类工业园区管理机构应当按照市、县（市）区、乡镇人民政府的要求做好本辖区水环境保护工作。
行动与明示依据核对
-/
def check_9dc5c5065217_4 : Rule := ⟨"开发区和各类工业园区管理机构", .reference, "按照市、县（市）区、乡镇人民政府的要求", "做好本辖区水环境保护工作"⟩
theorem rule_9dc5c5065217_4 (e : Evidence) :
    review check_9dc5c5065217_4 e = .met ↔ fulfilled check_9dc5c5065217_4 e :=
  met_iff check_9dc5c5065217_4 e
example : tests check_9dc5c5065217_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第八条（节选）　跨市河道，市、县（市）区水行政主管部门应当按照规定做好相关管理工作。
行动与明示依据核对
-/
def check_537a7c9d3a5a_8 : Rule := ⟨"跨市河道，市、县（市）区水行政主管部门", .reference, "按照规定", "做好相关管理工作"⟩
theorem rule_537a7c9d3a5a_8 (e : Evidence) :
    review check_537a7c9d3a5a_8 e = .met ↔ fulfilled check_537a7c9d3a5a_8 e :=
  met_iff check_537a7c9d3a5a_8 e
example : tests check_537a7c9d3a5a_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十九条（节选）　机关、团体、企业、事业等单位的消防安全信用情况应当依法纳入信用信息共享平台，
行动合法性核对
-/
def check_d236f17a97c9_39 : Rule := ⟨"机关、团体、企业、事业等单位的消防安全信用情况", .lawful, "依法", "纳入信用信息共享平台"⟩
theorem rule_d236f17a97c9_39 (e : Evidence) :
    review check_d236f17a97c9_39 e = .met ↔ fulfilled check_d236f17a97c9_39 e :=
  met_iff check_d236f17a97c9_39 e
example : tests check_d236f17a97c9_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第三条（节选）　国家机关、社会团体、企业事业组织和个体工商户，以及本市在市外、境外设立的企业事业组织等统计调查对象应当依法提供真实有据的统计资料，
行动合法性核对
-/
def check_5a98621ecafb_3 : Rule := ⟨"国家机关、社会团体、企业事业组织和个体工商户，以及本市在市外、境外设立的企业事业组织等统计调查对象", .lawful, "依法", "提供真实有据的统计资料"⟩
theorem rule_5a98621ecafb_3 (e : Evidence) :
    review check_5a98621ecafb_3 e = .met ↔ fulfilled check_5a98621ecafb_3 e :=
  met_iff check_5a98621ecafb_3 e
example : tests check_5a98621ecafb_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十条（节选）　城镇总体规划确定的城镇建设用地范围内新建民用建筑应当按照一星级以上绿色建筑标准进行建设。
行动与明示依据核对
-/
def check_70211215ceab_10 : Rule := ⟨"城镇总体规划确定的城镇建设用地范围内新建民用建筑", .reference, "按照一星级以上绿色建筑标准", "进行建设"⟩
theorem rule_70211215ceab_10 (e : Evidence) :
    review check_70211215ceab_10 e = .met ↔ fulfilled check_70211215ceab_10 e :=
  met_iff check_70211215ceab_10 e
example : tests check_70211215ceab_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十二条（节选）　市人民政府城乡建设行政主管部门应当积极推广绿色建筑适用技术，
办理程度核对
-/
def check_70211215ceab_32 : Rule := ⟨"市人民政府城乡建设行政主管部门", .quality, "积极", "推广绿色建筑适用技术"⟩
theorem rule_70211215ceab_32 (e : Evidence) :
    review check_70211215ceab_32 e = .met ↔ fulfilled check_70211215ceab_32 e :=
  met_iff check_70211215ceab_32 e
example : tests check_70211215ceab_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十七条（节选）　市、县（市）人民政府应当依法组织地震活动断层探测，
行动合法性核对
-/
def check_4c977261ece8_17 : Rule := ⟨"市、县（市）人民政府", .lawful, "依法", "组织地震活动断层探测"⟩
theorem rule_4c977261ece8_17 (e : Evidence) :
    review check_4c977261ece8_17 e = .met ↔ fulfilled check_4c977261ece8_17 e :=
  met_iff check_4c977261ece8_17 e
example : tests check_4c977261ece8_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十四条（节选）　市、县（市）区卫生健康部门应当依法加强城乡饮用水卫生监测和卫生监督管理。
行动合法性核对
-/
def check_a377b3df02c0_24 : Rule := ⟨"市、县（市）区卫生健康部门", .lawful, "依法", "加强城乡饮用水卫生监测和卫生监督管理"⟩
theorem rule_a377b3df02c0_24 (e : Evidence) :
    review check_a377b3df02c0_24 e = .met ↔ fulfilled check_a377b3df02c0_24 e :=
  met_iff check_a377b3df02c0_24 e
example : tests check_a377b3df02c0_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
