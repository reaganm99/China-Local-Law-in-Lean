import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_2c9f7054c36e_36 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_2c9f7054c36e_36 (e : Evidence) (action : String) :
    (review check_2c9f7054c36e_36 e = .refer check_2c9f7054c36e_36.referral ↔
      ready check_2c9f7054c36e_36 e ∧ e.provision check_2c9f7054c36e_36.sources check_2c9f7054c36e_36.criterion = .yes) ∧
    (review check_2c9f7054c36e_36 e = .applyLocal action ↔ ready check_2c9f7054c36e_36 e ∧
      e.provision check_2c9f7054c36e_36.sources check_2c9f7054c36e_36.criterion = .no ∧
      ∃ c, check_2c9f7054c36e_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2c9f7054c36e_36 e action
example : tests check_2c9f7054c36e_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第七十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_b5e6b62656eb_72 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_b5e6b62656eb_72 (e : Evidence) (action : String) :
    (review check_b5e6b62656eb_72 e = .refer check_b5e6b62656eb_72.referral ↔
      ready check_b5e6b62656eb_72 e ∧ e.provision check_b5e6b62656eb_72.sources check_b5e6b62656eb_72.criterion = .yes) ∧
    (review check_b5e6b62656eb_72 e = .applyLocal action ↔ ready check_b5e6b62656eb_72 e ∧
      e.provision check_b5e6b62656eb_72.sources check_b5e6b62656eb_72.criterion = .no ∧
      ∃ c, check_b5e6b62656eb_72.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b5e6b62656eb_72 e action
example : tests check_b5e6b62656eb_72 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
