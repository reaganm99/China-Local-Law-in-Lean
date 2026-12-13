import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第六条（节选）　专业技术人员接受继续教育，享有下列权利：（一）每年脱产接受继续教育时间累计不少于12天；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_580fd4d878e2_6 : Rule :=
  ⟨"专业技术人员接受继续教育，享有下列权利：", .right, ["每年脱产接受继续教育时间累计不少于12天；"]⟩
theorem rule_580fd4d878e2_6 (e : Evidence) :
    review check_580fd4d878e2_6 1 e = positive check_580fd4d878e2_6.mode ↔
    e.scope check_580fd4d878e2_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_580fd4d878e2_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_580fd4d878e2_6 1 e
set_option maxRecDepth 4096 in
example : tests check_580fd4d878e2_6 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_580fd4d878e2_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第八条（节选）　专业技术人员所在单位在继续教育工作中的职责：（一）根据有关主管部门的继续教育规划、计划，结合本单位的实际，制定具体实施办法，并组织实施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_580fd4d878e2_8 : Rule :=
  ⟨"专业技术人员所在单位在继续教育工作中的职责：", .includeItem, ["根据有关主管部门的继续教育规划、计划，结合本单位的实际，制定具体实施办法，并组织实施；"]⟩
theorem rule_580fd4d878e2_8 (e : Evidence) :
    review check_580fd4d878e2_8 1 e = positive check_580fd4d878e2_8.mode ↔
    e.scope check_580fd4d878e2_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_580fd4d878e2_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_580fd4d878e2_8 1 e
set_option maxRecDepth 4096 in
example : tests check_580fd4d878e2_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_580fd4d878e2_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第六条（节选）　乡、镇人民政府负责本行政区域内的行政工作，行使下列职权：（一）执行乡、镇人民代表大会的决议和上级国家行政机关的决定和命令，发布决定和命令；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3612aca98493_6 : Rule :=
  ⟨"乡、镇人民政府负责本行政区域内的行政工作，行使下列职权：", .role, ["执行乡、镇人民代表大会的决议和上级国家行政机关的决定和命令，发布决定和命令；"]⟩
theorem rule_3612aca98493_6 (e : Evidence) :
    review check_3612aca98493_6 1 e = positive check_3612aca98493_6.mode ↔
    e.scope check_3612aca98493_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3612aca98493_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3612aca98493_6 1 e
set_option maxRecDepth 4096 in
example : tests check_3612aca98493_6 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3612aca98493_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第九条（节选）　产品质量监督检查的重点是：（一）可能危及人体健康和人身、财产安全的产品；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b117e7da3da_9 : Rule :=
  ⟨"产品质量监督检查的重点是：", .includeItem, ["可能危及人体健康和人身、财产安全的产品；"]⟩
theorem rule_1b117e7da3da_9 (e : Evidence) :
    review check_1b117e7da3da_9 1 e = positive check_1b117e7da3da_9.mode ↔
    e.scope check_1b117e7da3da_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b117e7da3da_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b117e7da3da_9 1 e
set_option maxRecDepth 4096 in
example : tests check_1b117e7da3da_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b117e7da3da_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十七条（节选）　任何单位和个人不得为生产者、销售者的产品质量违法行为提供下列条件：（一）技术、场地、设备、仓储、保管或者交通运输工具；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b117e7da3da_17 : Rule :=
  ⟨"任何单位和个人不得为生产者、销售者的产品质量违法行为提供下列条件：", .includeItem, ["技术、场地、设备、仓储、保管或者交通运输工具；"]⟩
theorem rule_1b117e7da3da_17 (e : Evidence) :
    review check_1b117e7da3da_17 1 e = positive check_1b117e7da3da_17.mode ↔
    e.scope check_1b117e7da3da_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b117e7da3da_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b117e7da3da_17 1 e
set_option maxRecDepth 4096 in
example : tests check_1b117e7da3da_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b117e7da3da_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十三条（节选）　产品质量监督检查和检验的依据：（一）法律、法规和规章的规定；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b117e7da3da_23 : Rule :=
  ⟨"产品质量监督检查和检验的依据：", .includeItem, ["法律、法规和规章的规定；"]⟩
theorem rule_1b117e7da3da_23 (e : Evidence) :
    review check_1b117e7da3da_23 1 e = positive check_1b117e7da3da_23.mode ↔
    e.scope check_1b117e7da3da_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b117e7da3da_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b117e7da3da_23 1 e
set_option maxRecDepth 4096 in
example : tests check_1b117e7da3da_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b117e7da3da_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十七条（节选）　生产者、销售者或者服务业经营者不得生产、销售、使用下列产品：（一）不符合保障人体健康和人身、财产安全的国家标准、行业标准的产品；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b117e7da3da_27 : Rule :=
  ⟨"生产者、销售者或者服务业经营者不得生产、销售、使用下列产品：", .ban, ["不符合保障人体健康和人身、财产安全的国家标准、行业标准的产品；"]⟩
theorem rule_1b117e7da3da_27 (e : Evidence) :
    review check_1b117e7da3da_27 1 e = positive check_1b117e7da3da_27.mode ↔
    e.scope check_1b117e7da3da_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b117e7da3da_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b117e7da3da_27 1 e
set_option maxRecDepth 4096 in
example : tests check_1b117e7da3da_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b117e7da3da_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第五条（节选）　消费者在购买、使用商品或者接受服务时，享有下列权利：（一）自主选择商品和服务；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3bcca7453f14_5 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，享有下列权利：", .right, ["自主选择商品和服务；"]⟩
theorem rule_3bcca7453f14_5 (e : Evidence) :
    review check_3bcca7453f14_5 1 e = positive check_3bcca7453f14_5.mode ↔
    e.scope check_3bcca7453f14_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bcca7453f14_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3bcca7453f14_5 1 e
set_option maxRecDepth 4096 in
example : tests check_3bcca7453f14_5 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3bcca7453f14_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十三条（节选）　消费者协会履行下列职责：（一）宣传、贯彻保护消费者权益的法律、法规；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3bcca7453f14_23 : Rule :=
  ⟨"消费者协会履行下列职责：", .role, ["宣传、贯彻保护消费者权益的法律、法规；"]⟩
theorem rule_3bcca7453f14_23 (e : Evidence) :
    review check_3bcca7453f14_23 1 e = positive check_3bcca7453f14_23.mode ↔
    e.scope check_3bcca7453f14_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bcca7453f14_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3bcca7453f14_23 1 e
set_option maxRecDepth 4096 in
example : tests check_3bcca7453f14_23 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3bcca7453f14_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十六条（节选）　协商无效的，可选择下列方式请求保护：（一）向消费者协会投诉；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3bcca7453f14_26 : Rule :=
  ⟨"协商无效的，可选择下列方式请求保护：", .includeItem, ["向消费者协会投诉；"]⟩
theorem rule_3bcca7453f14_26 (e : Evidence) :
    review check_3bcca7453f14_26 1 e = positive check_3bcca7453f14_26.mode ↔
    e.scope check_3bcca7453f14_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bcca7453f14_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3bcca7453f14_26 1 e
set_option maxRecDepth 4096 in
example : tests check_3bcca7453f14_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3bcca7453f14_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十四条（节选）　有下列情形之一的，劳动合同中止履行：（一）用人单位和劳动者协商一致的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_99e644f36e45_24 : Rule :=
  ⟨"有下列情形之一的，劳动合同中止履行：", .includeItem, ["用人单位和劳动者协商一致的；"]⟩
theorem rule_99e644f36e45_24 (e : Evidence) :
    review check_99e644f36e45_24 1 e = positive check_99e644f36e45_24.mode ↔
    e.scope check_99e644f36e45_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e644f36e45_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_99e644f36e45_24 1 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_99e644f36e45_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十条（节选）　用人单位有下列情形之一的，劳动者可以随时通知用人单位解除劳动合同：（一）在试用期内的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_99e644f36e45_30 : Rule :=
  ⟨"用人单位有下列情形之一的，劳动者可以随时通知用人单位解除劳动合同：", .includeItem, ["在试用期内的；"]⟩
theorem rule_99e644f36e45_30 (e : Evidence) :
    review check_99e644f36e45_30 1 e = positive check_99e644f36e45_30.mode ↔
    e.scope check_99e644f36e45_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e644f36e45_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_99e644f36e45_30 1 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_99e644f36e45_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十一条（节选）　劳动者有下列情形之一的，用人单位可以解除劳动合同：（一）在试用期间被证明不符合录用条件的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_99e644f36e45_31 : Rule :=
  ⟨"劳动者有下列情形之一的，用人单位可以解除劳动合同：", .includeItem, ["在试用期间被证明不符合录用条件的；"]⟩
