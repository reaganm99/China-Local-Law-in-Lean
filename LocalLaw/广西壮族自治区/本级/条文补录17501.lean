import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十六条（节选）　各级人民政府和有关部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正，并依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者不适当履行本条例规定职责；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c0adb6b0108b_66 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正，并依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["不履行或者不适当履行本条例规定职责"]⟩
theorem rule_c0adb6b0108b_66 (e : Evidence) :
    review check_c0adb6b0108b_66 1 e = positive check_c0adb6b0108b_66.mode ↔
    e.scope check_c0adb6b0108b_66.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0adb6b0108b_66 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c0adb6b0108b_66 1 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_66 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c0adb6b0108b_66 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十七条（节选）　有下列情形之一的，由县级以上人民政府按照国家有关规定给予表彰、奖励：（一）在中医药医疗、产业发展、教育、科研、管理、交流以及促进中西医结合等方面成绩显著的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3caa8f7fb4e6_47 : Rule :=
  ⟨"有下列情形之一的，由县级以上人民政府按照国家有关规定给予表彰、奖励", .includeItem, ["在中医药医疗、产业发展、教育、科研、管理、交流以及促进中西医结合等方面成绩显著的"]⟩
theorem rule_3caa8f7fb4e6_47 (e : Evidence) :
    review check_3caa8f7fb4e6_47 1 e = positive check_3caa8f7fb4e6_47.mode ↔
    e.scope check_3caa8f7fb4e6_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3caa8f7fb4e6_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3caa8f7fb4e6_47 1 e
set_option maxRecDepth 4096 in
example : tests check_3caa8f7fb4e6_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3caa8f7fb4e6_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十四条（节选）　有下列情形之一的，农机监理机构不予办理注册登记手续：（一）列入依法须经认证的农业机械的产品目录而未经认证的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_db16ac8789e5_14 : Rule :=
  ⟨"有下列情形之一的，农机监理机构不予办理注册登记手续", .includeItem, ["列入依法须经认证的农业机械的产品目录而未经认证的"]⟩
theorem rule_db16ac8789e5_14 (e : Evidence) :
    review check_db16ac8789e5_14 1 e = positive check_db16ac8789e5_14.mode ↔
    e.scope check_db16ac8789e5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db16ac8789e5_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_db16ac8789e5_14 1 e
set_option maxRecDepth 4096 in
example : tests check_db16ac8789e5_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_db16ac8789e5_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十五条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府农业行政主管部门协同环境保护行政主管部门责令其停止违法行为，并依照有关法律、法规的规定予以处罚：（一）向农田排放不符合国家和地方有关农田灌溉水质标准的工业废水和城市污水的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_38c2bb4ab0e1_25 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上人民政府农业行政主管部门协同环境保护行政主管部门责令其停止违法行为，并依照有关法律、法规的规定予以处罚", .includeItem, ["向农田排放不符合国家和地方有关农田灌溉水质标准的工业废水和城市污水的"]⟩
theorem rule_38c2bb4ab0e1_25 (e : Evidence) :
    review check_38c2bb4ab0e1_25 1 e = positive check_38c2bb4ab0e1_25.mode ↔
    e.scope check_38c2bb4ab0e1_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_38c2bb4ab0e1_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_38c2bb4ab0e1_25 1 e
set_option maxRecDepth 4096 in
example : tests check_38c2bb4ab0e1_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_38c2bb4ab0e1_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第四十条（节选）　本条例中下列用语的含义:（一）农村供水工程,是指向农村居民和单位等用水户供应生活用水和生产用水(不包括灌溉用水)的工程,包括集中供水工程和分散式供水工程。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a762b80d8c52_40 : Rule :=
  ⟨"本条例中下列用语的含义", .includeItem, ["农村供水工程,是指向农村居民和单位等用水户供应生活用水和生产用水(不包括灌溉用水)的工程,包括集中供水工程和分散式供水工程"]⟩
theorem rule_a762b80d8c52_40 (e : Evidence) :
    review check_a762b80d8c52_40 1 e = positive check_a762b80d8c52_40.mode ↔
    e.scope check_a762b80d8c52_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a762b80d8c52_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a762b80d8c52_40 1 e
