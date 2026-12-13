import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十条（节选）　中国（新疆）自由贸易试验区工作办公室（以下简称自贸办）承担领导小组日常工作，履行下列职责：（一）负责实施《中国（新疆）自由贸易试验区总体方案》，落实国家和自治区有关自贸试验区的各项政策措施；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8ed213a6287_10 : Rule :=
  ⟨"中国（新疆）自由贸易试验区工作办公室（以下简称自贸办）承担领导小组日常工作，履行下列职责", .role, ["负责实施《中国（新疆）自由贸易试验区总体方案》，落实国家和自治区有关自贸试验区的各项政策措施"]⟩
theorem rule_c8ed213a6287_10 (e : Evidence) :
    review check_c8ed213a6287_10 1 e = positive check_c8ed213a6287_10.mode ↔
    e.scope check_c8ed213a6287_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ed213a6287_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8ed213a6287_10 1 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_10 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8ed213a6287_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十二条（节选）　各片区管理机构应当创新管理体制机制和人事人才、绩效评价等管理模式，并履行下列职责：（一）贯彻落实国家、自治区有关自贸试验区的各项决策部署和片区所在州、市（地）的具体改革措施；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8ed213a6287_12 : Rule :=
  ⟨"各片区管理机构应当创新管理体制机制和人事人才、绩效评价等管理模式，并履行下列职责", .role, ["贯彻落实国家、自治区有关自贸试验区的各项决策部署和片区所在州、市（地）的具体改革措施"]⟩
theorem rule_c8ed213a6287_12 (e : Evidence) :
    review check_c8ed213a6287_12 1 e = positive check_c8ed213a6287_12.mode ↔
    e.scope check_c8ed213a6287_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ed213a6287_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8ed213a6287_12 1 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_12 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8ed213a6287_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十六条（节选）　自贸试验区采取下列措施推进贸易新业态发展：（一）建立适应跨境电子商务贸易特点的海关、税务、外汇、邮政协作新机制，促进跨境电子商务贸易创新发展；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8ed213a6287_26 : Rule :=
  ⟨"自贸试验区采取下列措施推进贸易新业态发展", .includeItem, ["建立适应跨境电子商务贸易特点的海关、税务、外汇、邮政协作新机制，促进跨境电子商务贸易创新发展"]⟩
theorem rule_c8ed213a6287_26 (e : Evidence) :
    review check_c8ed213a6287_26 1 e = positive check_c8ed213a6287_26.mode ↔
    e.scope check_c8ed213a6287_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ed213a6287_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8ed213a6287_26 1 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8ed213a6287_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十六条（节选）　自贸试验区采取下列措施提升跨境投融资便利化水平：（一）深化金融服务和开放创新，鼓励银行、保险机构等创新科技金融产品和服务模式，拓宽科技企业融资渠道，建立投融资结合的综合化金融服务体系；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8ed213a6287_36 : Rule :=
  ⟨"自贸试验区采取下列措施提升跨境投融资便利化水平", .includeItem, ["深化金融服务和开放创新，鼓励银行、保险机构等创新科技金融产品和服务模式，拓宽科技企业融资渠道，建立投融资结合的综合化金融服务体系"]⟩
theorem rule_c8ed213a6287_36 (e : Evidence) :
    review check_c8ed213a6287_36 1 e = positive check_c8ed213a6287_36.mode ↔
    e.scope check_c8ed213a6287_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ed213a6287_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8ed213a6287_36 1 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8ed213a6287_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十四条（节选）　支持自贸试验区开展下列国际文化、教育合作交流：（一）开展音乐舞蹈、文化遗产、艺术展览、文化创意、竞技赛事等国际交流活动，打造多元文化交流平台；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8ed213a6287_44 : Rule :=
  ⟨"支持自贸试验区开展下列国际文化、教育合作交流", .support, ["开展音乐舞蹈、文化遗产、艺术展览、文化创意、竞技赛事等国际交流活动，打造多元文化交流平台"]⟩
