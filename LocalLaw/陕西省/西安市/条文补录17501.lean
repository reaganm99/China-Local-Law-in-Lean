import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十九条（节选）　禁止任何单位或者个人对历史建筑进行下列活动：（一）在历史建筑上刻划、涂污；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d27836e9ba4b_49 : Rule :=
  ⟨"禁止任何单位或者个人对历史建筑进行下列活动", .ban, ["在历史建筑上刻划、涂污"]⟩
theorem rule_d27836e9ba4b_49 (e : Evidence) :
    review check_d27836e9ba4b_49 1 e = positive check_d27836e9ba4b_49.mode ↔
    e.scope check_d27836e9ba4b_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d27836e9ba4b_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d27836e9ba4b_49 1 e
set_option maxRecDepth 4096 in
example : tests check_d27836e9ba4b_49 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d27836e9ba4b_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十八条（节选）　禁止任何单位和个人实施下列污染或者可能污染地下水的行为：（一）利用渗井、渗坑、裂隙、溶洞以及私设暗管等逃避监管的方式排放水污染物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c565a1d273ee_28 : Rule :=
  ⟨"禁止任何单位和个人实施下列污染或者可能污染地下水的行为", .ban, ["利用渗井、渗坑、裂隙、溶洞以及私设暗管等逃避监管的方式排放水污染物"]⟩
theorem rule_c565a1d273ee_28 (e : Evidence) :
    review check_c565a1d273ee_28 1 e = positive check_c565a1d273ee_28.mode ↔
    e.scope check_c565a1d273ee_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c565a1d273ee_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c565a1d273ee_28 1 e
set_option maxRecDepth 4096 in
example : tests check_c565a1d273ee_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c565a1d273ee_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十四条（节选）　有关行政主管单位和部门应当按照规定的时间和方式向同级财政部门报送下列涉税信息：（一）企业、事业组织、个体工商户、社会团体、民办非企业单位以及其他组织的设立、变更、注销登记，组织机构代码证的颁发、变更、注销；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a364d2d0eba5_14 : Rule :=
  ⟨"有关行政主管单位和部门应当按照规定的时间和方式向同级财政部门报送下列涉税信息", .duty, ["企业、事业组织、个体工商户、社会团体、民办非企业单位以及其他组织的设立、变更、注销登记，组织机构代码证的颁发、变更、注销"]⟩
theorem rule_a364d2d0eba5_14 (e : Evidence) :
    review check_a364d2d0eba5_14 1 e = positive check_a364d2d0eba5_14.mode ↔
    e.scope check_a364d2d0eba5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a364d2d0eba5_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a364d2d0eba5_14 1 e
set_option maxRecDepth 4096 in
example : tests check_a364d2d0eba5_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a364d2d0eba5_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第十三条（节选）　单位因工作需要申请养犬登记的：（一）能够独立承担法律责任；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_763c0c26e42b_13 : Rule :=
  ⟨"单位因工作需要申请养犬登记的", .includeItem, ["能够独立承担法律责任"]⟩
theorem rule_763c0c26e42b_13 (e : Evidence) :
    review check_763c0c26e42b_13 1 e = positive check_763c0c26e42b_13.mode ↔
    e.scope check_763c0c26e42b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_763c0c26e42b_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_763c0c26e42b_13 1 e
set_option maxRecDepth 4096 in
example : tests check_763c0c26e42b_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_763c0c26e42b_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第五十七条（节选）　任何单位和个人不得有下列影响供热设施安全的行为：（一）擅自在供热设施安全保护范围内修建建筑物、构筑物、敷设管线或者种植深根植物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4c0864c3966_57 : Rule :=
  ⟨"任何单位和个人不得有下列影响供热设施安全的行为", .ban, ["擅自在供热设施安全保护范围内修建建筑物、构筑物、敷设管线或者种植深根植物"]⟩
theorem rule_e4c0864c3966_57 (e : Evidence) :
    review check_e4c0864c3966_57 1 e = positive check_e4c0864c3966_57.mode ↔
    e.scope check_e4c0864c3966_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4c0864c3966_57 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4c0864c3966_57 1 e
set_option maxRecDepth 4096 in
example : tests check_e4c0864c3966_57 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4c0864c3966_57 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
