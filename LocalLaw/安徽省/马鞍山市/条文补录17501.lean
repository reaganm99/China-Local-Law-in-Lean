import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十六条（节选）　风景区管理机构应当对风景名胜区内的资源进行调查、鉴定，建立档案，并会同有关部门按照下列规定进行保护：（一）建立健全保护管理制度，完善保护措施，落实保护责任制；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0d0b2a2ed124_16 : Rule :=
  ⟨"风景区管理机构应当对风景名胜区内的资源进行调查、鉴定，建立档案，并会同有关部门按照下列规定进行保护", .duty, ["建立健全保护管理制度，完善保护措施，落实保护责任制"]⟩
theorem rule_0d0b2a2ed124_16 (e : Evidence) :
    review check_0d0b2a2ed124_16 1 e = positive check_0d0b2a2ed124_16.mode ↔
    e.scope check_0d0b2a2ed124_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d0b2a2ed124_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0d0b2a2ed124_16 1 e
set_option maxRecDepth 4096 in
example : tests check_0d0b2a2ed124_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0d0b2a2ed124_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