theorem rule_99e644f36e45_31 (e : Evidence) :
    review check_99e644f36e45_31 1 e = positive check_99e644f36e45_31.mode ↔
    e.scope check_99e644f36e45_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e644f36e45_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_99e644f36e45_31 1 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_99e644f36e45_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十二条（节选）　有下列情形之一的，用人单位可以解除劳动合同，但应提前三十日以书面形式通知劳动者本人：（一）劳动者患病或者非因工负伤，医疗期满后，不能从事原工作也不能从事用人单位另行安排的工作的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_99e644f36e45_32 : Rule :=
  ⟨"有下列情形之一的，用人单位可以解除劳动合同，但应提前三十日以书面形式通知劳动者本人：", .includeItem, ["劳动者患病或者非因工负伤，医疗期满后，不能从事原工作也不能从事用人单位另行安排的工作的；"]⟩
theorem rule_99e644f36e45_32 (e : Evidence) :
    review check_99e644f36e45_32 1 e = positive check_99e644f36e45_32.mode ↔
    e.scope check_99e644f36e45_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e644f36e45_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_99e644f36e45_32 1 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_99e644f36e45_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十四条（节选）　劳动者有下列情形之一的，用人单位不得解除劳动合同：（一）患职业病或者因工负伤，经劳动能力鉴定委员会鉴定为一级至十级伤残，丧失或者部分丧失劳动能力的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_99e644f36e45_34 : Rule :=
  ⟨"劳动者有下列情形之一的，用人单位不得解除劳动合同：", .includeItem, ["患职业病或者因工负伤，经劳动能力鉴定委员会鉴定为一级至十级伤残，丧失或者部分丧失劳动能力的；"]⟩
theorem rule_99e644f36e45_34 (e : Evidence) :
    review check_99e644f36e45_34 1 e = positive check_99e644f36e45_34.mode ↔
    e.scope check_99e644f36e45_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e644f36e45_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_99e644f36e45_34 1 e
set_option maxRecDepth 4096 in
example : tests check_99e644f36e45_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_99e644f36e45_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第八条（节选）　国有、集体及其控股企业以外的其他企业应当公开下列事项：（一）年度生产经营目标及完成情况，财务预决算；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_09f06efc14a4_8 : Rule :=
  ⟨"国有、集体及其控股企业以外的其他企业应当公开下列事项：", .includeItem, ["年度生产经营目标及完成情况，财务预决算；"]⟩
theorem rule_09f06efc14a4_8 (e : Evidence) :
    review check_09f06efc14a4_8 1 e = positive check_09f06efc14a4_8.mode ↔
    e.scope check_09f06efc14a4_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_09f06efc14a4_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_09f06efc14a4_8 1 e
set_option maxRecDepth 4096 in
example : tests check_09f06efc14a4_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_09f06efc14a4_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第七条（节选）　经营者不得采用下列形式进行价格欺骗，损害其他经营者或者消费者的合法权益：（一）谎称降价；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_7 : Rule :=
  ⟨"经营者不得采用下列形式进行价格欺骗，损害其他经营者或者消费者的合法权益：", .ban, ["谎称降价；"]⟩
theorem rule_3d6bc906a97c_7 (e : Evidence) :
    review check_3d6bc906a97c_7 1 e = positive check_3d6bc906a97c_7.mode ↔
    e.scope check_3d6bc906a97c_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_7 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_7 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十条（节选）　经营者不得有下列行为，假冒他人的注册商标：（一）未经注册商标所有人许可，在同一种商品或者类似商品上使用与其注册商标相同或者近似的商标；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_10 : Rule :=
  ⟨"经营者不得有下列行为，假冒他人的注册商标：", .ban, ["未经注册商标所有人许可，在同一种商品或者类似商品上使用与其注册商标相同或者近似的商标；"]⟩
theorem rule_3d6bc906a97c_10 (e : Evidence) :
    review check_3d6bc906a97c_10 1 e = positive check_3d6bc906a97c_10.mode ↔
    e.scope check_3d6bc906a97c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_10 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十八条（节选）　经营者在从事交易时，不得实施下列行为妨碍公平竞争：（一）胁迫他人同自己交易；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_18 : Rule :=
  ⟨"经营者在从事交易时，不得实施下列行为妨碍公平竞争：", .ban, ["胁迫他人同自己交易；"]⟩
theorem rule_3d6bc906a97c_18 (e : Evidence) :
    review check_3d6bc906a97c_18 1 e = positive check_3d6bc906a97c_18.mode ↔
    e.scope check_3d6bc906a97c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_18 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十一条（节选）　公用企业或者其他依法具有独占地位的经营者，不得采取下列限制公平竞争的行为：（一）限定消费者只能购买或者使用其提供的或者指定的经营者的商品，而不得购买或者使用其他经营者提供的符合技术标准要求的同类商品；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_21 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得采取下列限制公平竞争的行为：", .ban, ["限定消费者只能购买或者使用其提供的或者指定的经营者的商品，而不得购买或者使用其他经营者提供的符合技术标准要求的同类商品；"]⟩
theorem rule_3d6bc906a97c_21 (e : Evidence) :
    review check_3d6bc906a97c_21 1 e = positive check_3d6bc906a97c_21.mode ↔
    e.scope check_3d6bc906a97c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_21 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十三条（节选）　经营者之间不得实施以损害其他竞争对手利益为目的下列联合行为：（一）划定商品市场；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_23 : Rule :=
  ⟨"经营者之间不得实施以损害其他竞争对手利益为目的下列联合行为：", .ban, ["划定商品市场；"]⟩
theorem rule_3d6bc906a97c_23 (e : Evidence) :
    review check_3d6bc906a97c_23 1 e = positive check_3d6bc906a97c_23.mode ↔
    e.scope check_3d6bc906a97c_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_23 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十四条（节选）　有利于社会经济发展和社会公共利益的下列行为不属于不正当竞争行为：（一）为降低成本，改进质量，提高效益而统一商品规格，或者共同开发商品交易市场的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_24 : Rule :=
  ⟨"有利于社会经济发展和社会公共利益的下列行为不属于不正当竞争行为：", .includeItem, ["为降低成本，改进质量，提高效益而统一商品规格，或者共同开发商品交易市场的；"]⟩
theorem rule_3d6bc906a97c_24 (e : Evidence) :
    review check_3d6bc906a97c_24 1 e = positive check_3d6bc906a97c_24.mode ↔
    e.scope check_3d6bc906a97c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_24 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十九条（节选）　监督检查部门在检查不正当竞争行为时，依法行使下列职权：（一）按照规定程序询问被检查的经营者、利害关系人、证明人，并要求其提供证明材料或者与不正当竞争行为有关的其他资料，当事人或者有关人员应当如实回答询问，并协助调查或者检查，不得阻挠。
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d6bc906a97c_29 : Rule :=
  ⟨"监督检查部门在检查不正当竞争行为时，依法行使下列职权：", .role, ["按照规定程序询问被检查的经营者、利害关系人、证明人，并要求其提供证明材料或者与不正当竞争行为有关的其他资料，当事人或者有关人员应当如实回答询问，并协助调查或者检查，不得阻挠。"]⟩
theorem rule_3d6bc906a97c_29 (e : Evidence) :
    review check_3d6bc906a97c_29 1 e = positive check_3d6bc906a97c_29.mode ↔
    e.scope check_3d6bc906a97c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d6bc906a97c_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d6bc906a97c_29 1 e
set_option maxRecDepth 4096 in
example : tests check_3d6bc906a97c_29 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d6bc906a97c_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十四条（节选）　对下列项目的考评或者鉴定的组织，成员中应当以中医专家为主：（一）中医科研课题的立项、鉴定（评审）和成果评奖；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b10012f1c9bd_14 : Rule :=
  ⟨"对下列项目的考评或者鉴定的组织，成员中应当以中医专家为主：", .includeItem, ["中医科研课题的立项、鉴定（评审）和成果评奖；"]⟩
theorem rule_b10012f1c9bd_14 (e : Evidence) :
    review check_b10012f1c9bd_14 1 e = positive check_b10012f1c9bd_14.mode ↔
    e.scope check_b10012f1c9bd_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b10012f1c9bd_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b10012f1c9bd_14 1 e
set_option maxRecDepth 4096 in
example : tests check_b10012f1c9bd_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b10012f1c9bd_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十五条（节选）　有下列情形之一的单位和个人，由县级以上人民政府及其卫生行政部门予以表彰、奖励：（一）贯彻执行中医法律、法规和政策，对促进中医事业发展有重大贡献的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b10012f1c9bd_15 : Rule :=
  ⟨"有下列情形之一的单位和个人，由县级以上人民政府及其卫生行政部门予以表彰、奖励：", .includeItem, ["贯彻执行中医法律、法规和政策，对促进中医事业发展有重大贡献的；"]⟩