theorem rule_c8ed213a6287_44 (e : Evidence) :
    review check_c8ed213a6287_44 1 e = positive check_c8ed213a6287_44.mode ↔
    e.scope check_c8ed213a6287_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8ed213a6287_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8ed213a6287_44 1 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_44 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8ed213a6287_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十二条（节选）　管委会履行下列职责：（一）贯彻实施法律法规及相关政策，制定各项管理制度；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8f1bbb8eef54_12 : Rule :=
  ⟨"管委会履行下列职责", .role, ["贯彻实施法律法规及相关政策，制定各项管理制度"]⟩
theorem rule_8f1bbb8eef54_12 (e : Evidence) :
    review check_8f1bbb8eef54_12 1 e = positive check_8f1bbb8eef54_12.mode ↔
    e.scope check_8f1bbb8eef54_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f1bbb8eef54_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8f1bbb8eef54_12 1 e
set_option maxRecDepth 4096 in
example : tests check_8f1bbb8eef54_12 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8f1bbb8eef54_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十二条（节选）　人民调解员在调解工作中不得有下列行为：（一）徇私舞弊，偏袒一方当事人；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d83558788e6_22 : Rule :=
  ⟨"人民调解员在调解工作中不得有下列行为", .ban, ["徇私舞弊，偏袒一方当事人"]⟩
theorem rule_9d83558788e6_22 (e : Evidence) :
    review check_9d83558788e6_22 1 e = positive check_9d83558788e6_22.mode ↔
    e.scope check_9d83558788e6_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d83558788e6_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d83558788e6_22 1 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d83558788e6_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第六条（节选）　县级以上保密行政管理部门依法履行下列职责：（一）建立健全并组织落实本行政区域保密工作制度；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9e7a6b658a8c_6 : Rule :=
  ⟨"县级以上保密行政管理部门依法履行下列职责", .role, ["建立健全并组织落实本行政区域保密工作制度"]⟩
theorem rule_9e7a6b658a8c_6 (e : Evidence) :
    review check_9e7a6b658a8c_6 1 e = positive check_9e7a6b658a8c_6.mode ↔
    e.scope check_9e7a6b658a8c_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e7a6b658a8c_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9e7a6b658a8c_6 1 e
set_option maxRecDepth 4096 in
example : tests check_9e7a6b658a8c_6 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9e7a6b658a8c_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十六条（节选）　试验检测机构违反本条例第三十四条、第三十七条规定的，由县级以上人民政府交通运输主管部门责令改正，并按照下列规定予以处罚：（一）出具虚假报告或者提供虚假数据资料的，处一万元以上三万元以下罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_296239ff5565_46 : Rule :=
  ⟨"试验检测机构违反本条例第三十四条、第三十七条规定的，由县级以上人民政府交通运输主管部门责令改正，并按照下列规定予以处罚", .includeItem, ["出具虚假报告或者提供虚假数据资料的，处一万元以上三万元以下罚款"]⟩
theorem rule_296239ff5565_46 (e : Evidence) :
    review check_296239ff5565_46 1 e = positive check_296239ff5565_46.mode ↔
    e.scope check_296239ff5565_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_296239ff5565_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_296239ff5565_46 1 e
set_option maxRecDepth 4096 in
example : tests check_296239ff5565_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_296239ff5565_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十二条（节选）　县级以上人民政府应当对下列农业机械化促进工作给予资金扶持：（一）农业机械化科研开发；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1feeab2ab626_32 : Rule :=
  ⟨"县级以上人民政府应当对下列农业机械化促进工作给予资金扶持", .duty, ["农业机械化科研开发"]⟩
theorem rule_1feeab2ab626_32 (e : Evidence) :
    review check_1feeab2ab626_32 1 e = positive check_1feeab2ab626_32.mode ↔
    e.scope check_1feeab2ab626_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1feeab2ab626_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1feeab2ab626_32 1 e
set_option maxRecDepth 4096 in
example : tests check_1feeab2ab626_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1feeab2ab626_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十九条（节选）　下列人员准予行使选举权利：（一）被判处有期徒刑、拘役，管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2661f2031802_29 : Rule :=
  ⟨"下列人员准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役，管制而没有附加剥夺政治权利的"]⟩
