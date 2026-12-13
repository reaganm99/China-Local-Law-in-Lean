import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十四条（节选）　有下列情形之一的，应当出具告诫书：（一）未能取得受害人谅解的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_88c8522c2377_24 : Rule :=
  ⟨"有下列情形之一的，应当出具告诫书：", .includeItem, ["未能取得受害人谅解的；"]⟩
theorem rule_88c8522c2377_24 (e : Evidence) :
    review check_88c8522c2377_24 1 e = positive check_88c8522c2377_24.mode ↔
    e.scope check_88c8522c2377_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88c8522c2377_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_88c8522c2377_24 1 e
set_option maxRecDepth 4096 in
example : tests check_88c8522c2377_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_88c8522c2377_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四条（节选）　除下列用地，经县级以上人民政府批准，可继续通过划拨方式依法办理外，其他用地均应通过出让或转让方式取得土地使用权：（一）国家机关用地；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_169e13b00238_4 : Rule :=
  ⟨"除下列用地，经县级以上人民政府批准，可继续通过划拨方式依法办理外，其他用地均应通过出让或转让方式取得土地使用权：", .includeItem, ["国家机关用地；"]⟩
theorem rule_169e13b00238_4 (e : Evidence) :
    review check_169e13b00238_4 1 e = positive check_169e13b00238_4.mode ↔
    e.scope check_169e13b00238_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_169e13b00238_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_169e13b00238_4 1 e
set_option maxRecDepth 4096 in
example : tests check_169e13b00238_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_169e13b00238_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第十四条（节选）　实施教育督导的督学有下列情形之一的，应当回避：（一）是被督导单位主要负责人近亲属的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7fe741706a5f_14 : Rule :=
  ⟨"实施教育督导的督学有下列情形之一的，应当回避：", .includeItem, ["是被督导单位主要负责人近亲属的；"]⟩
theorem rule_7fe741706a5f_14 (e : Evidence) :
    review check_7fe741706a5f_14 1 e = positive check_7fe741706a5f_14.mode ↔
    e.scope check_7fe741706a5f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fe741706a5f_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7fe741706a5f_14 1 e
set_option maxRecDepth 4096 in
example : tests check_7fe741706a5f_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7fe741706a5f_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第十九条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府的下列事项实施教育督导：（一）贯彻执行教育法律、法规、规章、党和国家教育方针、政策情况；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7fe741706a5f_19 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府的下列事项实施教育督导：", .includeItem, ["贯彻执行教育法律、法规、规章、党和国家教育方针、政策情况；"]⟩
theorem rule_7fe741706a5f_19 (e : Evidence) :
    review check_7fe741706a5f_19 1 e = positive check_7fe741706a5f_19.mode ↔
    e.scope check_7fe741706a5f_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fe741706a5f_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7fe741706a5f_19 1 e
set_option maxRecDepth 4096 in
example : tests check_7fe741706a5f_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7fe741706a5f_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第二十条（节选）　教育督导机构对学校的下列事项实施教育督导：（一）依法依规办学情况；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7fe741706a5f_20 : Rule :=
  ⟨"教育督导机构对学校的下列事项实施教育督导：", .includeItem, ["依法依规办学情况；"]⟩
theorem rule_7fe741706a5f_20 (e : Evidence) :
    review check_7fe741706a5f_20 1 e = positive check_7fe741706a5f_20.mode ↔
    e.scope check_7fe741706a5f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fe741706a5f_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7fe741706a5f_20 1 e
set_option maxRecDepth 4096 in
example : tests check_7fe741706a5f_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7fe741706a5f_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第二十四条（节选）　专项督导、综合督导按照下列程序实施：（一）确定督导事项，按照规定成立督导小组，督导小组由三名以上督学组成；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7fe741706a5f_24 : Rule :=
  ⟨"专项督导、综合督导按照下列程序实施：", .standard, ["确定督导事项，按照规定成立督导小组，督导小组由三名以上督学组成；"]⟩
theorem rule_7fe741706a5f_24 (e : Evidence) :
    review check_7fe741706a5f_24 1 e = positive check_7fe741706a5f_24.mode ↔
    e.scope check_7fe741706a5f_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fe741706a5f_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7fe741706a5f_24 1 e
