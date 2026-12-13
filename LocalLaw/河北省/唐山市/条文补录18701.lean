import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十六条（节选）　前款所称无法采取改正措施消除影响的，包括下列情形：（一）占用城市道路、广场、绿地、河湖水域、地下工程、轨道交通设施、通信设施、气象探测环境设施或者压占城市管线、永久性测量标志的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_67ab0d795a1d_76 : Rule :=
  ⟨"前款所称无法采取改正措施消除影响的，包括下列情形：", .includeItem, ["占用城市道路、广场、绿地、河湖水域、地下工程、轨道交通设施、通信设施、气象探测环境设施或者压占城市管线、永久性测量标志的；"]⟩
theorem rule_67ab0d795a1d_76 (e : Evidence) :
    review check_67ab0d795a1d_76 1 e = positive check_67ab0d795a1d_76.mode ↔
    e.scope check_67ab0d795a1d_76.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67ab0d795a1d_76 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_67ab0d795a1d_76 1 e
set_option maxRecDepth 4096 in
example : tests check_67ab0d795a1d_76 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_67ab0d795a1d_76 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
