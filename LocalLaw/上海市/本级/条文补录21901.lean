import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第十七条（节选）　公园的安全管理应当做到：（一）健全安全管理制度，加强水上活动、动物展出、游乐设施、节假日游园活动等管理，落实措施，保障游客安全；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_90f9289fdf52_17 : Rule :=
  ⟨"公园的安全管理应当做到", .duty, ["健全安全管理制度，加强水上活动、动物展出、游乐设施、节假日游园活动等管理，落实措施，保障游客安全"]⟩
theorem rule_90f9289fdf52_17 (e : Evidence) :
    review check_90f9289fdf52_17 1 e = positive check_90f9289fdf52_17.mode ↔
    e.scope check_90f9289fdf52_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90f9289fdf52_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_90f9289fdf52_17 1 e
set_option maxRecDepth 4096 in
example : tests check_90f9289fdf52_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_90f9289fdf52_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十六条（节选）　开发基金主要用于：（一）建设开发区的基础设施、生活服务设施，改善投资环境；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_572b20767c6d_16 : Rule :=
  ⟨"开发基金主要用于", .includeItem, ["建设开发区的基础设施、生活服务设施，改善投资环境"]⟩
theorem rule_572b20767c6d_16 (e : Evidence) :
    review check_572b20767c6d_16 1 e = positive check_572b20767c6d_16.mode ↔
    e.scope check_572b20767c6d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_572b20767c6d_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_572b20767c6d_16 1 e
set_option maxRecDepth 4096 in
example : tests check_572b20767c6d_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_572b20767c6d_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
