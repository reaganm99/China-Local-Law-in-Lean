import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十八条（节选）　人民调解员在调解工作中有下列行为之一的，由其所在的人民调解委员会给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘：（一）偏袒一方当事人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ccf5c4647fde_18 : Rule :=
  ⟨"人民调解员在调解工作中有下列行为之一的，由其所在的人民调解委员会给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘", .includeItem, ["偏袒一方当事人"]⟩
theorem rule_ccf5c4647fde_18 (e : Evidence) :
    review check_ccf5c4647fde_18 1 e = positive check_ccf5c4647fde_18.mode ↔
    e.scope check_ccf5c4647fde_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccf5c4647fde_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ccf5c4647fde_18 1 e
set_option maxRecDepth 4096 in
example : tests check_ccf5c4647fde_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ccf5c4647fde_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十条（节选）　经营者不得利用下列虚假的或者使人误解的价格手段诱骗交易相对人交易：（一）使用虚假或者误导的语言、文字、图片、视频、计量单位等标价;
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3496d91579d0_10 : Rule :=
  ⟨"经营者不得利用下列虚假的或者使人误解的价格手段诱骗交易相对人交易", .ban, ["使用虚假或者误导的语言、文字、图片、视频、计量单位等标价"]⟩
theorem rule_3496d91579d0_10 (e : Evidence) :
    review check_3496d91579d0_10 1 e = positive check_3496d91579d0_10.mode ↔
    e.scope check_3496d91579d0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3496d91579d0_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3496d91579d0_10 1 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3496d91579d0_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十一条（节选）　在供热管道及其附属设施安全保护距离范围内，任何单位和个人不得从事下列活动：（一）建造建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_99fc5d1f9424_41 : Rule :=
  ⟨"在供热管道及其附属设施安全保护距离范围内，任何单位和个人不得从事下列活动", .ban, ["建造建筑物、构筑物"]⟩
theorem rule_99fc5d1f9424_41 (e : Evidence) :
    review check_99fc5d1f9424_41 1 e = positive check_99fc5d1f9424_41.mode ↔
    e.scope check_99fc5d1f9424_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99fc5d1f9424_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_99fc5d1f9424_41 1 e
set_option maxRecDepth 4096 in
example : tests check_99fc5d1f9424_41 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_99fc5d1f9424_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十三条（节选）　经营者提供商品或者提供服务有下列欺诈行为的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务费用的三倍；增加赔偿的金额不足五百元的，为五百元：（一）进行虚假宣传，发布虚假广告，现场虚假演示和说明，雇佣他人进行欺骗性销售诱导，以及对消费者的承诺不予履行的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3bcca7453f14_33 : Rule :=
  ⟨"经营者提供商品或者提供服务有下列欺诈行为的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务费用的三倍；增加赔偿的金额不足五百元的，为五百元", .includeItem, ["进行虚假宣传，发布虚假广告，现场虚假演示和说明，雇佣他人进行欺骗性销售诱导，以及对消费者的承诺不予履行的"]⟩
theorem rule_3bcca7453f14_33 (e : Evidence) :
    review check_3bcca7453f14_33 1 e = positive check_3bcca7453f14_33.mode ↔
    e.scope check_3bcca7453f14_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bcca7453f14_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3bcca7453f14_33 1 e
set_option maxRecDepth 4096 in
example : tests check_3bcca7453f14_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3bcca7453f14_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十六条（节选）　从事农业机械维修经营活动的，不得有下列行为：（一）使用不符合农业机械安全技术标准的零配件；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7e82613b92be_16 : Rule :=
  ⟨"从事农业机械维修经营活动的，不得有下列行为", .ban, ["使用不符合农业机械安全技术标准的零配件"]⟩
theorem rule_7e82613b92be_16 (e : Evidence) :
    review check_7e82613b92be_16 1 e = positive check_7e82613b92be_16.mode ↔
    e.scope check_7e82613b92be_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e82613b92be_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7e82613b92be_16 1 e
