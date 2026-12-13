import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第二十七条（节选）　倡导下列弘扬社会正气的文明行为：（一）见义勇为，救死扶伤，紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7db97db6278d_27 : Rule :=
  ⟨"倡导下列弘扬社会正气的文明行为", .support, ["见义勇为，救死扶伤，紧急救助"]⟩
theorem rule_7db97db6278d_27 (e : Evidence) :
    review check_7db97db6278d_27 1 e = positive check_7db97db6278d_27.mode ↔
    e.scope check_7db97db6278d_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7db97db6278d_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7db97db6278d_27 1 e
set_option maxRecDepth 4096 in
example : tests check_7db97db6278d_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7db97db6278d_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十四条（节选）　在网络方面，重点治理下列不文明行为：（一）泄露国家秘密和商业秘密，侵犯他人隐私；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7db97db6278d_34 : Rule :=
  ⟨"在网络方面，重点治理下列不文明行为", .includeItem, ["泄露国家秘密和商业秘密，侵犯他人隐私"]⟩
theorem rule_7db97db6278d_34 (e : Evidence) :
    review check_7db97db6278d_34 1 e = positive check_7db97db6278d_34.mode ↔
    e.scope check_7db97db6278d_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7db97db6278d_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7db97db6278d_34 1 e
set_option maxRecDepth 4096 in
example : tests check_7db97db6278d_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7db97db6278d_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十九条（节选）　停车场经营者应当按照下列规定规范经营：（一）实行明码标价，在显著位置设置公示牌，标明停车场名称、经营主体、准停车型、停车时段、泊位数量、收费标准、监督电话等内容；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca3aba27e2bb_29 : Rule :=
  ⟨"停车场经营者应当按照下列规定规范经营", .duty, ["实行明码标价，在显著位置设置公示牌，标明停车场名称、经营主体、准停车型、停车时段、泊位数量、收费标准、监督电话等内容"]⟩
theorem rule_ca3aba27e2bb_29 (e : Evidence) :
    review check_ca3aba27e2bb_29 1 e = positive check_ca3aba27e2bb_29.mode ↔
    e.scope check_ca3aba27e2bb_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca3aba27e2bb_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca3aba27e2bb_29 1 e
set_option maxRecDepth 4096 in
example : tests check_ca3aba27e2bb_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca3aba27e2bb_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
