import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_690be2bd64f6_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_690be2bd64f6_41 (e : Evidence) (action : String) :
    (review check_690be2bd64f6_41 e = .refer check_690be2bd64f6_41.referral ↔
      ready check_690be2bd64f6_41 e ∧ e.provision check_690be2bd64f6_41.sources check_690be2bd64f6_41.criterion = .yes) ∧
    (review check_690be2bd64f6_41 e = .applyLocal action ↔ ready check_690be2bd64f6_41 e ∧
      e.provision check_690be2bd64f6_41.sources check_690be2bd64f6_41.criterion = .no ∧
      ∃ c, check_690be2bd64f6_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_690be2bd64f6_41 e action
example : tests check_690be2bd64f6_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a47a0798b4f2_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_a47a0798b4f2_38 (e : Evidence) (action : String) :
    (review check_a47a0798b4f2_38 e = .refer check_a47a0798b4f2_38.referral ↔
      ready check_a47a0798b4f2_38 e ∧ e.provision check_a47a0798b4f2_38.sources check_a47a0798b4f2_38.criterion = .yes) ∧
    (review check_a47a0798b4f2_38 e = .applyLocal action ↔ ready check_a47a0798b4f2_38 e ∧
      e.provision check_a47a0798b4f2_38.sources check_a47a0798b4f2_38.criterion = .no ∧
      ∃ c, check_a47a0798b4f2_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a47a0798b4f2_38 e action
example : tests check_a47a0798b4f2_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