set_option maxRecDepth 4096 in
example : tests check_7e82613b92be_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7e82613b92be_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第十条（节选）　有下列情形之一的，农业机械化主管部门不予登记：（一）依法须经认证的农业机械的产品而未经认证的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d56eaefacec4_10 : Rule :=
  ⟨"有下列情形之一的，农业机械化主管部门不予登记", .includeItem, ["依法须经认证的农业机械的产品而未经认证的"]⟩
theorem rule_d56eaefacec4_10 (e : Evidence) :
    review check_d56eaefacec4_10 1 e = positive check_d56eaefacec4_10.mode ↔
    e.scope check_d56eaefacec4_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d56eaefacec4_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d56eaefacec4_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d56eaefacec4_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d56eaefacec4_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十二条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府农业机械化主管部门责令改正，处以一百元以上五百元以下罚款：（一）未取得拖拉机、联合收割机驾驶操作证件，驾驶操作拖拉机、联合收割机的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d56eaefacec4_32 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上人民政府农业机械化主管部门责令改正，处以一百元以上五百元以下罚款", .includeItem, ["未取得拖拉机、联合收割机驾驶操作证件，驾驶操作拖拉机、联合收割机的"]⟩
theorem rule_d56eaefacec4_32 (e : Evidence) :
    review check_d56eaefacec4_32 1 e = positive check_d56eaefacec4_32.mode ↔
    e.scope check_d56eaefacec4_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d56eaefacec4_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d56eaefacec4_32 1 e
set_option maxRecDepth 4096 in
example : tests check_d56eaefacec4_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d56eaefacec4_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十七条（节选）　地下管线权属单位对所属管线履行下列安全运行责任：（一）建立安全生产责任制，开展日常管理和维护工作；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fbf0b50c0bdb_27 : Rule :=
  ⟨"地下管线权属单位对所属管线履行下列安全运行责任", .includeItem, ["建立安全生产责任制，开展日常管理和维护工作"]⟩
theorem rule_fbf0b50c0bdb_27 (e : Evidence) :
    review check_fbf0b50c0bdb_27 1 e = positive check_fbf0b50c0bdb_27.mode ↔
    e.scope check_fbf0b50c0bdb_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbf0b50c0bdb_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fbf0b50c0bdb_27 1 e
set_option maxRecDepth 4096 in
example : tests check_fbf0b50c0bdb_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fbf0b50c0bdb_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十二条（节选）　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，依照法律、法规和执业准则提供安全生产技术、管理服务，不得有下列行为：（一）超出资质业务范围从事安全技术、管理服务的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8f7023be3ad0_52 : Rule :=
  ⟨"承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，依照法律、法规和执业准则提供安全生产技术、管理服务，不得有下列行为", .includeItem, ["超出资质业务范围从事安全技术、管理服务的"]⟩
theorem rule_8f7023be3ad0_52 (e : Evidence) :
    review check_8f7023be3ad0_52 1 e = positive check_8f7023be3ad0_52.mode ↔
    e.scope check_8f7023be3ad0_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f7023be3ad0_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8f7023be3ad0_52 1 e
set_option maxRecDepth 4096 in
example : tests check_8f7023be3ad0_52 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8f7023be3ad0_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十六条（节选）　宗教活动场所管理组织应当履行下列职责：（一）团结和教育信教公民热爱祖国，拥护中国共产党的领导，践行社会主义核心价值观，遵守宪法、法律、法规和规章；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cb084507879e_26 : Rule :=
  ⟨"宗教活动场所管理组织应当履行下列职责", .role, ["团结和教育信教公民热爱祖国，拥护中国共产党的领导，践行社会主义核心价值观，遵守宪法、法律、法规和规章"]⟩