theorem rule_b10012f1c9bd_15 (e : Evidence) :
    review check_b10012f1c9bd_15 1 e = positive check_b10012f1c9bd_15.mode ↔
    e.scope check_b10012f1c9bd_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b10012f1c9bd_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b10012f1c9bd_15 1 e
set_option maxRecDepth 4096 in
example : tests check_b10012f1c9bd_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b10012f1c9bd_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十条（节选）　禁止下列危害地下管线安全运行的行为：（一）擅自压占地下管线进行建设；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fbf0b50c0bdb_30 : Rule :=
  ⟨"禁止下列危害地下管线安全运行的行为：", .ban, ["擅自压占地下管线进行建设；"]⟩
theorem rule_fbf0b50c0bdb_30 (e : Evidence) :
    review check_fbf0b50c0bdb_30 1 e = positive check_fbf0b50c0bdb_30.mode ↔
    e.scope check_fbf0b50c0bdb_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbf0b50c0bdb_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fbf0b50c0bdb_30 1 e
set_option maxRecDepth 4096 in
example : tests check_fbf0b50c0bdb_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fbf0b50c0bdb_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十条（节选）　划定基本农田保护区，应当遵循以下原则：（一）合理布局，集中连片；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8cc958491582_10 : Rule :=
  ⟨"划定基本农田保护区，应当遵循以下原则：", .duty, ["合理布局，集中连片；"]⟩
theorem rule_8cc958491582_10 (e : Evidence) :
    review check_8cc958491582_10 1 e = positive check_8cc958491582_10.mode ↔
    e.scope check_8cc958491582_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc958491582_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8cc958491582_10 1 e
set_option maxRecDepth 4096 in
example : tests check_8cc958491582_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8cc958491582_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十二条（节选）　下列耕地应当划入基本农田保护区：（一）经国务院有关主管部门或者县级以上人民政府批准确定的粮、油、糖生产基地内的耕地；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8cc958491582_12 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区：", .includeItem, ["经国务院有关主管部门或者县级以上人民政府批准确定的粮、油、糖生产基地内的耕地；"]⟩
theorem rule_8cc958491582_12 (e : Evidence) :
    review check_8cc958491582_12 1 e = positive check_8cc958491582_12.mode ↔
    e.scope check_8cc958491582_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc958491582_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8cc958491582_12 1 e
set_option maxRecDepth 4096 in
example : tests check_8cc958491582_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8cc958491582_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十五条（节选）　普及推广的农业技术，应当具备下列条件之一：（一）经县级以上有关部门确认的农业科技成果；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70da0b228b39_15 : Rule :=
  ⟨"普及推广的农业技术，应当具备下列条件之一：", .includeItem, ["经县级以上有关部门确认的农业科技成果；"]⟩
theorem rule_70da0b228b39_15 (e : Evidence) :
    review check_70da0b228b39_15 1 e = positive check_70da0b228b39_15.mode ↔
    e.scope check_70da0b228b39_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70da0b228b39_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70da0b228b39_15 1 e
set_option maxRecDepth 4096 in
example : tests check_70da0b228b39_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70da0b228b39_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十九条（节选）　在农业第一线工作的专业农业技术推广人员，按照国家和自治区的规定可享受下列待遇：（一）凡设在县城以下（不含县城）的农业技术推广机构，具有技术员以上技术职称的人员，经考核完成技术推广任务的，享受岗位浮动工资；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70da0b228b39_29 : Rule :=
  ⟨"在农业第一线工作的专业农业技术推广人员，按照国家和自治区的规定可享受下列待遇：", .includeItem, ["凡设在县城以下（不含县城）的农业技术推广机构，具有技术员以上技术职称的人员，经考核完成技术推广任务的，享受岗位浮动工资；"]⟩
theorem rule_70da0b228b39_29 (e : Evidence) :
    review check_70da0b228b39_29 1 e = positive check_70da0b228b39_29.mode ↔
    e.scope check_70da0b228b39_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70da0b228b39_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70da0b228b39_29 1 e
set_option maxRecDepth 4096 in
example : tests check_70da0b228b39_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70da0b228b39_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十二条（节选）　在农业技术推广工作中，有下列事迹之一的单位和个人，由各级人民政府或农业技术推广部门按有关规定，给予表彰和奖励：（一）推广科技成果，促进农业发展，取得显著成绩的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70da0b228b39_32 : Rule :=
  ⟨"在农业技术推广工作中，有下列事迹之一的单位和个人，由各级人民政府或农业技术推广部门按有关规定，给予表彰和奖励：", .includeItem, ["推广科技成果，促进农业发展，取得显著成绩的；"]⟩
theorem rule_70da0b228b39_32 (e : Evidence) :
    review check_70da0b228b39_32 1 e = positive check_70da0b228b39_32.mode ↔
    e.scope check_70da0b228b39_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70da0b228b39_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70da0b228b39_32 1 e
set_option maxRecDepth 4096 in
example : tests check_70da0b228b39_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70da0b228b39_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二十三条（节选）　教师有下列行为之一的，由所在学校、其他教育机构或者教育行政部门依照《中华人民共和国教师法》《教师资格条例》的规定进行处理：（一）故意不完成教育教学任务，给教育教学造成损失的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0b1039559448_23 : Rule :=
  ⟨"教师有下列行为之一的，由所在学校、其他教育机构或者教育行政部门依照《中华人民共和国教师法》《教师资格条例》的规定进行处理：", .includeItem, ["故意不完成教育教学任务，给教育教学造成损失的；"]⟩
theorem rule_0b1039559448_23 (e : Evidence) :
    review check_0b1039559448_23 1 e = positive check_0b1039559448_23.mode ↔
    e.scope check_0b1039559448_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b1039559448_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0b1039559448_23 1 e
set_option maxRecDepth 4096 in
example : tests check_0b1039559448_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0b1039559448_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第六条（节选）　各级人民政府应当对下列文物实行重点保护：（一）长城、岩画、石窟寺、大型古文化遗址、古脊椎动物化石遗址、古植物化石遗址、古墓葬、古建筑；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c16c85cf3155_6 : Rule :=
  ⟨"各级人民政府应当对下列文物实行重点保护：", .duty, ["长城、岩画、石窟寺、大型古文化遗址、古脊椎动物化石遗址、古植物化石遗址、古墓葬、古建筑；"]⟩
theorem rule_c16c85cf3155_6 (e : Evidence) :
    review check_c16c85cf3155_6 1 e = positive check_c16c85cf3155_6.mode ↔
    e.scope check_c16c85cf3155_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c16c85cf3155_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c16c85cf3155_6 1 e
set_option maxRecDepth 4096 in
example : tests check_c16c85cf3155_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c16c85cf3155_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第八条（节选）　对于下列没有国家标准和行业标准，且又需要在自治区行政区域内统一技术要求的，应当制定自治区地方标准：（一）工业产品的品种、规格、质量、等级或安全、卫生要求和工业产品的设计、生产、检验、包装、储运、使用的方法或安全、卫生要求；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f50ca03f939c_8 : Rule :=
  ⟨"对于下列没有国家标准和行业标准，且又需要在自治区行政区域内统一技术要求的，应当制定自治区地方标准：", .includeItem, ["工业产品的品种、规格、质量、等级或安全、卫生要求和工业产品的设计、生产、检验、包装、储运、使用的方法或安全、卫生要求；"]⟩
theorem rule_f50ca03f939c_8 (e : Evidence) :
    review check_f50ca03f939c_8 1 e = positive check_f50ca03f939c_8.mode ↔
    e.scope check_f50ca03f939c_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f50ca03f939c_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f50ca03f939c_8 1 e
set_option maxRecDepth 4096 in
example : tests check_f50ca03f939c_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f50ca03f939c_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第九条（节选）　地方标准分为强制性标准和推荐性标准，强制性标准包括：（一）工业产品及工业产品设计、生产、检验、包装、储运和使用中的安全、卫生标准；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f50ca03f939c_9 : Rule :=
  ⟨"地方标准分为强制性标准和推荐性标准，强制性标准包括：", .includeItem, ["工业产品及工业产品设计、生产、检验、包装、储运和使用中的安全、卫生标准；"]⟩
theorem rule_f50ca03f939c_9 (e : Evidence) :
    review check_f50ca03f939c_9 1 e = positive check_f50ca03f939c_9.mode ↔
    e.scope check_f50ca03f939c_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f50ca03f939c_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f50ca03f939c_9 1 e
set_option maxRecDepth 4096 in
example : tests check_f50ca03f939c_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f50ca03f939c_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十一条（节选）　下列产品不得销售：（一）不符合强制性标准的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f50ca03f939c_21 : Rule :=
  ⟨"下列产品不得销售：", .includeItem, ["不符合强制性标准的；"]⟩
theorem rule_f50ca03f939c_21 (e : Evidence) :
    review check_f50ca03f939c_21 1 e = positive check_f50ca03f939c_21.mode ↔
    e.scope check_f50ca03f939c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f50ca03f939c_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f50ca03f939c_21 1 e