theorem rule_2661f2031802_29 (e : Evidence) :
    review check_2661f2031802_29 1 e = positive check_2661f2031802_29.mode ↔
    e.scope check_2661f2031802_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2661f2031802_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2661f2031802_29 1 e
set_option maxRecDepth 4096 in
example : tests check_2661f2031802_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2661f2031802_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十二条（节选）　市场开办者或者市场服务管理机构违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚：（一）违反本条例第十三条规定，在市场名称核准登记前进行市场摊位、店铺招商招租的，责令改正，并处以1万元以上３万元以下罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d1a373923578_42 : Rule :=
  ⟨"市场开办者或者市场服务管理机构违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚", .includeItem, ["违反本条例第十三条规定，在市场名称核准登记前进行市场摊位、店铺招商招租的，责令改正，并处以1万元以上３万元以下罚款"]⟩
theorem rule_d1a373923578_42 (e : Evidence) :
    review check_d1a373923578_42 1 e = positive check_d1a373923578_42.mode ↔
    e.scope check_d1a373923578_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1a373923578_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d1a373923578_42 1 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d1a373923578_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十五条（节选）　禁止向地表及水体排放、倾倒下列物质：（一）油类、酸液、碱液或者剧毒废液及未达标的工业及生活废水；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3eeed51b503f_25 : Rule :=
  ⟨"禁止向地表及水体排放、倾倒下列物质", .ban, ["油类、酸液、碱液或者剧毒废液及未达标的工业及生活废水"]⟩
theorem rule_3eeed51b503f_25 (e : Evidence) :
    review check_3eeed51b503f_25 1 e = positive check_3eeed51b503f_25.mode ↔
    e.scope check_3eeed51b503f_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3eeed51b503f_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3eeed51b503f_25 1 e
set_option maxRecDepth 4096 in
example : tests check_3eeed51b503f_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3eeed51b503f_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十五条（节选）　生活垃圾分为以下四类：（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_75d4392dc205_25 : Rule :=
  ⟨"生活垃圾分为以下四类", .includeItem, ["可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等"]⟩
theorem rule_75d4392dc205_25 (e : Evidence) :
    review check_75d4392dc205_25 1 e = positive check_75d4392dc205_25.mode ↔
    e.scope check_75d4392dc205_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_75d4392dc205_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_75d4392dc205_25 1 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_75d4392dc205_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十一条（节选）　禁止收购、销售、购进下列奶畜所产的生鲜乳：（一）未取得健康证明的；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_501be4bbe817_21 : Rule :=
  ⟨"禁止收购、销售、购进下列奶畜所产的生鲜乳", .ban, ["未取得健康证明的"]⟩
theorem rule_501be4bbe817_21 (e : Evidence) :
    review check_501be4bbe817_21 1 e = positive check_501be4bbe817_21.mode ↔
    e.scope check_501be4bbe817_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_501be4bbe817_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_501be4bbe817_21 1 e
set_option maxRecDepth 4096 in
example : tests check_501be4bbe817_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_501be4bbe817_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十二条（节选）　生产经营单位的主要负责人对本单位安全生产工作负有下列职责：（一）建立健全并组织落实全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等内容，定期对全员安全生产责任制落实情况进行监督考核，加强安全生产标准化建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f852ae56985f_12 : Rule :=
  ⟨"生产经营单位的主要负责人对本单位安全生产工作负有下列职责", .includeItem, ["建立健全并组织落实全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等内容，定期对全员安全生产责任制落实情况进行监督考核，加强安全生产标准化建设"]⟩
theorem rule_f852ae56985f_12 (e : Evidence) :
    review check_f852ae56985f_12 1 e = positive check_f852ae56985f_12.mode ↔
    e.scope check_f852ae56985f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f852ae56985f_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f852ae56985f_12 1 e
set_option maxRecDepth 4096 in
example : tests check_f852ae56985f_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f852ae56985f_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十八条（节选）　宗教活动场所管理组织应当履行下列职责：（一）向信教公民宣传宪法、法律、法规、规章和政策；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bffa01816302_28 : Rule :=
  ⟨"宗教活动场所管理组织应当履行下列职责", .role, ["向信教公民宣传宪法、法律、法规、规章和政策"]⟩
