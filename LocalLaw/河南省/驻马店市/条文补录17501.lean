import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第三十条（节选）　投入运营的城市公共汽车应当按照国家有关规定配置运营安全设备设施，并满足以下条件：（一）符合机动车辆安全技术要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a33f5a33cc2b_30 : Rule :=
  ⟨"投入运营的城市公共汽车应当按照国家有关规定配置运营安全设备设施，并满足以下条件", .duty, ["符合机动车辆安全技术要求"]⟩
theorem rule_a33f5a33cc2b_30 (e : Evidence) :
    review check_a33f5a33cc2b_30 1 e = positive check_a33f5a33cc2b_30.mode ↔
    e.scope check_a33f5a33cc2b_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a33f5a33cc2b_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a33f5a33cc2b_30 1 e
set_option maxRecDepth 4096 in
example : tests check_a33f5a33cc2b_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a33f5a33cc2b_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第五条（节选）　委托物业服务企业或者管理单位管理的居民住宅区，物业服务企业或者管理单位应当履行以下消防安全责任：（一）实行消防安全责任制，明确消防安全责任人员及其岗位职责；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a3abd587f2f_5 : Rule :=
  ⟨"委托物业服务企业或者管理单位管理的居民住宅区，物业服务企业或者管理单位应当履行以下消防安全责任", .duty, ["实行消防安全责任制，明确消防安全责任人员及其岗位职责"]⟩
theorem rule_3a3abd587f2f_5 (e : Evidence) :
    review check_3a3abd587f2f_5 1 e = positive check_3a3abd587f2f_5.mode ↔
    e.scope check_3a3abd587f2f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a3abd587f2f_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a3abd587f2f_5 1 e
set_option maxRecDepth 4096 in
example : tests check_3a3abd587f2f_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a3abd587f2f_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
