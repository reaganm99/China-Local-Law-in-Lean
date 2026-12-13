import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第十九条（节选）　城市公共交通企业应当履行城市公共汽电车客运安全运营主体责任：（一）建立健全安全管理制度和安全运营组织机构，配备安全运营管理人员；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b15b544c0e05_19 : Rule :=
  ⟨"城市公共交通企业应当履行城市公共汽电车客运安全运营主体责任：", .includeItem, ["建立健全安全管理制度和安全运营组织机构，配备安全运营管理人员；"]⟩
theorem rule_b15b544c0e05_19 (e : Evidence) :
    review check_b15b544c0e05_19 1 e = positive check_b15b544c0e05_19.mode ↔
    e.scope check_b15b544c0e05_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b15b544c0e05_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b15b544c0e05_19 1 e
set_option maxRecDepth 4096 in
example : tests check_b15b544c0e05_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b15b544c0e05_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