theorem rule_bffa01816302_28 (e : Evidence) :
    review check_bffa01816302_28 1 e = positive check_bffa01816302_28.mode ↔
    e.scope check_bffa01816302_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bffa01816302_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bffa01816302_28 1 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_28 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bffa01816302_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第九条（节选）　县（市）、乡（镇）农业技术推广机构的主要任务是：（一）负责农业技术推广工作并提供技术、物资、信息方面的服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_66632dc0095a_9 : Rule :=
  ⟨"县（市）、乡（镇）农业技术推广机构的主要任务是", .includeItem, ["负责农业技术推广工作并提供技术、物资、信息方面的服务"]⟩
theorem rule_66632dc0095a_9 (e : Evidence) :
    review check_66632dc0095a_9 1 e = positive check_66632dc0095a_9.mode ↔
    e.scope check_66632dc0095a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66632dc0095a_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_66632dc0095a_9 1 e
set_option maxRecDepth 4096 in
example : tests check_66632dc0095a_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_66632dc0095a_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十五条（节选）　农产品生产企业、农民专业合作社、农业社会化服务组织应当建立农产品生产记录，如实记载下列内容：（一）使用农业投入品的名称、采购地点、购入数量、产品登记证号（批准文号）、用法、用量、使用和停用日期、休药期、间隔期、使用人；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_45f2a7fda67e_15 : Rule :=
  ⟨"农产品生产企业、农民专业合作社、农业社会化服务组织应当建立农产品生产记录，如实记载下列内容", .duty, ["使用农业投入品的名称、采购地点、购入数量、产品登记证号（批准文号）、用法、用量、使用和停用日期、休药期、间隔期、使用人"]⟩
theorem rule_45f2a7fda67e_15 (e : Evidence) :
    review check_45f2a7fda67e_15 1 e = positive check_45f2a7fda67e_15.mode ↔
    e.scope check_45f2a7fda67e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45f2a7fda67e_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_45f2a7fda67e_15 1 e
set_option maxRecDepth 4096 in
example : tests check_45f2a7fda67e_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_45f2a7fda67e_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十五条（节选）　对具有下列情形之一的，公安机关应当出具告诫书：（一）未取得受害人谅解的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_52977c5b15ff_15 : Rule :=
  ⟨"对具有下列情形之一的，公安机关应当出具告诫书", .includeItem, ["未取得受害人谅解的"]⟩
theorem rule_52977c5b15ff_15 (e : Evidence) :
    review check_52977c5b15ff_15 1 e = positive check_52977c5b15ff_15.mode ↔
    e.scope check_52977c5b15ff_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52977c5b15ff_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_52977c5b15ff_15 1 e
set_option maxRecDepth 4096 in
example : tests check_52977c5b15ff_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_52977c5b15ff_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十九条（节选）　临时庇护场所应当符合下列条件：（一）有必要的经费、设施、专业人员和固定场所;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_52977c5b15ff_19 : Rule :=
  ⟨"临时庇护场所应当符合下列条件", .duty, ["有必要的经费、设施、专业人员和固定场所"]⟩
theorem rule_52977c5b15ff_19 (e : Evidence) :
    review check_52977c5b15ff_19 1 e = positive check_52977c5b15ff_19.mode ↔
    e.scope check_52977c5b15ff_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52977c5b15ff_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_52977c5b15ff_19 1 e
set_option maxRecDepth 4096 in
example : tests check_52977c5b15ff_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_52977c5b15ff_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十一条（节选）　非机动车驾驶人有下列行为之一的，处警告或者10元罚款：（一）在道路上学习驾驶非机动车的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_71 : Rule :=
  ⟨"非机动车驾驶人有下列行为之一的，处警告或者10元罚款", .includeItem, ["在道路上学习驾驶非机动车的"]⟩
