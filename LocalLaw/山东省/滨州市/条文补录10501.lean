import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_6b1adc7dcc75_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_6b1adc7dcc75_34 (e : Evidence) (action : String) :
    (review check_6b1adc7dcc75_34 e = .refer check_6b1adc7dcc75_34.referral ↔
      ready check_6b1adc7dcc75_34 e ∧ e.provision check_6b1adc7dcc75_34.sources check_6b1adc7dcc75_34.criterion = .yes) ∧
    (review check_6b1adc7dcc75_34 e = .applyLocal action ↔ ready check_6b1adc7dcc75_34 e ∧
      e.provision check_6b1adc7dcc75_34.sources check_6b1adc7dcc75_34.criterion = .no ∧
      ∃ c, check_6b1adc7dcc75_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6b1adc7dcc75_34 e action
example : tests check_6b1adc7dcc75_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_2db1b8a357d7_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_2db1b8a357d7_44 (e : Evidence) (action : String) :
    (review check_2db1b8a357d7_44 e = .refer check_2db1b8a357d7_44.referral ↔
      ready check_2db1b8a357d7_44 e ∧ e.provision check_2db1b8a357d7_44.sources check_2db1b8a357d7_44.criterion = .yes) ∧
    (review check_2db1b8a357d7_44 e = .applyLocal action ↔ ready check_2db1b8a357d7_44 e ∧
      e.provision check_2db1b8a357d7_44.sources check_2db1b8a357d7_44.criterion = .no ∧
      ∃ c, check_2db1b8a357d7_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2db1b8a357d7_44 e action
example : tests check_2db1b8a357d7_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_1135f33da792_22 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_1135f33da792_22 (e : Evidence) (action : String) :
    (review check_1135f33da792_22 e = .refer check_1135f33da792_22.referral ↔
      ready check_1135f33da792_22 e ∧ e.provision check_1135f33da792_22.sources check_1135f33da792_22.criterion = .yes) ∧
    (review check_1135f33da792_22 e = .applyLocal action ↔ ready check_1135f33da792_22 e ∧
      e.provision check_1135f33da792_22.sources check_1135f33da792_22.criterion = .no ∧
      ∃ c, check_1135f33da792_22.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1135f33da792_22 e action
example : tests check_1135f33da792_22 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_f21cdff5701b_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_f21cdff5701b_38 (e : Evidence) (action : String) :
    (review check_f21cdff5701b_38 e = .refer check_f21cdff5701b_38.referral ↔
      ready check_f21cdff5701b_38 e ∧ e.provision check_f21cdff5701b_38.sources check_f21cdff5701b_38.criterion = .yes) ∧
    (review check_f21cdff5701b_38 e = .applyLocal action ↔ ready check_f21cdff5701b_38 e ∧
      e.provision check_f21cdff5701b_38.sources check_f21cdff5701b_38.criterion = .no ∧
      ∃ c, check_f21cdff5701b_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f21cdff5701b_38 e action
example : tests check_f21cdff5701b_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_d22a4a909097_18 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_d22a4a909097_18 (e : Evidence) (action : String) :
    (review check_d22a4a909097_18 e = .refer check_d22a4a909097_18.referral ↔
      ready check_d22a4a909097_18 e ∧ e.provision check_d22a4a909097_18.sources check_d22a4a909097_18.criterion = .yes) ∧
    (review check_d22a4a909097_18 e = .applyLocal action ↔ ready check_d22a4a909097_18 e ∧
      e.provision check_d22a4a909097_18.sources check_d22a4a909097_18.criterion = .no ∧
      ∃ c, check_d22a4a909097_18.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d22a4a909097_18 e action
example : tests check_d22a4a909097_18 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_c22166a9042d_24 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_c22166a9042d_24 (e : Evidence) (action : String) :
    (review check_c22166a9042d_24 e = .refer check_c22166a9042d_24.referral ↔
      ready check_c22166a9042d_24 e ∧ e.provision check_c22166a9042d_24.sources check_c22166a9042d_24.criterion = .yes) ∧
    (review check_c22166a9042d_24 e = .applyLocal action ↔ ready check_c22166a9042d_24 e ∧
      e.provision check_c22166a9042d_24.sources check_c22166a9042d_24.criterion = .no ∧
      ∃ c, check_c22166a9042d_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c22166a9042d_24 e action
example : tests check_c22166a9042d_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