set_option maxRecDepth 4096 in
example : tests check_f50ca03f939c_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f50ca03f939c_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十四条（节选）　县级以上人民政府标准化行政主管部门对标准化工作实施监督检查，可采取下列措施：（一）进入实施标准活动场所进行检查；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f50ca03f939c_24 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门对标准化工作实施监督检查，可采取下列措施：", .includeItem, ["进入实施标准活动场所进行检查；"]⟩
theorem rule_f50ca03f939c_24 (e : Evidence) :
    review check_f50ca03f939c_24 1 e = positive check_f50ca03f939c_24.mode ↔
    e.scope check_f50ca03f939c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f50ca03f939c_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f50ca03f939c_24 1 e
set_option maxRecDepth 4096 in
example : tests check_f50ca03f939c_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f50ca03f939c_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十九条（节选）　违反本办法规定，有下列行为之一的，由县级以上地方人民政府标准化行政主管部门或有关行政主管部门在各自的职权范围内责令限期改正，并可通报批评：（一）企业产品未附有标识或与其标识不符合的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f50ca03f939c_29 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由县级以上地方人民政府标准化行政主管部门或有关行政主管部门在各自的职权范围内责令限期改正，并可通报批评：", .includeItem, ["企业产品未附有标识或与其标识不符合的；"]⟩
theorem rule_f50ca03f939c_29 (e : Evidence) :
    review check_f50ca03f939c_29 1 e = positive check_f50ca03f939c_29.mode ↔
    e.scope check_f50ca03f939c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f50ca03f939c_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f50ca03f939c_29 1 e
set_option maxRecDepth 4096 in
example : tests check_f50ca03f939c_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f50ca03f939c_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十八条（节选）　市容环境卫生责任区的责任标准是：（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_788d88d6087e_18 : Rule :=
  ⟨"市容环境卫生责任区的责任标准是：", .includeItem, ["保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；"]⟩
theorem rule_788d88d6087e_18 (e : Evidence) :
    review check_788d88d6087e_18 1 e = positive check_788d88d6087e_18.mode ↔
    e.scope check_788d88d6087e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_788d88d6087e_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_788d88d6087e_18 1 e
set_option maxRecDepth 4096 in
example : tests check_788d88d6087e_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_788d88d6087e_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十九条（节选）　城市内的工程施工现场应当符合下列规定：（一）在批准的占地范围内封闭作业；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_788d88d6087e_29 : Rule :=
  ⟨"城市内的工程施工现场应当符合下列规定：", .duty, ["在批准的占地范围内封闭作业；"]⟩
theorem rule_788d88d6087e_29 (e : Evidence) :
    review check_788d88d6087e_29 1 e = positive check_788d88d6087e_29.mode ↔
    e.scope check_788d88d6087e_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_788d88d6087e_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_788d88d6087e_29 1 e
set_option maxRecDepth 4096 in
example : tests check_788d88d6087e_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_788d88d6087e_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十条（节选）　禁止下列影响环境卫生的行为：（一）在公共场所随地吐痰、擤鼻涕、便溺；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_788d88d6087e_30 : Rule :=
  ⟨"禁止下列影响环境卫生的行为：", .ban, ["在公共场所随地吐痰、擤鼻涕、便溺；"]⟩
theorem rule_788d88d6087e_30 (e : Evidence) :
    review check_788d88d6087e_30 1 e = positive check_788d88d6087e_30.mode ↔
    e.scope check_788d88d6087e_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_788d88d6087e_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_788d88d6087e_30 1 e
set_option maxRecDepth 4096 in
example : tests check_788d88d6087e_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_788d88d6087e_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十三条（节选）　建设工程勘察、设计注册执业人员和其他专业技术人员从事建设工程勘察、设计活动，不得有下列行为：（一）超越执业资格证书许可的范围从事建设工程勘察、设计活动；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ee58cbdb214_13 : Rule :=
  ⟨"建设工程勘察、设计注册执业人员和其他专业技术人员从事建设工程勘察、设计活动，不得有下列行为：", .ban, ["超越执业资格证书许可的范围从事建设工程勘察、设计活动；"]⟩
theorem rule_6ee58cbdb214_13 (e : Evidence) :
    review check_6ee58cbdb214_13 1 e = positive check_6ee58cbdb214_13.mode ↔
    e.scope check_6ee58cbdb214_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee58cbdb214_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ee58cbdb214_13 1 e
set_option maxRecDepth 4096 in
example : tests check_6ee58cbdb214_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ee58cbdb214_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十七条（节选）　下列建设工程的勘察、设计，经有关主管部门批准，可以直接发包：（一）采用特定的专利或者专有技术的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ee58cbdb214_17 : Rule :=
  ⟨"下列建设工程的勘察、设计，经有关主管部门批准，可以直接发包：", .includeItem, ["采用特定的专利或者专有技术的；"]⟩
theorem rule_6ee58cbdb214_17 (e : Evidence) :
    review check_6ee58cbdb214_17 1 e = positive check_6ee58cbdb214_17.mode ↔
    e.scope check_6ee58cbdb214_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee58cbdb214_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ee58cbdb214_17 1 e
set_option maxRecDepth 4096 in
example : tests check_6ee58cbdb214_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ee58cbdb214_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十一条（节选）　编制建设工程勘察、设计文件应当真实、准确并符合下列规定：（一）建设工程项目可行性批准文件和城乡规划要求；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ee58cbdb214_21 : Rule :=
  ⟨"编制建设工程勘察、设计文件应当真实、准确并符合下列规定：", .duty, ["建设工程项目可行性批准文件和城乡规划要求；"]⟩
theorem rule_6ee58cbdb214_21 (e : Evidence) :
    review check_6ee58cbdb214_21 1 e = positive check_6ee58cbdb214_21.mode ↔
    e.scope check_6ee58cbdb214_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee58cbdb214_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ee58cbdb214_21 1 e
set_option maxRecDepth 4096 in
example : tests check_6ee58cbdb214_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ee58cbdb214_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十八条（节选）　违反本条例规定，建设单位有下列行为之一的，责令改正，处二十万元以上五十万元以下的罚款：（一）迫使承包方以低于国家规定的收费标准竞标的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ee58cbdb214_38 : Rule :=
  ⟨"违反本条例规定，建设单位有下列行为之一的，责令改正，处二十万元以上五十万元以下的罚款：", .includeItem, ["迫使承包方以低于国家规定的收费标准竞标的；"]⟩
theorem rule_6ee58cbdb214_38 (e : Evidence) :
    review check_6ee58cbdb214_38 1 e = positive check_6ee58cbdb214_38.mode ↔
    e.scope check_6ee58cbdb214_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee58cbdb214_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ee58cbdb214_38 1 e
set_option maxRecDepth 4096 in
example : tests check_6ee58cbdb214_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ee58cbdb214_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第五条（节选）　其主要职责是：（一）贯彻实施有关技术市场的法律、法规、规章和政策；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a00ab540ea8_5 : Rule :=
  ⟨"其主要职责是：", .includeItem, ["贯彻实施有关技术市场的法律、法规、规章和政策；"]⟩
theorem rule_3a00ab540ea8_5 (e : Evidence) :
    review check_3a00ab540ea8_5 1 e = positive check_3a00ab540ea8_5.mode ↔
    e.scope check_3a00ab540ea8_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a00ab540ea8_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a00ab540ea8_5 1 e
set_option maxRecDepth 4096 in
example : tests check_3a00ab540ea8_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a00ab540ea8_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第六条（节选）　各级市场监督管理部门在技术市场监督管理工作中的主要职责是：（一）负责技术交易机构的登记注册和监督管理；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a00ab540ea8_6 : Rule :=
  ⟨"各级市场监督管理部门在技术市场监督管理工作中的主要职责是：", .includeItem, ["负责技术交易机构的登记注册和监督管理；"]⟩
theorem rule_3a00ab540ea8_6 (e : Evidence) :
    review check_3a00ab540ea8_6 1 e = positive check_3a00ab540ea8_6.mode ↔
    e.scope check_3a00ab540ea8_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a00ab540ea8_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a00ab540ea8_6 1 e
set_option maxRecDepth 4096 in
example : tests check_3a00ab540ea8_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a00ab540ea8_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第九条（节选）　成立独立的技术交易机构，应当具备下列条件：（一）技术交易机构章程；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a00ab540ea8_9 : Rule :=
  ⟨"成立独立的技术交易机构，应当具备下列条件：", .duty, ["技术交易机构章程；"]⟩
theorem rule_3a00ab540ea8_9 (e : Evidence) :
    review check_3a00ab540ea8_9 1 e = positive check_3a00ab540ea8_9.mode ↔
    e.scope check_3a00ab540ea8_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a00ab540ea8_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a00ab540ea8_9 1 e
