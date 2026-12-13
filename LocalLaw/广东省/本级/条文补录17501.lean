import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四十八条（节选）　农村公路建设和养护资金的来源包括下列形式：（一）各级人民政府安排的财政资金；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_03304b9e1c24_48 : Rule :=
  ⟨"农村公路建设和养护资金的来源包括下列形式", .includeItem, ["各级人民政府安排的财政资金"]⟩
theorem rule_03304b9e1c24_48 (e : Evidence) :
    review check_03304b9e1c24_48 1 e = positive check_03304b9e1c24_48.mode ↔
    e.scope check_03304b9e1c24_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_03304b9e1c24_48 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_03304b9e1c24_48 1 e
set_option maxRecDepth 4096 in
example : tests check_03304b9e1c24_48 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_03304b9e1c24_48 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三十一条（节选）　禁止下列污染环境的行为：（一）露天焚烧沥青、油毡、橡胶、轮胎、塑料、皮革、电线电缆、电子废物以及其他产生有毒有害烟尘和恶臭气体的物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1a1749b365d1_31 : Rule :=
  ⟨"禁止下列污染环境的行为", .ban, ["露天焚烧沥青、油毡、橡胶、轮胎、塑料、皮革、电线电缆、电子废物以及其他产生有毒有害烟尘和恶臭气体的物质"]⟩
theorem rule_1a1749b365d1_31 (e : Evidence) :
    review check_1a1749b365d1_31 1 e = positive check_1a1749b365d1_31.mode ↔
    e.scope check_1a1749b365d1_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a1749b365d1_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1a1749b365d1_31 1 e
set_option maxRecDepth 4096 in
example : tests check_1a1749b365d1_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1a1749b365d1_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十二条（节选）　生产经营单位分管安全生产工作的负责人应当履行下列安全生产职责：（一）指导制定本条例第十条规定的安全生产制度并指导组织实施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_030df7071791_12 : Rule :=
  ⟨"生产经营单位分管安全生产工作的负责人应当履行下列安全生产职责", .duty, ["指导制定本条例第十条规定的安全生产制度并指导组织实施"]⟩
theorem rule_030df7071791_12 (e : Evidence) :
    review check_030df7071791_12 1 e = positive check_030df7071791_12.mode ↔
    e.scope check_030df7071791_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_030df7071791_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_030df7071791_12 1 e
set_option maxRecDepth 4096 in
example : tests check_030df7071791_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_030df7071791_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十七条（节选）　生产经营单位的生产经营场所应当符合以下要求：（一）整洁通风，消防通道、安全出口符合紧急疏散、救援要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_030df7071791_27 : Rule :=
  ⟨"生产经营单位的生产经营场所应当符合以下要求", .duty, ["整洁通风，消防通道、安全出口符合紧急疏散、救援要求"]⟩
theorem rule_030df7071791_27 (e : Evidence) :
    review check_030df7071791_27 1 e = positive check_030df7071791_27.mode ↔
    e.scope check_030df7071791_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_030df7071791_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_030df7071791_27 1 e
set_option maxRecDepth 4096 in
example : tests check_030df7071791_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_030df7071791_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第二十一条（节选）　封山育林期间，禁止任何单位或者个人在封山育林区从事下列活动：（一）非抚育性修枝、采种、采脂、掘根、剥树皮及其他毁林活动；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5507fd7bc510_21 : Rule :=
  ⟨"封山育林期间，禁止任何单位或者个人在封山育林区从事下列活动", .ban, ["非抚育性修枝、采种、采脂、掘根、剥树皮及其他毁林活动"]⟩
theorem rule_5507fd7bc510_21 (e : Evidence) :
    review check_5507fd7bc510_21 1 e = positive check_5507fd7bc510_21.mode ↔
    e.scope check_5507fd7bc510_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5507fd7bc510_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5507fd7bc510_21 1 e
set_option maxRecDepth 4096 in
example : tests check_5507fd7bc510_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5507fd7bc510_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十七条（节选）　在维护医疗秩序方面，自觉遵守下列规定：（一）遵守医疗机构有关就诊、治疗、检查的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_74e9b18dd9da_17 : Rule :=
  ⟨"在维护医疗秩序方面，自觉遵守下列规定", .standard, ["遵守医疗机构有关就诊、治疗、检查的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静"]⟩
theorem rule_74e9b18dd9da_17 (e : Evidence) :
    review check_74e9b18dd9da_17 1 e = positive check_74e9b18dd9da_17.mode ↔
    e.scope check_74e9b18dd9da_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_74e9b18dd9da_17 1 e
set_option maxRecDepth 4096 in
example : tests check_74e9b18dd9da_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_74e9b18dd9da_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十一条（节选）　在文明饲养宠物方面，自觉遵守下列规定：（一）管理好所养宠物，避免干扰他人正常生活；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_74e9b18dd9da_21 : Rule :=
  ⟨"在文明饲养宠物方面，自觉遵守下列规定", .standard, ["管理好所养宠物，避免干扰他人正常生活"]⟩
theorem rule_74e9b18dd9da_21 (e : Evidence) :
    review check_74e9b18dd9da_21 1 e = positive check_74e9b18dd9da_21.mode ↔
    e.scope check_74e9b18dd9da_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_74e9b18dd9da_21 1 e
set_option maxRecDepth 4096 in
example : tests check_74e9b18dd9da_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_74e9b18dd9da_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十三条（节选）　在弘扬社会正气方面，支持和鼓励下列文明行为：（一）参加抢险救灾救人、依法制止违法犯罪等见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_74e9b18dd9da_23 : Rule :=
  ⟨"在弘扬社会正气方面，支持和鼓励下列文明行为", .support, ["参加抢险救灾救人、依法制止违法犯罪等见义勇为行为"]⟩
