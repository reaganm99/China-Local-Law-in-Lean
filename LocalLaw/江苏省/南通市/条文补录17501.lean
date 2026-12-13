import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第三十九条（节选）　轨道交通经营单位应当依法承担轨道交通建设和运营安全生产主体责任，保障乘客安全，履行下列安全职责：（一）按照规定设置安全生产管理机构、配备专职安全管理人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_512384e65fdf_39 : Rule :=
  ⟨"轨道交通经营单位应当依法承担轨道交通建设和运营安全生产主体责任，保障乘客安全，履行下列安全职责", .duty, ["按照规定设置安全生产管理机构、配备专职安全管理人员"]⟩
theorem rule_512384e65fdf_39 (e : Evidence) :
    review check_512384e65fdf_39 1 e = positive check_512384e65fdf_39.mode ↔
    e.scope check_512384e65fdf_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_512384e65fdf_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_512384e65fdf_39 1 e
set_option maxRecDepth 4096 in
example : tests check_512384e65fdf_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_512384e65fdf_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