set_option maxRecDepth 4096 in
example : tests check_a762b80d8c52_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a762b80d8c52_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十五条（节选）　在北海银滩保护范围内禁止下列行为：(一)焚烧产生有毒有害烟尘和恶臭气体的物品；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a758dd9a3a8e_25 : Rule :=
  ⟨"在北海银滩保护范围内禁止下列行为", .ban, ["焚烧产生有毒有害烟尘和恶臭气体的物品"]⟩
theorem rule_a758dd9a3a8e_25 (e : Evidence) :
    review check_a758dd9a3a8e_25 1 e = positive check_a758dd9a3a8e_25.mode ↔
    e.scope check_a758dd9a3a8e_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a758dd9a3a8e_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a758dd9a3a8e_25 1 e
set_option maxRecDepth 4096 in
example : tests check_a758dd9a3a8e_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a758dd9a3a8e_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十五条（节选）　有下列情形之一的，应当出具告诫书：（一）受害人要求出具；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4857007dc93b_25 : Rule :=
  ⟨"有下列情形之一的，应当出具告诫书", .includeItem, ["受害人要求出具"]⟩
theorem rule_4857007dc93b_25 (e : Evidence) :
    review check_4857007dc93b_25 1 e = positive check_4857007dc93b_25.mode ↔
    e.scope check_4857007dc93b_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4857007dc93b_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4857007dc93b_25 1 e
set_option maxRecDepth 4096 in
example : tests check_4857007dc93b_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4857007dc93b_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十一条（节选）　禁止下列损害古树名木及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古树名木；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_84cb87b14cc1_31 : Rule :=
  ⟨"禁止下列损害古树名木及其生长环境的行为", .ban, ["买卖、运输、加工非法采伐、移植的古树名木"]⟩
theorem rule_84cb87b14cc1_31 (e : Evidence) :
    review check_84cb87b14cc1_31 1 e = positive check_84cb87b14cc1_31.mode ↔
    e.scope check_84cb87b14cc1_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84cb87b14cc1_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_84cb87b14cc1_31 1 e
set_option maxRecDepth 4096 in
example : tests check_84cb87b14cc1_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_84cb87b14cc1_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十八条（节选）　违反本条例第三十一条第一项、第二项、第三项规定，有下列行为之一的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并处一万元以上十万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处五万元以上二十万元以下的罚款：（一）买卖、运输、加工非法采伐、移植的古树名木；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_84cb87b14cc1_38 : Rule :=
  ⟨"违反本条例第三十一条第一项、第二项、第三项规定，有下列行为之一的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并处一万元以上十万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处五万元以上二十万元以下的罚款", .includeItem, ["买卖、运输、加工非法采伐、移植的古树名木"]⟩
theorem rule_84cb87b14cc1_38 (e : Evidence) :
    review check_84cb87b14cc1_38 1 e = positive check_84cb87b14cc1_38.mode ↔
    e.scope check_84cb87b14cc1_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84cb87b14cc1_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_84cb87b14cc1_38 1 e
set_option maxRecDepth 4096 in
example : tests check_84cb87b14cc1_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_84cb87b14cc1_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十八条（节选）　下列人员应当给予登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d618a471594d_28 : Rule :=
  ⟨"下列人员应当给予登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_d618a471594d_28 (e : Evidence) :
    review check_d618a471594d_28 1 e = positive check_d618a471594d_28.mode ↔
    e.scope check_d618a471594d_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d618a471594d_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d618a471594d_28 1 e
set_option maxRecDepth 4096 in
example : tests check_d618a471594d_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d618a471594d_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十一条（节选）　设区的市、县（市、区）人民政府结合本行政区域实际，实行城市管理综合执法，确定城市管理综合执法部门集中行使下列全部或者部分行政处罚权：（一）住房城乡建设领域法律、法规、规章规定的行政处罚权；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_168518b7c9d2_11 : Rule :=
  ⟨"设区的市、县（市、区）人民政府结合本行政区域实际，实行城市管理综合执法，确定城市管理综合执法部门集中行使下列全部或者部分行政处罚权", .includeItem, ["住房城乡建设领域法律、法规、规章规定的行政处罚权"]⟩
