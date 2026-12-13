import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十五条（节选）　按照通关便利、安全高效原则，在自贸试验区实行下列便利措施：（一）在海关特殊监管区域实施仓储货物按状态分类监管，允许非保税货物以非报关方式进入海关特殊监管区域，与保税货物集拼、分拨后，实际离境出口或者出区返回境内；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47349151b751_25 : Rule :=
  ⟨"按照通关便利、安全高效原则，在自贸试验区实行下列便利措施", .includeItem, ["在海关特殊监管区域实施仓储货物按状态分类监管，允许非保税货物以非报关方式进入海关特殊监管区域，与保税货物集拼、分拨后，实际离境出口或者出区返回境内"]⟩
theorem rule_47349151b751_25 (e : Evidence) :
    review check_47349151b751_25 1 e = positive check_47349151b751_25.mode ↔
    e.scope check_47349151b751_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47349151b751_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47349151b751_25 1 e
set_option maxRecDepth 4096 in
example : tests check_47349151b751_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47349151b751_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第五十七条（节选）　县级以上人民政府对下列情形依据国家和本省有关规定给予表彰、奖励：（一）在中医药医疗、教育、科研、管理、文化传播以及促进中西医结合等方面成绩显著的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_43f39eac41b4_57 : Rule :=
  ⟨"县级以上人民政府对下列情形依据国家和本省有关规定给予表彰、奖励", .includeItem, ["在中医药医疗、教育、科研、管理、文化传播以及促进中西医结合等方面成绩显著的"]⟩
theorem rule_43f39eac41b4_57 (e : Evidence) :
    review check_43f39eac41b4_57 1 e = positive check_43f39eac41b4_57.mode ↔
    e.scope check_43f39eac41b4_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43f39eac41b4_57 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_43f39eac41b4_57 1 e
set_option maxRecDepth 4096 in
example : tests check_43f39eac41b4_57 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_43f39eac41b4_57 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第八十六条（节选）　本条例下列用语的含义：（一）养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、临终关怀等服务。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6c7ad6bbc85f_86 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、临终关怀等服务"]⟩
theorem rule_6c7ad6bbc85f_86 (e : Evidence) :
    review check_6c7ad6bbc85f_86 1 e = positive check_6c7ad6bbc85f_86.mode ↔
    e.scope check_6c7ad6bbc85f_86.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c7ad6bbc85f_86 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6c7ad6bbc85f_86 1 e
set_option maxRecDepth 4096 in
example : tests check_6c7ad6bbc85f_86 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6c7ad6bbc85f_86 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第二十条（节选）　任何单位和个人不得有下列损害历史文化名城的行为：（一）损坏或者拆毁保护规划确定保护的建筑物、构筑物及其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_053fc9e6f8cb_20 : Rule :=
  ⟨"任何单位和个人不得有下列损害历史文化名城的行为", .ban, ["损坏或者拆毁保护规划确定保护的建筑物、构筑物及其他设施"]⟩
theorem rule_053fc9e6f8cb_20 (e : Evidence) :
    review check_053fc9e6f8cb_20 1 e = positive check_053fc9e6f8cb_20.mode ↔
    e.scope check_053fc9e6f8cb_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_053fc9e6f8cb_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_053fc9e6f8cb_20 1 e
set_option maxRecDepth 4096 in
example : tests check_053fc9e6f8cb_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_053fc9e6f8cb_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十七条（节选）　有以下行为之一的，依照刑法的规定追究刑事责任：（一）携带危险品进站上车或者以非危险品品名托运危险品，导致发生重大事故的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0a94fb1f6351_37 : Rule :=
  ⟨"有以下行为之一的，依照刑法的规定追究刑事责任", .includeItem, ["携带危险品进站上车或者以非危险品品名托运危险品，导致发生重大事故的"]⟩
theorem rule_0a94fb1f6351_37 (e : Evidence) :
    review check_0a94fb1f6351_37 1 e = positive check_0a94fb1f6351_37.mode ↔
    e.scope check_0a94fb1f6351_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a94fb1f6351_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0a94fb1f6351_37 1 e
set_option maxRecDepth 4096 in
example : tests check_0a94fb1f6351_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0a94fb1f6351_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十二条（节选）　有下列情形之一的农产品，不得销售：（一）含有国家禁止使用的农业投入品及其他物质的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b94ffa642ef2_32 : Rule :=
  ⟨"有下列情形之一的农产品，不得销售", .includeItem, ["含有国家禁止使用的农业投入品及其他物质的"]⟩
