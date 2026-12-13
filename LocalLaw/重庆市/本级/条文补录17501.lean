import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十三条（节选）　按照通关便利、安全高效原则，在自贸试验区的海关特殊监管区域实行下列改革创新：（一）实施仓储货物状态分类监管，允许非保税货物以非报关方式进入海关特殊监管区域，与保税货物集拼、分拨后，实际离境出口或者出区返回境内；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13bb0ee18277_23 : Rule :=
  ⟨"按照通关便利、安全高效原则，在自贸试验区的海关特殊监管区域实行下列改革创新", .includeItem, ["实施仓储货物状态分类监管，允许非保税货物以非报关方式进入海关特殊监管区域，与保税货物集拼、分拨后，实际离境出口或者出区返回境内"]⟩
theorem rule_13bb0ee18277_23 (e : Evidence) :
    review check_13bb0ee18277_23 1 e = positive check_13bb0ee18277_23.mode ↔
    e.scope check_13bb0ee18277_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13bb0ee18277_23 1 e
set_option maxRecDepth 4096 in
example : tests check_13bb0ee18277_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13bb0ee18277_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十九条（节选）　自贸试验区实行下列跨境人民币业务改革创新：（一）允许区内符合条件的企业根据需要开展集团内跨境双向人民币资金池业务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13bb0ee18277_29 : Rule :=
  ⟨"自贸试验区实行下列跨境人民币业务改革创新", .includeItem, ["允许区内符合条件的企业根据需要开展集团内跨境双向人民币资金池业务"]⟩
theorem rule_13bb0ee18277_29 (e : Evidence) :
    review check_13bb0ee18277_29 1 e = positive check_13bb0ee18277_29.mode ↔
    e.scope check_13bb0ee18277_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13bb0ee18277_29 1 e
set_option maxRecDepth 4096 in
example : tests check_13bb0ee18277_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13bb0ee18277_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十条（节选）　自贸试验区探索下列跨境投融资便利化措施：（一）允许区内符合条件的融资租赁业务收取外币租金；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13bb0ee18277_30 : Rule :=
  ⟨"自贸试验区探索下列跨境投融资便利化措施", .includeItem, ["允许区内符合条件的融资租赁业务收取外币租金"]⟩
theorem rule_13bb0ee18277_30 (e : Evidence) :
    review check_13bb0ee18277_30 1 e = positive check_13bb0ee18277_30.mode ↔
    e.scope check_13bb0ee18277_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13bb0ee18277_30 1 e
set_option maxRecDepth 4096 in
example : tests check_13bb0ee18277_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13bb0ee18277_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十二条（节选）　自贸试验区增强下列跨境金融服务功能：（一）允许区内银行业金融机构，在合法合规、风险可控的前提下自主开展资金交易业务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_13bb0ee18277_32 : Rule :=
  ⟨"自贸试验区增强下列跨境金融服务功能", .includeItem, ["允许区内银行业金融机构，在合法合规、风险可控的前提下自主开展资金交易业务"]⟩
theorem rule_13bb0ee18277_32 (e : Evidence) :
    review check_13bb0ee18277_32 1 e = positive check_13bb0ee18277_32.mode ↔
    e.scope check_13bb0ee18277_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13bb0ee18277_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_13bb0ee18277_32 1 e
set_option maxRecDepth 4096 in
example : tests check_13bb0ee18277_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_13bb0ee18277_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第十五条（节选）　建成三十年以上，未公布为文物保护单位，也未登记为不可移动文物的建（构）筑物，符合下列条件之一的，可以申报历史建筑：（一）能够反映重庆历史文化和民俗传统，具有特定时代特征和山水环境地域特色；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ddf2fb5a196c_15 : Rule :=
  ⟨"建成三十年以上，未公布为文物保护单位，也未登记为不可移动文物的建（构）筑物，符合下列条件之一的，可以申报历史建筑", .includeItem, ["能够反映重庆历史文化和民俗传统，具有特定时代特征和山水环境地域特色"]⟩
theorem rule_ddf2fb5a196c_15 (e : Evidence) :
    review check_ddf2fb5a196c_15 1 e = positive check_ddf2fb5a196c_15.mode ↔
    e.scope check_ddf2fb5a196c_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ddf2fb5a196c_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ddf2fb5a196c_15 1 e
