import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十三条（节选）　重点治理的影响公共秩序的不文明行为：（一）在城市、县城建成区内饲养烈性犬，携带犬只（导盲犬除外）等宠物乘坐大、中型公共交通工具，进入室内公共场所和设有禁入标志的室外公共场所，携带犬只出户不用犬绳牵引；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ec67b33b8f9_23 : Rule :=
  ⟨"重点治理的影响公共秩序的不文明行为", .includeItem, ["在城市、县城建成区内饲养烈性犬，携带犬只（导盲犬除外）等宠物乘坐大、中型公共交通工具，进入室内公共场所和设有禁入标志的室外公共场所，携带犬只出户不用犬绳牵引"]⟩
theorem rule_6ec67b33b8f9_23 (e : Evidence) :
    review check_6ec67b33b8f9_23 1 e = positive check_6ec67b33b8f9_23.mode ↔
    e.scope check_6ec67b33b8f9_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ec67b33b8f9_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ec67b33b8f9_23 1 e
set_option maxRecDepth 4096 in
example : tests check_6ec67b33b8f9_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ec67b33b8f9_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十五条（节选）　旅游酒店（民宿）应当遵守的文明行为规范:（一）旅游酒店（民宿）应当保持环境整洁卫生，空气清新，房间内外无异味，公共场地无垃圾；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ec67b33b8f9_25 : Rule :=
  ⟨"旅游酒店（民宿）应当遵守的文明行为规范", .includeItem, ["旅游酒店（民宿）应当保持环境整洁卫生，空气清新，房间内外无异味，公共场地无垃圾"]⟩
theorem rule_6ec67b33b8f9_25 (e : Evidence) :
    review check_6ec67b33b8f9_25 1 e = positive check_6ec67b33b8f9_25.mode ↔
    e.scope check_6ec67b33b8f9_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ec67b33b8f9_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ec67b33b8f9_25 1 e
set_option maxRecDepth 4096 in
example : tests check_6ec67b33b8f9_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ec67b33b8f9_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
