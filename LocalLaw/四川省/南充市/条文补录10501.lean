import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4b4f180cab7f_35 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4b4f180cab7f_35 (e : Evidence) (action : String) :
    (review check_4b4f180cab7f_35 e = .refer check_4b4f180cab7f_35.referral ↔
      ready check_4b4f180cab7f_35 e ∧ e.provision check_4b4f180cab7f_35.sources check_4b4f180cab7f_35.criterion = .yes) ∧
    (review check_4b4f180cab7f_35 e = .applyLocal action ↔ ready check_4b4f180cab7f_35 e ∧
      e.provision check_4b4f180cab7f_35.sources check_4b4f180cab7f_35.criterion = .no ∧
      ∃ c, check_4b4f180cab7f_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4b4f180cab7f_35 e action
example : tests check_4b4f180cab7f_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_5c8363c90964_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_5c8363c90964_40 (e : Evidence) (action : String) :
    (review check_5c8363c90964_40 e = .refer check_5c8363c90964_40.referral ↔
      ready check_5c8363c90964_40 e ∧ e.provision check_5c8363c90964_40.sources check_5c8363c90964_40.criterion = .yes) ∧
    (review check_5c8363c90964_40 e = .applyLocal action ↔ ready check_5c8363c90964_40 e ∧
      e.provision check_5c8363c90964_40.sources check_5c8363c90964_40.criterion = .no ∧
      ∃ c, check_5c8363c90964_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5c8363c90964_40 e action
example : tests check_5c8363c90964_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十八条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_fc50e20508c1_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_fc50e20508c1_38 (e : Evidence) (action : String) :
    (review check_fc50e20508c1_38 e = .refer check_fc50e20508c1_38.referral ↔
      ready check_fc50e20508c1_38 e ∧ e.provision check_fc50e20508c1_38.sources check_fc50e20508c1_38.criterion = .yes) ∧
    (review check_fc50e20508c1_38 e = .applyLocal action ↔ ready check_fc50e20508c1_38 e ∧
      e.provision check_fc50e20508c1_38.sources check_fc50e20508c1_38.criterion = .no ∧
      ∃ c, check_fc50e20508c1_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fc50e20508c1_38 e action
example : tests check_fc50e20508c1_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