theorem rule_bed1f4886268_71 (e : Evidence) :
    review check_bed1f4886268_71 1 e = positive check_bed1f4886268_71.mode ↔
    e.scope check_bed1f4886268_71.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_71 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_71 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_71 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_71 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十二条（节选）　非机动车驾驶人有下列行为之一的，处警告或者20元罚款：（一）牵引、攀扶车辆或者被其他车辆牵引的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed1f4886268_72 : Rule :=
  ⟨"非机动车驾驶人有下列行为之一的，处警告或者20元罚款", .includeItem, ["牵引、攀扶车辆或者被其他车辆牵引的"]⟩
theorem rule_bed1f4886268_72 (e : Evidence) :
    review check_bed1f4886268_72 1 e = positive check_bed1f4886268_72.mode ↔
    e.scope check_bed1f4886268_72.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed1f4886268_72 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed1f4886268_72 1 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_72 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed1f4886268_72 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十条（节选）　村民委员会成员候选人应当具备下列基本条件：（一）遵守宪法、法律、法规和国家政策，遵守村规民约和村民自治章程；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbf913d3f972_20 : Rule :=
  ⟨"村民委员会成员候选人应当具备下列基本条件", .duty, ["遵守宪法、法律、法规和国家政策，遵守村规民约和村民自治章程"]⟩
theorem rule_dbf913d3f972_20 (e : Evidence) :
    review check_dbf913d3f972_20 1 e = positive check_dbf913d3f972_20.mode ↔
    e.scope check_dbf913d3f972_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbf913d3f972_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbf913d3f972_20 1 e
set_option maxRecDepth 4096 in
example : tests check_dbf913d3f972_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbf913d3f972_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十二条（节选）　在河道管理范围内（堤防和护堤地除外）进行下列活动，必须报经河道主管机关批准；涉及其他部门的，由河道主管机关会同有关部门批准：（一）采砂、取土、采石、淘金；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4345d7e6c99b_22 : Rule :=
  ⟨"在河道管理范围内（堤防和护堤地除外）进行下列活动，必须报经河道主管机关批准；涉及其他部门的，由河道主管机关会同有关部门批准", .includeItem, ["采砂、取土、采石、淘金"]⟩
theorem rule_4345d7e6c99b_22 (e : Evidence) :
    review check_4345d7e6c99b_22 1 e = positive check_4345d7e6c99b_22.mode ↔
    e.scope check_4345d7e6c99b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4345d7e6c99b_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4345d7e6c99b_22 1 e
set_option maxRecDepth 4096 in
example : tests check_4345d7e6c99b_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4345d7e6c99b_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十八条（节选）　违反本条例规定，有下列行为之一的责令停止施工、停止使用或者停产停业，并处三万元以上三十万元以下罚款：（一）擅自变更已审查的特殊建设工程消防设计进行施工或者投入使用的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a2e0db76f97d_68 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的责令停止施工、停止使用或者停产停业，并处三万元以上三十万元以下罚款", .includeItem, ["擅自变更已审查的特殊建设工程消防设计进行施工或者投入使用的"]⟩
theorem rule_a2e0db76f97d_68 (e : Evidence) :
    review check_a2e0db76f97d_68 1 e = positive check_a2e0db76f97d_68.mode ↔
    e.scope check_a2e0db76f97d_68.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a2e0db76f97d_68 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a2e0db76f97d_68 1 e
set_option maxRecDepth 4096 in
example : tests check_a2e0db76f97d_68 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a2e0db76f97d_68 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十条（节选）　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，处两千元以上两万元以下罚款：（一）公众聚集场所在安全出口、疏散通道使用影响疏散的镜面材料的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a2e0db76f97d_70 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，处两千元以上两万元以下罚款", .includeItem, ["公众聚集场所在安全出口、疏散通道使用影响疏散的镜面材料的"]⟩
theorem rule_a2e0db76f97d_70 (e : Evidence) :
    review check_a2e0db76f97d_70 1 e = positive check_a2e0db76f97d_70.mode ↔
    e.scope check_a2e0db76f97d_70.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a2e0db76f97d_70 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a2e0db76f97d_70 1 e