set_option maxRecDepth 4096 in
example : tests check_ddf2fb5a196c_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ddf2fb5a196c_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第十八条（节选）　司法鉴定人享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7ec003e486ca_18 : Rule :=
  ⟨"司法鉴定人享有下列权利", .right, ["了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等"]⟩
theorem rule_7ec003e486ca_18 (e : Evidence) :
    review check_7ec003e486ca_18 1 e = positive check_7ec003e486ca_18.mode ↔
    e.scope check_7ec003e486ca_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec003e486ca_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7ec003e486ca_18 1 e
set_option maxRecDepth 4096 in
example : tests check_7ec003e486ca_18 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7ec003e486ca_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第十七条（节选）　生产经营单位的主要负责人应当履行下列安全生产职责：（一）建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a76a38920ba6_17 : Rule :=
  ⟨"生产经营单位的主要负责人应当履行下列安全生产职责", .duty, ["建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设"]⟩
theorem rule_a76a38920ba6_17 (e : Evidence) :
    review check_a76a38920ba6_17 1 e = positive check_a76a38920ba6_17.mode ↔
    e.scope check_a76a38920ba6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a76a38920ba6_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a76a38920ba6_17 1 e
set_option maxRecDepth 4096 in
example : tests check_a76a38920ba6_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a76a38920ba6_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十六条（节选）　对有下列行为之一的单位及责任人员，由县级以上人民政府或劳动保障行政部门、主管部门或所在单位，依照工会法等法律法规的规定予以处理；构成犯罪的，依法追究刑事责任:（一）阻挠、限制职工依法参加和组织工会或者对参加工会的职工打击报复的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bbaa37f8d789_46 : Rule :=
  ⟨"对有下列行为之一的单位及责任人员，由县级以上人民政府或劳动保障行政部门、主管部门或所在单位，依照工会法等法律法规的规定予以处理；构成犯罪的，依法追究刑事责任", .includeItem, ["阻挠、限制职工依法参加和组织工会或者对参加工会的职工打击报复的"]⟩
theorem rule_bbaa37f8d789_46 (e : Evidence) :
    review check_bbaa37f8d789_46 1 e = positive check_bbaa37f8d789_46.mode ↔
    e.scope check_bbaa37f8d789_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bbaa37f8d789_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bbaa37f8d789_46 1 e
set_option maxRecDepth 4096 in
example : tests check_bbaa37f8d789_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bbaa37f8d789_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第十五条（节选）　本市采取下列措施，完善与科技创新中心建设相适应的科技成果转化机制：（一）布局建设概念验证中心、中试熟化平台，构建综合性、专业化的中试服务体系；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_502b691b0830_15 : Rule :=
  ⟨"本市采取下列措施，完善与科技创新中心建设相适应的科技成果转化机制", .includeItem, ["布局建设概念验证中心、中试熟化平台，构建综合性、专业化的中试服务体系"]⟩
theorem rule_502b691b0830_15 (e : Evidence) :
    review check_502b691b0830_15 1 e = positive check_502b691b0830_15.mode ↔
    e.scope check_502b691b0830_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_502b691b0830_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_502b691b0830_15 1 e
set_option maxRecDepth 4096 in
example : tests check_502b691b0830_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_502b691b0830_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第二十三条（节选）　本市会同四川省加强统筹规划，健全合作机制，协同推进跨区域、跨领域重大事项，采取下列措施共同建设科技创新中心：（一）优化空间布局，合作共建西部科学城、成渝中线科创大走廊、川渝毗邻地区融合创新发展带；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_502b691b0830_23 : Rule :=
  ⟨"本市会同四川省加强统筹规划，健全合作机制，协同推进跨区域、跨领域重大事项，采取下列措施共同建设科技创新中心", .includeItem, ["优化空间布局，合作共建西部科学城、成渝中线科创大走廊、川渝毗邻地区融合创新发展带"]⟩
theorem rule_502b691b0830_23 (e : Evidence) :
    review check_502b691b0830_23 1 e = positive check_502b691b0830_23.mode ↔
    e.scope check_502b691b0830_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_502b691b0830_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_502b691b0830_23 1 e