theorem rule_168518b7c9d2_11 (e : Evidence) :
    review check_168518b7c9d2_11 1 e = positive check_168518b7c9d2_11.mode ↔
    e.scope check_168518b7c9d2_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_168518b7c9d2_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_168518b7c9d2_11 1 e
set_option maxRecDepth 4096 in
example : tests check_168518b7c9d2_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_168518b7c9d2_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十四条（节选）　建设单位组织竣工验收时，应当对建设工程是否符合下列要求进行查验：（一）工程消防设计和合同约定的消防各项内容已完成；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c72ecc48ed37_24 : Rule :=
  ⟨"建设单位组织竣工验收时，应当对建设工程是否符合下列要求进行查验", .duty, ["工程消防设计和合同约定的消防各项内容已完成"]⟩
theorem rule_c72ecc48ed37_24 (e : Evidence) :
    review check_c72ecc48ed37_24 1 e = positive check_c72ecc48ed37_24.mode ↔
    e.scope check_c72ecc48ed37_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c72ecc48ed37_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c72ecc48ed37_24 1 e
set_option maxRecDepth 4096 in
example : tests check_c72ecc48ed37_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c72ecc48ed37_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十三条（节选）　物业服务人在其服务区域内应当履行下列消防安全责任：（一）保障公共疏散通道、安全出口、消防车通道畅通，确保避难设施、消防车登高操作场地不被占用、堵塞、封闭；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c72ecc48ed37_33 : Rule :=
  ⟨"物业服务人在其服务区域内应当履行下列消防安全责任", .duty, ["保障公共疏散通道、安全出口、消防车通道畅通，确保避难设施、消防车登高操作场地不被占用、堵塞、封闭"]⟩
theorem rule_c72ecc48ed37_33 (e : Evidence) :
    review check_c72ecc48ed37_33 1 e = positive check_c72ecc48ed37_33.mode ↔
    e.scope check_c72ecc48ed37_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c72ecc48ed37_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c72ecc48ed37_33 1 e
set_option maxRecDepth 4096 in
example : tests check_c72ecc48ed37_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c72ecc48ed37_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十五条（节选）　违反本办法规定，有下列行为之一的，由县级以上人民政府消防救援机构责令限期改正；逾期不改正的，处一千元以上一万元以下罚款：（一）常闭式防火门处于开启状态、在防火卷帘下堆放物品的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c72ecc48ed37_65 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由县级以上人民政府消防救援机构责令限期改正；逾期不改正的，处一千元以上一万元以下罚款", .includeItem, ["常闭式防火门处于开启状态、在防火卷帘下堆放物品的"]⟩
theorem rule_c72ecc48ed37_65 (e : Evidence) :
    review check_c72ecc48ed37_65 1 e = positive check_c72ecc48ed37_65.mode ↔
    e.scope check_c72ecc48ed37_65.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c72ecc48ed37_65 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c72ecc48ed37_65 1 e
set_option maxRecDepth 4096 in
example : tests check_c72ecc48ed37_65 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c72ecc48ed37_65 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十一条（节选）　申领养殖证应当具备下列条件:（一）申请养殖的区域、品种、规模和方式符合水域、滩涂养殖规划；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c58b2087891c_11 : Rule :=
  ⟨"申领养殖证应当具备下列条件", .duty, ["申请养殖的区域、品种、规模和方式符合水域、滩涂养殖规划"]⟩
theorem rule_c58b2087891c_11 (e : Evidence) :
    review check_c58b2087891c_11 1 e = positive check_c58b2087891c_11.mode ↔
    e.scope check_c58b2087891c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c58b2087891c_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c58b2087891c_11 1 e
set_option maxRecDepth 4096 in
example : tests check_c58b2087891c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c58b2087891c_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十三条（节选）　下列单位应当制定突发事件具体应急预案:（一）矿山、冶炼、化工、制药、建筑施工企业；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1f21668d2bba_13 : Rule :=
  ⟨"下列单位应当制定突发事件具体应急预案", .includeItem, ["矿山、冶炼、化工、制药、建筑施工企业"]⟩