set_option maxRecDepth 4096 in
example : tests check_a2e0db76f97d_70 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a2e0db76f97d_70 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十三条（节选）　违反本条例规定，有下列违法行为之一，受到罚款处罚，被责令停止或者改正违法行为，拒不停止或者拒不改正违法行为的，依法作出处理决定的行政机关可以自责令停止或者改正违法行为之日的次日起，按照原罚款数额按日连续处罚：（一）企业事业单位和其他生产经营者超过国家、自治区规定的污染物排放标准，或者超过重点污染物排放总量控制指标违法排放污染物以及其他违法排放污染物的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b58c4cce1097_63 : Rule :=
  ⟨"违反本条例规定，有下列违法行为之一，受到罚款处罚，被责令停止或者改正违法行为，拒不停止或者拒不改正违法行为的，依法作出处理决定的行政机关可以自责令停止或者改正违法行为之日的次日起，按照原罚款数额按日连续处罚", .includeItem, ["企业事业单位和其他生产经营者超过国家、自治区规定的污染物排放标准，或者超过重点污染物排放总量控制指标违法排放污染物以及其他违法排放污染物的"]⟩
theorem rule_b58c4cce1097_63 (e : Evidence) :
    review check_b58c4cce1097_63 1 e = positive check_b58c4cce1097_63.mode ↔
    e.scope check_b58c4cce1097_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b58c4cce1097_63 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b58c4cce1097_63 1 e
set_option maxRecDepth 4096 in
example : tests check_b58c4cce1097_63 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b58c4cce1097_63 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第九条（节选）　设立畜禽定点屠宰厂（场）应当具备下列条件：（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa1568400a61_9 : Rule :=
  ⟨"设立畜禽定点屠宰厂（场）应当具备下列条件", .duty, ["有与屠宰规模相适应、水质符合国家规定标准的用水供应条件"]⟩
theorem rule_fa1568400a61_9 (e : Evidence) :
    review check_fa1568400a61_9 1 e = positive check_fa1568400a61_9.mode ↔
    e.scope check_fa1568400a61_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa1568400a61_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa1568400a61_9 1 e
set_option maxRecDepth 4096 in
example : tests check_fa1568400a61_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa1568400a61_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十条（节选）　在边远和交通不便的农村地区可以设置小型屠宰场点，且应当具备下列条件：（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa1568400a61_10 : Rule :=
  ⟨"在边远和交通不便的农村地区可以设置小型屠宰场点，且应当具备下列条件", .includeItem, ["有与屠宰规模相适应、水质符合国家规定标准的用水供应条件"]⟩
theorem rule_fa1568400a61_10 (e : Evidence) :
    review check_fa1568400a61_10 1 e = positive check_fa1568400a61_10.mode ↔
    e.scope check_fa1568400a61_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa1568400a61_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa1568400a61_10 1 e
set_option maxRecDepth 4096 in
example : tests check_fa1568400a61_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa1568400a61_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十六条（节选）　禁止任何单位和个人实施下列行为：（一）对畜禽、畜禽产品注水或者注入其他物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa1568400a61_26 : Rule :=
  ⟨"禁止任何单位和个人实施下列行为", .ban, ["对畜禽、畜禽产品注水或者注入其他物质"]⟩
theorem rule_fa1568400a61_26 (e : Evidence) :
    review check_fa1568400a61_26 1 e = positive check_fa1568400a61_26.mode ↔
    e.scope check_fa1568400a61_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa1568400a61_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa1568400a61_26 1 e
set_option maxRecDepth 4096 in
example : tests check_fa1568400a61_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa1568400a61_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十九条（节选）　屠宰场所有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由发证机关吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌：（一）未按照规定建立并遵守畜禽进场查验登记制度、畜禽产品出场记录制度；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa1568400a61_39 : Rule :=
  ⟨"屠宰场所有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由发证机关吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌", .includeItem, ["未按照规定建立并遵守畜禽进场查验登记制度、畜禽产品出场记录制度"]⟩
theorem rule_fa1568400a61_39 (e : Evidence) :
    review check_fa1568400a61_39 1 e = positive check_fa1568400a61_39.mode ↔
    e.scope check_fa1568400a61_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa1568400a61_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa1568400a61_39 1 e
