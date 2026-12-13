import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十条（节选）　在中小学校、幼儿园或者中小学校、幼儿园预留用地周边进行规划，应当遵守下列规定：（一）周边一百米范围内，不得规划商场、集贸市场、停车场、垃圾中转站；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e9d104412a2_20 : Rule :=
  ⟨"在中小学校、幼儿园或者中小学校、幼儿园预留用地周边进行规划，应当遵守下列规定：", .includeItem, ["周边一百米范围内，不得规划商场、集贸市场、停车场、垃圾中转站；"]⟩
theorem rule_2e9d104412a2_20 (e : Evidence) :
    review check_2e9d104412a2_20 1 e = positive check_2e9d104412a2_20.mode ↔
    e.scope check_2e9d104412a2_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e9d104412a2_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e9d104412a2_20 1 e
set_option maxRecDepth 4096 in
example : tests check_2e9d104412a2_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e9d104412a2_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十二条（节选）　经批准挖掘城市道路的单位和个人，应当遵守下列规定：（一）挖掘施工开工前，应当查明现有地下管线的埋设情况；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bfc63f50cca_22 : Rule :=
  ⟨"经批准挖掘城市道路的单位和个人，应当遵守下列规定：", .duty, ["挖掘施工开工前，应当查明现有地下管线的埋设情况；"]⟩
theorem rule_6bfc63f50cca_22 (e : Evidence) :
    review check_6bfc63f50cca_22 1 e = positive check_6bfc63f50cca_22.mode ↔
    e.scope check_6bfc63f50cca_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bfc63f50cca_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bfc63f50cca_22 1 e
set_option maxRecDepth 4096 in
example : tests check_6bfc63f50cca_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bfc63f50cca_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十五条（节选）　在城市道路范围内，禁止下列行为：（一）擅自占用、挖掘城市道路或者改变道路结构；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bfc63f50cca_25 : Rule :=
  ⟨"在城市道路范围内，禁止下列行为：", .ban, ["擅自占用、挖掘城市道路或者改变道路结构；"]⟩
theorem rule_6bfc63f50cca_25 (e : Evidence) :
    review check_6bfc63f50cca_25 1 e = positive check_6bfc63f50cca_25.mode ↔
    e.scope check_6bfc63f50cca_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bfc63f50cca_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bfc63f50cca_25 1 e
set_option maxRecDepth 4096 in
example : tests check_6bfc63f50cca_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bfc63f50cca_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十九条（节选）　在城市桥涵安全保护范围内，禁止下列行为：（一）擅自占用城市桥涵及其附属设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bfc63f50cca_29 : Rule :=
  ⟨"在城市桥涵安全保护范围内，禁止下列行为：", .ban, ["擅自占用城市桥涵及其附属设施；"]⟩
theorem rule_6bfc63f50cca_29 (e : Evidence) :
    review check_6bfc63f50cca_29 1 e = positive check_6bfc63f50cca_29.mode ↔
    e.scope check_6bfc63f50cca_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bfc63f50cca_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bfc63f50cca_29 1 e
set_option maxRecDepth 4096 in
example : tests check_6bfc63f50cca_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bfc63f50cca_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十五条（节选）　禁止从事下列危及城市排水设施安全的行为：（一）损毁、侵占、盗窃排水设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bfc63f50cca_35 : Rule :=
  ⟨"禁止从事下列危及城市排水设施安全的行为：", .ban, ["损毁、侵占、盗窃排水设施；"]⟩
theorem rule_6bfc63f50cca_35 (e : Evidence) :
    review check_6bfc63f50cca_35 1 e = positive check_6bfc63f50cca_35.mode ↔
    e.scope check_6bfc63f50cca_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bfc63f50cca_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bfc63f50cca_35 1 e
set_option maxRecDepth 4096 in
example : tests check_6bfc63f50cca_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bfc63f50cca_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十条（节选）　禁止从事下列损害城市照明设施的行为:（一）损坏、盗窃或者擅自移动、拆除城市照明设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bfc63f50cca_40 : Rule :=
  ⟨"禁止从事下列损害城市照明设施的行为:", .ban, ["损坏、盗窃或者擅自移动、拆除城市照明设施；"]⟩