theorem rule_1f21668d2bba_13 (e : Evidence) :
    review check_1f21668d2bba_13 1 e = positive check_1f21668d2bba_13.mode ↔
    e.scope check_1f21668d2bba_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f21668d2bba_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1f21668d2bba_13 1 e
set_option maxRecDepth 4096 in
example : tests check_1f21668d2bba_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1f21668d2bba_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第五十三条（节选）　负有突发事件应对管理职责的行政机关及其工作人员有下列情形之一的，由上级行政机关或者监察机关责令其改正，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照规定组织制定应急预案的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1f21668d2bba_53 : Rule :=
  ⟨"负有突发事件应对管理职责的行政机关及其工作人员有下列情形之一的，由上级行政机关或者监察机关责令其改正，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["未按照规定组织制定应急预案的"]⟩
theorem rule_1f21668d2bba_53 (e : Evidence) :
    review check_1f21668d2bba_53 1 e = positive check_1f21668d2bba_53.mode ↔
    e.scope check_1f21668d2bba_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f21668d2bba_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1f21668d2bba_53 1 e
set_option maxRecDepth 4096 in
example : tests check_1f21668d2bba_53 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1f21668d2bba_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十二条（节选）　技术贸易当事人不得采用下列行为侵犯他人技术秘密：（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的技术秘密；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c787f8783220_12 : Rule :=
  ⟨"技术贸易当事人不得采用下列行为侵犯他人技术秘密", .ban, ["以盗窃、利诱、胁迫或者其他不正当手段获取权利人的技术秘密"]⟩
theorem rule_c787f8783220_12 (e : Evidence) :
    review check_c787f8783220_12 1 e = positive check_c787f8783220_12.mode ↔
    e.scope check_c787f8783220_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c787f8783220_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c787f8783220_12 1 e
set_option maxRecDepth 4096 in
example : tests check_c787f8783220_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c787f8783220_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十八条（节选）　旅游经营者应当履行下列旅游安全责任：（一）建立旅游安全管理制度，制定应急处置方案，并组织演练；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_568236a136d9_38 : Rule :=
  ⟨"旅游经营者应当履行下列旅游安全责任", .duty, ["建立旅游安全管理制度，制定应急处置方案，并组织演练"]⟩
theorem rule_568236a136d9_38 (e : Evidence) :
    review check_568236a136d9_38 1 e = positive check_568236a136d9_38.mode ↔
    e.scope check_568236a136d9_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_568236a136d9_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_568236a136d9_38 1 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_568236a136d9_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十三条（节选）　包价旅游产品应当在具备相应资质的旅行社间委托代理销售，并符合下列规定：（一）签订委托代理合同，就委托代理销售包价旅游产品的内容、形式、费用及其支付方式、双方的权利和义务、违约责任、纠纷处理方式、应急处置程序等作出约定；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_568236a136d9_43 : Rule :=
  ⟨"包价旅游产品应当在具备相应资质的旅行社间委托代理销售，并符合下列规定", .duty, ["签订委托代理合同，就委托代理销售包价旅游产品的内容、形式、费用及其支付方式、双方的权利和义务、违约责任、纠纷处理方式、应急处置程序等作出约定"]⟩
theorem rule_568236a136d9_43 (e : Evidence) :
    review check_568236a136d9_43 1 e = positive check_568236a136d9_43.mode ↔
    e.scope check_568236a136d9_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_568236a136d9_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_568236a136d9_43 1 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_568236a136d9_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十四条（节选）　违反本条例第十七条规定，有下列情形之一的，由县级以上人民政府林业主管部门责令改正，没收林木种苗和违法所得，并处二千元以上二万元以下罚款：（一）引种属于同一适宜生态区的其他省、自治区、直辖市审定通过的林木良种，引种者未按照规定备案或者开展品种适应性试验的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a1748d8fa2ae_44 : Rule :=
  ⟨"违反本条例第十七条规定，有下列情形之一的，由县级以上人民政府林业主管部门责令改正，没收林木种苗和违法所得，并处二千元以上二万元以下罚款", .includeItem, ["引种属于同一适宜生态区的其他省、自治区、直辖市审定通过的林木良种，引种者未按照规定备案或者开展品种适应性试验的"]⟩
