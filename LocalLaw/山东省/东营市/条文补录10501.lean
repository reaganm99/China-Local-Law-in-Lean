import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0bd4a23a317b_52 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0bd4a23a317b_52 (e : Evidence) (action : String) :
    (review check_0bd4a23a317b_52 e = .refer check_0bd4a23a317b_52.referral ↔
      ready check_0bd4a23a317b_52 e ∧ e.provision check_0bd4a23a317b_52.sources check_0bd4a23a317b_52.criterion = .yes) ∧
    (review check_0bd4a23a317b_52 e = .applyLocal action ↔ ready check_0bd4a23a317b_52 e ∧
      e.provision check_0bd4a23a317b_52.sources check_0bd4a23a317b_52.criterion = .no ∧
      ∃ c, check_0bd4a23a317b_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0bd4a23a317b_52 e action
example : tests check_0bd4a23a317b_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_5c5dc70739f4_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_5c5dc70739f4_34 (e : Evidence) (action : String) :
    (review check_5c5dc70739f4_34 e = .refer check_5c5dc70739f4_34.referral ↔
      ready check_5c5dc70739f4_34 e ∧ e.provision check_5c5dc70739f4_34.sources check_5c5dc70739f4_34.criterion = .yes) ∧
    (review check_5c5dc70739f4_34 e = .applyLocal action ↔ ready check_5c5dc70739f4_34 e ∧
      e.provision check_5c5dc70739f4_34.sources check_5c5dc70739f4_34.criterion = .no ∧
      ∃ c, check_5c5dc70739f4_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5c5dc70739f4_34 e action
example : tests check_5c5dc70739f4_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_2e3bed6c48d0_47 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_2e3bed6c48d0_47 (e : Evidence) (action : String) :
    (review check_2e3bed6c48d0_47 e = .refer check_2e3bed6c48d0_47.referral ↔
      ready check_2e3bed6c48d0_47 e ∧ e.provision check_2e3bed6c48d0_47.sources check_2e3bed6c48d0_47.criterion = .yes) ∧
    (review check_2e3bed6c48d0_47 e = .applyLocal action ↔ ready check_2e3bed6c48d0_47 e ∧
      e.provision check_2e3bed6c48d0_47.sources check_2e3bed6c48d0_47.criterion = .no ∧
      ∃ c, check_2e3bed6c48d0_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2e3bed6c48d0_47 e action
example : tests check_2e3bed6c48d0_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_68bcc2768834_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_68bcc2768834_36 (e : Evidence) (action : String) :
    (review check_68bcc2768834_36 e = .refer check_68bcc2768834_36.referral ↔
      ready check_68bcc2768834_36 e ∧ e.provision check_68bcc2768834_36.sources check_68bcc2768834_36.criterion = .yes) ∧
    (review check_68bcc2768834_36 e = .applyLocal action ↔ ready check_68bcc2768834_36 e ∧
      e.provision check_68bcc2768834_36.sources check_68bcc2768834_36.criterion = .no ∧
      ∃ c, check_68bcc2768834_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_68bcc2768834_36 e action
example : tests check_68bcc2768834_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