theorem rule_b94ffa642ef2_32 (e : Evidence) :
    review check_b94ffa642ef2_32 1 e = positive check_b94ffa642ef2_32.mode ↔
    e.scope check_b94ffa642ef2_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b94ffa642ef2_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b94ffa642ef2_32 1 e
set_option maxRecDepth 4096 in
example : tests check_b94ffa642ef2_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b94ffa642ef2_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第四十七条（节选）　县级以上人民政府农产品质量安全监督管理部门、其他有关部门及其工作人员，在农产品质量安全管理工作中有下列行为之一的，由监察机关或者主管机关依法对主要负责人、直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）不履行监督检查职责或发现违法行为不予查处的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b94ffa642ef2_47 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监督管理部门、其他有关部门及其工作人员，在农产品质量安全管理工作中有下列行为之一的，由监察机关或者主管机关依法对主要负责人、直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["不履行监督检查职责或发现违法行为不予查处的"]⟩
theorem rule_b94ffa642ef2_47 (e : Evidence) :
    review check_b94ffa642ef2_47 1 e = positive check_b94ffa642ef2_47.mode ↔
    e.scope check_b94ffa642ef2_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b94ffa642ef2_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b94ffa642ef2_47 1 e
set_option maxRecDepth 4096 in
example : tests check_b94ffa642ef2_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b94ffa642ef2_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十四条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）不随意在建筑物、构筑物墙面、地面和其他公共设施上涂写、刻画、喷涂、粘贴；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ac54bbdeaf28_14 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定", .duty, ["不随意在建筑物、构筑物墙面、地面和其他公共设施上涂写、刻画、喷涂、粘贴"]⟩
theorem rule_ac54bbdeaf28_14 (e : Evidence) :
    review check_ac54bbdeaf28_14 1 e = positive check_ac54bbdeaf28_14.mode ↔
    e.scope check_ac54bbdeaf28_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac54bbdeaf28_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ac54bbdeaf28_14 1 e
set_option maxRecDepth 4096 in
example : tests check_ac54bbdeaf28_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ac54bbdeaf28_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十五条（节选）　公民应当保护生态环境，自觉遵守下列规定：（一）不在禁止焚烧的区域和时段露天焚烧垃圾、秸秆、落叶等产生烟尘污染的物质；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ac54bbdeaf28_15 : Rule :=
  ⟨"公民应当保护生态环境，自觉遵守下列规定", .includeItem, ["不在禁止焚烧的区域和时段露天焚烧垃圾、秸秆、落叶等产生烟尘污染的物质"]⟩
theorem rule_ac54bbdeaf28_15 (e : Evidence) :
    review check_ac54bbdeaf28_15 1 e = positive check_ac54bbdeaf28_15.mode ↔
    e.scope check_ac54bbdeaf28_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac54bbdeaf28_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ac54bbdeaf28_15 1 e
set_option maxRecDepth 4096 in
example : tests check_ac54bbdeaf28_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ac54bbdeaf28_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十六条（节选）　公民应当参与文明社区建设，自觉遵守下列规定：（一）不挤占公共空间、应急出口、消防通道和无障碍设施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ac54bbdeaf28_16 : Rule :=
  ⟨"公民应当参与文明社区建设，自觉遵守下列规定", .duty, ["不挤占公共空间、应急出口、消防通道和无障碍设施"]⟩
theorem rule_ac54bbdeaf28_16 (e : Evidence) :
    review check_ac54bbdeaf28_16 1 e = positive check_ac54bbdeaf28_16.mode ↔
    e.scope check_ac54bbdeaf28_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac54bbdeaf28_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ac54bbdeaf28_16 1 e
set_option maxRecDepth 4096 in
example : tests check_ac54bbdeaf28_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ac54bbdeaf28_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十八条（节选）　从事建筑、运输、采矿等行业负责人，外来成建制务工单位负责人以及个体工商业主是暂住人口管理的责任人，并按下列规定落实管理责任：（一）依照规定履行暂住人口登记和领证手续，不得雇用无合法身份证件的人员；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_97a24fc89460_18 : Rule :=
  ⟨"从事建筑、运输、采矿等行业负责人，外来成建制务工单位负责人以及个体工商业主是暂住人口管理的责任人，并按下列规定落实管理责任", .standard, ["依照规定履行暂住人口登记和领证手续，不得雇用无合法身份证件的人员"]⟩
