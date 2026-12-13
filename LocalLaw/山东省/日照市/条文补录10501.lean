import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_d3134a3c0314_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_d3134a3c0314_43 (e : Evidence) (action : String) :
    (review check_d3134a3c0314_43 e = .refer check_d3134a3c0314_43.referral ↔
      ready check_d3134a3c0314_43 e ∧ e.provision check_d3134a3c0314_43.sources check_d3134a3c0314_43.criterion = .yes) ∧
    (review check_d3134a3c0314_43 e = .applyLocal action ↔ ready check_d3134a3c0314_43 e ∧
      e.provision check_d3134a3c0314_43.sources check_d3134a3c0314_43.criterion = .no ∧
      ∃ c, check_d3134a3c0314_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d3134a3c0314_43 e action
example : tests check_d3134a3c0314_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_12cac828da32_50 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_12cac828da32_50 (e : Evidence) (action : String) :
    (review check_12cac828da32_50 e = .refer check_12cac828da32_50.referral ↔
      ready check_12cac828da32_50 e ∧ e.provision check_12cac828da32_50.sources check_12cac828da32_50.criterion = .yes) ∧
    (review check_12cac828da32_50 e = .applyLocal action ↔ ready check_12cac828da32_50 e ∧
      e.provision check_12cac828da32_50.sources check_12cac828da32_50.criterion = .no ∧
      ∃ c, check_12cac828da32_50.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_12cac828da32_50 e action
example : tests check_12cac828da32_50 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_bf14dc861168_32 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_bf14dc861168_32 (e : Evidence) (action : String) :
    (review check_bf14dc861168_32 e = .refer check_bf14dc861168_32.referral ↔
      ready check_bf14dc861168_32 e ∧ e.provision check_bf14dc861168_32.sources check_bf14dc861168_32.criterion = .yes) ∧
    (review check_bf14dc861168_32 e = .applyLocal action ↔ ready check_bf14dc861168_32 e ∧
      e.provision check_bf14dc861168_32.sources check_bf14dc861168_32.criterion = .no ∧
      ∃ c, check_bf14dc861168_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bf14dc861168_32 e action
example : tests check_bf14dc861168_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
