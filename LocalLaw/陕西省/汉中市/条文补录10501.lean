import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_dec71b6852e1_61 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_dec71b6852e1_61 (e : Evidence) (action : String) :
    (review check_dec71b6852e1_61 e = .refer check_dec71b6852e1_61.referral ↔
      ready check_dec71b6852e1_61 e ∧ e.provision check_dec71b6852e1_61.sources check_dec71b6852e1_61.criterion = .yes) ∧
    (review check_dec71b6852e1_61 e = .applyLocal action ↔ ready check_dec71b6852e1_61 e ∧
      e.provision check_dec71b6852e1_61.sources check_dec71b6852e1_61.criterion = .no ∧
      ∃ c, check_dec71b6852e1_61.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_dec71b6852e1_61 e action
example : tests check_dec71b6852e1_61 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_9a52990f049d_26 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_9a52990f049d_26 (e : Evidence) (action : String) :
    (review check_9a52990f049d_26 e = .refer check_9a52990f049d_26.referral ↔
      ready check_9a52990f049d_26 e ∧ e.provision check_9a52990f049d_26.sources check_9a52990f049d_26.criterion = .yes) ∧
    (review check_9a52990f049d_26 e = .applyLocal action ↔ ready check_9a52990f049d_26 e ∧
      e.provision check_9a52990f049d_26.sources check_9a52990f049d_26.criterion = .no ∧
      ∃ c, check_9a52990f049d_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9a52990f049d_26 e action
example : tests check_9a52990f049d_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