theorem rule_cb084507879e_26 (e : Evidence) :
    review check_cb084507879e_26 1 e = positive check_cb084507879e_26.mode ↔
    e.scope check_cb084507879e_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cb084507879e_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cb084507879e_26 1 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_26 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cb084507879e_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十二条（节选）　违反本办法，有下列行为之一的，由矿山安全行政主管部门予以处罚：（一）矿山建设工程的安全设施未经验收或验收不合格擅自投入生产的，依照《矿山安全法》第四十三条和《实施条例》第五十三条的规定处以５万元以上１０万元以下的罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0e915245e41b_42 : Rule :=
  ⟨"违反本办法，有下列行为之一的，由矿山安全行政主管部门予以处罚", .includeItem, ["矿山建设工程的安全设施未经验收或验收不合格擅自投入生产的，依照《矿山安全法》第四十三条和《实施条例》第五十三条的规定处以５万元以上１０万元以下的罚款"]⟩
theorem rule_0e915245e41b_42 (e : Evidence) :
    review check_0e915245e41b_42 1 e = positive check_0e915245e41b_42.mode ↔
    e.scope check_0e915245e41b_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e915245e41b_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0e915245e41b_42 1 e
set_option maxRecDepth 4096 in
example : tests check_0e915245e41b_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0e915245e41b_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十一条（节选）　市容环境卫生和城市管理行政执法人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职务上的便利收受他人财物或者谋取其他利益的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_788d88d6087e_41 : Rule :=
  ⟨"市容环境卫生和城市管理行政执法人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["利用职务上的便利收受他人财物或者谋取其他利益的"]⟩
theorem rule_788d88d6087e_41 (e : Evidence) :
    review check_788d88d6087e_41 1 e = positive check_788d88d6087e_41.mode ↔
    e.scope check_788d88d6087e_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_788d88d6087e_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_788d88d6087e_41 1 e
set_option maxRecDepth 4096 in
example : tests check_788d88d6087e_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_788d88d6087e_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十九条（节选）　禁止在古灌溉工程及其伴生的历史文化遗存的管理范围和保护范围内进行下列行为：（一）在古灌溉工程及其伴生的历史文化遗存上刻划、涂污；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12ea20c4d814_19 : Rule :=
  ⟨"禁止在古灌溉工程及其伴生的历史文化遗存的管理范围和保护范围内进行下列行为", .includeItem, ["在古灌溉工程及其伴生的历史文化遗存上刻划、涂污"]⟩
theorem rule_12ea20c4d814_19 (e : Evidence) :
    review check_12ea20c4d814_19 1 e = positive check_12ea20c4d814_19.mode ↔
    e.scope check_12ea20c4d814_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12ea20c4d814_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12ea20c4d814_19 1 e
set_option maxRecDepth 4096 in
example : tests check_12ea20c4d814_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12ea20c4d814_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第三十条（节选）　县级以上人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列处置措施：（一）划定气象灾害危险区域，组织人员撤离危险区域；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3041c040a94d_30 : Rule :=
  ⟨"县级以上人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列处置措施", .includeItem, ["划定气象灾害危险区域，组织人员撤离危险区域"]⟩
theorem rule_3041c040a94d_30 (e : Evidence) :
    review check_3041c040a94d_30 1 e = positive check_3041c040a94d_30.mode ↔
    e.scope check_3041c040a94d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3041c040a94d_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3041c040a94d_30 1 e
set_option maxRecDepth 4096 in
example : tests check_3041c040a94d_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3041c040a94d_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十一条（节选）　下列企业事业单位和其他生产经营者应当取得排污许可证：（一）排放工业废气或者有毒有害大气污染物的企业事业单位和集中供热设施的燃煤热源生产运营单位；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bed5e5192b3f_11 : Rule :=
  ⟨"下列企业事业单位和其他生产经营者应当取得排污许可证", .duty, ["排放工业废气或者有毒有害大气污染物的企业事业单位和集中供热设施的燃煤热源生产运营单位"]⟩
theorem rule_bed5e5192b3f_11 (e : Evidence) :
    review check_bed5e5192b3f_11 1 e = positive check_bed5e5192b3f_11.mode ↔
    e.scope check_bed5e5192b3f_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed5e5192b3f_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bed5e5192b3f_11 1 e