theorem rule_97a24fc89460_18 (e : Evidence) :
    review check_97a24fc89460_18 1 e = positive check_97a24fc89460_18.mode ↔
    e.scope check_97a24fc89460_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_97a24fc89460_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_97a24fc89460_18 1 e
set_option maxRecDepth 4096 in
example : tests check_97a24fc89460_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_97a24fc89460_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当履行下列监护职责：（一）为未成年人提供生活、学习、健康、安全等方面的保障；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fdb00678f43a_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当履行下列监护职责", .includeItem, ["为未成年人提供生活、学习、健康、安全等方面的保障"]⟩
theorem rule_fdb00678f43a_9 (e : Evidence) :
    review check_fdb00678f43a_9 1 e = positive check_fdb00678f43a_9.mode ↔
    e.scope check_fdb00678f43a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fdb00678f43a_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fdb00678f43a_9 1 e
set_option maxRecDepth 4096 in
example : tests check_fdb00678f43a_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fdb00678f43a_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十二条（节选）　医疗保健机构发现孕妇患有下列严重疾病或者接触物理、化学、生物等有毒、有害因素，可能危及孕妇生命安全或者可能严重影响孕妇健康和胎儿正常发育的，应当对孕妇进行医学指导和必要的医学检查：（一）严重的妊娠合并症或者并发症；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e2026acef7d8_12 : Rule :=
  ⟨"医疗保健机构发现孕妇患有下列严重疾病或者接触物理、化学、生物等有毒、有害因素，可能危及孕妇生命安全或者可能严重影响孕妇健康和胎儿正常发育的，应当对孕妇进行医学指导和必要的医学检查", .duty, ["严重的妊娠合并症或者并发症"]⟩
theorem rule_e2026acef7d8_12 (e : Evidence) :
    review check_e2026acef7d8_12 1 e = positive check_e2026acef7d8_12.mode ↔
    e.scope check_e2026acef7d8_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2026acef7d8_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e2026acef7d8_12 1 e
set_option maxRecDepth 4096 in
example : tests check_e2026acef7d8_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e2026acef7d8_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十六条（节选）　下列单位应当建立单位专职消防队，承担本单位的火灾扑救工作：（一）大型核设施单位、大型发电厂、民用机场、具有较大火灾危险的大型批发市场；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c61207ddad50_46 : Rule :=
  ⟨"下列单位应当建立单位专职消防队，承担本单位的火灾扑救工作", .includeItem, ["大型核设施单位、大型发电厂、民用机场、具有较大火灾危险的大型批发市场"]⟩
theorem rule_c61207ddad50_46 (e : Evidence) :
    review check_c61207ddad50_46 1 e = positive check_c61207ddad50_46.mode ↔
    e.scope check_c61207ddad50_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c61207ddad50_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c61207ddad50_46 1 e
set_option maxRecDepth 4096 in
example : tests check_c61207ddad50_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c61207ddad50_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十三条（节选）　全省实行下列爱国卫生制度：（一）每年的四月份开展爱国卫生月活动；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c426a115fcb_13 : Rule :=
  ⟨"全省实行下列爱国卫生制度", .includeItem, ["每年的四月份开展爱国卫生月活动"]⟩
theorem rule_7c426a115fcb_13 (e : Evidence) :
    review check_7c426a115fcb_13 1 e = positive check_7c426a115fcb_13.mode ↔
    e.scope check_7c426a115fcb_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c426a115fcb_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c426a115fcb_13 1 e
set_option maxRecDepth 4096 in
example : tests check_7c426a115fcb_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c426a115fcb_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第三十二条（节选）　业主委员会履行下列职责：（一）执行业主大会决定和决议，维护业主合法权益；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f97e84ca3def_32 : Rule :=
  ⟨"业主委员会履行下列职责", .role, ["执行业主大会决定和决议，维护业主合法权益"]⟩
theorem rule_f97e84ca3def_32 (e : Evidence) :
    review check_f97e84ca3def_32 1 e = positive check_f97e84ca3def_32.mode ↔
    e.scope check_f97e84ca3def_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f97e84ca3def_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f97e84ca3def_32 1 e
