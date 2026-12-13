import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第十三条（节选）　违反本规定的行为，法律法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a93356ec1a65_13 : Rule :=
  ⟨"违反本规定的行为", "法律法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_a93356ec1a65_13 (e : Evidence) (action : String) :
    (review check_a93356ec1a65_13 e = .refer check_a93356ec1a65_13.referral ↔
      ready check_a93356ec1a65_13 e ∧ e.provision check_a93356ec1a65_13.sources check_a93356ec1a65_13.criterion = .yes) ∧
    (review check_a93356ec1a65_13 e = .applyLocal action ↔ ready check_a93356ec1a65_13 e ∧
      e.provision check_a93356ec1a65_13.sources check_a93356ec1a65_13.criterion = .no ∧
      ∃ c, check_a93356ec1a65_13.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a93356ec1a65_13 e action
example : tests check_a93356ec1a65_13 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_00a3dc253861_41 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_00a3dc253861_41 (e : Evidence) (action : String) :
    (review check_00a3dc253861_41 e = .refer check_00a3dc253861_41.referral ↔
      ready check_00a3dc253861_41 e ∧ e.provision check_00a3dc253861_41.sources check_00a3dc253861_41.criterion = .yes) ∧
    (review check_00a3dc253861_41 e = .applyLocal action ↔ ready check_00a3dc253861_41 e ∧
      e.provision check_00a3dc253861_41.sources check_00a3dc253861_41.criterion = .no ∧
      ∃ c, check_00a3dc253861_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_00a3dc253861_41 e action
example : tests check_00a3dc253861_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第二十二条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_3b5399f23622_22 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_3b5399f23622_22 (e : Evidence) (action : String) :
    (review check_3b5399f23622_22 e = .refer check_3b5399f23622_22.referral ↔
      ready check_3b5399f23622_22 e ∧ e.provision check_3b5399f23622_22.sources check_3b5399f23622_22.criterion = .yes) ∧
    (review check_3b5399f23622_22 e = .applyLocal action ↔ ready check_3b5399f23622_22 e ∧
      e.provision check_3b5399f23622_22.sources check_3b5399f23622_22.criterion = .no ∧
      ∃ c, check_3b5399f23622_22.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3b5399f23622_22 e action
example : tests check_3b5399f23622_22 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第三十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行；法律法规未规定法律责任的，依照本条例的规定执行。
转引和本地补充规定
-/
def check_5ff8c5397f83_33 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", some ("法律法规未规定法律责任的", "依照本条例的规定执行")⟩
theorem rule_5ff8c5397f83_33 (e : Evidence) (action : String) :
    (review check_5ff8c5397f83_33 e = .refer check_5ff8c5397f83_33.referral ↔
      ready check_5ff8c5397f83_33 e ∧ e.provision check_5ff8c5397f83_33.sources check_5ff8c5397f83_33.criterion = .yes) ∧
    (review check_5ff8c5397f83_33 e = .applyLocal action ↔ ready check_5ff8c5397f83_33 e ∧
      e.provision check_5ff8c5397f83_33.sources check_5ff8c5397f83_33.criterion = .no ∧
      ∃ c, check_5ff8c5397f83_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5ff8c5397f83_33 e action
example : tests check_5ff8c5397f83_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_ffb29b320ede_29 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_ffb29b320ede_29 (e : Evidence) (action : String) :
    (review check_ffb29b320ede_29 e = .refer check_ffb29b320ede_29.referral ↔
      ready check_ffb29b320ede_29 e ∧ e.provision check_ffb29b320ede_29.sources check_ffb29b320ede_29.criterion = .yes) ∧
    (review check_ffb29b320ede_29 e = .applyLocal action ↔ ready check_ffb29b320ede_29 e ∧
      e.provision check_ffb29b320ede_29.sources check_ffb29b320ede_29.criterion = .no ∧
      ∃ c, check_ffb29b320ede_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ffb29b320ede_29 e action
example : tests check_ffb29b320ede_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_7e65bc0b89c6_47 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_7e65bc0b89c6_47 (e : Evidence) (action : String) :
    (review check_7e65bc0b89c6_47 e = .refer check_7e65bc0b89c6_47.referral ↔
      ready check_7e65bc0b89c6_47 e ∧ e.provision check_7e65bc0b89c6_47.sources check_7e65bc0b89c6_47.criterion = .yes) ∧
    (review check_7e65bc0b89c6_47 e = .applyLocal action ↔ ready check_7e65bc0b89c6_47 e ∧
      e.provision check_7e65bc0b89c6_47.sources check_7e65bc0b89c6_47.criterion = .no ∧
      ∃ c, check_7e65bc0b89c6_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7e65bc0b89c6_47 e action
example : tests check_7e65bc0b89c6_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第十七条（节选）　违反本规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_bfa8c2f07ff7_17 : Rule :=
  ⟨"违反本规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_bfa8c2f07ff7_17 (e : Evidence) (action : String) :
    (review check_bfa8c2f07ff7_17 e = .refer check_bfa8c2f07ff7_17.referral ↔
      ready check_bfa8c2f07ff7_17 e ∧ e.provision check_bfa8c2f07ff7_17.sources check_bfa8c2f07ff7_17.criterion = .yes) ∧
    (review check_bfa8c2f07ff7_17 e = .applyLocal action ↔ ready check_bfa8c2f07ff7_17 e ∧
      e.provision check_bfa8c2f07ff7_17.sources check_bfa8c2f07ff7_17.criterion = .no ∧
      ∃ c, check_bfa8c2f07ff7_17.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bfa8c2f07ff7_17 e action
example : tests check_bfa8c2f07ff7_17 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行；法律法规未规定法律责任的，依照本条例的规定执行。
转引和本地补充规定
-/
def check_979647aa11db_69 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", some ("法律法规未规定法律责任的", "依照本条例的规定执行")⟩
theorem rule_979647aa11db_69 (e : Evidence) (action : String) :
    (review check_979647aa11db_69 e = .refer check_979647aa11db_69.referral ↔
      ready check_979647aa11db_69 e ∧ e.provision check_979647aa11db_69.sources check_979647aa11db_69.criterion = .yes) ∧
    (review check_979647aa11db_69 e = .applyLocal action ↔ ready check_979647aa11db_69 e ∧
      e.provision check_979647aa11db_69.sources check_979647aa11db_69.criterion = .no ∧
      ∃ c, check_979647aa11db_69.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_979647aa11db_69 e action
example : tests check_979647aa11db_69 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第四十四条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行；法律法规未规定法律责任的，依照本条例的规定执行。
转引和本地补充规定
-/
def check_fc4a37c559f5_44 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", some ("法律法规未规定法律责任的", "依照本条例的规定执行")⟩
theorem rule_fc4a37c559f5_44 (e : Evidence) (action : String) :
    (review check_fc4a37c559f5_44 e = .refer check_fc4a37c559f5_44.referral ↔
      ready check_fc4a37c559f5_44 e ∧ e.provision check_fc4a37c559f5_44.sources check_fc4a37c559f5_44.criterion = .yes) ∧
    (review check_fc4a37c559f5_44 e = .applyLocal action ↔ ready check_fc4a37c559f5_44 e ∧
      e.provision check_fc4a37c559f5_44.sources check_fc4a37c559f5_44.criterion = .no ∧
      ∃ c, check_fc4a37c559f5_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fc4a37c559f5_44 e action
example : tests check_fc4a37c559f5_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .localApplied, .notMet, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_167b85096c28_29 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_167b85096c28_29 (e : Evidence) (action : String) :
    (review check_167b85096c28_29 e = .refer check_167b85096c28_29.referral ↔
      ready check_167b85096c28_29 e ∧ e.provision check_167b85096c28_29.sources check_167b85096c28_29.criterion = .yes) ∧
    (review check_167b85096c28_29 e = .applyLocal action ↔ ready check_167b85096c28_29 e ∧
      e.provision check_167b85096c28_29.sources check_167b85096c28_29.criterion = .no ∧
      ∃ c, check_167b85096c28_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_167b85096c28_29 e action
example : tests check_167b85096c28_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