set_option maxRecDepth 4096 in
example : tests check_3a00ab540ea8_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a00ab540ea8_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十五条（节选）　车辆在高速公路上行驶，不得有下列情形：（一）无通行卡行驶；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c328f5835db_25 : Rule :=
  ⟨"车辆在高速公路上行驶，不得有下列情形：", .ban, ["无通行卡行驶；"]⟩
theorem rule_7c328f5835db_25 (e : Evidence) :
    review check_7c328f5835db_25 1 e = positive check_7c328f5835db_25.mode ↔
    e.scope check_7c328f5835db_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c328f5835db_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c328f5835db_25 1 e
set_option maxRecDepth 4096 in
example : tests check_7c328f5835db_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c328f5835db_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第九条（节选）　教育督导机构的职责：（一）制定并实施本级教育督导规划和计划，指导下级教育督导工作；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_333fa1257d65_9 : Rule :=
  ⟨"教育督导机构的职责：", .includeItem, ["制定并实施本级教育督导规划和计划，指导下级教育督导工作；"]⟩
theorem rule_333fa1257d65_9 (e : Evidence) :
    review check_333fa1257d65_9 1 e = positive check_333fa1257d65_9.mode ↔
    e.scope check_333fa1257d65_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_333fa1257d65_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_333fa1257d65_9 1 e
set_option maxRecDepth 4096 in
example : tests check_333fa1257d65_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_333fa1257d65_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十四条（节选）　教育督导可以采取下列方式：（一）听取情况汇报；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_333fa1257d65_14 : Rule :=
  ⟨"教育督导可以采取下列方式：", .option, ["听取情况汇报；"]⟩
theorem rule_333fa1257d65_14 (e : Evidence) :
    review check_333fa1257d65_14 1 e = positive check_333fa1257d65_14.mode ↔
    e.scope check_333fa1257d65_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_333fa1257d65_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_333fa1257d65_14 1 e
set_option maxRecDepth 4096 in
example : tests check_333fa1257d65_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_333fa1257d65_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十八条（节选）　教育督导人员执行教育督导公务时，不得有下列行为：（一）玩忽职守，贻误教育督导工作；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_333fa1257d65_18 : Rule :=
  ⟨"教育督导人员执行教育督导公务时，不得有下列行为：", .ban, ["玩忽职守，贻误教育督导工作；"]⟩
theorem rule_333fa1257d65_18 (e : Evidence) :
    review check_333fa1257d65_18 1 e = positive check_333fa1257d65_18.mode ↔
    e.scope check_333fa1257d65_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_333fa1257d65_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_333fa1257d65_18 1 e
set_option maxRecDepth 4096 in
example : tests check_333fa1257d65_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_333fa1257d65_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十九条（节选）　被督导单位及其工作人员不得有下列行为：（一）拒绝向教育督导机构及其教育督导人员汇报工作、提供有关文件和资料；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_333fa1257d65_19 : Rule :=
  ⟨"被督导单位及其工作人员不得有下列行为：", .ban, ["拒绝向教育督导机构及其教育督导人员汇报工作、提供有关文件和资料；"]⟩
theorem rule_333fa1257d65_19 (e : Evidence) :
    review check_333fa1257d65_19 1 e = positive check_333fa1257d65_19.mode ↔
    e.scope check_333fa1257d65_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_333fa1257d65_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_333fa1257d65_19 1 e
set_option maxRecDepth 4096 in
example : tests check_333fa1257d65_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_333fa1257d65_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十七条（节选）　未经县级以上人民政府水行政主管部门批准，在水工程管理范围内，不得从事下列活动：（一）钻探、采石、采砂、取土、淘金；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1c7120a31bcb_27 : Rule :=
  ⟨"未经县级以上人民政府水行政主管部门批准，在水工程管理范围内，不得从事下列活动：", .includeItem, ["钻探、采石、采砂、取土、淘金；"]⟩
theorem rule_1c7120a31bcb_27 (e : Evidence) :
    review check_1c7120a31bcb_27 1 e = positive check_1c7120a31bcb_27.mode ↔
    e.scope check_1c7120a31bcb_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c7120a31bcb_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1c7120a31bcb_27 1 e
set_option maxRecDepth 4096 in
example : tests check_1c7120a31bcb_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1c7120a31bcb_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十四条（节选）　县级以上人民政府司法行政部门应当履行下列职责：（一）贯彻执行有关法律、法规、规章和决定、决议；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e83f645c482c_14 : Rule :=
  ⟨"县级以上人民政府司法行政部门应当履行下列职责：", .role, ["贯彻执行有关法律、法规、规章和决定、决议；"]⟩
theorem rule_e83f645c482c_14 (e : Evidence) :
    review check_e83f645c482c_14 1 e = positive check_e83f645c482c_14.mode ↔
    e.scope check_e83f645c482c_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e83f645c482c_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e83f645c482c_14 1 e
set_option maxRecDepth 4096 in
example : tests check_e83f645c482c_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e83f645c482c_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十四条（节选）　县级以上人民政府司法行政部门应当履行下列职责：（一）贯彻执行有关法律、法规、规章和决定、决议；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_66198c7e8493_14 : Rule :=
  ⟨"县级以上人民政府司法行政部门应当履行下列职责：", .role, ["贯彻执行有关法律、法规、规章和决定、决议；"]⟩
theorem rule_66198c7e8493_14 (e : Evidence) :
    review check_66198c7e8493_14 1 e = positive check_66198c7e8493_14.mode ↔
    e.scope check_66198c7e8493_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66198c7e8493_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_66198c7e8493_14 1 e
set_option maxRecDepth 4096 in
example : tests check_66198c7e8493_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_66198c7e8493_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第六条（节选）　申请测绘资质的单位应当具备下列条件：（一）有法人资格；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2ddb56b6a1aa_6 : Rule :=
  ⟨"申请测绘资质的单位应当具备下列条件：", .duty, ["有法人资格；"]⟩
theorem rule_2ddb56b6a1aa_6 (e : Evidence) :
    review check_2ddb56b6a1aa_6 1 e = positive check_2ddb56b6a1aa_6.mode ↔
    e.scope check_2ddb56b6a1aa_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ddb56b6a1aa_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2ddb56b6a1aa_6 1 e
set_option maxRecDepth 4096 in
example : tests check_2ddb56b6a1aa_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2ddb56b6a1aa_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十条（节选）　禁止实施下列危害发电、变电、充（换）电设施安全的行为：（一）擅自进入发电厂、变电站内私接电源，移动、损毁标志物；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cde6c0e0527e_30 : Rule :=
  ⟨"禁止实施下列危害发电、变电、充（换）电设施安全的行为：", .ban, ["擅自进入发电厂、变电站内私接电源，移动、损毁标志物；"]⟩
theorem rule_cde6c0e0527e_30 (e : Evidence) :
    review check_cde6c0e0527e_30 1 e = positive check_cde6c0e0527e_30.mode ↔
    e.scope check_cde6c0e0527e_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cde6c0e0527e_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cde6c0e0527e_30 1 e
set_option maxRecDepth 4096 in
example : tests check_cde6c0e0527e_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cde6c0e0527e_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第八条（节选）　县以上社会治安综合治理委员会的主要职责是：（一）贯彻执行党和国家关于社会治安综合治理的法律、法规和方针、政策；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1563c21dc89d_8 : Rule :=
  ⟨"县以上社会治安综合治理委员会的主要职责是：", .includeItem, ["贯彻执行党和国家关于社会治安综合治理的法律、法规和方针、政策；"]⟩
theorem rule_1563c21dc89d_8 (e : Evidence) :
    review check_1563c21dc89d_8 1 e = positive check_1563c21dc89d_8.mode ↔
    e.scope check_1563c21dc89d_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1563c21dc89d_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1563c21dc89d_8 1 e
set_option maxRecDepth 4096 in
example : tests check_1563c21dc89d_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1563c21dc89d_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十一条（节选）　各单位主要领导人对本单位及所属单位社会治安综合治理工作负领导责任，并确定一名负责人分管，分管领导人的主要责任是：（一）组织开展法制宣传教育；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1563c21dc89d_11 : Rule :=
  ⟨"各单位主要领导人对本单位及所属单位社会治安综合治理工作负领导责任，并确定一名负责人分管，分管领导人的主要责任是：", .includeItem, ["组织开展法制宣传教育；"]⟩
theorem rule_1563c21dc89d_11 (e : Evidence) :
    review check_1563c21dc89d_11 1 e = positive check_1563c21dc89d_11.mode ↔
    e.scope check_1563c21dc89d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1563c21dc89d_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1563c21dc89d_11 1 e
