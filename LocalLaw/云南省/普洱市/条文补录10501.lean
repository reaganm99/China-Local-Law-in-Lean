import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十六条（节选）　违反本条例规定，法律法规已有处罚的，从其规定。
有外部责任规定时转引
-/
def check_0e62bd00764a_46 : Rule :=
  ⟨"违反本条例规定", "法律法规", "已有处罚的", "从其规定", none⟩
theorem rule_0e62bd00764a_46 (e : Evidence) (action : String) :
    (review check_0e62bd00764a_46 e = .refer check_0e62bd00764a_46.referral ↔
      ready check_0e62bd00764a_46 e ∧ e.provision check_0e62bd00764a_46.sources check_0e62bd00764a_46.criterion = .yes) ∧
    (review check_0e62bd00764a_46 e = .applyLocal action ↔ ready check_0e62bd00764a_46 e ∧
      e.provision check_0e62bd00764a_46.sources check_0e62bd00764a_46.criterion = .no ∧
      ∃ c, check_0e62bd00764a_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0e62bd00764a_46 e action
example : tests check_0e62bd00764a_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
