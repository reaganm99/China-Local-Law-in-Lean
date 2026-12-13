import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第二十条（节选）　工资集体协商双方可以就下列多项或者某项内容进行协商：（一）工资集体合同的起止时间；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4a1dbb6d9782_20 : Rule :=
  ⟨"工资集体协商双方可以就下列多项或者某项内容进行协商", .option, ["工资集体合同的起止时间"]⟩
theorem rule_4a1dbb6d9782_20 (e : Evidence) :
    review check_4a1dbb6d9782_20 1 e = positive check_4a1dbb6d9782_20.mode ↔
    e.scope check_4a1dbb6d9782_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4a1dbb6d9782_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4a1dbb6d9782_20 1 e
set_option maxRecDepth 4096 in
example : tests check_4a1dbb6d9782_20 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4a1dbb6d9782_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十八条（节选）　下列人员应准予登记，行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7af522fa468a_28 : Rule :=
  ⟨"下列人员应准予登记，行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_7af522fa468a_28 (e : Evidence) :
    review check_7af522fa468a_28 1 e = positive check_7af522fa468a_28.mode ↔
    e.scope check_7af522fa468a_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7af522fa468a_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7af522fa468a_28 1 e
set_option maxRecDepth 4096 in
example : tests check_7af522fa468a_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7af522fa468a_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十二条（节选）　宗教活动场所管理组织应当履行以下职责：（一）宣传宪法和法律、法规，团结和教育信教公民爱国爱教；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e018201071f_32 : Rule :=
  ⟨"宗教活动场所管理组织应当履行以下职责", .role, ["宣传宪法和法律、法规，团结和教育信教公民爱国爱教"]⟩
theorem rule_2e018201071f_32 (e : Evidence) :
    review check_2e018201071f_32 1 e = positive check_2e018201071f_32.mode ↔
    e.scope check_2e018201071f_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e018201071f_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e018201071f_32 1 e
set_option maxRecDepth 4096 in
example : tests check_2e018201071f_32 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e018201071f_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十四条（节选）　爱护公共环境，保持公共卫生，遵守下列行为规范：（一）不随地吐痰、便溺、乱倒污水、乱扔垃圾，及时清理废弃的杂物；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65c2a0754ffb_14 : Rule :=
  ⟨"爱护公共环境，保持公共卫生，遵守下列行为规范", .standard, ["不随地吐痰、便溺、乱倒污水、乱扔垃圾，及时清理废弃的杂物"]⟩
theorem rule_65c2a0754ffb_14 (e : Evidence) :
    review check_65c2a0754ffb_14 1 e = positive check_65c2a0754ffb_14.mode ↔
    e.scope check_65c2a0754ffb_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65c2a0754ffb_14 1 e
set_option maxRecDepth 4096 in
example : tests check_65c2a0754ffb_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65c2a0754ffb_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十九条（节选）　文明使用网络，遵守下列行为规范：（一）不编造、发布和传播虚假、低俗等不良信息；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65c2a0754ffb_19 : Rule :=
  ⟨"文明使用网络，遵守下列行为规范", .standard, ["不编造、发布和传播虚假、低俗等不良信息"]⟩
theorem rule_65c2a0754ffb_19 (e : Evidence) :
    review check_65c2a0754ffb_19 1 e = positive check_65c2a0754ffb_19.mode ↔
    e.scope check_65c2a0754ffb_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65c2a0754ffb_19 1 e
set_option maxRecDepth 4096 in
example : tests check_65c2a0754ffb_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65c2a0754ffb_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十六条（节选）　在弘扬社会正气方面，鼓励和支持下列文明行为：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65c2a0754ffb_26 : Rule :=
  ⟨"在弘扬社会正气方面，鼓励和支持下列文明行为", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_65c2a0754ffb_26 (e : Evidence) :
    review check_65c2a0754ffb_26 1 e = positive check_65c2a0754ffb_26.mode ↔
    e.scope check_65c2a0754ffb_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65c2a0754ffb_26 1 e
set_option maxRecDepth 4096 in
example : tests check_65c2a0754ffb_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65c2a0754ffb_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第五十五条（节选）　违反本条例规定，有下列情形之一，构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：（一）拒不配合行政执法工作，拒不履行行政处罚决定；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65c2a0754ffb_55 : Rule :=
  ⟨"违反本条例规定，有下列情形之一，构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["拒不配合行政执法工作，拒不履行行政处罚决定"]⟩
theorem rule_65c2a0754ffb_55 (e : Evidence) :
    review check_65c2a0754ffb_55 1 e = positive check_65c2a0754ffb_55.mode ↔
    e.scope check_65c2a0754ffb_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65c2a0754ffb_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65c2a0754ffb_55 1 e
set_option maxRecDepth 4096 in
example : tests check_65c2a0754ffb_55 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65c2a0754ffb_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第十九条（节选）　嘎查村民委员会、居民委员会应当履行下列消防安全职责：（一）建立健全消防工作制度，确定消防安全管理人员，组织制定防火安全公约；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f1006d1b24f5_19 : Rule :=
  ⟨"嘎查村民委员会、居民委员会应当履行下列消防安全职责", .duty, ["建立健全消防工作制度，确定消防安全管理人员，组织制定防火安全公约"]⟩
theorem rule_f1006d1b24f5_19 (e : Evidence) :
    review check_f1006d1b24f5_19 1 e = positive check_f1006d1b24f5_19.mode ↔
    e.scope check_f1006d1b24f5_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f1006d1b24f5_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f1006d1b24f5_19 1 e
set_option maxRecDepth 4096 in
example : tests check_f1006d1b24f5_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f1006d1b24f5_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第七条（节选）　发电设施、变电设施的保护范围：（一）发电厂、变电站、换流站、开关站等厂、站内的设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cf1ce8b61574_7 : Rule :=
  ⟨"发电设施、变电设施的保护范围", .includeItem, ["发电厂、变电站、换流站、开关站等厂、站内的设施"]⟩
theorem rule_cf1ce8b61574_7 (e : Evidence) :
    review check_cf1ce8b61574_7 1 e = positive check_cf1ce8b61574_7.mode ↔
    e.scope check_cf1ce8b61574_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf1ce8b61574_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cf1ce8b61574_7 1 e
set_option maxRecDepth 4096 in
example : tests check_cf1ce8b61574_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cf1ce8b61574_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第二十七条（节选）　下列建设工程应当依法进行地震安全性评价：(一)大型发电工程、送变电枢纽工程，大跨度桥梁、中长隧道，大中型广播电视发射工程，邮电通信枢纽工程，工矿企业大型建设项目等国家和自治区确定的重大建设工程；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_92768b507d8b_27 : Rule :=
  ⟨"下列建设工程应当依法进行地震安全性评价", .duty, ["大型发电工程、送变电枢纽工程，大跨度桥梁、中长隧道，大中型广播电视发射工程，邮电通信枢纽工程，工矿企业大型建设项目等国家和自治区确定的重大建设工程"]⟩
theorem rule_92768b507d8b_27 (e : Evidence) :
    review check_92768b507d8b_27 1 e = positive check_92768b507d8b_27.mode ↔
    e.scope check_92768b507d8b_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92768b507d8b_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_92768b507d8b_27 1 e
set_option maxRecDepth 4096 in
example : tests check_92768b507d8b_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_92768b507d8b_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