set_option maxRecDepth 4096 in
example : tests check_1563c21dc89d_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1563c21dc89d_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十三条（节选）　村（居）民委员会在社会治安综合治理工作中的主要责任是：（一）宣传、贯彻执行国家有关法律、法规和本条例；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1563c21dc89d_13 : Rule :=
  ⟨"村（居）民委员会在社会治安综合治理工作中的主要责任是：", .includeItem, ["宣传、贯彻执行国家有关法律、法规和本条例；"]⟩
theorem rule_1563c21dc89d_13 (e : Evidence) :
    review check_1563c21dc89d_13 1 e = positive check_1563c21dc89d_13.mode ↔
    e.scope check_1563c21dc89d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1563c21dc89d_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1563c21dc89d_13 1 e
set_option maxRecDepth 4096 in
example : tests check_1563c21dc89d_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1563c21dc89d_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十九条（节选）　符合下列条件之一的，由县以上社会治安综合治理委员会或有关部门给予表彰、奖励：（一）执行本条例，落实社会治安责任制，一年内无重大刑事案件、治安灾害事故的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1563c21dc89d_19 : Rule :=
  ⟨"符合下列条件之一的，由县以上社会治安综合治理委员会或有关部门给予表彰、奖励：", .includeItem, ["执行本条例，落实社会治安责任制，一年内无重大刑事案件、治安灾害事故的；"]⟩
theorem rule_1563c21dc89d_19 (e : Evidence) :
    review check_1563c21dc89d_19 1 e = positive check_1563c21dc89d_19.mode ↔
    e.scope check_1563c21dc89d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1563c21dc89d_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1563c21dc89d_19 1 e
set_option maxRecDepth 4096 in
example : tests check_1563c21dc89d_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1563c21dc89d_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第二十一条（节选）　违反本条例规定，有下列情况之一的，由有关主管部门对单位直接责任人给予通报批评或行政处分，构成犯罪的，依法追究刑事责任：（一）执行社会治安综合治理目标管理责任制失职，致使发生重大刑事案件和治安案件，给人民生命财产造成严重后果或损失的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1563c21dc89d_21 : Rule :=
  ⟨"违反本条例规定，有下列情况之一的，由有关主管部门对单位直接责任人给予通报批评或行政处分，构成犯罪的，依法追究刑事责任：", .includeItem, ["执行社会治安综合治理目标管理责任制失职，致使发生重大刑事案件和治安案件，给人民生命财产造成严重后果或损失的；"]⟩
theorem rule_1563c21dc89d_21 (e : Evidence) :
    review check_1563c21dc89d_21 1 e = positive check_1563c21dc89d_21.mode ↔
    e.scope check_1563c21dc89d_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1563c21dc89d_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1563c21dc89d_21 1 e
set_option maxRecDepth 4096 in
example : tests check_1563c21dc89d_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1563c21dc89d_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十一条（节选）　私营企业工会依法行使下列权利：（一）依法维护企业职工的人身权利、民主权利和经济权利，保障职工合法权益不受侵犯；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c3127bc424e_11 : Rule :=
  ⟨"私营企业工会依法行使下列权利：", .right, ["依法维护企业职工的人身权利、民主权利和经济权利，保障职工合法权益不受侵犯；"]⟩
theorem rule_7c3127bc424e_11 (e : Evidence) :
    review check_7c3127bc424e_11 1 e = positive check_7c3127bc424e_11.mode ↔
    e.scope check_7c3127bc424e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c3127bc424e_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c3127bc424e_11 1 e
set_option maxRecDepth 4096 in
example : tests check_7c3127bc424e_11 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c3127bc424e_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十二条（节选）　私营企业工会履行下列义务：（一）教育职工遵守国家法律、法规和企业的各项规章制度，履行劳动合同，完成生产和工作任务；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c3127bc424e_12 : Rule :=
  ⟨"私营企业工会履行下列义务：", .includeItem, ["教育职工遵守国家法律、法规和企业的各项规章制度，履行劳动合同，完成生产和工作任务；"]⟩
theorem rule_7c3127bc424e_12 (e : Evidence) :
    review check_7c3127bc424e_12 1 e = positive check_7c3127bc424e_12.mode ↔
    e.scope check_7c3127bc424e_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c3127bc424e_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c3127bc424e_12 1 e
set_option maxRecDepth 4096 in
example : tests check_7c3127bc424e_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c3127bc424e_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十八条（节选）　私营企业和工会会员按下列标准缴纳工会经费：（一）每月按照上月企业全部职工工资总额的百分之二向本企业工会拨交经费；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c3127bc424e_18 : Rule :=
  ⟨"私营企业和工会会员按下列标准缴纳工会经费：", .standard, ["每月按照上月企业全部职工工资总额的百分之二向本企业工会拨交经费；"]⟩
theorem rule_7c3127bc424e_18 (e : Evidence) :
    review check_7c3127bc424e_18 1 e = positive check_7c3127bc424e_18.mode ↔
    e.scope check_7c3127bc424e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c3127bc424e_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c3127bc424e_18 1 e
set_option maxRecDepth 4096 in
example : tests check_7c3127bc424e_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c3127bc424e_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第二十条（节选）　私营企业违反本条例规定，有下列行为之一的，私营企业工会、有关当事人有权向上级工会或者有关部门举报、控告，请求调解，或者依法申请仲裁，或者向人民法院提起诉讼：（一）阻挠、限制职工依法组织、参加工会的或者非法撤销、解散工会组织的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c3127bc424e_20 : Rule :=
  ⟨"私营企业违反本条例规定，有下列行为之一的，私营企业工会、有关当事人有权向上级工会或者有关部门举报、控告，请求调解，或者依法申请仲裁，或者向人民法院提起诉讼：", .includeItem, ["阻挠、限制职工依法组织、参加工会的或者非法撤销、解散工会组织的；"]⟩
theorem rule_7c3127bc424e_20 (e : Evidence) :
    review check_7c3127bc424e_20 1 e = positive check_7c3127bc424e_20.mode ↔
    e.scope check_7c3127bc424e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c3127bc424e_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c3127bc424e_20 1 e
set_option maxRecDepth 4096 in
example : tests check_7c3127bc424e_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c3127bc424e_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第六条（节选）　县级以上人民政府应当履行下列结核病防治职责：（一）制定结核病防治规划，并采取积极措施保证规划的执行；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e395d601de4_6 : Rule :=
  ⟨"县级以上人民政府应当履行下列结核病防治职责：", .duty, ["制定结核病防治规划，并采取积极措施保证规划的执行；"]⟩
theorem rule_2e395d601de4_6 (e : Evidence) :
    review check_2e395d601de4_6 1 e = positive check_2e395d601de4_6.mode ↔
    e.scope check_2e395d601de4_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e395d601de4_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e395d601de4_6 1 e
set_option maxRecDepth 4096 in
example : tests check_2e395d601de4_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e395d601de4_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第七条（节选）　卫生行政部门应当履行下列结核病防治职责：（一）拟定结核病防治规划，报同级人民政府批准后实施；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e395d601de4_7 : Rule :=
  ⟨"卫生行政部门应当履行下列结核病防治职责：", .duty, ["拟定结核病防治规划，报同级人民政府批准后实施；"]⟩
theorem rule_2e395d601de4_7 (e : Evidence) :
    review check_2e395d601de4_7 1 e = positive check_2e395d601de4_7.mode ↔
    e.scope check_2e395d601de4_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e395d601de4_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e395d601de4_7 1 e
set_option maxRecDepth 4096 in
example : tests check_2e395d601de4_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e395d601de4_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第八条（节选）　结核病防治机构在结核病防治工作中的职责：（一）登记、诊断、治疗结核病病人；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e395d601de4_8 : Rule :=
  ⟨"结核病防治机构在结核病防治工作中的职责：", .includeItem, ["登记、诊断、治疗结核病病人；"]⟩
theorem rule_2e395d601de4_8 (e : Evidence) :
    review check_2e395d601de4_8 1 e = positive check_2e395d601de4_8.mode ↔
    e.scope check_2e395d601de4_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e395d601de4_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e395d601de4_8 1 e
set_option maxRecDepth 4096 in
example : tests check_2e395d601de4_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e395d601de4_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十条（节选）　县级以上人民政府有关部门的主要职责：（一）财政部门应当落实结核病防治专项经费，并进行监督检查；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e395d601de4_10 : Rule :=
  ⟨"县级以上人民政府有关部门的主要职责：", .includeItem, ["财政部门应当落实结核病防治专项经费，并进行监督检查；"]⟩
theorem rule_2e395d601de4_10 (e : Evidence) :
    review check_2e395d601de4_10 1 e = positive check_2e395d601de4_10.mode ↔
    e.scope check_2e395d601de4_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e395d601de4_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e395d601de4_10 1 e