set_option maxRecDepth 4096 in
example : tests check_502b691b0830_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_502b691b0830_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十二条（节选）　维护医疗秩序方面，遵守下列行为规范：（一）遵守医疗服务行为规范，尊重患者，用语文明，对患者的隐私和个人信息保密，不侵害患者合法权益；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5d1e7e210deb_22 : Rule :=
  ⟨"维护医疗秩序方面，遵守下列行为规范", .standard, ["遵守医疗服务行为规范，尊重患者，用语文明，对患者的隐私和个人信息保密，不侵害患者合法权益"]⟩
theorem rule_5d1e7e210deb_22 (e : Evidence) :
    review check_5d1e7e210deb_22 1 e = positive check_5d1e7e210deb_22.mode ↔
    e.scope check_5d1e7e210deb_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d1e7e210deb_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5d1e7e210deb_22 1 e
set_option maxRecDepth 4096 in
example : tests check_5d1e7e210deb_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5d1e7e210deb_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十五条（节选）　鼓励实施下列文明行为：（一）见义勇为、救死扶伤、紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5d1e7e210deb_25 : Rule :=
  ⟨"鼓励实施下列文明行为", .support, ["见义勇为、救死扶伤、紧急救助"]⟩
theorem rule_5d1e7e210deb_25 (e : Evidence) :
    review check_5d1e7e210deb_25 1 e = positive check_5d1e7e210deb_25.mode ↔
    e.scope check_5d1e7e210deb_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d1e7e210deb_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5d1e7e210deb_25 1 e
set_option maxRecDepth 4096 in
example : tests check_5d1e7e210deb_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5d1e7e210deb_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十七条（节选）　禁止在民用机场净空保护区域内从事下列活动：（一）修建可能在空中排放大量烟雾、粉尘、火焰、废气等不符合机场净空要求、影响飞行安全的建（构）筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aeaff8dfa986_37 : Rule :=
  ⟨"禁止在民用机场净空保护区域内从事下列活动", .ban, ["修建可能在空中排放大量烟雾、粉尘、火焰、废气等不符合机场净空要求、影响飞行安全的建（构）筑物或者其他设施"]⟩
theorem rule_aeaff8dfa986_37 (e : Evidence) :
    review check_aeaff8dfa986_37 1 e = positive check_aeaff8dfa986_37.mode ↔
    e.scope check_aeaff8dfa986_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aeaff8dfa986_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aeaff8dfa986_37 1 e
set_option maxRecDepth 4096 in
example : tests check_aeaff8dfa986_37 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aeaff8dfa986_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十四条（节选）　水域游览、游乐、博物馆等场所应当具备下列治安安全条件：（一）设置广播设施，分开设置出入口通道，营业时间保持畅通，并配备应急照明装置；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_52985f94780a_14 : Rule :=
  ⟨"水域游览、游乐、博物馆等场所应当具备下列治安安全条件", .duty, ["设置广播设施，分开设置出入口通道，营业时间保持畅通，并配备应急照明装置"]⟩
theorem rule_52985f94780a_14 (e : Evidence) :
    review check_52985f94780a_14 1 e = positive check_52985f94780a_14.mode ↔
    e.scope check_52985f94780a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52985f94780a_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_52985f94780a_14 1 e
set_option maxRecDepth 4096 in
example : tests check_52985f94780a_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_52985f94780a_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十一条（节选）　禁止在水文监测环境保护范围内从事下列活动：（一）种植高秆作物、堆放物料、修建建筑物、停靠船只；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0a720ed8e961_31 : Rule :=
  ⟨"禁止在水文监测环境保护范围内从事下列活动", .ban, ["种植高秆作物、堆放物料、修建建筑物、停靠船只"]⟩
theorem rule_0a720ed8e961_31 (e : Evidence) :
    review check_0a720ed8e961_31 1 e = positive check_0a720ed8e961_31.mode ↔
    e.scope check_0a720ed8e961_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a720ed8e961_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0a720ed8e961_31 1 e