theorem rule_a1748d8fa2ae_44 (e : Evidence) :
    review check_a1748d8fa2ae_44 1 e = positive check_a1748d8fa2ae_44.mode ↔
    e.scope check_a1748d8fa2ae_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a1748d8fa2ae_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a1748d8fa2ae_44 1 e
set_option maxRecDepth 4096 in
example : tests check_a1748d8fa2ae_44 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a1748d8fa2ae_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十九条（节选）　在骑楼街区内，禁止下列行为：（一）擅自对骑楼建筑进行外部修缮装饰、添加设施以及改变骑楼建筑的结构;
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_224adb9e9170_19 : Rule :=
  ⟨"在骑楼街区内，禁止下列行为", .ban, ["擅自对骑楼建筑进行外部修缮装饰、添加设施以及改变骑楼建筑的结构"]⟩
theorem rule_224adb9e9170_19 (e : Evidence) :
    review check_224adb9e9170_19 1 e = positive check_224adb9e9170_19.mode ↔
    e.scope check_224adb9e9170_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_224adb9e9170_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_224adb9e9170_19 1 e
set_option maxRecDepth 4096 in
example : tests check_224adb9e9170_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_224adb9e9170_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二条（节选）　具有下列条件之一者，可以建立森林和野生动物类型自然保护区（以下简称“自然保护区”）：（一）对涵养水源、保持水土、调节气候具有多种功能，植物资源丰富或者次生植被好，通过封山育林和各种抚育措施，能够逐步恢复原来植被的不同自然地带的典型森林生态系统的地区；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ad12079c27ff_2 : Rule :=
  ⟨"具有下列条件之一者，可以建立森林和野生动物类型自然保护区（以下简称“自然保护区”）", .includeItem, ["对涵养水源、保持水土、调节气候具有多种功能，植物资源丰富或者次生植被好，通过封山育林和各种抚育措施，能够逐步恢复原来植被的不同自然地带的典型森林生态系统的地区"]⟩
theorem rule_ad12079c27ff_2 (e : Evidence) :
    review check_ad12079c27ff_2 1 e = positive check_ad12079c27ff_2.mode ↔
    e.scope check_ad12079c27ff_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad12079c27ff_2 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ad12079c27ff_2 1 e
set_option maxRecDepth 4096 in
example : tests check_ad12079c27ff_2 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ad12079c27ff_2 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十五条（节选）　有关行政主管部门、气象主管机构及所属气象台站的工作人员，违反本条例规定有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不按规定擅自批准危害气象探测环境建设项目的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9444dac13ef7_35 : Rule :=
  ⟨"有关行政主管部门、气象主管机构及所属气象台站的工作人员，违反本条例规定有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["不按规定擅自批准危害气象探测环境建设项目的"]⟩
theorem rule_9444dac13ef7_35 (e : Evidence) :
    review check_9444dac13ef7_35 1 e = positive check_9444dac13ef7_35.mode ↔
    e.scope check_9444dac13ef7_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9444dac13ef7_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9444dac13ef7_35 1 e
set_option maxRecDepth 4096 in
example : tests check_9444dac13ef7_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9444dac13ef7_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十四条（节选）　违反《中华人民共和国河道管理条例》第二十五条规定，在河道管理范围内，未经河道主管机关批准，或者未经河道主管机关会同有关部门批准，有下列行为之一的，河道主管机关可以处一百元以上一千元以下的罚款；情节严重的，可以处一千元以上二万元以下的罚款：（一）采砂、取土、淘金、弃置砂石或者淤泥的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_43bbf5a33ccd_34 : Rule :=
  ⟨"违反《中华人民共和国河道管理条例》第二十五条规定，在河道管理范围内，未经河道主管机关批准，或者未经河道主管机关会同有关部门批准，有下列行为之一的，河道主管机关可以处一百元以上一千元以下的罚款；情节严重的，可以处一千元以上二万元以下的罚款", .includeItem, ["采砂、取土、淘金、弃置砂石或者淤泥的"]⟩
theorem rule_43bbf5a33ccd_34 (e : Evidence) :
    review check_43bbf5a33ccd_34 1 e = positive check_43bbf5a33ccd_34.mode ↔
    e.scope check_43bbf5a33ccd_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43bbf5a33ccd_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_43bbf5a33ccd_34 1 e