set_option maxRecDepth 4096 in
example : tests check_2e395d601de4_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e395d601de4_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十八条（节选）　各级人民政府及其工作部门制定发布行政规范性文件之前，应当由本级人民政府司法行政部门或者本部门的法制机构进行下列合法性和适当性审查:（一）是否与法律、法规、规章以及上级行政机关的行政规范性文件相抵触；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_59a581020a34_18 : Rule :=
  ⟨"各级人民政府及其工作部门制定发布行政规范性文件之前，应当由本级人民政府司法行政部门或者本部门的法制机构进行下列合法性和适当性审查:", .duty, ["是否与法律、法规、规章以及上级行政机关的行政规范性文件相抵触；"]⟩
theorem rule_59a581020a34_18 (e : Evidence) :
    review check_59a581020a34_18 1 e = positive check_59a581020a34_18.mode ↔
    e.scope check_59a581020a34_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59a581020a34_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_59a581020a34_18 1 e
set_option maxRecDepth 4096 in
example : tests check_59a581020a34_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_59a581020a34_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十条（节选）　报送上一级人民政府备案的行政规范性文件，由上一级人民政府司法行政部门进行审查，有以下情形之一的，按下列规定处理：（一）违反法律、法规或者规章规定的，报本级人民政府予以撤销或者责令制定机关在三十日内自行纠正；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_59a581020a34_20 : Rule :=
  ⟨"报送上一级人民政府备案的行政规范性文件，由上一级人民政府司法行政部门进行审查，有以下情形之一的，按下列规定处理：", .includeItem, ["违反法律、法规或者规章规定的，报本级人民政府予以撤销或者责令制定机关在三十日内自行纠正；"]⟩
theorem rule_59a581020a34_20 (e : Evidence) :
    review check_59a581020a34_20 1 e = positive check_59a581020a34_20.mode ↔
    e.scope check_59a581020a34_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59a581020a34_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_59a581020a34_20 1 e
set_option maxRecDepth 4096 in
example : tests check_59a581020a34_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_59a581020a34_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十四条（节选）　宁夏商检机构及其指定的检验机构鉴定业务包括：（一）进出口商品的质量、数量、重量、包装鉴定和货载衡量；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f48e19602511_24 : Rule :=
  ⟨"宁夏商检机构及其指定的检验机构鉴定业务包括：", .includeItem, ["进出口商品的质量、数量、重量、包装鉴定和货载衡量；"]⟩
theorem rule_f48e19602511_24 (e : Evidence) :
    review check_f48e19602511_24 1 e = positive check_f48e19602511_24.mode ↔
    e.scope check_f48e19602511_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f48e19602511_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f48e19602511_24 1 e
set_option maxRecDepth 4096 in
example : tests check_f48e19602511_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f48e19602511_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十八条（节选）　有下列行为之一的，由宁夏商检机构根据情节轻重给予通报批评、警告或者暂时停止报验，并可处以有关商品总值1%以上5%以下的罚款：（一）销售、使用未报经检验的属于法定检验进口商品的，或者擅自出口未报经检验的属于法定检验出口商品的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f48e19602511_38 : Rule :=
  ⟨"有下列行为之一的，由宁夏商检机构根据情节轻重给予通报批评、警告或者暂时停止报验，并可处以有关商品总值1%以上5%以下的罚款：", .includeItem, ["销售、使用未报经检验的属于法定检验进口商品的，或者擅自出口未报经检验的属于法定检验出口商品的；"]⟩
theorem rule_f48e19602511_38 (e : Evidence) :
    review check_f48e19602511_38 1 e = positive check_f48e19602511_38.mode ↔
    e.scope check_f48e19602511_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f48e19602511_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f48e19602511_38 1 e
set_option maxRecDepth 4096 in
example : tests check_f48e19602511_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f48e19602511_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十九条（节选）　有下列行为之一的，由宁夏商检机构根据情节轻重给予通报批评、警告或者暂时停止报验，并可处以有关商品总值5%以上20%以下的罚款：（一）销售、使用经检验不符合强制性标准或者其他必须执行的检验标准的进口商品的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f48e19602511_39 : Rule :=
  ⟨"有下列行为之一的，由宁夏商检机构根据情节轻重给予通报批评、警告或者暂时停止报验，并可处以有关商品总值5%以上20%以下的罚款：", .includeItem, ["销售、使用经检验不符合强制性标准或者其他必须执行的检验标准的进口商品的；"]⟩
theorem rule_f48e19602511_39 (e : Evidence) :
    review check_f48e19602511_39 1 e = positive check_f48e19602511_39.mode ↔
    e.scope check_f48e19602511_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f48e19602511_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f48e19602511_39 1 e
set_option maxRecDepth 4096 in
example : tests check_f48e19602511_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f48e19602511_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十四条（节选）　在道路上进行维修、养护、清扫作业的机动车及作业人员，应当遵守下列规定：（一）作业时间应当避开交通流量高峰期；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_34 : Rule :=
  ⟨"在道路上进行维修、养护、清扫作业的机动车及作业人员，应当遵守下列规定：", .duty, ["作业时间应当避开交通流量高峰期；"]⟩
theorem rule_50e39f718b2e_34 (e : Evidence) :
    review check_50e39f718b2e_34 1 e = positive check_50e39f718b2e_34.mode ↔
    e.scope check_50e39f718b2e_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_34 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十条（节选）　驾驶机动车不得有下列行为：\（一）在车门、车厢没有关好时行车；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_50 : Rule :=
  ⟨"驾驶机动车不得有下列行为：", .ban, ["在车门、车厢没有关好时行车；"]⟩
theorem rule_50e39f718b2e_50 (e : Evidence) :
    review check_50e39f718b2e_50 1 e = positive check_50e39f718b2e_50.mode ↔
    e.scope check_50e39f718b2e_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_50 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_50 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第五十七条（节选）　在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点、范围内进行，并遵守下列规定：\（一）在距离作业地点来车方向的一千米、五百米、三百米、一百米处分别设置明显的警告标志牌，夜间设置红色示警灯(筒)；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_57 : Rule :=
  ⟨"在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点、范围内进行，并遵守下列规定：", .duty, ["在距离作业地点来车方向的一千米、五百米、三百米、一百米处分别设置明显的警告标志牌，夜间设置红色示警灯(筒)；"]⟩
theorem rule_50e39f718b2e_57 (e : Evidence) :
    review check_50e39f718b2e_57 1 e = positive check_50e39f718b2e_57.mode ↔
    e.scope check_50e39f718b2e_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_57 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_57 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_57 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_57 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十一条（节选）　行人有下列行为之一的，处警告或者十元罚款：（一）未走人行道或者未按照规定靠路边行走的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_81 : Rule :=
  ⟨"行人有下列行为之一的，处警告或者十元罚款：", .includeItem, ["未走人行道或者未按照规定靠路边行走的；"]⟩
theorem rule_50e39f718b2e_81 (e : Evidence) :
    review check_50e39f718b2e_81 1 e = positive check_50e39f718b2e_81.mode ↔
    e.scope check_50e39f718b2e_81.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_81 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_81 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_81 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_81 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十二条（节选）　乘车人有下列行为之一的，处警告或者十元罚款：\（一）未按规定使用安全带的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_82 : Rule :=
  ⟨"乘车人有下列行为之一的，处警告或者十元罚款：", .includeItem, ["未按规定使用安全带的；"]⟩
theorem rule_50e39f718b2e_82 (e : Evidence) :
    review check_50e39f718b2e_82 1 e = positive check_50e39f718b2e_82.mode ↔
    e.scope check_50e39f718b2e_82.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_82 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_82 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_82 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_82 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十三条（节选）　行人、乘车人有下列行为之一的，处警告或者三十元罚款：（一）行人未按交通信号指示通行的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_83 : Rule :=
  ⟨"行人、乘车人有下列行为之一的，处警告或者三十元罚款：", .includeItem, ["行人未按交通信号指示通行的；"]⟩
theorem rule_50e39f718b2e_83 (e : Evidence) :
    review check_50e39f718b2e_83 1 e = positive check_50e39f718b2e_83.mode ↔
    e.scope check_50e39f718b2e_83.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_83 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_83 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_83 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_83 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十四条（节选）　驾驶非机动车有下列行为之一的，处二十元罚款：\（一）驾驶制动器失效的非机动车在道路上行驶的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_84 : Rule :=
  ⟨"驾驶非机动车有下列行为之一的，处二十元罚款：", .includeItem, ["驾驶制动器失效的非机动车在道路上行驶的；"]⟩
theorem rule_50e39f718b2e_84 (e : Evidence) :
    review check_50e39f718b2e_84 1 e = positive check_50e39f718b2e_84.mode ↔
    e.scope check_50e39f718b2e_84.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_84 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_84 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_84 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_84 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十五条（节选）　驾驶非机动车有下列行为之一的，处三十元罚款:\（一）违反交通信号通行的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_85 : Rule :=
  ⟨"驾驶非机动车有下列行为之一的，处三十元罚款:", .includeItem, ["违反交通信号通行的；"]⟩