set_option maxRecDepth 4096 in
example : tests check_f97e84ca3def_32 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f97e84ca3def_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十四条（节选）　各级人民政府及其有关部门应当建立矛盾纠纷预防工作机制，加强矛盾纠纷源头预防和诉源治理：（一）建立健全重大决策风险评估机制，坚持把风险评估作为重大决策的前置程序，对事关群众切身利益、可能引发影响社会稳定问题的重大改革举措出台、重大政策制定调整、重大工程项目建设、重大活动举办、重大敏感案件办理等进行风险评估；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b4ffb3c0643_14 : Rule :=
  ⟨"各级人民政府及其有关部门应当建立矛盾纠纷预防工作机制，加强矛盾纠纷源头预防和诉源治理", .includeItem, ["建立健全重大决策风险评估机制，坚持把风险评估作为重大决策的前置程序，对事关群众切身利益、可能引发影响社会稳定问题的重大改革举措出台、重大政策制定调整、重大工程项目建设、重大活动举办、重大敏感案件办理等进行风险评估"]⟩
theorem rule_2b4ffb3c0643_14 (e : Evidence) :
    review check_2b4ffb3c0643_14 1 e = positive check_2b4ffb3c0643_14.mode ↔
    e.scope check_2b4ffb3c0643_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b4ffb3c0643_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b4ffb3c0643_14 1 e
set_option maxRecDepth 4096 in
example : tests check_2b4ffb3c0643_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b4ffb3c0643_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第四条（节选）　社会治安综合治理的主要任务：（一）打击各种违法犯罪活动，依法严惩严重危害社会治安的刑事犯罪分子；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e3c15382db1c_4 : Rule :=
  ⟨"社会治安综合治理的主要任务", .includeItem, ["打击各种违法犯罪活动，依法严惩严重危害社会治安的刑事犯罪分子"]⟩
theorem rule_e3c15382db1c_4 (e : Evidence) :
    review check_e3c15382db1c_4 1 e = positive check_e3c15382db1c_4.mode ↔
    e.scope check_e3c15382db1c_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3c15382db1c_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e3c15382db1c_4 1 e
set_option maxRecDepth 4096 in
example : tests check_e3c15382db1c_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e3c15382db1c_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十五条（节选）　勤务辅警可以从事下列公安机关执法岗位的相关辅助工作：（一）协助预防、制止违法犯罪活动；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7a31d4aad759_15 : Rule :=
  ⟨"勤务辅警可以从事下列公安机关执法岗位的相关辅助工作", .option, ["协助预防、制止违法犯罪活动"]⟩
theorem rule_7a31d4aad759_15 (e : Evidence) :
    review check_7a31d4aad759_15 1 e = positive check_7a31d4aad759_15.mode ↔
    e.scope check_7a31d4aad759_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a31d4aad759_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7a31d4aad759_15 1 e
set_option maxRecDepth 4096 in
example : tests check_7a31d4aad759_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7a31d4aad759_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十三条（节选）　在黄河河道管理范围内进行下列活动，应当报经黄河河道主管机关批准；涉及其他部门的，由黄河河道主管机关会同有关部门批准：（一）取土、淘金；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_af5bc69ebd3e_43 : Rule :=
  ⟨"在黄河河道管理范围内进行下列活动，应当报经黄河河道主管机关批准；涉及其他部门的，由黄河河道主管机关会同有关部门批准", .duty, ["取土、淘金"]⟩
theorem rule_af5bc69ebd3e_43 (e : Evidence) :
    review check_af5bc69ebd3e_43 1 e = positive check_af5bc69ebd3e_43.mode ↔
    e.scope check_af5bc69ebd3e_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af5bc69ebd3e_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_af5bc69ebd3e_43 1 e
set_option maxRecDepth 4096 in
example : tests check_af5bc69ebd3e_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_af5bc69ebd3e_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第二十条（节选）　禁止在居民住宅区实施下列影响消防安全的行为：（一）遮挡、覆盖消防安全标志、疏散指示标志；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c1eaaead68c_20 : Rule :=
  ⟨"禁止在居民住宅区实施下列影响消防安全的行为", .ban, ["遮挡、覆盖消防安全标志、疏散指示标志"]⟩
theorem rule_0c1eaaead68c_20 (e : Evidence) :
    review check_0c1eaaead68c_20 1 e = positive check_0c1eaaead68c_20.mode ↔
    e.scope check_0c1eaaead68c_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c1eaaead68c_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c1eaaead68c_20 1 e
set_option maxRecDepth 4096 in
example : tests check_0c1eaaead68c_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c1eaaead68c_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