set_option maxRecDepth 4096 in
example : tests check_43bbf5a33ccd_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_43bbf5a33ccd_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十八条（节选）　港口经营人应当履行下列义务：（一）提供经检验合格的港口经营设施，保障港口安全；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e68db408a5d3_28 : Rule :=
  ⟨"港口经营人应当履行下列义务", .duty, ["提供经检验合格的港口经营设施，保障港口安全"]⟩
theorem rule_e68db408a5d3_28 (e : Evidence) :
    review check_e68db408a5d3_28 1 e = positive check_e68db408a5d3_28.mode ↔
    e.scope check_e68db408a5d3_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e68db408a5d3_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e68db408a5d3_28 1 e
set_option maxRecDepth 4096 in
example : tests check_e68db408a5d3_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e68db408a5d3_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十三条（节选）　从事烟草制品零售业务的单位和个人，有下列行为之一的，可以吊销其烟草专卖零售许可证：（一）被处罚二次或者二次以上的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d61dcf6cbba_53 : Rule :=
  ⟨"从事烟草制品零售业务的单位和个人，有下列行为之一的，可以吊销其烟草专卖零售许可证", .includeItem, ["被处罚二次或者二次以上的"]⟩
theorem rule_4d61dcf6cbba_53 (e : Evidence) :
    review check_4d61dcf6cbba_53 1 e = positive check_4d61dcf6cbba_53.mode ↔
    e.scope check_4d61dcf6cbba_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d61dcf6cbba_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d61dcf6cbba_53 1 e
set_option maxRecDepth 4096 in
example : tests check_4d61dcf6cbba_53 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d61dcf6cbba_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十七条（节选）　从事瓶装燃气经营的单位和个人应当遵守下列规定：（一）向合法供应渠道购买燃气；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b298f7706940_27 : Rule :=
  ⟨"从事瓶装燃气经营的单位和个人应当遵守下列规定", .duty, ["向合法供应渠道购买燃气"]⟩
theorem rule_b298f7706940_27 (e : Evidence) :
    review check_b298f7706940_27 1 e = positive check_b298f7706940_27.mode ↔
    e.scope check_b298f7706940_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b298f7706940_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b298f7706940_27 1 e
set_option maxRecDepth 4096 in
example : tests check_b298f7706940_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b298f7706940_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十二条（节选）　物业服务人应当建立、保存下列档案和资料：（一）业主共有部分经营管理档案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d2c63f5fc350_62 : Rule :=
  ⟨"物业服务人应当建立、保存下列档案和资料", .duty, ["业主共有部分经营管理档案"]⟩
theorem rule_d2c63f5fc350_62 (e : Evidence) :
    review check_d2c63f5fc350_62 1 e = positive check_d2c63f5fc350_62.mode ↔
    e.scope check_d2c63f5fc350_62.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2c63f5fc350_62 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d2c63f5fc350_62 1 e
set_option maxRecDepth 4096 in
example : tests check_d2c63f5fc350_62 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d2c63f5fc350_62 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第五条（节选）　其主要职责是：（一）拟定和上报年度献血方案，保证年度用血计划落实；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7bc53df7de51_5 : Rule :=
  ⟨"其主要职责是", .includeItem, ["拟定和上报年度献血方案，保证年度用血计划落实"]⟩
theorem rule_7bc53df7de51_5 (e : Evidence) :
    review check_7bc53df7de51_5 1 e = positive check_7bc53df7de51_5.mode ↔
    e.scope check_7bc53df7de51_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7bc53df7de51_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7bc53df7de51_5 1 e
set_option maxRecDepth 4096 in
example : tests check_7bc53df7de51_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7bc53df7de51_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十九条（节选）　守信激励措施清单可以从下列范围内确定：（一）在行政许可中，给予容缺受理、优先办理、简化程序等相关便利；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c7b050c547da_39 : Rule :=
  ⟨"守信激励措施清单可以从下列范围内确定", .option, ["在行政许可中，给予容缺受理、优先办理、简化程序等相关便利"]⟩