theorem rule_50e39f718b2e_85 (e : Evidence) :
    review check_50e39f718b2e_85 1 e = positive check_50e39f718b2e_85.mode ↔
    e.scope check_50e39f718b2e_85.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_85 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_85 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_85 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_85 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十六条（节选）　驾驶机动车有下列情形之一的，处二十元罚款：\（一）在机动车驾驶室的前后窗范围内悬挂、放置妨碍安全驾驶物品的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_86 : Rule :=
  ⟨"驾驶机动车有下列情形之一的，处二十元罚款：", .includeItem, ["在机动车驾驶室的前后窗范围内悬挂、放置妨碍安全驾驶物品的；"]⟩
theorem rule_50e39f718b2e_86 (e : Evidence) :
    review check_50e39f718b2e_86 1 e = positive check_50e39f718b2e_86.mode ↔
    e.scope check_50e39f718b2e_86.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_86 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_86 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_86 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_86 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十七条（节选）　驾驶机动车有下列行为之一的，处五十元罚款：（一）违反分道通行规定的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_87 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，处五十元罚款：", .includeItem, ["违反分道通行规定的；"]⟩
theorem rule_50e39f718b2e_87 (e : Evidence) :
    review check_50e39f718b2e_87 1 e = positive check_50e39f718b2e_87.mode ↔
    e.scope check_50e39f718b2e_87.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_87 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_87 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_87 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_87 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十八条（节选）　驾驶机动车有下列行为之一的，处一百元罚款:（一）违反禁令标志、警告标志、禁止标线、警告标线指示的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_88 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，处一百元罚款:", .includeItem, ["违反禁令标志、警告标志、禁止标线、警告标线指示的；"]⟩
theorem rule_50e39f718b2e_88 (e : Evidence) :
    review check_50e39f718b2e_88 1 e = positive check_50e39f718b2e_88.mode ↔
    e.scope check_50e39f718b2e_88.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_88 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_88 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_88 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_88 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八十九条（节选）　驾驶机动车有下列行为之一的，处二百元罚款：\（一）逆向行驶的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_89 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，处二百元罚款：", .includeItem, ["逆向行驶的；"]⟩
theorem rule_50e39f718b2e_89 (e : Evidence) :
    review check_50e39f718b2e_89 1 e = positive check_50e39f718b2e_89.mode ↔
    e.scope check_50e39f718b2e_89.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_89 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_89 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_89 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_89 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十条（节选）　驾驶机动车在高速公路上通行，有下列行为之一的，处二百元罚款：\（一）违反规定停车的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_90 : Rule :=
  ⟨"驾驶机动车在高速公路上通行，有下列行为之一的，处二百元罚款：", .includeItem, ["违反规定停车的；"]⟩
theorem rule_50e39f718b2e_90 (e : Evidence) :
    review check_50e39f718b2e_90 1 e = positive check_50e39f718b2e_90.mode ↔
    e.scope check_50e39f718b2e_90.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_90 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_90 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_90 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_90 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十一条（节选）　驾驶拼装或者已达到报废标准的机动车上道路行驶的，对机动车驾驶人按下列规定处罚：\（一）驾驶营运客车的，处二千元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_91 : Rule :=
  ⟨"驾驶拼装或者已达到报废标准的机动车上道路行驶的，对机动车驾驶人按下列规定处罚：", .includeItem, ["驾驶营运客车的，处二千元罚款；"]⟩
theorem rule_50e39f718b2e_91 (e : Evidence) :
    review check_50e39f718b2e_91 1 e = positive check_50e39f718b2e_91.mode ↔
    e.scope check_50e39f718b2e_91.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_91 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_91 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_91 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_91 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十三条（节选）　货运机动车超过核定载质量或者违反规定载客的，对机动车驾驶人按下列规定处罚：\（一）超过核定载质量不满百分之三十的，处二百元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_93 : Rule :=
  ⟨"货运机动车超过核定载质量或者违反规定载客的，对机动车驾驶人按下列规定处罚：", .includeItem, ["超过核定载质量不满百分之三十的，处二百元罚款；"]⟩
theorem rule_50e39f718b2e_93 (e : Evidence) :
    review check_50e39f718b2e_93 1 e = positive check_50e39f718b2e_93.mode ↔
    e.scope check_50e39f718b2e_93.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_93 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_93 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_93 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_93 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十五条（节选）　将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，按以下规定处罚：\（一）属营运客车的，处二千元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_95 : Rule :=
  ⟨"将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，按以下规定处罚：", .includeItem, ["属营运客车的，处二千元罚款；"]⟩
theorem rule_50e39f718b2e_95 (e : Evidence) :
    review check_50e39f718b2e_95 1 e = positive check_50e39f718b2e_95.mode ↔
    e.scope check_50e39f718b2e_95.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_95 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_95 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_95 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_95 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十六条（节选）　驾驶机动车违反限速规定的，对驾驶人按下列规定处罚：\（一）超过规定时速百分之十不满百分之二十的，处五十元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_96 : Rule :=
  ⟨"驾驶机动车违反限速规定的，对驾驶人按下列规定处罚：", .includeItem, ["超过规定时速百分之十不满百分之二十的，处五十元罚款；"]⟩
theorem rule_50e39f718b2e_96 (e : Evidence) :
    review check_50e39f718b2e_96 1 e = positive check_50e39f718b2e_96.mode ↔
    e.scope check_50e39f718b2e_96.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_96 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_96 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_96 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_96 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十七条（节选）　有下列行为之一的，处一千元罚款：\（一）指使、强迫驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故但尚不构成犯罪的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50e39f718b2e_97 : Rule :=
  ⟨"有下列行为之一的，处一千元罚款：", .includeItem, ["指使、强迫驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故但尚不构成犯罪的；"]⟩
theorem rule_50e39f718b2e_97 (e : Evidence) :
    review check_50e39f718b2e_97 1 e = positive check_50e39f718b2e_97.mode ↔
    e.scope check_50e39f718b2e_97.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e39f718b2e_97 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50e39f718b2e_97 1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_97 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50e39f718b2e_97 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第三条（节选）　本实施办法所保护的野生动物，是指下列陆生野生动物：（一）国务院批准公布的分布在自治区境内的国家重点保护野生动物；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0df778fd1941_3 : Rule :=
  ⟨"本实施办法所保护的野生动物，是指下列陆生野生动物：", .includeItem, ["国务院批准公布的分布在自治区境内的国家重点保护野生动物；"]⟩
theorem rule_0df778fd1941_3 (e : Evidence) :
    review check_0df778fd1941_3 1 e = positive check_0df778fd1941_3.mode ↔
    e.scope check_0df778fd1941_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0df778fd1941_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0df778fd1941_3 1 e
set_option maxRecDepth 4096 in
example : tests check_0df778fd1941_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0df778fd1941_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十三条（节选）　有下列事迹之一的单位和个人，由各级人民政府或者林业行政主管部门给予表彰和奖励：（一）认真执行野生动物保护法和本实施办法，保护野生动物及其生存环境成绩显著，或者连续五年未发生乱捕滥猎野生动物资源的自然保护区、禁猎区；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0df778fd1941_23 : Rule :=
  ⟨"有下列事迹之一的单位和个人，由各级人民政府或者林业行政主管部门给予表彰和奖励：", .includeItem, ["认真执行野生动物保护法和本实施办法，保护野生动物及其生存环境成绩显著，或者连续五年未发生乱捕滥猎野生动物资源的自然保护区、禁猎区；"]⟩
theorem rule_0df778fd1941_23 (e : Evidence) :
    review check_0df778fd1941_23 1 e = positive check_0df778fd1941_23.mode ↔
    e.scope check_0df778fd1941_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0df778fd1941_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0df778fd1941_23 1 e
set_option maxRecDepth 4096 in
example : tests check_0df778fd1941_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0df778fd1941_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十九条（节选）　对有下列情形之一的未成年人，公安机关应当建立教育矫治档案，对其遵纪守法、学习和劳动情况进行记录，以利教育、监督、考核：（一）被判处管制、宣告缓刑、裁定假释、批准监外执行、刑满释放免于刑事处罚的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_73080d1649fa_29 : Rule :=
  ⟨"对有下列情形之一的未成年人，公安机关应当建立教育矫治档案，对其遵纪守法、学习和劳动情况进行记录，以利教育、监督、考核：", .includeItem, ["被判处管制、宣告缓刑、裁定假释、批准监外执行、刑满释放免于刑事处罚的；"]⟩
theorem rule_73080d1649fa_29 (e : Evidence) :
    review check_73080d1649fa_29 1 e = positive check_73080d1649fa_29.mode ↔
    e.scope check_73080d1649fa_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73080d1649fa_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_73080d1649fa_29 1 e
set_option maxRecDepth 4096 in
example : tests check_73080d1649fa_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_73080d1649fa_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
