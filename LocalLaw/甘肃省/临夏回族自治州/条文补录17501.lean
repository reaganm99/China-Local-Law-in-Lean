import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十条（节选）　卫生健康部门应当履行下列职责：（一）狂犬病等疾病的预防宣传教育；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3ff74e0b5e16_10 : Rule :=
  ⟨"卫生健康部门应当履行下列职责", .role, ["狂犬病等疾病的预防宣传教育"]⟩
theorem rule_3ff74e0b5e16_10 (e : Evidence) :
    review check_3ff74e0b5e16_10 1 e = positive check_3ff74e0b5e16_10.mode ↔
    e.scope check_3ff74e0b5e16_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ff74e0b5e16_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3ff74e0b5e16_10 1 e
set_option maxRecDepth 4096 in
example : tests check_3ff74e0b5e16_10 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3ff74e0b5e16_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十四条（节选）　停车场（库）经营者应当遵守下列规定：（一）在停车场（库）出入口显著位置明示停车场（库）名称、泊位数量、服务时间、收费标准、计费方式、收费依据、免收停车费情形以及监督投诉电话等内容；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2801b7164ddf_24 : Rule :=
  ⟨"停车场（库）经营者应当遵守下列规定", .duty, ["在停车场（库）出入口显著位置明示停车场（库）名称、泊位数量、服务时间、收费标准、计费方式、收费依据、免收停车费情形以及监督投诉电话等内容"]⟩
theorem rule_2801b7164ddf_24 (e : Evidence) :
    review check_2801b7164ddf_24 1 e = positive check_2801b7164ddf_24.mode ↔
    e.scope check_2801b7164ddf_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2801b7164ddf_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2801b7164ddf_24 1 e
set_option maxRecDepth 4096 in
example : tests check_2801b7164ddf_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2801b7164ddf_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