theorem rule_c7b050c547da_39 (e : Evidence) :
    review check_c7b050c547da_39 1 e = positive check_c7b050c547da_39.mode ↔
    e.scope check_c7b050c547da_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7b050c547da_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c7b050c547da_39 1 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_39 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c7b050c547da_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第七条（节选）　社会治安综合治理的任务是：(一)依法打击各种危害社会的违法犯罪活动；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_64d571494e35_7 : Rule :=
  ⟨"社会治安综合治理的任务是", .includeItem, ["依法打击各种危害社会的违法犯罪活动"]⟩
theorem rule_64d571494e35_7 (e : Evidence) :
    review check_64d571494e35_7 1 e = positive check_64d571494e35_7.mode ↔
    e.scope check_64d571494e35_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64d571494e35_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_64d571494e35_7 1 e
set_option maxRecDepth 4096 in
example : tests check_64d571494e35_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_64d571494e35_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十条（节选）　医疗保健机构或者计划生育技术服务机构施行人工终止妊娠手术前，应当遵守下列规定：（一）有第八条和第九条第一项、第二项、第三项规定情形之一的，查验本人身份证明和自治区人民政府卫生行政部门指定的医疗保健机构或者开展产前诊断的县级以上医疗保健机构出具的医学诊断证明；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ff5086ee6d4a_10 : Rule :=
  ⟨"医疗保健机构或者计划生育技术服务机构施行人工终止妊娠手术前，应当遵守下列规定", .duty, ["有第八条和第九条第一项、第二项、第三项规定情形之一的，查验本人身份证明和自治区人民政府卫生行政部门指定的医疗保健机构或者开展产前诊断的县级以上医疗保健机构出具的医学诊断证明"]⟩
theorem rule_ff5086ee6d4a_10 (e : Evidence) :
    review check_ff5086ee6d4a_10 1 e = positive check_ff5086ee6d4a_10.mode ↔
    e.scope check_ff5086ee6d4a_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff5086ee6d4a_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ff5086ee6d4a_10 1 e
set_option maxRecDepth 4096 in
example : tests check_ff5086ee6d4a_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ff5086ee6d4a_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十六条（节选）　违反本规定第十七条规定,由食品药品监督管理部门给予处罚：（一）药品零售企业销售终止妊娠药品的,没收其违法销售的药品和违法所得,并处一千元以上五千元以下的罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ff5086ee6d4a_26 : Rule :=
  ⟨"违反本规定第十七条规定,由食品药品监督管理部门给予处罚", .includeItem, ["药品零售企业销售终止妊娠药品的,没收其违法销售的药品和违法所得,并处一千元以上五千元以下的罚款"]⟩
theorem rule_ff5086ee6d4a_26 (e : Evidence) :
    review check_ff5086ee6d4a_26 1 e = positive check_ff5086ee6d4a_26.mode ↔
    e.scope check_ff5086ee6d4a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff5086ee6d4a_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ff5086ee6d4a_26 1 e
set_option maxRecDepth 4096 in
example : tests check_ff5086ee6d4a_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ff5086ee6d4a_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十二条（节选）　违反本条例第二十条规定，有下列情形之一的，责令停止违法行为、恢复原状，给予警告，并处五百元以下罚款；情节严重的，并处五百元以上五千元以下罚款：（一）在边界通视道内进行耕种、挖掘、设施修建、矿产资源勘探开采或者其他可能影响到边界线的活动的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a3235f4120e7_32 : Rule :=
  ⟨"违反本条例第二十条规定，有下列情形之一的，责令停止违法行为、恢复原状，给予警告，并处五百元以下罚款；情节严重的，并处五百元以上五千元以下罚款", .includeItem, ["在边界通视道内进行耕种、挖掘、设施修建、矿产资源勘探开采或者其他可能影响到边界线的活动的"]⟩
theorem rule_a3235f4120e7_32 (e : Evidence) :
    review check_a3235f4120e7_32 1 e = positive check_a3235f4120e7_32.mode ↔
    e.scope check_a3235f4120e7_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3235f4120e7_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a3235f4120e7_32 1 e