set_option maxRecDepth 4096 in
example : tests check_fa1568400a61_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa1568400a61_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十六条（节选）　负有畜禽屠宰监督管理职责的行政机关，有下列情形之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按规定程序、条件审查、批准屠宰场所；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa1568400a61_46 : Rule :=
  ⟨"负有畜禽屠宰监督管理职责的行政机关，有下列情形之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["未按规定程序、条件审查、批准屠宰场所"]⟩
theorem rule_fa1568400a61_46 (e : Evidence) :
    review check_fa1568400a61_46 1 e = positive check_fa1568400a61_46.mode ↔
    e.scope check_fa1568400a61_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa1568400a61_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa1568400a61_46 1 e
set_option maxRecDepth 4096 in
example : tests check_fa1568400a61_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa1568400a61_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十三条（节选）　有下列行为之一的，依照治安管理处罚法有关规定予以处罚；构成犯罪的，依法追究刑事责任：（一）盗窃、抢夺矿山企业和勘查单位矿产品或者其他财物的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_262cd64c1084_43 : Rule :=
  ⟨"有下列行为之一的，依照治安管理处罚法有关规定予以处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["盗窃、抢夺矿山企业和勘查单位矿产品或者其他财物的"]⟩
theorem rule_262cd64c1084_43 (e : Evidence) :
    review check_262cd64c1084_43 1 e = positive check_262cd64c1084_43.mode ↔
    e.scope check_262cd64c1084_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_262cd64c1084_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_262cd64c1084_43 1 e
set_option maxRecDepth 4096 in
example : tests check_262cd64c1084_43 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_262cd64c1084_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十条（节选）　鼓励和支持下列网络文明行为：（一）参与网络活动时，文明互动、理性表达；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5b18d4c8fee_10 : Rule :=
  ⟨"鼓励和支持下列网络文明行为", .support, ["参与网络活动时，文明互动、理性表达"]⟩
theorem rule_d5b18d4c8fee_10 (e : Evidence) :
    review check_d5b18d4c8fee_10 1 e = positive check_d5b18d4c8fee_10.mode ↔
    e.scope check_d5b18d4c8fee_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5b18d4c8fee_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5b18d4c8fee_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d5b18d4c8fee_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5b18d4c8fee_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十七条（节选）　医疗卫生机构违反本条例规定，有下列情形之一的，由县级以上人民政府卫生健康或者公安、司法行政等有关部门通报批评，给予警告，责令改正；造成艾滋病传播、流行或者其他严重后果的，对负有责任的主管人员和其他直接责任人员，由监察机关给予相应政务处分，并可以依法吊销有关机构或者责任人员的执业许可证件；构成犯罪的，依法追究刑事责任：（一）未履行艾滋病监测职责的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ff72401dd178_47 : Rule :=
  ⟨"医疗卫生机构违反本条例规定，有下列情形之一的，由县级以上人民政府卫生健康或者公安、司法行政等有关部门通报批评，给予警告，责令改正；造成艾滋病传播、流行或者其他严重后果的，对负有责任的主管人员和其他直接责任人员，由监察机关给予相应政务处分，并可以依法吊销有关机构或者责任人员的执业许可证件；构成犯罪的，依法追究刑事责任", .includeItem, ["未履行艾滋病监测职责的"]⟩
theorem rule_ff72401dd178_47 (e : Evidence) :
    review check_ff72401dd178_47 1 e = positive check_ff72401dd178_47.mode ↔
    e.scope check_ff72401dd178_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff72401dd178_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ff72401dd178_47 1 e
set_option maxRecDepth 4096 in
example : tests check_ff72401dd178_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ff72401dd178_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十六条（节选）　违反本条例规定，个人有下列行为之一的，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；有非法财物的，没收非法财物；构成犯罪的，依法追究刑事责任：（一）擅自进入边境特别控制区；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a83d2f297a4a_36 : Rule :=
  ⟨"违反本条例规定，个人有下列行为之一的，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；有非法财物的，没收非法财物；构成犯罪的，依法追究刑事责任", .includeItem, ["擅自进入边境特别控制区"]⟩