set_option maxRecDepth 4096 in
example : tests check_7fe741706a5f_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7fe741706a5f_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十九条（节选）　经营者提供商品或者服务有下列欺诈行为之一的，应当返还消费者购买商品或者接受服务的费用，并支付消费者购买商品或者接受服务费用一倍的赔偿金，经营者承诺赔偿的金额高于一倍的，从其承诺。（一）销售掺杂掺假、以假充真、以旧充新、以次充好、以不合格商品冒充合格的商品；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c45a9b0f604d_49 : Rule :=
  ⟨"经营者提供商品或者服务有下列欺诈行为之一的，应当返还消费者购买商品或者接受服务的费用，并支付消费者购买商品或者接受服务费用一倍的赔偿金，经营者承诺赔偿的金额高于一倍的，从其承诺。", .includeItem, ["销售掺杂掺假、以假充真、以旧充新、以次充好、以不合格商品冒充合格的商品；"]⟩
theorem rule_c45a9b0f604d_49 (e : Evidence) :
    review check_c45a9b0f604d_49 1 e = positive check_c45a9b0f604d_49.mode ↔
    e.scope check_c45a9b0f604d_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c45a9b0f604d_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c45a9b0f604d_49 1 e
set_option maxRecDepth 4096 in
example : tests check_c45a9b0f604d_49 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c45a9b0f604d_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十六条（节选）　无侵权人或者侵权人无力承担的,按照下列规定支付前款所列费用：（一）属于视同工伤情形并符合工伤保险基金支付范围的费用，由工伤保险基金支付；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2ddc3bb664dd_16 : Rule :=
  ⟨"无侵权人或者侵权人无力承担的,按照下列规定支付前款所列费用：", .includeItem, ["属于视同工伤情形并符合工伤保险基金支付范围的费用，由工伤保险基金支付；"]⟩
theorem rule_2ddc3bb664dd_16 (e : Evidence) :
    review check_2ddc3bb664dd_16 1 e = positive check_2ddc3bb664dd_16.mode ↔
    e.scope check_2ddc3bb664dd_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ddc3bb664dd_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2ddc3bb664dd_16 1 e
set_option maxRecDepth 4096 in
example : tests check_2ddc3bb664dd_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2ddc3bb664dd_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十六条（节选）　文职辅警可以从事下列公安机关非执法岗位的相关辅助工作：（一）协助开展文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7a31d4aad759_16 : Rule :=
  ⟨"文职辅警可以从事下列公安机关非执法岗位的相关辅助工作：", .option, ["协助开展文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；"]⟩
theorem rule_7a31d4aad759_16 (e : Evidence) :
    review check_7a31d4aad759_16 1 e = positive check_7a31d4aad759_16.mode ↔
    e.scope check_7a31d4aad759_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a31d4aad759_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7a31d4aad759_16 1 e
set_option maxRecDepth 4096 in
example : tests check_7a31d4aad759_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7a31d4aad759_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三条（节选）　本条例所称革命文物，是指具有重要意义和史料价值的史迹、实物、文献资料和代表性建筑等实物遗存：（一）见证近代以来中国人民抵御外来侵略、维护国家主权、捍卫民族独立和争取人民自由英勇斗争的实物遗存；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_79fafb9e3bc0_3 : Rule :=
  ⟨"本条例所称革命文物，是指具有重要意义和史料价值的史迹、实物、文献资料和代表性建筑等实物遗存：", .includeItem, ["见证近代以来中国人民抵御外来侵略、维护国家主权、捍卫民族独立和争取人民自由英勇斗争的实物遗存；"]⟩
theorem rule_79fafb9e3bc0_3 (e : Evidence) :
    review check_79fafb9e3bc0_3 1 e = positive check_79fafb9e3bc0_3.mode ↔
    e.scope check_79fafb9e3bc0_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79fafb9e3bc0_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_79fafb9e3bc0_3 1 e
set_option maxRecDepth 4096 in
example : tests check_79fafb9e3bc0_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_79fafb9e3bc0_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
