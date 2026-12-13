import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三十八条（节选）　任何单位和个人不得实施下列危害供热设施的行为：（一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc7809cddabc_38 : Rule :=
  ⟨"任何单位和个人不得实施下列危害供热设施的行为", .ban, ["破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施"]⟩
theorem rule_bc7809cddabc_38 (e : Evidence) :
    review check_bc7809cddabc_38 1 e = positive check_bc7809cddabc_38.mode ↔
    e.scope check_bc7809cddabc_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc7809cddabc_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc7809cddabc_38 1 e
set_option maxRecDepth 4096 in
example : tests check_bc7809cddabc_38 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc7809cddabc_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