theorem rule_74e9b18dd9da_23 (e : Evidence) :
    review check_74e9b18dd9da_23 1 e = positive check_74e9b18dd9da_23.mode ↔
    e.scope check_74e9b18dd9da_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_74e9b18dd9da_23 1 e
set_option maxRecDepth 4096 in
example : tests check_74e9b18dd9da_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_74e9b18dd9da_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第四十条（节选）　违反本条例，有下列行为之一的，由县级以上档案行政管理部门责令限期改正；情节严重的，由主管部门或者有关单位对有关责任人员给予处分：（一）应当经批准设置而未经批准擅自设置档案馆的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a0809deadbb0_40 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由县级以上档案行政管理部门责令限期改正；情节严重的，由主管部门或者有关单位对有关责任人员给予处分", .includeItem, ["应当经批准设置而未经批准擅自设置档案馆的"]⟩
theorem rule_a0809deadbb0_40 (e : Evidence) :
    review check_a0809deadbb0_40 1 e = positive check_a0809deadbb0_40.mode ↔
    e.scope check_a0809deadbb0_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0809deadbb0_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a0809deadbb0_40 1 e
set_option maxRecDepth 4096 in
example : tests check_a0809deadbb0_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a0809deadbb0_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第二条（节选）　本条例适用于本省行政区域内下列民用核设施的核事故预防、应急及其管理：（一）核电厂、核热电厂、核供汽供热厂等核动力厂及装置；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c7da45bb7b2d_2 : Rule :=
  ⟨"本条例适用于本省行政区域内下列民用核设施的核事故预防、应急及其管理", .includeItem, ["核电厂、核热电厂、核供汽供热厂等核动力厂及装置"]⟩
theorem rule_c7da45bb7b2d_2 (e : Evidence) :
    review check_c7da45bb7b2d_2 1 e = positive check_c7da45bb7b2d_2.mode ↔
    e.scope check_c7da45bb7b2d_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7da45bb7b2d_2 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c7da45bb7b2d_2 1 e
set_option maxRecDepth 4096 in
example : tests check_c7da45bb7b2d_2 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c7da45bb7b2d_2 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第六十八条（节选）　违反本条例有关规定，特种设备安全监督管理部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）发现已经依法取得许可的单位和个人不再符合许可条件而不责令改正或者撤销其原许可的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ecbb29321be5_68 : Rule :=
  ⟨"违反本条例有关规定，特种设备安全监督管理部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分", .includeItem, ["发现已经依法取得许可的单位和个人不再符合许可条件而不责令改正或者撤销其原许可的"]⟩
theorem rule_ecbb29321be5_68 (e : Evidence) :
    review check_ecbb29321be5_68 1 e = positive check_ecbb29321be5_68.mode ↔
    e.scope check_ecbb29321be5_68.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ecbb29321be5_68 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ecbb29321be5_68 1 e
set_option maxRecDepth 4096 in
example : tests check_ecbb29321be5_68 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ecbb29321be5_68 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十九条（节选）　第二级以上计算机信息系统的运营、使用单位应当采取下列安全保护技术措施：（一）系统重要部分的冗余或者备份措施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ff0f08617738_19 : Rule :=
  ⟨"第二级以上计算机信息系统的运营、使用单位应当采取下列安全保护技术措施", .duty, ["系统重要部分的冗余或者备份措施"]⟩
theorem rule_ff0f08617738_19 (e : Evidence) :
    review check_ff0f08617738_19 1 e = positive check_ff0f08617738_19.mode ↔
    e.scope check_ff0f08617738_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff0f08617738_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ff0f08617738_19 1 e
set_option maxRecDepth 4096 in
example : tests check_ff0f08617738_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ff0f08617738_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第三十七条（节选）　地震应急避难场所应当符合国家有关标准，启用时应当配置以下基本设施：（一）应急篷宿区设施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb38f7e91d65_37 : Rule :=
  ⟨"地震应急避难场所应当符合国家有关标准，启用时应当配置以下基本设施", .duty, ["应急篷宿区设施"]⟩
theorem rule_eb38f7e91d65_37 (e : Evidence) :
    review check_eb38f7e91d65_37 1 e = positive check_eb38f7e91d65_37.mode ↔
    e.scope check_eb38f7e91d65_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb38f7e91d65_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb38f7e91d65_37 1 e
set_option maxRecDepth 4096 in
example : tests check_eb38f7e91d65_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb38f7e91d65_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十条（节选）　未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟，下同）、饮酒；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f20e1015ece9_30 : Rule :=
  ⟨"未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为", .includeItem, ["吸烟（含电子烟，下同）、饮酒"]⟩
theorem rule_f20e1015ece9_30 (e : Evidence) :
    review check_f20e1015ece9_30 1 e = positive check_f20e1015ece9_30.mode ↔
    e.scope check_f20e1015ece9_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f20e1015ece9_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f20e1015ece9_30 1 e
set_option maxRecDepth 4096 in
example : tests check_f20e1015ece9_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f20e1015ece9_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十一条（节选）　未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f20e1015ece9_41 : Rule :=
  ⟨"未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_f20e1015ece9_41 (e : Evidence) :
    review check_f20e1015ece9_41 1 e = positive check_f20e1015ece9_41.mode ↔
    e.scope check_f20e1015ece9_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f20e1015ece9_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f20e1015ece9_41 1 e
set_option maxRecDepth 4096 in
example : tests check_f20e1015ece9_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f20e1015ece9_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
