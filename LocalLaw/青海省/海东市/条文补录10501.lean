import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
有外部责任规定时转引
-/
def check_90613f378254_27 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "从其规定", none⟩
theorem rule_90613f378254_27 (e : Evidence) (action : String) :
    (review check_90613f378254_27 e = .refer check_90613f378254_27.referral ↔
      ready check_90613f378254_27 e ∧ e.provision check_90613f378254_27.sources check_90613f378254_27.criterion = .yes) ∧
    (review check_90613f378254_27 e = .applyLocal action ↔ ready check_90613f378254_27 e ∧
      e.provision check_90613f378254_27.sources check_90613f378254_27.criterion = .no ∧
      ∃ c, check_90613f378254_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_90613f378254_27 e action
example : tests check_90613f378254_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
