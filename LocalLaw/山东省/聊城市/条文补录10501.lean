import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4e48627bf47d_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4e48627bf47d_43 (e : Evidence) (action : String) :
    (review check_4e48627bf47d_43 e = .refer check_4e48627bf47d_43.referral ↔
      ready check_4e48627bf47d_43 e ∧ e.provision check_4e48627bf47d_43.sources check_4e48627bf47d_43.criterion = .yes) ∧
    (review check_4e48627bf47d_43 e = .applyLocal action ↔ ready check_4e48627bf47d_43 e ∧
      e.provision check_4e48627bf47d_43.sources check_4e48627bf47d_43.criterion = .no ∧
      ∃ c, check_4e48627bf47d_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4e48627bf47d_43 e action
example : tests check_4e48627bf47d_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_ce119d5a9910_31 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_ce119d5a9910_31 (e : Evidence) (action : String) :
    (review check_ce119d5a9910_31 e = .refer check_ce119d5a9910_31.referral ↔
      ready check_ce119d5a9910_31 e ∧ e.provision check_ce119d5a9910_31.sources check_ce119d5a9910_31.criterion = .yes) ∧
    (review check_ce119d5a9910_31 e = .applyLocal action ↔ ready check_ce119d5a9910_31 e ∧
      e.provision check_ce119d5a9910_31.sources check_ce119d5a9910_31.criterion = .no ∧
      ∃ c, check_ce119d5a9910_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ce119d5a9910_31 e action
example : tests check_ce119d5a9910_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定；法律、法规未规定法律责任的，适用本条例的规定。
转引和本地补充规定
-/
def check_306def16cd77_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", some ("法律、法规未规定法律责任的", "适用本条例的规定")⟩
theorem rule_306def16cd77_41 (e : Evidence) (action : String) :
    (review check_306def16cd77_41 e = .refer check_306def16cd77_41.referral ↔
      ready check_306def16cd77_41 e ∧ e.provision check_306def16cd77_41.sources check_306def16cd77_41.criterion = .yes) ∧
    (review check_306def16cd77_41 e = .applyLocal action ↔ ready check_306def16cd77_41 e ∧
      e.provision check_306def16cd77_41.sources check_306def16cd77_41.criterion = .no ∧
      ∃ c, check_306def16cd77_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_306def16cd77_41 e action
example : tests check_306def16cd77_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规和山东省地方性法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_c05b328b2e02_54 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和山东省地方性法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_c05b328b2e02_54 (e : Evidence) (action : String) :
    (review check_c05b328b2e02_54 e = .refer check_c05b328b2e02_54.referral ↔
      ready check_c05b328b2e02_54 e ∧ e.provision check_c05b328b2e02_54.sources check_c05b328b2e02_54.criterion = .yes) ∧
    (review check_c05b328b2e02_54 e = .applyLocal action ↔ ready check_c05b328b2e02_54 e ∧
      e.provision check_c05b328b2e02_54.sources check_c05b328b2e02_54.criterion = .no ∧
      ∃ c, check_c05b328b2e02_54.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c05b328b2e02_54 e action
example : tests check_c05b328b2e02_54 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_3c46f8904565_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_3c46f8904565_44 (e : Evidence) (action : String) :
    (review check_3c46f8904565_44 e = .refer check_3c46f8904565_44.referral ↔
      ready check_3c46f8904565_44 e ∧ e.provision check_3c46f8904565_44.sources check_3c46f8904565_44.criterion = .yes) ∧
    (review check_3c46f8904565_44 e = .applyLocal action ↔ ready check_3c46f8904565_44 e ∧
      e.provision check_3c46f8904565_44.sources check_3c46f8904565_44.criterion = .no ∧
      ∃ c, check_3c46f8904565_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3c46f8904565_44 e action
example : tests check_3c46f8904565_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、行政法规和山东省地方性法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_1d5ed61d42c6_64 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规和山东省地方性法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_1d5ed61d42c6_64 (e : Evidence) (action : String) :
    (review check_1d5ed61d42c6_64 e = .refer check_1d5ed61d42c6_64.referral ↔
      ready check_1d5ed61d42c6_64 e ∧ e.provision check_1d5ed61d42c6_64.sources check_1d5ed61d42c6_64.criterion = .yes) ∧
    (review check_1d5ed61d42c6_64 e = .applyLocal action ↔ ready check_1d5ed61d42c6_64 e ∧
      e.provision check_1d5ed61d42c6_64.sources check_1d5ed61d42c6_64.criterion = .no ∧
      ∃ c, check_1d5ed61d42c6_64.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1d5ed61d42c6_64 e action
example : tests check_1d5ed61d42c6_64 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