theorem rule_6bfc63f50cca_40 (e : Evidence) :
    review check_6bfc63f50cca_40 1 e = positive check_6bfc63f50cca_40.mode ↔
    e.scope check_6bfc63f50cca_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bfc63f50cca_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bfc63f50cca_40 1 e
set_option maxRecDepth 4096 in
example : tests check_6bfc63f50cca_40 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bfc63f50cca_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四十二条（节选）　违反本条例第二十二条规定，由市政设施主管部门责令限期改正，按照下列规定予以处罚：（一）违反第三项规定的，处五千元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bfc63f50cca_42 : Rule :=
  ⟨"违反本条例第二十二条规定，由市政设施主管部门责令限期改正，按照下列规定予以处罚：", .includeItem, ["违反第三项规定的，处五千元罚款；"]⟩
theorem rule_6bfc63f50cca_42 (e : Evidence) :
    review check_6bfc63f50cca_42 1 e = positive check_6bfc63f50cca_42.mode ↔
    e.scope check_6bfc63f50cca_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bfc63f50cca_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bfc63f50cca_42 1 e
set_option maxRecDepth 4096 in
example : tests check_6bfc63f50cca_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bfc63f50cca_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十条（节选）　在交通出行中，应当遵守下列行为规范：（一）机动车行经积水、扬尘路段时低速通行；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_106b3a7d4343_10 : Rule :=
  ⟨"在交通出行中，应当遵守下列行为规范：", .duty, ["机动车行经积水、扬尘路段时低速通行；"]⟩
theorem rule_106b3a7d4343_10 (e : Evidence) :
    review check_106b3a7d4343_10 1 e = positive check_106b3a7d4343_10.mode ↔
    e.scope check_106b3a7d4343_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_106b3a7d4343_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_106b3a7d4343_10 1 e
set_option maxRecDepth 4096 in
example : tests check_106b3a7d4343_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_106b3a7d4343_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十一条（节选）　在经营活动中，应当遵守下列行为规范：（一）诚信经营，公平竞争，礼貌服务，不强制交易；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_106b3a7d4343_11 : Rule :=
  ⟨"在经营活动中，应当遵守下列行为规范：", .duty, ["诚信经营，公平竞争，礼貌服务，不强制交易；"]⟩
theorem rule_106b3a7d4343_11 (e : Evidence) :
    review check_106b3a7d4343_11 1 e = positive check_106b3a7d4343_11.mode ↔
    e.scope check_106b3a7d4343_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_106b3a7d4343_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_106b3a7d4343_11 1 e
set_option maxRecDepth 4096 in
example : tests check_106b3a7d4343_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_106b3a7d4343_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十二条（节选）　在校园文明建设中，应当遵守下列行为规范：（一）教书育人，恪守教师职业道德规范，关心爱护学生，尊重学生人格，不得歧视、侮辱、体罚学生；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_106b3a7d4343_12 : Rule :=
  ⟨"在校园文明建设中，应当遵守下列行为规范：", .includeItem, ["教书育人，恪守教师职业道德规范，关心爱护学生，尊重学生人格，不得歧视、侮辱、体罚学生；"]⟩
theorem rule_106b3a7d4343_12 (e : Evidence) :
    review check_106b3a7d4343_12 1 e = positive check_106b3a7d4343_12.mode ↔
    e.scope check_106b3a7d4343_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_106b3a7d4343_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_106b3a7d4343_12 1 e
set_option maxRecDepth 4096 in
example : tests check_106b3a7d4343_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_106b3a7d4343_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第二十条（节选）　各级人民政府、村（居）民委员会应当采取下列措施，建设文明村镇：（一）加强基层群众性自治组织建设，提升自我教育、自我管理、自我服务能力；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_106b3a7d4343_20 : Rule :=
  ⟨"各级人民政府、村（居）民委员会应当采取下列措施，建设文明村镇：", .duty, ["加强基层群众性自治组织建设，提升自我教育、自我管理、自我服务能力；"]⟩
theorem rule_106b3a7d4343_20 (e : Evidence) :
    review check_106b3a7d4343_20 1 e = positive check_106b3a7d4343_20.mode ↔
    e.scope check_106b3a7d4343_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_106b3a7d4343_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_106b3a7d4343_20 1 e
set_option maxRecDepth 4096 in
example : tests check_106b3a7d4343_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_106b3a7d4343_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