set_option maxRecDepth 4096 in
example : tests check_0a720ed8e961_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0a720ed8e961_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十八条（节选）　市、区县（自治县）水行政主管部门、其他有关部门、水工程管理单位及其工作人员滥用职权、玩忽职守或者徇私舞弊，有下列情形之一的，对负有责任的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位或者个人核发许可证、签署审查同意意见或者不按照规定程序审批的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_53a67d8c3adb_38 : Rule :=
  ⟨"市、区县（自治县）水行政主管部门、其他有关部门、水工程管理单位及其工作人员滥用职权、玩忽职守或者徇私舞弊，有下列情形之一的，对负有责任的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["对不符合法定条件的单位或者个人核发许可证、签署审查同意意见或者不按照规定程序审批的"]⟩
theorem rule_53a67d8c3adb_38 (e : Evidence) :
    review check_53a67d8c3adb_38 1 e = positive check_53a67d8c3adb_38.mode ↔
    e.scope check_53a67d8c3adb_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53a67d8c3adb_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_53a67d8c3adb_38 1 e
set_option maxRecDepth 4096 in
example : tests check_53a67d8c3adb_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_53a67d8c3adb_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第三十一条（节选）　在河道管理范围内从事下列活动，应当报具有相应管理权限的水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d67616795869_31 : Rule :=
  ⟨"在河道管理范围内从事下列活动，应当报具有相应管理权限的水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准", .duty, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_d67616795869_31 (e : Evidence) :
    review check_d67616795869_31 1 e = positive check_d67616795869_31.mode ↔
    e.scope check_d67616795869_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d67616795869_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d67616795869_31 1 e
set_option maxRecDepth 4096 in
example : tests check_d67616795869_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d67616795869_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十五条（节选）　符合下列条件之一的，应当列入市级重要湿地名录：（一）具有湿地生态系统的代表性、稀有性或者独特性的典型湿地；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9640681e89ec_15 : Rule :=
  ⟨"符合下列条件之一的，应当列入市级重要湿地名录", .includeItem, ["具有湿地生态系统的代表性、稀有性或者独特性的典型湿地"]⟩
theorem rule_9640681e89ec_15 (e : Evidence) :
    review check_9640681e89ec_15 1 e = positive check_9640681e89ec_15.mode ↔
    e.scope check_9640681e89ec_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9640681e89ec_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9640681e89ec_15 1 e
set_option maxRecDepth 4096 in
example : tests check_9640681e89ec_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9640681e89ec_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十五条（节选）　建设项目生态环境保护验收合格的条件：（一）生态环境保护审批手续完备，档案资料齐全；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_35b3ceb95a12_25 : Rule :=
  ⟨"建设项目生态环境保护验收合格的条件", .includeItem, ["生态环境保护审批手续完备，档案资料齐全"]⟩
theorem rule_35b3ceb95a12_25 (e : Evidence) :
    review check_35b3ceb95a12_25 1 e = positive check_35b3ceb95a12_25.mode ↔
    e.scope check_35b3ceb95a12_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_35b3ceb95a12_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_35b3ceb95a12_25 1 e
set_option maxRecDepth 4096 in
example : tests check_35b3ceb95a12_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_35b3ceb95a12_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第六十七条（节选）　本条例有关用语的含义：（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_087a2ec4ec71_67 : Rule :=
  ⟨"本条例有关用语的含义", .includeItem, ["可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等"]⟩
theorem rule_087a2ec4ec71_67 (e : Evidence) :
    review check_087a2ec4ec71_67 1 e = positive check_087a2ec4ec71_67.mode ↔
    e.scope check_087a2ec4ec71_67.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_087a2ec4ec71_67 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_087a2ec4ec71_67 1 e
set_option maxRecDepth 4096 in
example : tests check_087a2ec4ec71_67 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_087a2ec4ec71_67 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十六条（节选）　本市审定的农作物品种、审（认）定的林木良种，有下列情形之一的，经原品种审定委员会审核确认后，予以撤销，并由市农业农村或者林业主管部门发布公告，停止推广、销售：（一）在使用过程中出现不可克服严重缺陷的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a6e075c21a58_16 : Rule :=
  ⟨"本市审定的农作物品种、审（认）定的林木良种，有下列情形之一的，经原品种审定委员会审核确认后，予以撤销，并由市农业农村或者林业主管部门发布公告，停止推广、销售", .includeItem, ["在使用过程中出现不可克服严重缺陷的"]⟩