set_option maxRecDepth 4096 in
example : tests check_bed5e5192b3f_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bed5e5192b3f_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十八条（节选）　本条例中，下列专业用语的含义是：（一）共用部位包括建筑物的基础、内外承重墙体、柱、梁、楼板、屋顶、户外的墙面、门厅、楼梯间、走廊、通道、扶手、护栏、电梯井道、架空层以及设备间等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_165598f092ac_58 : Rule :=
  ⟨"本条例中，下列专业用语的含义是", .includeItem, ["共用部位包括建筑物的基础、内外承重墙体、柱、梁、楼板、屋顶、户外的墙面、门厅、楼梯间、走廊、通道、扶手、护栏、电梯井道、架空层以及设备间等"]⟩
theorem rule_165598f092ac_58 (e : Evidence) :
    review check_165598f092ac_58 1 e = positive check_165598f092ac_58.mode ↔
    e.scope check_165598f092ac_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_165598f092ac_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_165598f092ac_58 1 e
set_option maxRecDepth 4096 in
example : tests check_165598f092ac_58 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_165598f092ac_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十二条（节选）　企业事业单位应当按照以下规定落实环境风险防范措施：（一）开展突发生态环境事件风险评估和应急资源调查，编制突发生态环境事件应急预案，并报属地生态环境主管部门备案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9caedf8acae3_42 : Rule :=
  ⟨"企业事业单位应当按照以下规定落实环境风险防范措施", .duty, ["开展突发生态环境事件风险评估和应急资源调查，编制突发生态环境事件应急预案，并报属地生态环境主管部门备案"]⟩
theorem rule_9caedf8acae3_42 (e : Evidence) :
    review check_9caedf8acae3_42 1 e = positive check_9caedf8acae3_42.mode ↔
    e.scope check_9caedf8acae3_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9caedf8acae3_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9caedf8acae3_42 1 e
set_option maxRecDepth 4096 in
example : tests check_9caedf8acae3_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9caedf8acae3_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第四十三条（节选）　本条例下列用语的含义是：（一）供水单位，是指集中式供水单位和二次供水单位。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ab2880f1a728_43 : Rule :=
  ⟨"本条例下列用语的含义是", .includeItem, ["供水单位，是指集中式供水单位和二次供水单位"]⟩
theorem rule_ab2880f1a728_43 (e : Evidence) :
    review check_ab2880f1a728_43 1 e = positive check_ab2880f1a728_43.mode ↔
    e.scope check_ab2880f1a728_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ab2880f1a728_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ab2880f1a728_43 1 e
set_option maxRecDepth 4096 in
example : tests check_ab2880f1a728_43 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ab2880f1a728_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十九条（节选）　发电、变电、充（换）电设施的保护范围：（一）发电厂、变电站内与发、变电生产有关的设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cde6c0e0527e_19 : Rule :=
  ⟨"发电、变电、充（换）电设施的保护范围", .includeItem, ["发电厂、变电站内与发、变电生产有关的设施"]⟩
theorem rule_cde6c0e0527e_19 (e : Evidence) :
    review check_cde6c0e0527e_19 1 e = positive check_cde6c0e0527e_19.mode ↔
    e.scope check_cde6c0e0527e_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cde6c0e0527e_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cde6c0e0527e_19 1 e
set_option maxRecDepth 4096 in
example : tests check_cde6c0e0527e_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cde6c0e0527e_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十六条（节选）　任何组织和个人不得实施以下行为：（一）非法提供、归集、查询、公示、保存、使用、加工、传输及买卖信用信息；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_54615066a49c_36 : Rule :=
  ⟨"任何组织和个人不得实施以下行为", .ban, ["非法提供、归集、查询、公示、保存、使用、加工、传输及买卖信用信息"]⟩
theorem rule_54615066a49c_36 (e : Evidence) :
    review check_54615066a49c_36 1 e = positive check_54615066a49c_36.mode ↔
    e.scope check_54615066a49c_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_54615066a49c_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_54615066a49c_36 1 e