theorem rule_a83d2f297a4a_36 (e : Evidence) :
    review check_a83d2f297a4a_36 1 e = positive check_a83d2f297a4a_36.mode ↔
    e.scope check_a83d2f297a4a_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a83d2f297a4a_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a83d2f297a4a_36 1 e
set_option maxRecDepth 4096 in
example : tests check_a83d2f297a4a_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a83d2f297a4a_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十七条（节选）　违反本条例规定，个人有下列行为之一的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；有非法财物的，没收非法财物；构成犯罪的，依法追究刑事责任：（一）在边境地带从事测绘、摄影、科学考察等活动，未按规定报告、未在指定范围内实施作业、活动；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a83d2f297a4a_37 : Rule :=
  ⟨"违反本条例规定，个人有下列行为之一的，处五千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；有非法财物的，没收非法财物；构成犯罪的，依法追究刑事责任", .includeItem, ["在边境地带从事测绘、摄影、科学考察等活动，未按规定报告、未在指定范围内实施作业、活动"]⟩
theorem rule_a83d2f297a4a_37 (e : Evidence) :
    review check_a83d2f297a4a_37 1 e = positive check_a83d2f297a4a_37.mode ↔
    e.scope check_a83d2f297a4a_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a83d2f297a4a_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a83d2f297a4a_37 1 e
set_option maxRecDepth 4096 in
example : tests check_a83d2f297a4a_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a83d2f297a4a_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十四条（节选）　邮政企业、快递企业应当遵守下列规定：(一)设置封闭的、面积适宜的邮件、快件处理场所，符合邮政管理机构、国家安全和海关依法履行职责的要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2a37d639f7de_44 : Rule :=
  ⟨"邮政企业、快递企业应当遵守下列规定", .duty, ["设置封闭的、面积适宜的邮件、快件处理场所，符合邮政管理机构、国家安全和海关依法履行职责的要求"]⟩
theorem rule_2a37d639f7de_44 (e : Evidence) :
    review check_2a37d639f7de_44 1 e = positive check_2a37d639f7de_44.mode ↔
    e.scope check_2a37d639f7de_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a37d639f7de_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2a37d639f7de_44 1 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2a37d639f7de_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第五十条（节选）　本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ebf0ceac28a_50 : Rule :=
  ⟨"本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为", .includeItem, ["吸烟（含电子烟）、饮酒"]⟩
theorem rule_6ebf0ceac28a_50 (e : Evidence) :
    review check_6ebf0ceac28a_50 1 e = positive check_6ebf0ceac28a_50.mode ↔
    e.scope check_6ebf0ceac28a_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ebf0ceac28a_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ebf0ceac28a_50 1 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ebf0ceac28a_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第五十一条（节选）　本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ebf0ceac28a_51 : Rule :=
  ⟨"本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_6ebf0ceac28a_51 (e : Evidence) :
    review check_6ebf0ceac28a_51 1 e = positive check_6ebf0ceac28a_51.mode ↔
    e.scope check_6ebf0ceac28a_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ebf0ceac28a_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ebf0ceac28a_51 1 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_51 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ebf0ceac28a_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十一条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营，应当遵守下列规定：（一）使用的食品原辅料、食品添加剂、食品相关产品符合食品安全标准和国家相关规定，食品添加剂应当专区（柜）存放，并配备与食品添加剂使用量相适应的称量、计量工具；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_60dd0b435128_11 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营，应当遵守下列规定", .duty, ["使用的食品原辅料、食品添加剂、食品相关产品符合食品安全标准和国家相关规定，食品添加剂应当专区（柜）存放，并配备与食品添加剂使用量相适应的称量、计量工具"]⟩
theorem rule_60dd0b435128_11 (e : Evidence) :
    review check_60dd0b435128_11 1 e = positive check_60dd0b435128_11.mode ↔
    e.scope check_60dd0b435128_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60dd0b435128_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_60dd0b435128_11 1 e
set_option maxRecDepth 4096 in
example : tests check_60dd0b435128_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_60dd0b435128_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