theorem rule_a6e075c21a58_16 (e : Evidence) :
    review check_a6e075c21a58_16 1 e = positive check_a6e075c21a58_16.mode ↔
    e.scope check_a6e075c21a58_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a6e075c21a58_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a6e075c21a58_16 1 e
set_option maxRecDepth 4096 in
example : tests check_a6e075c21a58_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a6e075c21a58_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三十一条（节选）　禁止用人单位及其管理人员采取下列方式侵犯职工的人身权利：（一）以拘禁或者变相拘禁的方式剥夺、限制职工的人身自由；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a8a6f7291199_31 : Rule :=
  ⟨"禁止用人单位及其管理人员采取下列方式侵犯职工的人身权利", .ban, ["以拘禁或者变相拘禁的方式剥夺、限制职工的人身自由"]⟩
theorem rule_a8a6f7291199_31 (e : Evidence) :
    review check_a8a6f7291199_31 1 e = positive check_a8a6f7291199_31.mode ↔
    e.scope check_a8a6f7291199_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8a6f7291199_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a8a6f7291199_31 1 e
set_option maxRecDepth 4096 in
example : tests check_a8a6f7291199_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a8a6f7291199_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第五十条（节选）　有下列行为之一的，由有关部门责令停止，应当予以治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任：（一）哄抢、盗窃防汛抗旱的物资或资金的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fc6ab9ce9327_50 : Rule :=
  ⟨"有下列行为之一的，由有关部门责令停止，应当予以治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["哄抢、盗窃防汛抗旱的物资或资金的"]⟩
theorem rule_fc6ab9ce9327_50 (e : Evidence) :
    review check_fc6ab9ce9327_50 1 e = positive check_fc6ab9ce9327_50.mode ↔
    e.scope check_fc6ab9ce9327_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fc6ab9ce9327_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fc6ab9ce9327_50 1 e
set_option maxRecDepth 4096 in
example : tests check_fc6ab9ce9327_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fc6ab9ce9327_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十五条（节选）　集体协商双方订立劳动安全卫生专项集体合同的，主要包括以下内容：（一）劳动安全卫生责任制；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb6d09f35f2d_35 : Rule :=
  ⟨"集体协商双方订立劳动安全卫生专项集体合同的，主要包括以下内容", .includeItem, ["劳动安全卫生责任制"]⟩
theorem rule_eb6d09f35f2d_35 (e : Evidence) :
    review check_eb6d09f35f2d_35 1 e = positive check_eb6d09f35f2d_35.mode ↔
    e.scope check_eb6d09f35f2d_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb6d09f35f2d_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb6d09f35f2d_35 1 e
set_option maxRecDepth 4096 in
example : tests check_eb6d09f35f2d_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb6d09f35f2d_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十九条（节选）　工资专项集体合同包括下列全部或者部分内容：（一）工资标准（包括计时工资、计件单价、劳动定额标准）；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb6d09f35f2d_39 : Rule :=
  ⟨"工资专项集体合同包括下列全部或者部分内容", .includeItem, ["工资标准（包括计时工资、计件单价、劳动定额标准）"]⟩
theorem rule_eb6d09f35f2d_39 (e : Evidence) :
    review check_eb6d09f35f2d_39 1 e = positive check_eb6d09f35f2d_39.mode ↔
    e.scope check_eb6d09f35f2d_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb6d09f35f2d_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb6d09f35f2d_39 1 e
set_option maxRecDepth 4096 in
example : tests check_eb6d09f35f2d_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb6d09f35f2d_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十一条（节选）　未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_da9d7d22325c_31 : Rule :=
  ⟨"未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_da9d7d22325c_31 (e : Evidence) :
    review check_da9d7d22325c_31 1 e = positive check_da9d7d22325c_31.mode ↔
    e.scope check_da9d7d22325c_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da9d7d22325c_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_da9d7d22325c_31 1 e
set_option maxRecDepth 4096 in
example : tests check_da9d7d22325c_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_da9d7d22325c_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
