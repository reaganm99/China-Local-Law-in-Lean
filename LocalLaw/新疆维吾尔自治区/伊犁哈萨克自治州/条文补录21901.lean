import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十二条（节选）　自治州水域常年禁渔区：（一）乌伦古河福海水文站及伸入吉力湖半径2公里范围的水域；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_44a28eeead2a_22 : Rule :=
  ⟨"自治州水域常年禁渔区", .includeItem, ["乌伦古河福海水文站及伸入吉力湖半径2公里范围的水域"]⟩
theorem rule_44a28eeead2a_22 (e : Evidence) :
    review check_44a28eeead2a_22 1 e = positive check_44a28eeead2a_22.mode ↔
    e.scope check_44a28eeead2a_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44a28eeead2a_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_44a28eeead2a_22 1 e
set_option maxRecDepth 4096 in
example : tests check_44a28eeead2a_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_44a28eeead2a_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