set_option maxRecDepth 4096 in
example : tests check_54615066a49c_36 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_54615066a49c_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十八条（节选）　借道通行或者变更车道，应当遵守下列规定：（一）让所借道路内行驶的车辆、行人优先通行；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_38 : Rule :=
  ⟨"借道通行或者变更车道，应当遵守下列规定", .duty, ["让所借道路内行驶的车辆、行人优先通行"]⟩
theorem rule_50e39f718b2e_38 (e : Evidence) :
    review check_50e39f718b2e_38 1 e = positive check_50e39f718b2e_38.mode ↔
    e.scope check_50e39f718b2e_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_38 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一百零四条（节选）　公安机关交通管理部门及其工作人员有下列行为之一的，对直接负责的主管人员、其他直接责任人员，或者有关工作人员给予处分；构成犯罪的，依法追究刑事责任：（一）为不符合法定条件的机动车发放机动车登记证书、号牌、行驶证、检验合格标志的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_104 : Rule :=
  ⟨"公安机关交通管理部门及其工作人员有下列行为之一的，对直接负责的主管人员、其他直接责任人员，或者有关工作人员给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["为不符合法定条件的机动车发放机动车登记证书、号牌、行驶证、检验合格标志的"]⟩
theorem rule_50e39f718b2e_104 (e : Evidence) :
    review check_50e39f718b2e_104 1 e = positive check_50e39f718b2e_104.mode ↔
    e.scope check_50e39f718b2e_104.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_104 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_104 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_104 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_104 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十条（节选）　地震工作主管部门应当加强下列区域、时段的震情监测和预测预报工作：（一）人口和建筑密集的城镇；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_32d46db29ecb_10 : Rule :=
  ⟨"地震工作主管部门应当加强下列区域、时段的震情监测和预测预报工作", .duty, ["人口和建筑密集的城镇"]⟩
theorem rule_32d46db29ecb_10 (e : Evidence) :
    review check_32d46db29ecb_10 1 e = positive check_32d46db29ecb_10.mode ↔
    e.scope check_32d46db29ecb_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32d46db29ecb_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_32d46db29ecb_10 1 e
set_option maxRecDepth 4096 in
example : tests check_32d46db29ecb_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_32d46db29ecb_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十条（节选）　有关人民政府抗震救灾指挥机构应当公告地震可能影响的区域范围和程度，并组织有关部门采取下列应急措施：（一）发布避震通知，必要时组织避震疏散；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_32d46db29ecb_30 : Rule :=
  ⟨"有关人民政府抗震救灾指挥机构应当公告地震可能影响的区域范围和程度，并组织有关部门采取下列应急措施", .duty, ["发布避震通知，必要时组织避震疏散"]⟩
theorem rule_32d46db29ecb_30 (e : Evidence) :
    review check_32d46db29ecb_30 1 e = positive check_32d46db29ecb_30.mode ↔
    e.scope check_32d46db29ecb_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32d46db29ecb_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_32d46db29ecb_30 1 e
set_option maxRecDepth 4096 in
example : tests check_32d46db29ecb_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_32d46db29ecb_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十一条（节选）　禁止食品小作坊、小经营店和食品小摊点生产经营下列食品：（一）用非食品原料生产的食品或者添加食品添加剂以外的化学物质和其他可能危害人体健康物质的食品，或者用回收食品作为原料生产的食品；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a1ca83c44c25_21 : Rule :=
  ⟨"禁止食品小作坊、小经营店和食品小摊点生产经营下列食品", .includeItem, ["用非食品原料生产的食品或者添加食品添加剂以外的化学物质和其他可能危害人体健康物质的食品，或者用回收食品作为原料生产的食品"]⟩
theorem rule_a1ca83c44c25_21 (e : Evidence) :
    review check_a1ca83c44c25_21 1 e = positive check_a1ca83c44c25_21.mode ↔
    e.scope check_a1ca83c44c25_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a1ca83c44c25_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a1ca83c44c25_21 1 e
set_option maxRecDepth 4096 in
example : tests check_a1ca83c44c25_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a1ca83c44c25_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