set_option maxRecDepth 4096 in
example : tests check_a3235f4120e7_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a3235f4120e7_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十四条（节选）　有下列行为之一的，处1000元罚款：（一）非法安装警报器、标志灯具的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2ae4e0e4396f_74 : Rule :=
  ⟨"有下列行为之一的，处1000元罚款", .includeItem, ["非法安装警报器、标志灯具的"]⟩
theorem rule_2ae4e0e4396f_74 (e : Evidence) :
    review check_2ae4e0e4396f_74 1 e = positive check_2ae4e0e4396f_74.mode ↔
    e.scope check_2ae4e0e4396f_74.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ae4e0e4396f_74 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2ae4e0e4396f_74 1 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_74 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2ae4e0e4396f_74 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十七条（节选）　铁路沿线各级人民政府、有关主管部门及其工作人员有下列行为之一的，由其上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任:（一）发现危及铁路安全的重大隐患或者接到相关通报、投诉、举报后，不立即采取措施，或者不及时报告、查处的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2defe9659d0d_57 : Rule :=
  ⟨"铁路沿线各级人民政府、有关主管部门及其工作人员有下列行为之一的，由其上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任", .includeItem, ["发现危及铁路安全的重大隐患或者接到相关通报、投诉、举报后，不立即采取措施，或者不及时报告、查处的"]⟩
theorem rule_2defe9659d0d_57 (e : Evidence) :
    review check_2defe9659d0d_57 1 e = positive check_2defe9659d0d_57.mode ↔
    e.scope check_2defe9659d0d_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2defe9659d0d_57 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2defe9659d0d_57 1 e
set_option maxRecDepth 4096 in
example : tests check_2defe9659d0d_57 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2defe9659d0d_57 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十二条（节选）　地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当组织有关部门和单位迅速查清受灾情况，提出地震应急救援力量的配置方案，除采取国家规定的紧急措施外，还应当根据需要采取下列紧急措施：（一）撤离危险地区的居民；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1bc0869c33b6_42 : Rule :=
  ⟨"地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当组织有关部门和单位迅速查清受灾情况，提出地震应急救援力量的配置方案，除采取国家规定的紧急措施外，还应当根据需要采取下列紧急措施", .duty, ["撤离危险地区的居民"]⟩
theorem rule_1bc0869c33b6_42 (e : Evidence) :
    review check_1bc0869c33b6_42 1 e = positive check_1bc0869c33b6_42.mode ↔
    e.scope check_1bc0869c33b6_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1bc0869c33b6_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1bc0869c33b6_42 1 e
set_option maxRecDepth 4096 in
example : tests check_1bc0869c33b6_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1bc0869c33b6_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十一条（节选）　小餐饮经营活动应当遵守下列规定：（一）采购食品原料、食品添加剂及食品相关产品，应当查验供货者的许可证和食品出厂检验合格证或者其他合格证明，其来源明确并符合有关食品安全标准；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a5651f64cedf_21 : Rule :=
  ⟨"小餐饮经营活动应当遵守下列规定", .duty, ["采购食品原料、食品添加剂及食品相关产品，应当查验供货者的许可证和食品出厂检验合格证或者其他合格证明，其来源明确并符合有关食品安全标准"]⟩
theorem rule_a5651f64cedf_21 (e : Evidence) :
    review check_a5651f64cedf_21 1 e = positive check_a5651f64cedf_21.mode ↔
    e.scope check_a5651f64cedf_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5651f64cedf_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a5651f64cedf_21 1 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a5651f64cedf_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第六条（节选）　管委会履行下列职责:（一）组织拟定农业合作试验区发展规划，报玉林市人民政府批准后组织实施;
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f121466f2ac8_6 : Rule :=
  ⟨"管委会履行下列职责", .role, ["组织拟定农业合作试验区发展规划，报玉林市人民政府批准后组织实施"]⟩
theorem rule_f121466f2ac8_6 (e : Evidence) :
    review check_f121466f2ac8_6 1 e = positive check_f121466f2ac8_6.mode ↔
    e.scope check_f121466f2ac8_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f121466f2ac8_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f121466f2ac8_6 1 e
set_option maxRecDepth 4096 in
example : tests check_f121466f2ac8_6 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f121466f2ac8_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
