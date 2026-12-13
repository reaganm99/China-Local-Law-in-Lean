import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十七条（节选）　养老服务机构应当聘用具有相关职业技能人员，按照有关服务标准、规范以及养老服务合同约定，提供以下服务：（一）满足日常生活需求的集中住宿、膳食营养、生活起居照料、洗涤与清洁卫生、室内外活动等生活照护服务；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c051385cd0d4_27 : Rule :=
  ⟨"养老服务机构应当聘用具有相关职业技能人员，按照有关服务标准、规范以及养老服务合同约定，提供以下服务", .duty, ["满足日常生活需求的集中住宿、膳食营养、生活起居照料、洗涤与清洁卫生、室内外活动等生活照护服务"]⟩
theorem rule_c051385cd0d4_27 (e : Evidence) :
    review check_c051385cd0d4_27 1 e = positive check_c051385cd0d4_27.mode ↔
    e.scope check_c051385cd0d4_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c051385cd0d4_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c051385cd0d4_27 1 e
set_option maxRecDepth 4096 in
example : tests check_c051385cd0d4_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c051385cd0d4_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十一条（节选）　倡导、鼓励下列社会互助文明行为：（一）见义勇为、救死扶伤、扶弱济困、紧急救助；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_118e54c98881_11 : Rule :=
  ⟨"倡导、鼓励下列社会互助文明行为", .support, ["见义勇为、救死扶伤、扶弱济困、紧急救助"]⟩
theorem rule_118e54c98881_11 (e : Evidence) :
    review check_118e54c98881_11 1 e = positive check_118e54c98881_11.mode ↔
    e.scope check_118e54c98881_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_118e54c98881_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_118e54c98881_11 1 e
set_option maxRecDepth 4096 in
example : tests check_118e54c98881_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_118e54c98881_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十一条（节选）　河道管理范围内禁止下列行为：（一）电鱼、炸鱼、毒鱼和擅自拦河、围网养殖；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9f296c1890c0_21 : Rule :=
  ⟨"河道管理范围内禁止下列行为", .ban, ["电鱼、炸鱼、毒鱼和擅自拦河、围网养殖"]⟩
theorem rule_9f296c1890c0_21 (e : Evidence) :
    review check_9f296c1890c0_21 1 e = positive check_9f296c1890c0_21.mode ↔
    e.scope check_9f296c1890c0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f296c1890c0_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9f296c1890c0_21 1 e
set_option maxRecDepth 4096 in
example : tests check_9f296c1890c0_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9f296c1890c0_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
