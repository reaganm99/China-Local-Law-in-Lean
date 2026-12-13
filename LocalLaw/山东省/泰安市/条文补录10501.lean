import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_baf467034e26_46 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_baf467034e26_46 (e : Evidence) (action : String) :
    (review check_baf467034e26_46 e = .refer check_baf467034e26_46.referral ↔
      ready check_baf467034e26_46 e ∧ e.provision check_baf467034e26_46.sources check_baf467034e26_46.criterion = .yes) ∧
    (review check_baf467034e26_46 e = .applyLocal action ↔ ready check_baf467034e26_46 e ∧
      e.provision check_baf467034e26_46.sources check_baf467034e26_46.criterion = .no ∧
      ∃ c, check_baf467034e26_46.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_baf467034e26_46 e action
example : tests check_baf467034e26_46 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0e8a7e200f7a_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0e8a7e200f7a_36 (e : Evidence) (action : String) :
    (review check_0e8a7e200f7a_36 e = .refer check_0e8a7e200f7a_36.referral ↔
      ready check_0e8a7e200f7a_36 e ∧ e.provision check_0e8a7e200f7a_36.sources check_0e8a7e200f7a_36.criterion = .yes) ∧
    (review check_0e8a7e200f7a_36 e = .applyLocal action ↔ ready check_0e8a7e200f7a_36 e ∧
      e.provision check_0e8a7e200f7a_36.sources check_0e8a7e200f7a_36.criterion = .no ∧
      ∃ c, check_0e8a7e200f7a_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0e8a7e200f7a_36 e action
example : tests check_0e8a7e200f7a_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_99aad82d84eb_29 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_99aad82d84eb_29 (e : Evidence) (action : String) :
    (review check_99aad82d84eb_29 e = .refer check_99aad82d84eb_29.referral ↔
      ready check_99aad82d84eb_29 e ∧ e.provision check_99aad82d84eb_29.sources check_99aad82d84eb_29.criterion = .yes) ∧
    (review check_99aad82d84eb_29 e = .applyLocal action ↔ ready check_99aad82d84eb_29 e ∧
      e.provision check_99aad82d84eb_29.sources check_99aad82d84eb_29.criterion = .no ∧
      ∃ c, check_99aad82d84eb_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_99aad82d84eb_29 e action
example : tests check_99aad82d84eb_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_ac8b46ac042b_32 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_ac8b46ac042b_32 (e : Evidence) (action : String) :
    (review check_ac8b46ac042b_32 e = .refer check_ac8b46ac042b_32.referral ↔
      ready check_ac8b46ac042b_32 e ∧ e.provision check_ac8b46ac042b_32.sources check_ac8b46ac042b_32.criterion = .yes) ∧
    (review check_ac8b46ac042b_32 e = .applyLocal action ↔ ready check_ac8b46ac042b_32 e ∧
      e.provision check_ac8b46ac042b_32.sources check_ac8b46ac042b_32.criterion = .no ∧
      ∃ c, check_ac8b46ac042b_32.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ac8b46ac042b_32 e action
example : tests check_ac8b46ac042b_32 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_640fdb30557a_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_640fdb30557a_43 (e : Evidence) (action : String) :
    (review check_640fdb30557a_43 e = .refer check_640fdb30557a_43.referral ↔
      ready check_640fdb30557a_43 e ∧ e.provision check_640fdb30557a_43.sources check_640fdb30557a_43.criterion = .yes) ∧
    (review check_640fdb30557a_43 e = .applyLocal action ↔ ready check_640fdb30557a_43 e ∧
      e.provision check_640fdb30557a_43.sources check_640fdb30557a_43.criterion = .no ∧
      ∃ c, check_640fdb30557a_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_640fdb30557a_43 e action
example : tests check_640fdb30557a_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_64e73dee8304_33 : Rule :=
  ⟨"违反本条例规定的行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_64e73dee8304_33 (e : Evidence) (action : String) :
    (review check_64e73dee8304_33 e = .refer check_64e73dee8304_33.referral ↔
      ready check_64e73dee8304_33 e ∧ e.provision check_64e73dee8304_33.sources check_64e73dee8304_33.criterion = .yes) ∧
    (review check_64e73dee8304_33 e = .applyLocal action ↔ ready check_64e73dee8304_33 e ∧
      e.provision check_64e73dee8304_33.sources check_64e73dee8304_33.criterion = .no ∧
      ∃ c, check_64e73dee8304_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_64e73dee8304_33 e action
example : tests check_64e73dee8304_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_cc68abffa4dd_24 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_cc68abffa4dd_24 (e : Evidence) (action : String) :
    (review check_cc68abffa4dd_24 e = .refer check_cc68abffa4dd_24.referral ↔
      ready check_cc68abffa4dd_24 e ∧ e.provision check_cc68abffa4dd_24.sources check_cc68abffa4dd_24.criterion = .yes) ∧
    (review check_cc68abffa4dd_24 e = .applyLocal action ↔ ready check_cc68abffa4dd_24 e ∧
      e.provision check_cc68abffa4dd_24.sources check_cc68abffa4dd_24.criterion = .no ∧
      ∃ c, check_cc68abffa4dd_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cc68abffa4dd_24 e action
example : tests check_cc68abffa4dd_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_0b36fc171dda_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_0b36fc171dda_44 (e : Evidence) (action : String) :
    (review check_0b36fc171dda_44 e = .refer check_0b36fc171dda_44.referral ↔
      ready check_0b36fc171dda_44 e ∧ e.provision check_0b36fc171dda_44.sources check_0b36fc171dda_44.criterion = .yes) ∧
    (review check_0b36fc171dda_44 e = .applyLocal action ↔ ready check_0b36fc171dda_44 e ∧
      e.provision check_0b36fc171dda_44.sources check_0b36fc171dda_44.criterion = .no ∧
      ∃ c, check_0b36fc171dda_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_0b36fc171dda_44 e action
example : tests check_0b36fc171dda_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例规定执行。
转引和本地补充规定
-/
def check_5d28ef99fd9b_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", some ("法律、法规未规定法律责任的", "依照本条例规定执行")⟩
theorem rule_5d28ef99fd9b_43 (e : Evidence) (action : String) :
    (review check_5d28ef99fd9b_43 e = .refer check_5d28ef99fd9b_43.referral ↔
      ready check_5d28ef99fd9b_43 e ∧ e.provision check_5d28ef99fd9b_43.sources check_5d28ef99fd9b_43.criterion = .yes) ∧
    (review check_5d28ef99fd9b_43 e = .applyLocal action ↔ ready check_5d28ef99fd9b_43 e ∧
      e.provision check_5d28ef99fd9b_43.sources check_5d28ef99fd9b_43.criterion = .no ∧
      ∃ c, check_5d28ef99fd9b_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5d28ef99fd9b_43 e action
example : tests check_5d28ef99fd9b_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

end LocalLaw.Supplement
