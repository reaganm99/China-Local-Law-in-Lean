import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已有法律责任的，从其规定。
有外部责任规定时转引
-/
def check_baec4ad0fda2_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已有法律责任的", "从其规定", none⟩
theorem rule_baec4ad0fda2_43 (e : Evidence) (action : String) :
    (review check_baec4ad0fda2_43 e = .refer check_baec4ad0fda2_43.referral ↔
      ready check_baec4ad0fda2_43 e ∧ e.provision check_baec4ad0fda2_43.sources check_baec4ad0fda2_43.criterion = .yes) ∧
    (review check_baec4ad0fda2_43 e = .applyLocal action ↔ ready check_baec4ad0fda2_43 e ∧
      e.provision check_baec4ad0fda2_43.sources check_baec4ad0fda2_43.criterion = .no ∧
      ∃ c, check_baec4ad0fda2_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_baec4ad0fda2_43 e action
example : tests check_baec4ad0fda2_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律法规已有法律责任的，从其规定。
有外部责任规定时转引
-/
def check_00025105e10a_25 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "已有法律责任的", "从其规定", none⟩
theorem rule_00025105e10a_25 (e : Evidence) (action : String) :
    (review check_00025105e10a_25 e = .refer check_00025105e10a_25.referral ↔
      ready check_00025105e10a_25 e ∧ e.provision check_00025105e10a_25.sources check_00025105e10a_25.criterion = .yes) ∧
    (review check_00025105e10a_25 e = .applyLocal action ↔ ready check_00025105e10a_25 e ∧
      e.provision check_00025105e10a_25.sources check_00025105e10a_25.criterion = .no ∧
      ∃ c, check_00025105e10a_25.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_00025105e10a_25 e action
example : tests check_00025105e10a_25 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任的，从其规定。
有外部责任规定时转引
-/
def check_8836b28851b8_35 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任的", "从其规定", none⟩
theorem rule_8836b28851b8_35 (e : Evidence) (action : String) :
    (review check_8836b28851b8_35 e = .refer check_8836b28851b8_35.referral ↔
      ready check_8836b28851b8_35 e ∧ e.provision check_8836b28851b8_35.sources check_8836b28851b8_35.criterion = .yes) ∧
    (review check_8836b28851b8_35 e = .applyLocal action ↔ ready check_8836b28851b8_35 e ∧
      e.provision check_8836b28851b8_35.sources check_8836b28851b8_35.criterion = .no ∧
      ∃ c, check_8836b28851b8_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8836b28851b8_35 e action
example : tests check_8836b28851b8_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任的，从其规定。
有外部责任规定时转引
-/
def check_8710586137b1_51 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已有法律责任的", "从其规定", none⟩
theorem rule_8710586137b1_51 (e : Evidence) (action : String) :
    (review check_8710586137b1_51 e = .refer check_8710586137b1_51.referral ↔
      ready check_8710586137b1_51 e ∧ e.provision check_8710586137b1_51.sources check_8710586137b1_51.criterion = .yes) ∧
    (review check_8710586137b1_51 e = .applyLocal action ↔ ready check_8710586137b1_51 e ∧
      e.provision check_8710586137b1_51.sources check_8710586137b1_51.criterion = .no ∧
      ∃ c, check_8710586137b1_51.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8710586137b1_51 e action
example : tests check_8710586137b1_51 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
